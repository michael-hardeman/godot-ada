"""Layer 2: the Ada API, from extension_api.json.

Output:
  godot.ads / godot.adb              built-in types (Vector2, GString, Variant...), from tools/templates
  godot-global_scope.ads / .adb      global enums, constants and utility functions (print, lerp...)
  godot-<class>.ads / .adb           one package per engine class
  godot-engine_hashes.ads            the few method hashes the hand-written runtime needs
"""

import math
import pathlib
import re

from ada import LINE_LENGTH, RESERVED, GeneratorError, comment, header, mixed_case

TEMPLATES = pathlib.Path(__file__).resolve().parent / "templates"

#  Godot names Ada already uses.
RENAMED = {"String": "GString", "Array": "GArray", "Range": "GRange"}

#  Built-ins that are Ada scalars, not types of their own.
SCALAR_BUILTINS = {"Nil", "bool", "int", "float"}

INT_META = {
    None: "Long_Long_Integer",
    "int64": "Long_Long_Integer",
    "int32": "Integer",
    "int16": "Interfaces.Integer_16",
    "int8": "Interfaces.Integer_8",
    "uint64": "Interfaces.Unsigned_64",
    "uint32": "Interfaces.Unsigned_32",
    "uint16": "Interfaces.Unsigned_16",
    "uint8": "Interfaces.Unsigned_8",
    "char32": "Wide_Wide_Character",
}

MEMBER_META = {"float": "Float", "double": "Long_Float", "int32": "Integer"}

#  Godot operator names to Ada operator symbols. Others (bitwise, `in`, `!=`) have no Ada operator here.
OPERATOR_SYMBOLS = {"=", "<", "<=", ">", ">=", "+", "-", "*", "/", "rem", "**", "&", "and", "or", "xor", "not", "abs",
                    "mod"}

OPERATORS = {
    "==": ("=", "EQUAL"), "<": ("<", "LESS"), "<=": ("<=", "LESS_EQUAL"), ">": (">", "GREATER"),
    ">=": (">=", "GREATER_EQUAL"), "+": ("+", "ADD"), "-": ("-", "SUBTRACT"), "*": ("*", "MULTIPLY"),
    "/": ("/", "DIVIDE"), "unary-": ("-", "NEGATE"), "unary+": ("+", "POSITIVE"), "%": ("rem", "MODULE"),
    "**": ("**", "POWER"),
}


#  The built-ins a string literal can stand for.
STRING_TYPES = ("GString", "StringName", "NodePath")


def type_name(godot):
    """The Ada name of a Godot class or built-in type."""
    return RENAMED.get(godot, godot)


def class_enum_name(enum):
    """The Ada name of an enum declared in a class. A reserved word, or the name of one of its own values, gets _Kind:
    VisualShader.Type becomes VisualShader.Type_Kind, and GradientTexture2D.Repeat (with REPEAT) Repeat_Kind."""
    name = enum["name"]
    clashes = name.lower() in RESERVED or any(value["name"].lower() == name.lower() for value in enum["values"])
    return name + "_Kind" if clashes else name


def package_name(godot_class):
    return "Godot." + type_name(godot_class)


def file_name(package):
    return package.lower().replace(".", "-")


VARIANT_TYPES = {}


def load_variant_types(interface):
    """Map Godot type names to GDEXTENSION_VARIANT_TYPE_* constants: Transform2D -> ..._TRANSFORM2D."""
    for item in interface["types"]:
        if item["name"] == "GDExtensionVariantType":
            for value in item["values"]:
                short = value["name"].removeprefix("GDEXTENSION_VARIANT_TYPE_")
                VARIANT_TYPES[short.replace("_", "")] = value["name"]


def variant_type_constant(builtin):
    key = builtin.upper().replace("_", "")
    if key not in VARIANT_TYPES:
        raise GeneratorError(f"no GDExtensionVariantType for {builtin!r}")
    return "Thin." + VARIANT_TYPES[key]


def float_literal(value):
    if value in ("inf", "-inf") or (isinstance(value, float) and math.isinf(value)):
        return None
    number = float(value)
    text = repr(number)
    if "e" in text or "E" in text:
        mantissa, exponent = text.lower().split("e")
        if "." not in mantissa:
            mantissa += ".0"
        return f"{mantissa}E{int(exponent)}"
    return text


class Names:
    """Ada identifiers for subprograms, parameters and constants, avoiding clashes within one package."""

    @staticmethod
    def subprogram(name):
        name = name.lstrip("_")
        return mixed_case(name)

    @staticmethod
    def parameter(name):
        result = mixed_case(name)
        if result.lower() in ("self", "result"):
            result += "_Value"
        return result


class Scope:
    """Declarations of one package, to catch homographs (Ada names are not case-sensitive)."""

    def __init__(self):
        self.objects = set()
        self.profiles = set()

    def add_object(self, name):
        key = name.lower()
        if key in self.objects:
            return False
        self.objects.add(key)
        return True

    def add_subprogram(self, name, parameter_types, result):
        key = (name.lower(), tuple(t.lower() for t in parameter_types), (result or "").lower())
        if key in self.profiles or name.lower() in self.objects:
            return False
        self.profiles.add(key)
        return True


class TypeMap:
    """How each Godot type appears in Ada signatures and travels through ptrcall."""

    def __init__(self, api, build_configuration):
        self.api = api
        self.classes = {item["name"]: item for item in api["classes"]}
        self.builtins = {item["name"]: item for item in api["builtin_classes"] if item["name"] not in SCALAR_BUILTINS}
        self.sizes = {}
        for configuration in api["builtin_class_sizes"]:
            if configuration["build_configuration"] == build_configuration:
                self.sizes = {item["name"]: item["size"] for item in configuration["sizes"]}
        self.members = {}
        for configuration in api["builtin_class_member_offsets"]:
            if configuration["build_configuration"] == build_configuration:
                self.members = {item["name"]: item["members"] for item in configuration["classes"]}
        if not self.sizes:
            raise GeneratorError(f"no build configuration {build_configuration!r}")
        self.global_enums = {}
        for enum in api["global_enums"]:
            self.global_enums[enum["name"]] = enum
        self.class_enums = {}
        for item in api["classes"]:
            for enum in item.get("enums", []):
                self.class_enums[f"{item['name']}.{enum['name']}"] = enum
        for item in api["builtin_classes"]:
            for enum in item.get("enums", []):
                self.class_enums[f"{item['name']}.{enum['name']}"] = enum

    def is_pod(self, builtin):
        return builtin in self.builtins and not self.builtins[builtin]["has_destructor"]

    def is_opaque(self, builtin):
        return builtin in self.builtins and self.builtins[builtin]["has_destructor"]

    def enum_info(self, qualified):
        """Package and Ada type of `Class.Enum` or a global enum."""
        if qualified in self.global_enums:
            enum = self.global_enums[qualified]
            if qualified.startswith("Variant."):
                return "Godot", "Variant_" + qualified.split(".")[1], enum
            return "Godot.Global_Scope", qualified, enum
        if qualified in self.class_enums:
            owner, name = qualified.split(".")
            enum = self.class_enums[qualified]
            if owner in self.builtins:
                return "Godot", f"{type_name(owner)}_{name}", enum
            return package_name(owner), class_enum_name(enum), enum
        raise GeneratorError(f"unknown enum {qualified!r}")

    def resolve(self, godot, meta=None, in_root=False):
        """A Ty for a Godot type spelling as found in the API. In the root package, objects are Wrapper'Class."""
        if in_root and (godot == "Object" or godot in self.classes):
            return Ty("object", "Godot.Wrapper", package="Godot", godot="Object", tag="Godot.Object.Object'Tag",
                      refcounted=godot in self.classes and self.classes[godot].get("is_refcounted", False))
        if godot.startswith("enum::") or godot.startswith("bitfield::"):
            prefix, qualified = godot.split("::")
            package, name, enum = self.enum_info(qualified)
            bitfield = prefix == "bitfield" or enum.get("is_bitfield")
            return Ty("bitfield" if bitfield else "enum", f"{package}.{name}", package=package)
        if godot.startswith("typedarray::"):
            return self.resolve("Array")
        if godot.startswith("typeddictionary::"):
            return self.resolve("Dictionary")
        if godot.endswith("*"):
            return Ty("pointer", "System.Address")
        if godot == "bool":
            return Ty("bool", "Boolean")
        if godot == "int":
            if meta not in INT_META:
                raise GeneratorError(f"unknown int meta {meta!r}")
            return Ty("int", INT_META[meta])
        if godot == "float":
            return Ty("float", "Float" if meta == "float" else "Long_Float")
        if godot == "Variant":
            return Ty("variant", "Godot.Variant", package="Godot", godot="Variant")
        if godot == "Object":
            return Ty("object", "Godot.Object.Object", package="Godot.Object", godot="Object", refcounted=False)
        if godot in self.builtins:
            kind = "pod" if self.is_pod(godot) else "opaque"
            return Ty(kind, f"Godot.{type_name(godot)}", package="Godot", godot=godot)
        if godot in self.classes:
            return Ty("object", f"{package_name(godot)}.{type_name(godot)}", package=package_name(godot), godot=godot,
                      refcounted=self.classes[godot].get("is_refcounted", False))
        raise GeneratorError(f"unknown type {godot!r}")


class Ty:
    def __init__(self, kind, ada, package=None, godot=None, refcounted=False, tag=None):
        self.tag = tag or f"{ada}'Tag"
        self.kind = kind
        self.ada = ada
        self.package = package
        self.godot = godot
        self.refcounted = refcounted

    @property
    def parameter(self):
        """Subtype mark of a parameter or result."""
        if self.kind == "object":
            return self.ada + "'Class"
        return self.ada

    @property
    def storage(self):
        return {
            "bool": "Interfaces.Unsigned_8", "int": "Interfaces.Integer_64", "float": "Long_Float",
            "enum": "Interfaces.Integer_64", "bitfield": "Interfaces.Integer_64", "object": "System.Address",
            "pointer": "System.Address",
        }.get(self.kind, self.ada)

    def encode(self, expression):
        """Ada expression of type `storage` holding the value of `expression` (of type `parameter`)."""
        kind, ada = self.kind, self.ada
        if kind == "bool":
            return f"Boolean'Pos ({expression})"
        if kind == "int":
            if ada == "Interfaces.Unsigned_64":
                return f"Runtime.To_Integer_64 ({expression})"
            if ada == "Wide_Wide_Character":
                return f"Wide_Wide_Character'Pos ({expression})"
            return f"Interfaces.Integer_64 ({expression})"
        if kind == "float":
            return expression if ada == "Long_Float" else f"Long_Float ({expression})"
        if kind == "enum":
            return f"{ada}'Enum_Rep ({expression})"
        if kind == "bitfield":
            return f"Runtime.To_Integer_64 (Interfaces.Unsigned_64 ({expression}))"
        if kind == "object":
            return f"Godot.Handle ({expression})"
        return expression

    def decode(self, expression, owned):
        """Ada expression of type `parameter` from `expression` of type `storage`."""
        kind, ada = self.kind, self.ada
        if kind == "bool":
            return f"{expression} /= 0"
        if kind == "int":
            if ada == "Interfaces.Unsigned_64":
                return f"Runtime.To_Unsigned_64 ({expression})"
            if ada == "Wide_Wide_Character":
                return f"Wide_Wide_Character'Val ({expression})"
            return f"{ada} ({expression})"
        if kind == "float":
            return expression if ada == "Long_Float" else f"{ada} ({expression})"
        if kind == "enum":
            return f"{ada}'Enum_Val ({expression})"
        if kind == "bitfield":
            return f"{ada} (Runtime.To_Unsigned_64 ({expression}))"
        if kind == "object":
            #  Godot adds a reference only to a returned Ref<T>, so only a declared RefCounted result is owned.
            wrapped = f"Runtime.Wrap ({expression}, {self.tag}, Owned => {bool(owned and self.refcounted)})"
            return wrapped if ada == "Godot.Wrapper" else f"{ada}'Class ({wrapped})"
        return expression

    def address(self, variable):
        """Address of the engine value for a variable of type `storage`."""
        if self.kind in ("opaque", "variant"):
            return f"{variable}.Value.Native'Address"
        return f"{variable}'Address"


class Fixed(Ty):
    """A parameter left out of an overload: the body passes `value`, an expression of the type's storage."""

    def __init__(self, ty, value):
        super().__init__(ty.kind, ty.ada, ty.package, ty.godot, ty.refcounted, ty.tag)
        self.value = value

    def encode(self, expression):
        return self.value


MAX_TYPED_ARGUMENTS = 4


def typed_generics():
    """Spec and body lines of the typed generics of every Extension: methods, properties and signals in Ada types.

    Each instance names what it adds and queues itself; Register adds them all to the class, in elaboration order."""
    spec = [
        "      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you",
        "      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):",
        "      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name",
        "      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.",
        "      --",
        "      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;",
        "      --     package Jump_Method is new Player_Class.Function_1",
        "      --       (Long_Float, Boolean, Jump, \"jump\", \"height\") with Unreferenced;",
        "      --     function Speed (Self : Player) return Long_Float is (Self.Speed);",
        "      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);",
        "      --     package Speed_Property is new Player_Class.Property",
        "      --       (Long_Float, Speed, Set_Speed, \"speed\") with Unreferenced;",
        "      --     package Landed is new Player_Class.Signal_1 (Long_Float, \"landed\", \"speed\");",
        "      --     ...  Landed.Emit (Self, 3.5);",
        "      --",
        "      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones",
        "      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,",
        "      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.",
        f"      --  More than {MAX_TYPED_ARGUMENTS} arguments, defaults and static methods take Add_Method and its kin.",
    ]
    queue = [
        "      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.",
        "      type Registration is access procedure;",
        "      type Queued;",
        "      type Queued_Access is access Queued;",
        "      type Queued is record",
        "         Run  : Registration;",
        "         Next : Queued_Access;",
        "      end record;",
        "      First_Queued, Last_Queued : Queued_Access;",
        "",
        "      procedure Enqueue (Run : Registration) is",
        "         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);",
        "      begin",
        "         if Last_Queued = null then",
        "            First_Queued := Item;",
        "         else",
        "            Last_Queued.Next := Item;",
        "         end if;",
        "         Last_Queued := Item;",
        "         if Registry.\"/=\" (Class, null) then",
        "            Run.all;",
        "         end if;",
        "      end Enqueue;",
        "",
        "      procedure Run_Queued is",
        "         Item : Queued_Access := First_Queued;",
        "      begin",
        "         while Item /= null loop",
        "            Item.Run.all;",
        "            Item := Item.Next;",
        "         end loop;",
        "      end Run_Queued;",
        "",
    ]
    body = []

    def kind_formal(ty):
        return f"         with function Kind_Of (Item : access {ty}) return Godot.Variant_Type is <>;"

    def pointer(ty, index):
        return f"         type Pointer_{index} is access all {ty};"

    def kind(index):
        return f"Kind_Of (Pointer_{index}'(null))"

    # Properties.
    property_formals = [
        "         Property_Name : Standard.String;",
        "         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;",
        "         Hint_String   : Standard.String := \"\";",
    ]
    for unit, settable in (("Property", True), ("Read_Only_Property", False)):
        usage = "Godot.Global_Scope.PROPERTY_USAGE_DEFAULT" if settable else \
            "Godot.Global_Scope.\"or\" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR, " \
            "Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY)"
        spec += ["",
                 "      --  The property Property_Name, read by Get" + (" and written by Set" if settable else
                                                                         ", shown read-only in the inspector")
                 + ", as @export does in GDScript; Hint and",
                 "      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with \"0,100,1\").",
                 "      generic",
                 "         type Value (<>) is private;",
                 "         with function Get (Self : Extended) return Value;"]
        if settable:
            spec.append("         with procedure Set (Self : in out Extended; Item : Value);")
        spec += property_formals + [
            f"         Usage         : Godot.Global_Scope.PropertyUsageFlags := {usage};",
            "         with function To_Variant (Item : Value) return Godot.Variant is <>;"]
        if settable:
            spec.append("         with function From_Variant (Item : Godot.Variant) return Value is <>;")
        spec += [kind_formal("Value"), f"      package {unit} is", "      private", "         procedure Add_To_Class;",
                 f"      end {unit};"]
        body += [f"      package body {unit} is", "",
                 pointer("Value", 1), "",
                 "         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));", ""]
        if settable:
            body += ["         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is",
                     "         begin",
                     "            Set (Self, From_Variant (Item));",
                     "         end Set_Thunk;", ""]
        body += ["         procedure Add_To_Class is",
                 "         begin",
                 "            Add_Property",
                 f"              (Property_Name, {kind(1)}, Get_Thunk'Unrestricted_Access,",
                 f"               {'Set_Thunk' + chr(39) + 'Unrestricted_Access' if settable else 'null'}, Hint, "
                 "Hint_String, Usage);",
                 "         end Add_To_Class;", "",
                 "      begin",
                 "         Enqueue (Add_To_Class'Unrestricted_Access);",
                 f"      end {unit};", ""]

    # Methods.
    for returns in (True, False):
        for count in range(MAX_TYPED_ARGUMENTS + 1):
            unit = f"{'Function' if returns else 'Procedure'}_{count}"
            formals = [f"         type Argument_{i} (<>) is private;" for i in range(1, count + 1)]
            if returns:
                formals.append("         type Result_Type (<>) is private;")
            items = "".join(f"; Item_{i} : Argument_{i}" for i in range(1, count + 1))
            formals.append(f"         with {'function' if returns else 'procedure'} Call (Self : in out Extended{items})"
                           + (" return Result_Type;" if returns else ";"))
            formals.append("         Method_Name : Standard.String;")
            formals += [f"         Name_{i} : Standard.String := \"arg_{i}\";" for i in range(1, count + 1)]
            for i in range(1, count + 1):
                formals += [f"         with function From_Variant (Item : Godot.Variant) return Argument_{i} is <>;",
                            kind_formal(f"Argument_{i}")]
            if returns:
                formals += ["         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;",
                            kind_formal("Result_Type")]
            spec += ["", "      generic"] + formals + [f"      package {unit} is", "      private",
                                                       "         procedure Add_To_Class;", f"      end {unit};"]
            values = ", ".join(f"From_Variant (Arguments (Arguments'First + {i - 1}))" for i in range(1, count + 1))
            call = f"Call (Self{', ' + values if values else ''})"
            arguments = "[" + ", ".join(f"(+Name_{i}, {kind(i)})" for i in range(1, count + 1)) + "]" \
                if count else "Godot.Signals.NO_ARGUMENTS"
            body += [f"      package body {unit} is", ""]
            body += [pointer(f"Argument_{i}", i) for i in range(1, count + 1)]
            if returns:
                body += [pointer("Result_Type", 0)]
            if count or returns:
                body.append("")
            if returns:
                body += ["         procedure Thunk",
                         "           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is"]
                if count == 0:
                    body += ["            pragma Unreferenced (Arguments);"]
                body += ["         begin", f"            Value := To_Variant (Result_Type'({call}));", "         end Thunk;"]
            else:
                body += ["         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is"]
                if count == 0:
                    body += ["            pragma Unreferenced (Arguments);"]
                body += ["         begin", f"            {call};", "         end Thunk;"]
            body += ["", "         procedure Add_To_Class is", "         begin",
                     f"            Add_Method (Method_Name, Thunk'Unrestricted_Access, {arguments}"
                     + (f", Result => {kind(0)}" if returns else "") + ");",
                     "         end Add_To_Class;", "",
                     "      begin",
                     "         Enqueue (Add_To_Class'Unrestricted_Access);",
                     f"      end {unit};", ""]

    # Signals.
    for count in range(MAX_TYPED_ARGUMENTS + 1):
        unit = f"Signal_{count}"
        formals = [f"         type Argument_{i} (<>) is private;" for i in range(1, count + 1)]
        formals.append("         Signal_Name : Standard.String;")
        formals += [f"         Name_{i} : Standard.String := \"arg_{i}\";" for i in range(1, count + 1)]
        for i in range(1, count + 1):
            formals += [f"         with function To_Variant (Item : Argument_{i}) return Godot.Variant is <>;",
                        kind_formal(f"Argument_{i}")]
        items = "".join(f"; Item_{i} : Argument_{i}" for i in range(1, count + 1))
        if count == 0:
            spec += ["", "      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if "
                     "Godot", "      --  refuses it (connecting and emitting is Godot.Object's Connect and so on)."]
        spec += ["", "      generic"] + formals + [f"      package {unit} is",
                                                   f"         procedure Emit (Self : Extended{items});",
                                                   "      private", "         procedure Add_To_Class;", f"      end {unit};"]
        values = ", ".join(f"To_Variant (Item_{i})" for i in range(1, count + 1))
        arguments = "[" + ", ".join(f"(+Name_{i}, {kind(i)})" for i in range(1, count + 1)) + "]" \
            if count else "Godot.Signals.NO_ARGUMENTS"
        body += [f"      package body {unit} is", ""]
        body += [pointer(f"Argument_{i}", i) for i in range(1, count + 1)]
        if count:
            body.append("")
        body += [f"         procedure Emit (Self : Extended{items}) is", "         begin",
                 f"            Self.Emit_Signal (Godot.StringName'(Godot.\"+\" (Signal_Name))"
                 f"{', [' + values + ']' if count else ''});",
                 "         end Emit;", "",
                 "         procedure Add_To_Class is", "         begin",
                 f"            Add_Signal (Signal_Name, {arguments});",
                 "         end Add_To_Class;", "",
                 "      begin",
                 "         Enqueue (Add_To_Class'Unrestricted_Access);",
                 f"      end {unit};", ""]
    return spec, queue, body


def typed_container(godot):
    """Godot's spelling of a typed container: typedarray::Node is Array[Node]."""
    kind, element = godot.split("::", 1)
    return f"Array[{element}]" if kind == "typedarray" else f"Dictionary[{element.replace(';', ', ')}]"


def fixed_value(ty, text):
    """The storage expression of a Godot default value, for an overload that leaves the parameter out; or None."""
    if ty.kind == "object" and text == "null":
        return "System.Null_Address"
    if ty.kind in ("enum", "bitfield") and re.fullmatch(r"-?\d+", text):
        return text
    return None


class Subprogram:
    """One Ada subprogram: its spec lines, and the body that marshals arguments for the engine."""

    def __init__(self, name, parameters, result, comment_lines=None):
        self.name = name                  # Ada designator
        self.parameters = parameters      # list of (name, mode, subtype, default or None)
        self.result = result              # subtype mark or None
        self.comment_lines = comment_lines or []

    def profile(self, indent):
        pad = " " * indent
        keyword = "function" if self.result else "procedure"
        designator = f'"{self.name}"' if self.name in OPERATOR_SYMBOLS else self.name
        head = f"{pad}{keyword} {designator}"
        if not self.parameters:
            return [head + (f" return {self.result}" if self.result else "")]
        width = max(len(p[0]) for p in self.parameters)
        parts = []
        for name, mode, subtype, default in self.parameters:
            text = f"{name.ljust(width)} : {mode + ' ' if mode else ''}{subtype}"
            if default is not None:
                text += f" := {default}"
            parts.append(text)
        compact = []
        for name, mode, subtype, default in self.parameters:
            compact.append(f"{name} : {mode + ' ' if mode else ''}{subtype}" + (f" := {default}" if default else ""))
        single = f"{head} ({'; '.join(compact)})" + (f" return {self.result}" if self.result else "")
        if len(single) <= LINE_LENGTH - 3 and len(self.parameters) <= 2:
            return [single]
        lines = [head]
        for index, part in enumerate(parts):
            opener = "(" if index == 0 else " "
            closer = ")" if index == len(parts) - 1 else ";"
            lines.append(f"{pad}  {opener}{part}{closer}")
        if self.result:
            lines[-1] += f" return {self.result}"
            if len(lines[-1]) > LINE_LENGTH - 3:
                last = lines.pop()
                lines.append(last[: -len(f" return {self.result}")])
                lines.append(f"{pad}  return {self.result}")
        return lines

    def declaration(self, indent=3):
        lines = self.profile(indent)
        lines[-1] += ";"
        return lines


def aggregate(values, indent):
    """Ada positional or named array aggregate of address expressions."""
    if not values:
        return "Runtime.NO_ARGUMENTS"
    return "[" + ", ".join(values) + "]"


class Marshal:
    """Builds the body of a subprogram that calls the engine with ptrcall conventions."""

    def __init__(self):
        self.declarations = []
        self.addresses = []

    def argument(self, name, ty):
        if ty.kind in ("opaque", "variant"):
            self.addresses.append(f"{name}.Value.Native'Address")
        else:
            local = f"{name}_Argument"
            self.declarations.append(f"{local} : aliased constant {ty.storage} := {ty.encode(name)};")
            self.addresses.append(f"{local}'Address")

    def arguments(self):
        return aggregate(self.addresses, 0)


class Generator:
    def __init__(self, api, interface, build_configuration="float_64", classes=None):
        load_variant_types(interface)
        self.api = api
        self.types = TypeMap(api, build_configuration)
        self.selected = self.closure(classes)

    # -- which classes ------------------------------------------------------------------------------------------------

    def closure(self, wanted):
        """The requested classes, their ancestors, and every class their signatures use (and so on)."""
        classes = self.types.classes
        if wanted is None:
            return set(classes)
        pending = list(wanted) + ["Object", "RefCounted", "ClassDB"]
        result = set()
        while pending:
            name = pending.pop()
            if name in result:
                continue
            if name not in classes:
                raise GeneratorError(f"unknown class {name!r}")
            result.add(name)
            item = classes[name]
            if item.get("inherits"):
                pending.append(item["inherits"])
            for method in item.get("methods", []):
                for godot in self.method_types(method):
                    pending += [c for c in self.classes_in(godot) if c not in result]
        return result

    def method_types(self, method):
        types = [argument["type"] for argument in method.get("arguments", [])]
        if "return_value" in method:
            types.append(method["return_value"]["type"])
        if "return_type" in method:
            types.append(method["return_type"])
        return types

    def classes_in(self, godot):
        if godot.startswith("enum::") or godot.startswith("bitfield::"):
            owner = godot.split("::")[1].split(".")[0]
            return [owner] if "." in godot.split("::")[1] and owner in self.types.classes else []
        if godot.startswith("typedarray::"):
            return []
        return [godot] if godot in self.types.classes else []

    def method_usable(self, method):
        """Methods whose every type is generated. Skipped methods mention a class outside the selection."""
        for godot in self.method_types(method):
            for name in self.classes_in(godot):
                if name not in self.selected:
                    return False
        return True

    # -- shared pieces ------------------------------------------------------------------------------------------------

    def enum_declaration(self, name, enum, indent=3):
        pad = " " * indent
        lines = []
        values = sorted(enum["values"], key=lambda value: value["value"])
        if enum.get("is_bitfield"):
            lines.append(f"{pad}type {name} is new Interfaces.Unsigned_64;")
            width = max(len(value["name"]) for value in values)
            for value in values:
                lines.append(f"{pad}{value['name'].ljust(width)} : constant {name} := {value['value'] % 2**64};")
            return lines
        unique, aliases, seen = [], [], {}
        for value in values:
            if value["value"] in seen:
                aliases.append((value["name"], seen[value["value"]]))
            else:
                seen[value["value"]] = value["name"]
                unique.append(value)
        lines.append(f"{pad}type {name} is")
        for index, value in enumerate(unique):
            opener = "(" if index == 0 else " "
            closer = ");" if index == len(unique) - 1 else ","
            lines.append(f"{pad}  {opener}{value['name']}{closer}")
        lines.append(f"{pad}for {name} use")
        for index, value in enumerate(unique):
            opener = "(" if index == 0 else " "
            closer = ");" if index == len(unique) - 1 else ","
            lines.append(f"{pad}  {opener}{value['name']} => {value['value']}{closer}")
        lines.append(f"{pad}for {name}'Size use 64;")
        for alias, target in aliases:
            lines.append(f"{pad}{alias} : constant {name} := {target};")
        return lines

    def default_value(self, ty, text, local_package):
        """An Ada default expression for a Godot default value, or None if there is no faithful one."""
        if text is None:
            return None
        if ty.kind == "bool":
            return {"true": "True", "false": "False"}.get(text)
        if ty.kind == "int":
            if not re.fullmatch(r"-?\d+", text):
                return None
            if ty.ada.startswith("Interfaces.Unsigned") and text.startswith("-"):
                return None
            if ty.ada == "Wide_Wide_Character":
                return None
            return text
        if ty.kind == "float":
            try:
                return float_literal(text)
            except ValueError:
                return None
        if ty.kind == "enum":
            if not re.fullmatch(r"-?\d+", text):
                return None
            if ty.package not in (local_package, "Godot", "Godot.Global_Scope") and not self.is_ancestor_package(
                    ty.package, local_package):
                return None  # A limited view: its literals are not visible here.
            qualified = ty.ada.rsplit(".", 1)
            enum = self.enum_by_ada(ty)
            for value in enum["values"]:
                if value["value"] == int(text):
                    return f"{qualified[0]}.{value['name']}"
            return None
        if ty.kind == "bitfield":
            if not re.fullmatch(r"\d+", text):
                return None
            return f"{ty.ada} ({text})" if self.is_visible(ty, local_package) else None
        if ty.kind in ("opaque", "variant"):
            if ty.godot in ("String", "StringName", "NodePath"):
                match = re.fullmatch(r'&?"(.*)"', text) or re.fullmatch(r'NodePath\("(.*)"\)', text)
                if match and "\\" not in match.group(1):
                    literal = '"' + match.group(1).replace('"', '""') + '"'
                    # The String_Literal aspect takes effect past the full type, so the root package itself uses +.
                    return "+" + literal if local_package == "Godot" else literal
                return None
            if ty.kind == "variant" and text == "null":
                return "Godot.NIL"
            if ty.kind == "variant" and re.fullmatch(r"-?\d+", text):
                return f"Godot.To_Variant (Long_Long_Integer'({text}))"
            if ty.kind == "opaque" and (text in ("[]", "{}", f"{ty.godot}()") or re.fullmatch(r"Array\[\w+\]\(\[\]\)", text)):
                return "Godot.Empty"
            return None
        if ty.kind == "pod":
            if text == f"{ty.godot}()" and ty.godot == "RID":
                return "Godot.Empty"
            return self.pod_literal(ty.godot, text)
        return None

    def enum_by_ada(self, ty):
        for qualified in list(self.types.global_enums) + list(self.types.class_enums):
            package, name, enum = self.types.enum_info(qualified)
            if f"{package}.{name}" == ty.ada:
                return enum
        raise GeneratorError(f"no enum for {ty.ada}")

    def is_visible(self, ty, local_package):
        return ty.package in (local_package, "Godot", "Godot.Global_Scope") or self.is_ancestor_package(
            ty.package, local_package)

    def is_ancestor_package(self, package, local_package):
        if not local_package.startswith("Godot.") or not package.startswith("Godot."):
            return False
        local = local_package.split(".", 1)[1]
        for godot, item in self.types.classes.items():
            if type_name(godot) == local:
                current = item
                while current.get("inherits"):
                    if package_name(current["inherits"]) == package:
                        return True
                    current = self.types.classes[current["inherits"]]
        return False

    def leaves(self, godot):
        """Scalar members of a POD built-in, in order, as (Ada type)."""
        result = []
        for member in self.types.members.get(godot, []):
            meta = member["meta"]
            if meta in MEMBER_META:
                result.append(MEMBER_META[meta])
            else:
                result += self.leaves(meta)
        return result

    def pod_literal(self, godot, text):
        """`Vector2(0, 1)` as an Ada aggregate, if every number maps onto the members in order."""
        match = re.fullmatch(rf"{godot}\((.*)\)", text)
        if not match or godot not in self.types.members:
            return None
        values = [value.strip() for value in match.group(1).split(",")] if match.group(1).strip() else []
        leaves = self.leaves(godot)
        if len(values) != len(leaves):
            return None
        literals = []
        for value, leaf in zip(values, leaves):
            if leaf == "Integer":
                if not re.fullmatch(r"-?\d+", value):
                    return None
                literals.append(value)
            else:
                literal = float_literal(value) if re.fullmatch(r"-?[\d.]+(e-?\d+)?", value) else None
                if literal is None:
                    return None
                literals.append(literal)
        iterator = iter(literals)

        def build(name):
            parts = []
            for member in self.types.members[name]:
                if member["meta"] in MEMBER_META:
                    parts.append(next(iterator))
                else:
                    parts.append(build(member["meta"]))
            return "(" + ", ".join(parts) + ")"

        return f"Godot.{type_name(godot)}'{build(godot)}"

    def signature(self, scope, ada_name, arguments, return_godot, return_meta, local_package, self_parameter=None,
                  vararg=False, dropped=None):
        """Ada parameters (name, mode, subtype, default) and result subtype for an engine method.

        dropped, if given, gets (index into typed, Godot default text) for each Godot default with no Ada form."""
        parameters = []
        used = {self_parameter[0].lower()} if self_parameter else set()
        if self_parameter:
            parameters.append(self_parameter)
        typed = []
        for argument in arguments:
            ty = self.types.resolve(argument["type"], argument.get("meta"), in_root=local_package in ("Godot", "Godot.Global_Scope"))
            name = Names.parameter(argument["name"])
            while name.lower() in used or name.lower() == ada_name.lower():
                name += "_Value"
            used.add(name.lower())
            default = self.default_value(ty, argument.get("default_value"), local_package)
            if dropped is not None and default is None and argument.get("default_value") is not None:
                dropped.append((len(typed), argument["default_value"]))
            parameters.append((name, "", ty.parameter, default))
            typed.append((name, ty))
        if vararg:
            parameters.append(("Arguments", "", "Godot.Variant_Array", "Godot.NO_VARIANTS"))
        result_ty = None
        if return_godot and return_godot != "void":
            result_ty = self.types.resolve(return_godot, return_meta, in_root=local_package in ("Godot", "Godot.Global_Scope"))
        # A parameter may not share a name with a part of any subtype mark in the profile.
        words = set()
        for _, _, subtype, _ in parameters:
            words |= {w.lower() for w in re.findall(r"[A-Za-z_][A-Za-z0-9_]*", subtype)}
        if result_ty:
            words |= {w.lower() for w in re.findall(r"[A-Za-z_][A-Za-z0-9_]*", result_ty.parameter)}
        renamed = {}
        for index, (name, mode, subtype, default) in enumerate(parameters):
            if name != "Self" and name.lower() in words:
                renamed[name] = name + "_Value"
                parameters[index] = (name + "_Value", mode, subtype, default)
        typed = [(renamed.get(name, name), ty) for name, ty in typed]
        return parameters, typed, result_ty

    def body(self, subprogram, typed, result_ty, call, vararg=False, owned=None, variant_result=None):
        """Body lines: encode arguments, run `call(arguments, result_address)`, decode the result.

        vararg: the arguments go as Variants. variant_result (default: vararg): the result comes back as a Variant;
        a vararg built-in method returns its declared type instead."""
        variant_result = vararg if variant_result is None else variant_result
        marshal = Marshal()
        for name, ty in typed:
            marshal.argument(name, ty)
        lines = subprogram.profile(3)
        lines[-1] += " is"
        declarations = list(marshal.declarations)
        arguments = marshal.arguments()
        if vararg:
            declarations = []
            fixed = ", ".join(self.to_variant(ty, name) for name, ty in typed)
            declarations.append(f"Variants : constant Godot.Variant_Array := Godot.Variant_Array'[{fixed}] & Arguments;"
                                if typed
                                else "Variants : Godot.Variant_Array renames Arguments;")
            arguments = "Godot.Addresses (Variants)"
        if result_ty is not None:
            if variant_result:
                declarations.append("Result : aliased Godot.Variant;")
            elif result_ty.kind in ("opaque", "variant", "pod"):
                declarations.append(f"Result : aliased {result_ty.storage};")
            else:
                declarations.append(f"Result : aliased {result_ty.storage} := {self.zero(result_ty)};")
            result_address = "Result.Value.Native'Address" if variant_result else result_ty.address("Result")
        else:
            if variant_result:
                declarations.append("Result : aliased Godot.Variant;")
                result_address = "Result.Value.Native'Address"
            else:
                result_address = "System.Null_Address"
        for declaration in declarations:
            lines += wrap_line("      " + declaration, 9)
        lines.append("   begin")
        lines += wrap_line("      " + call(arguments, result_address) + ";", 9)
        if result_ty is not None:
            if variant_result:
                if result_ty.kind == "variant":
                    lines.append("      return Result;")
                else:
                    lines.append(f"      return {self.from_variant(result_ty, 'Result')};")
            elif result_ty.kind in ("opaque", "variant", "pod"):
                lines.append("      return Result;")
            else:
                lines += wrap_line(f"      return {result_ty.decode('Result', owned if owned is not None else True)};",
                                   9)
        lines.append(f"   end {chr(34) + subprogram.name + chr(34) if subprogram.name in OPERATOR_SYMBOLS else subprogram.name};")
        lines.append("")
        return lines

    def to_variant(self, ty, expression):
        if ty.kind in ("enum", "bitfield", "int"):
            return f"Godot.To_Variant (Long_Long_Integer ({ty.encode(expression)}))"
        if ty.kind == "float":
            return f"Godot.To_Variant (Long_Float ({expression}))"
        if ty.kind == "pointer":
            raise GeneratorError("pointer argument to a vararg method")
        return f"Godot.To_Variant ({expression})"

    def from_variant(self, ty, expression):
        if ty.kind == "object":
            return f"{ty.ada}'Class (Godot.To_Object ({expression}))"
        if ty.kind in ("pod", "opaque"):
            return f"Godot.To_{type_name(ty.godot)} ({expression})"
        if ty.kind == "bool":
            return f"Godot.To_Boolean ({expression})"
        if ty.kind == "int":
            return f"{ty.ada} (Godot.To_Integer ({expression}))"
        if ty.kind == "float":
            return f"{ty.ada} (Godot.To_Float ({expression}))"
        if ty.kind == "enum":
            return f"{ty.ada}'Enum_Val (Godot.To_Integer ({expression}))"
        raise GeneratorError(f"vararg result of kind {ty.kind}")

    @staticmethod
    def zero(ty):
        if ty.kind in ("object", "pointer"):
            return "System.Null_Address"
        return {"bool": "0", "float": "0.0"}.get(ty.kind, "0")

    # -- the root package: built-in types -----------------------------------------------------------------------------

    def builtin_order(self):
        """POD built-ins first, each after the built-ins its members use."""
        order, done = [], set()

        def visit(name):
            if name in done:
                return
            done.add(name)
            for member in self.types.members.get(name, []):
                if member["meta"] not in MEMBER_META:
                    visit(member["meta"])
            order.append(name)

        for name in self.types.builtins:
            visit(name)
        return order

    def root(self):
        types = self.types
        visible, private, body = [], [], []
        holders, holder_bodies, lifetimes, value_bodies = [], [], [], []
        scope = Scope()
        order = self.builtin_order()

        # Types.
        visible += ["   REAL_IS_DOUBLE : constant Boolean := " + str(self.real_is_double()) + ";", ""]
        for godot in order:
            name = type_name(godot)
            scope.add_object(name)
            size = types.sizes[godot]
            if types.is_pod(godot):
                members = types.members.get(godot)
                if members:
                    visible.append(f"   type {name} is record")
                    width = max(len(mixed_case(m["member"])) for m in members)
                    for member in members:
                        meta = member["meta"]
                        component = MEMBER_META.get(meta) or f"Godot.{type_name(meta)}"
                        visible.append(f"      {mixed_case(member['member']).ljust(width)} : {component};")
                    visible += ["   end record", "     with Convention => C;", ""]
                else:
                    visible += [f"   type {name} is private;", ""]
                    private += [f"   type {name} is record", f"      Id : Interfaces.Unsigned_64 := 0;",
                                "   end record", "     with Convention => C;", ""]
            elif name in STRING_TYPES:
                visible += [f"   type {name} is private with String_Literal => {name}_Literal;", ""]
            else:
                visible += [f"   type {name} is private;", ""]
            if size and types.is_pod(godot):
                private.append(f"   pragma Compile_Time_Error ({name}'Size /= {size * 8}, "
                               f"\"{name} does not match the engine's layout\");")
        visible += ["   --  Any Godot value. Literals convert to it directly: Result := \"done\"; Arguments => [1, 2.5, \"x\"].",
                    "   --  To_Variant (\"x\") is ambiguous, since GString, StringName, NodePath and Variant all take string",
                    "   --  literals: write the literal alone, or To_Variant (String'(\"x\")).",
                    "   type Variant is private",
                    "     with Integer_Literal => Variant_Integer_Literal,",
                    "          Real_Literal    => Variant_Real_Literal,",
                    "          String_Literal  => Variant_String_Literal;",
                    "", "   type Variant_Array is array (Positive range <>) of Variant;",
                    "", "   --  The nil Variant, and no Variants.", "   NIL         : constant Variant;",
                    "   NO_VARIANTS : constant Variant_Array;", "",
                    "   --  Literals: \"text\" is a GString, StringName, NodePath or Variant wherever one is expected, and 7 or",
                    "   --  1.5 is a Variant: Get_Node (\"Player\"), Emit_Signal (\"hit\", [7, \"sword\"]). Text is UTF-8 Godot-side.",
                    "   function GString_Literal (Text : Wide_Wide_String) return GString;",
                    "   function StringName_Literal (Text : Wide_Wide_String) return StringName;",
                    "   function NodePath_Literal (Text : Wide_Wide_String) return NodePath;",
                    "   function Variant_Integer_Literal (Text : Standard.String) return Variant;",
                    "   function Variant_Real_Literal (Text : Standard.String) return Variant;",
                    "   function Variant_String_Literal (Text : Wide_Wide_String) return Variant;",
                    ""]
        scope.add_object("Variant")

        # Enums of built-ins and of Variant.
        for godot in order:
            for enum in types.builtins[godot].get("enums", []):
                visible += self.enum_declaration(f"{type_name(godot)}_{enum['name']}", enum) + [""]
        for qualified in ("Variant.Type", "Variant.Operator"):
            visible += self.enum_declaration("Variant_" + qualified.split(".")[1], types.global_enums[qualified])
            visible.append("")

        # Opaque full views and lifetimes.
        for godot in order:
            if not types.is_opaque(godot):
                continue
            name = type_name(godot)
            words = types.sizes[godot] // 8
            copy_index = next(c["index"] for c in types.builtins[godot]["constructors"]
                              if [a["type"] for a in c.get("arguments", [])] == [godot])
            holders += [
                f"      type {name}_Holder is new Ada.Finalization.Controlled with record",
                f"         Native : Native_Storage (1 .. {words}) := [others => 0];",
                "      end record;",
                f"      overriding procedure Initialize (Self : in out {name}_Holder);",
                f"      overriding procedure Adjust (Self : in out {name}_Holder);",
                f"      overriding procedure Finalize (Self : in out {name}_Holder);",
                "",
            ]
            private += [f"   type {name} is record", f"      Value : Holders.{name}_Holder;", "   end record;", "",
                        f"   --  A copy of the {name} at Source; Store replaces the {name} at Target by a copy of Value.",
                        f"   function {name}_At (Source : System.Address) return {name};",
                        f"   procedure Store (Target : System.Address; Value : {name});", ""]
            value_bodies += [
                f"   function {name}_At (Source : System.Address) return {name} is",
                "   begin",
                f"      return Result : {name} do",
                f"         Runtime.Destroy ({name}_Lifetime, Result.Value.Native'Address);",
                f"         Runtime.Copy_From ({name}_Lifetime, Result.Value.Native'Address, Source);",
                "      end return;",
                f"   end {name}_At;",
                "",
                f"   procedure Store (Target : System.Address; Value : {name}) is",
                "   begin",
                f"      Runtime.Destroy ({name}_Lifetime, Target);",
                f"      Runtime.Copy_From ({name}_Lifetime, Target, Value.Value.Native'Address);",
                "   end Store;",
                "",
            ]
            lifetimes.append(
                f"   {name}_Lifetime : Runtime.Lifetime ({variant_type_constant(godot)}, {copy_index}, {words});")
            holder_bodies += [
                f"   overriding procedure Initialize (Self : in out {name}_Holder) is",
                "   begin",
                f"      Runtime.Default ({name}_Lifetime, Self.Native'Address);",
                "   end Initialize;",
                "",
                f"   overriding procedure Adjust (Self : in out {name}_Holder) is",
                "   begin",
                f"      Runtime.Copy ({name}_Lifetime, Self.Native'Address);",
                "   end Adjust;",
                "",
                f"   overriding procedure Finalize (Self : in out {name}_Holder) is",
                "   begin",
                f"      Runtime.Destroy ({name}_Lifetime, Self.Native'Address);",
                "   end Finalize;",
                "",
            ]
        holders += [
            "      type Variant_Holder is new Ada.Finalization.Controlled with record",
            f"         Native : Native_Storage (1 .. {types.sizes['Variant'] // 8}) := [others => 0];",
            "      end record;",
            "      overriding procedure Initialize (Self : in out Variant_Holder);",
            "      overriding procedure Adjust (Self : in out Variant_Holder);",
            "      overriding procedure Finalize (Self : in out Variant_Holder);",
        ]
        private = (["   --  The engine storage of each built-in value, finalized through its holder.", "   package Holders is"]
                   + holders + ["   end Holders;", ""] + private)
        private += [
            "   type Variant is record",
            "      Value : Holders.Variant_Holder;",
            "   end record;",
            "",
            "   function Variant_At (Source : System.Address) return Variant;",
            "   procedure Store (Target : System.Address; Value : Variant);",
            "",
            "   NO_VARIANTS : constant Variant_Array (1 .. 0) := [others => <>];",
            "   NIL         : constant Variant := (Value => (Ada.Finalization.Controlled with Native => [others => 0]));",
            "",
            "   type Address_List is array (Positive range <>) of System.Address;",
            "",
            "   --  The addresses of the engine values in Items.",
            "   function Addresses (Items : Variant_Array) return Address_List;",
        ]
        holder_bodies += [
            "   overriding procedure Initialize (Self : in out Variant_Holder) is",
            "   begin",
            "      Runtime.Variant_Default (Self.Native'Address);",
            "   end Initialize;",
            "",
            "   overriding procedure Adjust (Self : in out Variant_Holder) is",
            "   begin",
            "      Runtime.Variant_Copy (Self.Native'Address);",
            "   end Adjust;",
            "",
            "   overriding procedure Finalize (Self : in out Variant_Holder) is",
            "   begin",
            "      Runtime.Variant_Destroy (Self.Native'Address);",
            "   end Finalize;",
            "",
        ]
        body += lifetimes + ["", "   package body Holders is", ""] + ["   " + line if line else "" for line in holder_bodies]
        body += [
            "   end Holders;",
            "",
        ] + value_bodies + [
            "   function Variant_At (Source : System.Address) return Variant is",
            "   begin",
            "      return Result : Variant do",
            "         Runtime.Variant_Destroy (Result.Value.Native'Address);",
            "         Runtime.Variant_Copy_From (Result.Value.Native'Address, Source);",
            "      end return;",
            "   end Variant_At;",
            "",
            "   procedure Store (Target : System.Address; Value : Variant) is",
            "   begin",
            "      Runtime.Variant_Destroy (Target);",
            "      Runtime.Variant_Copy_From (Target, Value.Value.Native'Address);",
            "   end Store;",
            "",
            "   function Addresses (Items : Variant_Array) return Address_List is",
            "      Result : Address_List (Items'Range);",
            "   begin",
            "      for Index in Items'Range loop",
            "         Result (Index) := Items (Index).Value.Native'Address;",
            "      end loop;",
            "      return Result;",
            "   end Addresses;",
            "",
        ]

        # Hand-shaped conveniences: text, emptiness, Variant conversions.
        visible += self.root_conveniences(order, scope, body)

        # Constants of POD built-ins.
        for godot in order:
            for constant in types.builtins[godot].get("constants", []):
                literal = self.pod_literal(godot, constant["value"]) if types.is_pod(godot) else None
                name = f"{godot.upper()}_{constant['name']}"
                if literal and scope.add_object(name):
                    line = f"   {name} : constant {type_name(godot)} := {literal};"
                    visible += [line] if len(line) <= LINE_LENGTH else [
                        f"   {name} : constant {type_name(godot)} :=", f"     {literal};"]
        visible.append("")

        # Constructors, methods and operators.
        for godot in order:
            visible.append("   " + "-" * (len(type_name(godot)) + 6))
            visible.append(f"   -- {type_name(godot)} --")
            visible.append("   " + "-" * (len(type_name(godot)) + 6))
            visible.append("")
            for subprogram_spec, subprogram_body in self.builtin_subprograms(godot, scope):
                visible += subprogram_spec + [""]
                body += subprogram_body
        for godot in ("bool", "int", "float"):
            for subprogram_spec, subprogram_body in self.scalar_operators(godot, scope):
                visible += subprogram_spec + [""]
                body += subprogram_body

        spec = header("extension_api.json") + fill(TEMPLATES / "godot.ads", visible=visible, private=private)
        body_lines = header("extension_api.json") + fill(TEMPLATES / "godot.adb", body=body)
        return spec, body_lines

    def real_is_double(self):
        return self.types.sizes.get("Vector2") == 16

    def root_conveniences(self, order, scope, body):
        types = self.types
        visible = [
            "   --  The opaque built-ins start out empty. Empty is a fresh empty value of any of them.",
        ]
        for godot in order:
            if types.is_opaque(godot) or godot == "RID":  # RID's empty value is the invalid RID.
                name = type_name(godot)
                visible.append(f"   function Empty return {name};")
                body += [f"   function Empty return {name} is", "   begin",
                         f"      return Result : {name};", "   end Empty;", ""]
        # Bulk access to packed arrays: what compiled code needs to fill a texture or a MultiMesh buffer per frame.
        visible += [
            "",
            "   --  The address of Item's first element, for reading or writing all of it at once: overlay an Ada array of",
            "   --  Size (Item) elements (X : My_Array (1 .. N) with Import, Address => Data (Item)). Item gets storage of",
            "   --  its own first (Godot shares packed arrays until one is written). The address is valid until Item is",
            "   --  resized, assigned or finalized. Godot_Error if Item is empty.",
        ]
        for godot, thin, pointer in (("PackedByteArray", "byte", True), ("PackedInt32Array", "int32", True),
                                     ("PackedInt64Array", "int64", True), ("PackedFloat32Array", "float32", True),
                                     ("PackedFloat64Array", "float64", True), ("PackedVector2Array", "vector2", False),
                                     ("PackedVector3Array", "vector3", False), ("PackedVector4Array", "vector4", False),
                                     ("PackedColorArray", "color", False)):
            if godot not in types.builtins:
                continue
            visible.append(f"   function Data (Item : in out {godot}) return System.Address;")
            first = (f"Thin.packed_{thin}_array_operator_index (Thin.GDExtensionTypePtr (Item.Value.Native'Address), 0)")
            body += [
                f"   function Data (Item : in out {godot}) return System.Address is",
                "   begin",
                "      if Size (Item) = 0 then",
                f"         raise Godot_Error with \"Data of an empty {godot}\";",
                "      end if;",
                f"      return {first + '.all' if pointer else 'System.Address (' + first}"
                + ("'Address;" if pointer else ");"),
                "   end Data;",
                "",
            ]
        visible += [
            "",
            "   --  Text. Ada strings are taken as UTF-8.",
            "   function \"+\" (Text : Standard.String) return GString;",
            "   function \"+\" (Text : Standard.String) return StringName;",
            "   function \"+\" (Text : Standard.String) return NodePath;",
            "   function To_String (Text : GString) return Standard.String;",
            "   function To_String (Text : StringName) return Standard.String;",
            "   function To_String (Text : NodePath) return Standard.String;",
            "",
            "   --  Variants.",
            "   function Get_Type (Item : Variant) return Variant_Type;",
            "   function To_Variant (Item : Boolean) return Variant;",
            "   function To_Variant (Item : Long_Long_Integer) return Variant;",
            "   function To_Variant (Item : Long_Float) return Variant;",
            "   function To_Variant (Item : Standard.String) return Variant;",
            "   function To_Variant (Item : Wrapper'Class) return Variant;",
            "   function To_Boolean (Item : Variant) return Boolean;",
            "   function To_Integer (Item : Variant) return Long_Long_Integer;",
            "   function To_Float (Item : Variant) return Long_Float;",
            "   --  The engine object a Variant holds, in the Ada type of its class. Godot_Error unless it holds one.",
            "   function To_Object (Item : Variant) return Wrapper'Class;",
        ]
        body += [
            "   function \"+\" (Text : Standard.String) return GString is",
            "   begin",
            "      return Result : GString do",
            "         Runtime.Destroy (GString_Lifetime, Result.Value.Native'Address);",
            "         Runtime.New_String (Result.Value.Native'Address, Text);",
            "      end return;",
            "   end \"+\";",
            "",
            "   function \"+\" (Text : Standard.String) return StringName is",
            "   begin",
            "      return Result : StringName do",
            "         Runtime.Destroy (StringName_Lifetime, Result.Value.Native'Address);",
            "         Runtime.New_String_Name (Result.Value.Native'Address, Text);",
            "      end return;",
            "   end \"+\";",
            "",
            "   function \"+\" (Text : Standard.String) return NodePath is",
            "   begin",
            "      return To_NodePath (GString'(+Text));",
            "   end \"+\";",
            "",
            "   function To_String (Text : GString) return Standard.String is (Runtime.To_UTF_8 (Text.Value.Native'Address));",
            "   function To_String (Text : StringName) return Standard.String is (To_String (To_GString (Text)));",
            "   function To_String (Text : NodePath) return Standard.String is (To_String (To_GString (Text)));",
            "",
            "   function Get_Type (Item : Variant) return Variant_Type is",
            "     (Variant_Type'Enum_Val (Runtime.Type_Of (Item.Value.Native'Address)));",
            "",
            "   --  The UTF-8 form of a literal. GNAT reads sources as Latin-1 unless told -gnatW8, so without it a UTF-8 e-acute",
            "   --  arrives as two characters, the bytes of its UTF-8 form: take characters that all fit in a byte and form",
            "   --  valid UTF-8 as those bytes, and encode anything else.",
            "   function UTF_8 (Text : Wide_Wide_String) return Standard.String is",
            "   begin",
            "      if (for all Item of Text => Wide_Wide_Character'Pos (Item) < 256) then",
            "         declare",
            "            Bytes : constant Standard.String (1 .. Text'Length) :=",
            "              [for Index in 1 .. Text'Length => Character'Val",
            "                 (Wide_Wide_Character'Pos (Text (Text'First + Index - 1)))];",
            "         begin",
            "            if Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Encode",
            "              (Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Decode (Bytes)) = Bytes",
            "            then",
            "               return Bytes;",
            "            end if;",
            "         exception",
            "            when Ada.Strings.UTF_Encoding.Encoding_Error =>",
            "               null;",
            "         end;",
            "      end if;",
            "      return Ada.Strings.UTF_Encoding.Wide_Wide_Strings.Encode (Text);",
            "   end UTF_8;",
            "",
            "   function GString_Literal (Text : Wide_Wide_String) return GString is (+UTF_8 (Text));",
            "   function StringName_Literal (Text : Wide_Wide_String) return StringName is (+UTF_8 (Text));",
            "   function NodePath_Literal (Text : Wide_Wide_String) return NodePath is (+UTF_8 (Text));",
            "   function Variant_Integer_Literal (Text : Standard.String) return Variant is",
            "     (To_Variant (Long_Long_Integer'Value (Text)));",
            "   function Variant_Real_Literal (Text : Standard.String) return Variant is (To_Variant (Long_Float'Value (Text)));",
            "   function Variant_String_Literal (Text : Wide_Wide_String) return Variant is (To_Variant (UTF_8 (Text)));",
            "",
        ]
        # Variant conversions of the scalars.
        for ada, godot, storage, encode, decode in (
            ("Boolean", "BOOL", "Interfaces.Unsigned_8", "Boolean'Pos (Item)", "Value /= 0"),
            ("Long_Long_Integer", "INT", "Interfaces.Integer_64", "Interfaces.Integer_64 (Item)",
             "Long_Long_Integer (Value)"),
            ("Long_Float", "FLOAT", "Long_Float", "Item", "Value"),
        ):
            short = {"Boolean": "Boolean", "Long_Long_Integer": "Integer", "Long_Float": "Float"}[ada]
            body += [
                f"   {short}_Conversion : Runtime.Variant_Conversion_Cache;",
                "",
                f"   function To_Variant (Item : {ada}) return Variant is",
                f"      Value : aliased {storage} := {encode};",
                "   begin",
                "      return Result : Variant do",
                f"         Runtime.To_Variant ({short}_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_{godot}, Value'Address, "
                "Result.Value.Native'Address);",
                "      end return;",
                "   end To_Variant;",
                "",
                f"   function To_{short} (Item : Variant) return {ada} is",
                f"      Value : aliased {storage} := {'0.0' if storage == 'Long_Float' else '0'};",
                "   begin",
                f"      Runtime.From_Variant ({short}_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_{godot}, "
                "Item.Value.Native'Address, Value'Address);",
                f"      return {decode};",
                f"   end To_{short};",
                "",
            ]
        body += [
            "   function To_Variant (Item : Standard.String) return Variant is (To_Variant (GString'(+Item)));",
            "",
            "   Object_Conversion : Runtime.Variant_Conversion_Cache;",
            "",
            "   function To_Variant (Item : Wrapper'Class) return Variant is",
            "      Value : aliased System.Address := Item.Handle;",
            "   begin",
            "      return Result : Variant do",
            "         Runtime.To_Variant (Object_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_OBJECT, Value'Address, "
            "Result.Value.Native'Address);",
            "      end return;",
            "   end To_Variant;",
            "",
            "   function To_Object (Item : Variant) return Wrapper'Class is",
            "      Value : aliased System.Address := System.Null_Address;",
            "   begin",
            "      if Get_Type (Item) /= TYPE_OBJECT then",
            "         raise Godot_Error with \"the Variant holds no object\";",
            "      end if;",
            "      Runtime.From_Variant (Object_Conversion, Thin.GDEXTENSION_VARIANT_TYPE_OBJECT, Item.Value.Native'Address, "
            "Value'Address);",
            "      return Runtime.Wrap (Value, Godot.Object.Object'Tag, Owned => False);",
            "   end To_Object;",
            "",
        ]
        # Variant conversions of every built-in.
        for godot in order:
            name = type_name(godot)
            visible.append(f"   function To_Variant (Item : {name}) return Variant;")
            visible.append(f"   function To_{name} (Item : Variant) return {name};")
            target = "Result.Value.Native'Address" if types.is_opaque(godot) else "Result'Address"
            source = "Item.Value.Native'Address" if types.is_opaque(godot) else "Value'Address"
            body += [
                f"   {name}_Conversion : Runtime.Variant_Conversion_Cache;",
                "",
                f"   function To_Variant (Item : {name}) return Variant is",
            ]
            if not types.is_opaque(godot):
                body.append(f"      Value : aliased {name} := Item;")
            body += [
                "   begin",
                "      return Result : Variant do",
                "         Runtime.Variant_Destroy (Result.Value.Native'Address);",
                f"         Runtime.To_Variant ({name}_Conversion, {variant_type_constant(godot)}, {source}, "
                "Result.Value.Native'Address);",
                "      end return;",
                "   end To_Variant;",
                "",
                f"   function To_{name} (Item : Variant) return {name} is",
                "   begin",
                f"      return Result : {name} do",
            ]
            if types.is_opaque(godot):
                body.append(f"         Runtime.Destroy ({name}_Lifetime, Result.Value.Native'Address);")
            body += [
                f"         Runtime.From_Variant ({name}_Conversion, {variant_type_constant(godot)}, "
                f"Item.Value.Native'Address, {target});",
                "      end return;",
                f"   end To_{name};",
                "",
            ]
            scope.add_subprogram("To_Variant", [name], "Variant")
            scope.add_subprogram(f"To_{name}", ["Variant"], name)
        # From_Variant: one name for every conversion out of a Variant, so a generic can default it (is <>).
        visible += ["", "   --  The To_ conversions above under one name, for generics: X : Vector2 := From_Variant (V)."]
        for godot in order:
            name = type_name(godot)
            visible.append(f"   function From_Variant (Item : Variant) return {name} renames To_{name};")
            scope.add_subprogram("From_Variant", ["Variant"], name)
        for ada, to in (("Boolean", "To_Boolean"), ("Long_Long_Integer", "To_Integer"), ("Long_Float", "To_Float"),
                        ("Wrapper'Class", "To_Object")):
            visible.append(f"   function From_Variant (Item : Variant) return {ada} renames {to};")
            scope.add_subprogram("From_Variant", ["Variant"], ada)
        visible.append("   function From_Variant (Item : Variant) return Standard.String;")
        body += ["   function From_Variant (Item : Variant) return Standard.String is (To_String (To_GString (Item)));", ""]
        scope.add_subprogram("From_Variant", ["Variant"], "Standard.String")
        for ada in ("Boolean", "Long_Long_Integer", "Long_Float", "Standard.String", "Wrapper'Class"):
            scope.add_subprogram("To_Variant", [ada], "Variant")
        # Variant itself, for an argument or result of any type.
        visible += ["", "   --  A Variant as itself, so the typed generics take Variant for a value of any type.",
                    "   function From_Variant (Item : Variant) return Variant is (Item);",
                    "   function To_Variant (Item : Variant) return Variant is (Item);"]
        scope.add_subprogram("From_Variant", ["Variant"], "Variant")
        scope.add_subprogram("To_Variant", ["Variant"], "Variant")
        # Kind_Of: the Variant_Type of an Ada type, for the typed generics to default (is <>). They call it with a
        # null access value of the type: Ada overloads on the parameter's type, which needs no value.
        kinds = {value["name"].removeprefix("TYPE_").replace("_", ""): value["name"]
                 for value in types.global_enums["Variant.Type"]["values"]}
        visible += ["", "   --  The Variant_Type of each type above, for generics: Kind_Of (Pointer'(null)), where Pointer is an",
                    "   --  access type to it. The typed generics of an Extension default theirs to these.",
                    "   pragma Warnings (Off, \"formal parameter \"\"Item\"\" is not referenced\");"]
        pairs = [(type_name(godot), kinds[godot.upper()]) for godot in order]
        pairs += [("Boolean", "TYPE_BOOL"), ("Long_Long_Integer", "TYPE_INT"), ("Long_Float", "TYPE_FLOAT"),
                  ("Standard.String", "TYPE_STRING"), ("Wrapper'Class", "TYPE_OBJECT"), ("Variant", "TYPE_NIL")]
        for ada, kind in pairs:
            visible.append(f"   function Kind_Of (Item : access {ada}) return Variant_Type is ({kind});")
            scope.add_subprogram("Kind_Of", [f"access {ada}"], "Variant_Type")
        visible.append("   pragma Warnings (On, \"formal parameter \"\"Item\"\" is not referenced\");")
        scope.add_object("NIL")
        visible.append("")
        return visible

    def builtin_subprograms(self, godot, scope):
        """(spec lines, body lines) for the constructors, methods and operators of one built-in."""
        types = self.types
        item = types.builtins[godot]
        name = type_name(godot)
        is_opaque = types.is_opaque(godot)
        result = []

        def self_address(expression):
            return f"{expression}.Value.Native'Address" if is_opaque else f"{expression}'Address"

        # Constructors other than the default and the copy, and other than a POD's member-by-member aggregate.
        member_types = [m["meta"] for m in types.members.get(godot, [])]
        for constructor in item["constructors"]:
            arguments = constructor.get("arguments", [])
            argument_types = [a["type"] for a in arguments]
            if not arguments or argument_types == [godot]:
                continue
            if types.is_pod(godot) and len(arguments) == len(member_types) and all(
                    (t == "float" and m in ("float", "double")) or (t == "int" and m == "int32") or t == m
                    for t, m in zip(argument_types, member_types)):
                continue
            ada_name = f"To_{name}"
            parameters, typed, _ = self.signature(scope, ada_name, arguments, None, None, "Godot")
            subtypes = [p[2] for p in parameters]
            if not scope.add_subprogram(ada_name, subtypes, f"Godot.{name}"):
                continue
            subprogram = Subprogram(ada_name, parameters, f"Godot.{name}")
            cache = f"{name}_Constructor_{constructor['index']}"
            index = constructor["index"]
            spec = subprogram.declaration()
            marshal = Marshal()
            for parameter_name, ty in typed:
                marshal.argument(parameter_name, ty)
            lines = [f"   {cache} : Runtime.Constructor_Cache;", ""] + subprogram.profile(3)
            lines[-1] += " is"
            for declaration in marshal.declarations:
                lines += wrap_line("      " + declaration, 9)
            lines += ["   begin", f"      return Result : Godot.{name} do"]
            if is_opaque:
                lines.append(f"         Runtime.Destroy ({name}_Lifetime, Result.Value.Native'Address);")
            lines += wrap_line(f"         Runtime.Construct ({cache}, {variant_type_constant(godot)}, {index}, "
                               f"{self_address('Result')}, {marshal.arguments()});", 12)
            lines += ["      end return;", f"   end {ada_name};", ""]
            result.append((spec, lines))

        for method in item.get("methods", []):
            if not self.method_usable(method):
                continue
            ada_name = Names.subprogram(method["name"])
            is_static = method.get("is_static")
            self_parameter = None if is_static else (
                "Self", "" if method.get("is_const") else "in out", f"Godot.{name}", None)
            vararg = method.get("is_vararg", False)
            parameters, typed, result_ty = self.signature(
                scope, ada_name, method.get("arguments", []), method.get("return_type"), None, "Godot",
                self_parameter=self_parameter, vararg=vararg)
            subtypes = [p[2] for p in parameters]
            result_subtype = result_ty.parameter if result_ty else None
            if not scope.add_subprogram(ada_name, subtypes, result_subtype):
                ada_name = f"{name}_{ada_name}"
                if not scope.add_subprogram(ada_name, subtypes, result_subtype):
                    continue
            subprogram = Subprogram(ada_name, parameters, result_subtype, method.get("description"))
            cache = f"{name}_{ada_name}_Method"
            base = "System.Null_Address" if is_static else self_address("Self")
            lines = [f"   {cache} : Runtime.Builtin_Method_Cache;", ""]
            lines += self.body(subprogram, typed, result_ty, lambda arguments, result_address: (
                f"Runtime.Call_Builtin ({cache}, {variant_type_constant(godot)}, \"{method['name']}\", "
                f"{method['hash']}, {base}, {arguments}, {result_address})"), owned=True, vararg=vararg,
                variant_result=False)
            result.append((subprogram.declaration(), lines))
            # A packed array's append, push_back and resize say whether they failed: a procedure form raises instead.
            failed = {"bool": "Failed", "int": "Failed /= 0"}.get(method.get("return_type"))
            if godot.startswith("Packed") and method["name"] in ("append", "push_back", "resize") and failed \
                    and scope.add_subprogram(ada_name, subtypes, None):
                checked = Subprogram(ada_name, parameters, None)
                heading = checked.profile(3)
                heading[-1] += " is"
                call = f"{ada_name} (" + ", ".join(f"{p[0]} => {p[0]}" for p in parameters) + ")"
                result.append(([f"   --  {ada_name}, raising Godot_Error if it fails."] + checked.declaration(), heading + [
                    f"      Failed : constant {'Boolean' if failed == 'Failed' else 'Long_Long_Integer'} := {call};",
                    "   begin",
                    f"      if {failed} then",
                    f"         raise Godot_Error with \"{godot}.{method['name']}: cannot allocate the array\";",
                    "      end if;",
                    f"   end {ada_name};",
                    ""]))

        result += self.operators(godot, item.get("operators", []), scope, left=name, left_godot=godot)
        return result

    def scalar_operators(self, godot, scope):
        """Operators with a scalar left operand and a built-in right operand: 2.0 * Vector2."""
        item = next(b for b in self.api["builtin_classes"] if b["name"] == godot)
        operators = [o for o in item.get("operators", []) if o.get("right_type") in self.types.builtins]
        left = {"bool": "Boolean", "int": "Long_Long_Integer", "float": "Long_Float"}[godot]
        return self.operators(godot, operators, scope, left=left, left_godot=godot)

    def operators(self, godot, operators, scope, left, left_godot):
        result = []
        for operator in operators:
            if operator["name"] not in OPERATORS:
                continue
            right_godot = operator.get("right_type")
            if right_godot == "Variant" or (right_godot and right_godot not in self.types.builtins
                                            and right_godot not in ("int", "float", "bool")):
                continue
            symbol, thin_name = OPERATORS[operator["name"]]
            if godot in ("String", "StringName") and symbol == "rem":
                continue  # String % is formatting, not a remainder.
            left_ty = self.types.resolve(left_godot)
            if symbol == "=" and not self.types.is_opaque(left_godot):
                continue  # Predefined equality is exact, as Godot's is for these.
            if symbol == "=" and right_godot != left_godot:
                continue
            result_ty = self.types.resolve(operator["return_type"])
            if symbol == "=" and result_ty.kind != "bool":
                continue
            parameters = [("Left", "", left_ty.parameter, None)]
            typed = [("Left", left_ty)]
            right_ty = None
            if right_godot:
                right_ty = self.types.resolve(right_godot)
                parameters.append(("Right", "", right_ty.parameter, None))
                typed.append(("Right", right_ty))
            if not scope.add_subprogram(symbol, [p[2] for p in parameters], result_ty.parameter):
                continue
            subprogram = Subprogram(symbol, parameters, result_ty.parameter)
            cache_name = f"{type_name(left_godot)}_{thin_name}_{type_name(right_godot) if right_godot else 'Unary'}"
            right_type = variant_type_constant(right_godot) if right_godot else "Thin.GDEXTENSION_VARIANT_TYPE_NIL"

            def call(arguments, result_address, typed=typed, cache_name=cache_name, right_type=right_type,
                     thin_name=thin_name):
                addresses = arguments.strip("[]").split(", ")
                right_address = addresses[1] if len(addresses) > 1 else "System.Null_Address"
                return (f"Runtime.Evaluate ({cache_name}, Thin.GDEXTENSION_VARIANT_OP_{thin_name}, "
                        f"{variant_type_constant(left_godot)}, {right_type}, {addresses[0]}, {right_address}, "
                        f"{result_address})")

            lines = [f"   {cache_name} : Runtime.Operator_Cache;", ""]
            lines += self.body(subprogram, typed, result_ty, call, owned=True)
            result.append((subprogram.declaration(), lines))
        return result

    # -- global scope -------------------------------------------------------------------------------------------------

    def global_scope(self):
        visible, body = [], []
        scope = Scope()
        for constant in self.api["global_constants"]:
            if scope.add_object(constant["name"]):
                visible.append(f"   {constant['name']} : constant := {constant['value']};")
        visible.append("")
        for enum in self.api["global_enums"]:
            if enum["name"].startswith("Variant."):
                continue
            visible += self.enum_declaration(enum["name"], enum) + [""]
        visible += [
            "   --  Print Text to the output, like GDScript's print (\"...\").",
            "   procedure Print (Text : Standard.String);",
            "   --  Print Text as an error, like GDScript's push_error (\"...\").",
            "   procedure Push_Error (Text : Standard.String);",
            "   --  Print Text as a warning, like GDScript's push_warning (\"...\").",
            "   procedure Push_Warning (Text : Standard.String);",
            "",
        ]
        for name in ("Print", "Push_Error", "Push_Warning"):
            scope.add_subprogram(name, ["Standard.String"], None)
            body += [
                f"   procedure {name} (Text : Standard.String) is",
                "   begin",
                f"      {name} (Godot.Variant_Array'[1 => Godot.To_Variant (Text)]);",
                f"   end {name};",
                "",
            ]
        for function in self.api["utility_functions"]:
            ada_name = Names.subprogram(function["name"])
            vararg = function.get("is_vararg", False)
            arguments = function.get("arguments", [])
            if vararg:
                parameters = [("Arguments", "", "Godot.Variant_Array", None)]
                typed = []
                result_ty = self.types.resolve(function["return_type"]) if function.get("return_type") else None
            else:
                parameters, typed, result_ty = self.signature(scope, ada_name, arguments, function.get("return_type"),
                                                              None, "Godot.Global_Scope")
            subtypes = [p[2] for p in parameters]
            result_subtype = result_ty.parameter if result_ty else None
            if not scope.add_subprogram(ada_name, subtypes, result_subtype):
                continue
            subprogram = Subprogram(ada_name, parameters, result_subtype, function.get("description"))
            cache = f"{ada_name}_Function"
            body += [f"   {cache} : Runtime.Utility_Cache;", ""]
            if vararg:
                lines = subprogram.profile(3)
                lines[-1] += " is"
                if result_ty:
                    lines.append(f"      Result : aliased {result_ty.storage}"
                                 + (";" if result_ty.kind in ("variant", "opaque", "pod") else
                                    f" := {self.zero(result_ty)};"))
                lines += [
                    "   begin",
                    f"      Runtime.Call_Utility ({cache}, \"{function['name']}\", {function['hash']}, "
                    f"Godot.Addresses (Arguments), {result_ty.address('Result') if result_ty else 'System.Null_Address'});",
                ]
                if result_ty:
                    lines.append("      return " + (
                        "Result" if result_ty.kind in ("variant", "opaque", "pod") else result_ty.decode("Result", True))
                        + ";")
                lines += [f"   end {ada_name};", ""]
                body += [line for raw in lines for line in wrap_line(raw, 9)]
            else:
                body += self.body(subprogram, typed, result_ty, lambda arguments, result_address: (
                    f"Runtime.Call_Utility ({cache}, \"{function['name']}\", {function['hash']}, {arguments}, "
                    f"{result_address})"), owned=True)
            visible += comment(function.get("description"), 3)
            visible += subprogram.declaration() + [""]

        spec = header("extension_api.json") + [
            "with Interfaces;",
            "",
            "--  GDScript's global scope: global enums (Error, Key, MouseButton...), constants and utility functions",
            "--  (Print, Lerp, Randf...).",
            "package Godot.Global_Scope is",
            "",
        ] + visible + ["end Godot.Global_Scope;"]
        body_lines = header("extension_api.json") + [
            "with System;",
            "with Godot.Object;",
            "with Godot.Runtime;",
            "",
            "package body Godot.Global_Scope is",
            "",
            "   pragma Warnings (Off, \"use clause for type*\");",
            "   use type Interfaces.Integer_64;",
            "   use type Interfaces.Unsigned_8;",
            "   pragma Warnings (On, \"use clause for type*\");",
            "",
        ] + body + ["end Godot.Global_Scope;"]
        return spec, body_lines

    # -- engine classes -----------------------------------------------------------------------------------------------

    def ancestors(self, godot):
        result = []
        current = self.types.classes[godot].get("inherits")
        while current:
            result.append(current)
            current = self.types.classes[current].get("inherits")
        return result

    def engine_class(self, godot):
        item = self.types.classes[godot]
        name = type_name(godot)
        package = package_name(godot)
        parent = item.get("inherits")
        scope = Scope()
        scope.add_object(name)
        visible, body = [], []
        ancestors = set(self.ancestors(godot))
        referenced = set()

        visible += comment(item.get("brief_description") and [item["brief_description"]], 3)
        if parent:
            declaration = f"   type {name} is new {package_name(parent)}.{type_name(parent)}"
            if len(declaration) + len(" with null record;") > LINE_LENGTH:
                visible += [declaration, "     with null record;", ""]
            else:
                visible += [declaration + " with null record;", ""]
        else:
            visible += [f"   type {name} is new Godot.Wrapper with null record;", ""]

        for constant in item.get("constants", []):
            if scope.add_object(constant["name"]):
                visible.append(f"   {constant['name']} : constant := {constant['value']};")
        if item.get("constants"):
            visible.append("")
        for enum in item.get("enums", []):
            if scope.add_object(class_enum_name(enum)):
                visible += self.enum_declaration(class_enum_name(enum), enum) + [""]

        singleton = any(s["type"] == godot for s in self.api["singletons"])
        if singleton:
            visible += ["   --  The engine's one instance of this class.",
                        f"   function Singleton return {name};", ""]
            scope.add_subprogram("Singleton", [], name)
            body += [
                "   Singleton_Object : Runtime.Singleton_Cache;",
                "",
                f"   function Singleton return {name} is",
                "   begin",
                f"      return {name} (Runtime.Wrap (Runtime.Singleton (Singleton_Object, \"{godot}\"), {name}'Tag, "
                "Owned => False));",
                "   end Singleton;",
                "",
            ]

        if item.get("is_instantiable"):
            #  Class-wide, so not primitive: types derived from this one need not override it.
            visible += [f"   --  A new {godot}, like {godot}.new () in GDScript.",
                        f"   function Create return {name}'Class;", ""]
            scope.add_subprogram("Create", [], name + "'Class")
            body += [
                f"   function Create return {name}'Class is",
                f"   begin",
                f"      return {name}'Class (Runtime.Construct_Object (\"{godot}\", {name}'Tag));",
                "   end Create;",
                "",
            ]

        if godot == "Object":
            visible += ["   --  Destroy the engine object now, like free () in GDScript. Every wrapper of it becomes invalid.",
                        "   --  Nodes in a tree are better freed with Queue_Free; RefCounted objects free themselves.",
                        "   procedure Free (Self : Godot.Object.Object'Class);", ""]
            scope.add_subprogram("Free", ["Godot.Object.Object'Class"], None)
            body += ["   procedure Free (Self : Godot.Object.Object'Class) is",
                     "   begin",
                     "      Runtime.Destroy_Object (Godot.Handle (Self));",
                     "   end Free;",
                     ""]

        virtuals = []
        forwarded = []  # Instance methods of a singleton, to call on the package.
        for method in item.get("methods", []):
            if not self.method_usable(method):
                continue
            for godot_type in self.method_types(method):
                for referenced_class in self.classes_in(godot_type):
                    referenced.add(referenced_class)
            if method.get("is_virtual"):
                virtuals.append(method)
                continue
            ada_name = Names.subprogram(method["name"])
            is_static = method.get("is_static")
            vararg = method.get("is_vararg", False)
            self_parameter = None if is_static else ("Self", "", f"{package}.{name}", None)
            return_value = method.get("return_value", {})
            dropped = []
            parameters, typed, result_ty = self.signature(
                scope, ada_name, method.get("arguments", []), return_value.get("type"), return_value.get("meta"),
                package, self_parameter=self_parameter, vararg=vararg, dropped=dropped)
            result_subtype = result_ty.parameter if result_ty else None
            description = list(method.get("description") or [])
            # GArray and Dictionary carry no element type in Ada; say what Godot declares.
            typed_notes = [f"{n} is {typed_container(a['type'])}"
                           for (n, _), a in zip(typed, method.get("arguments", [])) if "::" in a["type"]
                           and a["type"].startswith("typed")]
            if return_value.get("type", "").startswith("typed"):
                typed_notes.append(f"the result is {typed_container(return_value['type'])}")
            if typed_notes:
                description.append("Godot types: " + "; ".join(typed_notes) + ".")
            forms = [(parameters, typed, description)]
            # A Godot default the spec cannot name (a null object, or an enum of a class seen through a limited view)
            # becomes an overload without those parameters, whose body passes the engine value itself.
            fixed = {index: fixed_value(typed[index][1], text) for index, text in dropped}
            if dropped and not vararg and None not in fixed.values():
                omitted = {typed[index][0] for index in fixed}
                forms.append(([p for p in parameters if p[0] not in omitted],
                              [(n, Fixed(ty, fixed[i]) if i in fixed else ty) for i, (n, ty) in enumerate(typed)],
                              [f"{ada_name} with {', '.join(sorted(omitted))} at {'its default' if len(omitted) == 1 else 'their defaults'}."]))
            cache = f"{ada_name}_Bind"
            target = "System.Null_Address" if is_static else "Runtime.Not_Null (Godot.Handle (Self))"
            routine = "Runtime.Call_Vararg" if vararg else "Runtime.Call"
            first = True
            for form_parameters, form_typed, description in forms:
                subtypes = [p[2] for p in form_parameters]
                if not scope.add_subprogram(ada_name, subtypes, result_subtype):
                    continue
                subprogram = Subprogram(ada_name, form_parameters, result_subtype)
                if first:
                    body += [f"   {cache} : Runtime.Method_Cache;", ""]
                    first = False
                body += self.body(subprogram, form_typed, result_ty, lambda arguments, result_address, cache=cache,
                                  method=method, target=target, routine=routine: (
                    f"{routine} ({cache}, \"{godot}\", \"{method['name']}\", {method['hash']}, {target}, "
                    f"{arguments}, {result_address})"), vararg=vararg, owned=True)
                visible += comment(description, 3)
                visible += subprogram.declaration() + [""]
                if singleton and not is_static:
                    forwarded.append(subprogram)
                # A method returning Error gets a procedure form too, which raises Godot_Error unless the result is
                # OK: a call statement checks it, a call in an expression gives the value.
                if return_value.get("type") == "enum::Error" and scope.add_subprogram(ada_name, subtypes, None):
                    checked = Subprogram(ada_name, form_parameters, None)
                    visible += [f"   --  {ada_name}, raising Godot_Error unless the result is OK."]
                    visible += checked.declaration() + [""]
                    body += self.checked_body(checked, f"{godot}.{method['name']}")
                    if singleton and not is_static:
                        forwarded.append(checked)

        # A singleton's methods on the package too, so Input.Is_Action_Pressed ("jump") calls the engine's instance.
        # Skipped where a static method has the same profile, or the result is the class (that would be primitive).
        if forwarded:
            visible += [f"   --  The methods above, called on the Singleton."]
        for subprogram in forwarded:
            parameters = subprogram.parameters[1:]
            if subprogram.result == f"{package}.{name}" or not scope.add_subprogram(
                    subprogram.name, [p[2] for p in parameters], subprogram.result):
                continue
            forwarder = Subprogram(subprogram.name, parameters, subprogram.result)
            visible += forwarder.declaration()
            call = f"{subprogram.name} (" + ", ".join(["Singleton"] + [f"{p[0]} => {p[0]}" for p in parameters]) + ")"
            heading = forwarder.profile(3)
            heading[-1] += " is"
            body += heading
            body += ["   begin", f"      {'return ' if forwarder.result else ''}{call};", f"   end {subprogram.name};", ""]
        if forwarded:
            visible.append("")

        extension_spec, extension_body = self.extension_generic(godot)
        visible += extension_spec
        body += extension_body

        # with clauses, from the packages the text names: ancestors and the global scope fully (we derive from them,
        # use their enums), other classes through limited views (they may name us too).
        ancestor_packages = {package_name(a) for a in ancestors}
        spec_text = "\n".join(visible)
        spec_withs, limited = set(), set()
        for unit in set(re.findall(r"\b(Godot\.\w+)\.", spec_text)) - {package, "Godot.Runtime"}:
            if unit in ancestor_packages or unit in ("Godot.Global_Scope", "Godot.Signals", "Godot.Callables"):
                spec_withs.add(unit)
            else:
                limited.add(unit)
        body_text = "\n".join(body)
        withs = (set(re.findall(r"\b(Godot\.\w+)\.", body_text)) | {"Godot.Runtime"}) - {package}
        spec_lines = header("extension_api.json")
        spec_lines += [f"with {p};" for p in sorted(spec_withs)]
        spec_lines += [f"with {unit};" for unit in ("Interfaces", "System") if re.search(rf"(?<![\w.]){unit}\.", spec_text)]
        spec_lines += [f"limited with {p};" for p in sorted(limited)]
        spec_lines += ["", f"package {package} is", ""]
        spec_lines += visible + ["private", "", "   --  Tell the runtime about this class, as the package elaborates.",
                                 "   procedure Register;", "", f"end {package};"]

        body_lines = header("extension_api.json")
        body_lines += [f"with {p};" for p in sorted(withs - spec_withs)]
        body_lines += [f"with {unit};" for unit in ("Interfaces", "System")
                       if not re.search(rf"(?<![\w.]){unit}\.", spec_text)]
        body_lines += [
            "with Ada.Unchecked_Deallocation;",
            "with System.Address_To_Access_Conversions;",
            "with Godot.Registry;",
        ] + [f"with {unit};" for unit in sorted(set(re.findall(r"\bGodot\.Virtuals\.\w+", "\n".join(body))))] + [
            "",
            f"package body {package} is",
            "",
            "   pragma Warnings (Off, \"use clause for type*\");",
            "   use type Interfaces.Integer_64;",
            "   use type Interfaces.Unsigned_8;",
            "   pragma Warnings (On, \"use clause for type*\");",
            "",
            f"   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is",
            "   begin",
            f"      return Result : {package}.{name} do",
            "         Godot.Wrapper (Result).Handle := Handle;",
            "         Godot.Wrapper (Result).Counted := Counted;",
            "      end return;",
            "   end Make;",
            "",
        ] + body + [
            "   procedure Register is",
            "   begin",
            f"      Runtime.Register_Class (\"{godot}\", {package}.{name}'Tag, Make'Access, "
            f"Counted => {item.get('is_refcounted', False)});",
            "   end Register;",
            "",
            "begin",
            "   Register;",
            f"end {package};",
        ]
        return package, spec_lines, body_lines

    # -- extension classes ---------------------------------------------------------------------------------------------

    def virtuals_of(self, godot):
        """(declaring class, method) for every usable virtual of godot and its ancestors, most derived first."""
        result, seen = [], set()
        for owner in [godot] + self.ancestors(godot):
            for method in self.types.classes[owner].get("methods", []):
                if method.get("is_virtual") and method["name"] not in seen and self.method_usable(method):
                    seen.add(method["name"])
                    result.append((owner, method))
        return result

    def virtual_profile(self, owner, method, self_type):
        """The access-to-subprogram profile of a virtual's Ada procedure: parameters and result."""
        return_value = method.get("return_value", {})
        parameters, typed, result_ty = self.signature(
            Scope(), "Callback", method.get("arguments", []), return_value.get("type"), return_value.get("meta"),
            "Godot.Virtuals", self_parameter=("Self", "in out", self_type, None))
        parameters = [(n, m, s, None) for n, m, s, _ in parameters]
        return parameters, typed, result_ty

    @staticmethod
    def access_profile(parameters, result_ty, indent):
        """`access procedure (...)` or `access function (...) return T`, over several lines."""
        pad = " " * indent
        keyword = "access function" if result_ty else "access procedure"
        width = max(len(p[0]) for p in parameters)
        lines = [f"{pad}{keyword}"]
        for index, (name, mode, subtype, _) in enumerate(parameters):
            opener = "(" if index == 0 else " "
            closer = ")" if index == len(parameters) - 1 else ";"
            lines.append(f"{pad}  {opener}{name.ljust(width)} : {mode + ' ' if mode else ''}{subtype}{closer}")
        if result_ty:
            lines.append(f"{pad}  return {result_ty.parameter}")
        return lines

    def virtuals_packages(self):
        """(package, spec, body) for Godot.Virtuals and, for every class declaring virtual methods,
        Godot.Virtuals.<Class>: one generic per virtual method, calling an Ada procedure from the engine's arguments.
        One package per class, so each class body loads only its ancestors' thunks."""
        parent = header("extension_api.json") + [
            "--  Calls from the engine to the Ada procedures of extension classes: one child per class.",
            "private package Godot.Virtuals is", "end Godot.Virtuals;"]
        result = [("Godot.Virtuals", parent, None)]
        for owner in sorted(self.selected):
            package = self.virtuals_package_name(owner)
            spec, body = [], []
            for method in self.types.classes[owner].get("methods", []):
                if not method.get("is_virtual") or not self.method_usable(method):
                    continue
                name = Names.subprogram(method["name"])
                parameters, typed, result_ty = self.virtual_profile(owner, method, "Extended")
                spec += ["   generic",
                         f"      type Extended is new {package_name(owner)}.{type_name(owner)} with private;",
                         "      Callback :"]
                spec += self.access_profile(parameters, result_ty, 8)
                spec[-1] += ";"
                spec += [f"   procedure {name} (Instance, Arguments, Result : System.Address);", ""]

                lines = [f"   procedure {name} (Instance, Arguments, Result : System.Address) is",
                         "      package Conversions is new System.Address_To_Access_Conversions (Extended);",
                         "      Self : Extended renames Conversions.To_Pointer (Instance).all;"]
                actuals = ["Self"]
                for index, (argument_name, ty) in enumerate(typed, 1):
                    where = f"Registry.Argument (Arguments, {index})"
                    if ty.kind in ("opaque", "variant"):
                        actuals.append(f"Godot.{type_name(ty.godot)}_At ({where})")
                    else:
                        lines.append(f"      {argument_name}_Value : {ty.storage} with Import, Address => {where};")
                        actuals.append(ty.decode(f"{argument_name}_Value", owned=False)
                                       if ty.kind not in ("pod", "pointer") else f"{argument_name}_Value")
                call = "Callback (" + ", ".join(actuals) + ")"
                #  Extension instantiates a thunk for every virtual, but registers only those given a callback.
                lines += ["   begin", "      if Callback = null then", "         return;", "      end if;"]
                if result_ty is None:
                    lines.append(f"      {call};")
                else:
                    if result_ty.kind in ("opaque", "variant"):
                        lines.append(f"      Godot.Store (Result, {call});")
                    else:
                        lines += ["      declare",
                                  f"         Stored : {result_ty.storage} with Import, Address => Result;",
                                  f"         Value  : constant {result_ty.parameter} := {call};",
                                  "      begin"]
                        if result_ty.kind == "object":
                            lines += ["         Stored := Godot.Handle (Value);"]
                            if result_ty.refcounted:
                                lines += ["         if Stored /= System.Null_Address then",
                                          "            Runtime.Reference (Stored);  --  The engine takes this reference.",
                                          "         end if;"]
                        elif result_ty.kind in ("pod", "pointer"):
                            lines.append("         Stored := Value;")
                        else:
                            lines.append(f"         Stored := {result_ty.encode('Value')};")
                        lines.append("      end;")
                lines += [f"   end {name};", ""]
                body += lines
            if not spec:
                continue
            text = "\n".join(spec + body)
            units = sorted(set(re.findall(r"\b(Godot\.\w+)\.", text)) - {"Godot.Virtuals", "Godot.Registry",
                                                                           "Godot.Runtime"})
            spec_lines = header("extension_api.json") + [f"with {unit};" for unit in units] + [
                "with System;", "",
                f"--  Calls from the engine to the Ada procedures overriding the virtual methods of {owner}.",
                f"package {package} is", "",
                "   pragma Warnings (Off, \"unit*is not referenced\");", ""] + spec + [f"end {package};"]
            body_text = "\n".join(body)
            uses = [f"   use type {unit};" for unit in ("Interfaces.Integer_64", "Interfaces.Unsigned_8", "System.Address")
                    if unit.startswith("System") or "Interfaces." in body_text]
            body_lines = header("extension_api.json") + [
                f"with {unit};" for unit in ("Interfaces", "Godot.Registry", "Godot.Runtime")
                if re.search(rf"(?<![\w.]){unit.split('.')[-1]}\.", body_text)] + [
                "with System.Address_To_Access_Conversions;", "",
                f"package body {package} is", "",
                "   pragma Warnings (Off, \"use clause for*\");"] + uses + [
                "   pragma Warnings (On, \"use clause for*\");",
                "   pragma Warnings (Off, \"formal parameter*is not referenced\");",
                ""] + body + [f"end {package};"]
            result.append((package, spec_lines, body_lines))
        return result

    @staticmethod
    def virtuals_package_name(owner):
        return f"Godot.Virtuals.{type_name(owner)}"

    @staticmethod
    def checked_body(checked, where):
        """The body of the procedure form of a function returning Error: call it, raise unless OK."""
        heading = checked.profile(3)
        heading[-1] += " is"
        call = f"{checked.name} (" + ", ".join(f"{p[0]} => {p[0]}" for p in checked.parameters) + ")" \
            if checked.parameters else checked.name
        condition = ["      if Godot.Global_Scope.\"/=\" (Status_Of_Call, Godot.Global_Scope.OK) then"]
        if where == "Object.emit_signal":
            # Godot answers ERR_UNAVAILABLE both when nobody has connected to the signal yet, which is normal, and
            # when there is no such signal, which is a mistake: Has_Signal tells them apart.
            condition = [
                "      if Godot.Global_Scope.\"/=\" (Status_Of_Call, Godot.Global_Scope.OK)",
                "        and then not (Godot.Global_Scope.\"=\" (Status_Of_Call, Godot.Global_Scope.ERR_UNAVAILABLE)",
                "                      and then Has_Signal (Self, Signal))",
                "      then"]
        return heading + [
            f"      Status_Of_Call : constant Godot.Global_Scope.Error := {call};",
            "   begin",
            *condition,
            f"         raise Godot_Error with \"{where}: \" & Status_Of_Call'Image;",
            "      end if;",
            f"   end {checked.name};",
            ""]

    def extension_generic(self, godot):
        """The Extension generic of one class package: make an Ada type a Godot class with virtual overrides."""
        name = type_name(godot)
        package = package_name(godot)
        virtuals = self.virtuals_of(godot)
        reserved = {"extended", "name", "runs_in_editor", "notification", "register", "get", "add_signal", "method",
                    "to_callable", "add_method", "function_method", "getter", "setter", "add_property",
                    "add_static_method", "property", "read_only_property", "registration", "queued",
                    "queued_access", "first_queued", "last_queued", "enqueue", "run_queued", "add_to_class"}
        reserved |= {f"{kind}_{n}" for kind in ("function", "procedure", "signal")
                     for n in range(MAX_TYPED_ARGUMENTS + 1)}
        formals = []
        for owner, method in virtuals:
            formal = Names.subprogram(method["name"])
            if formal.lower() in reserved:
                formal += "_Method"
            formals.append((formal, owner, method))
        spec = comment([
            f"Make Extended, an Ada type derived from {name}, a new Godot class named Name. Give the procedures that "
            "override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at "
            "library level, and call Register when your library initializes at the Scene level (on the main thread).",
            "Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does."], 3) + [
            "   generic",
            f"      type Extended is new {package}.{name} with private;",
            "      Name : Standard.String;",
            "      Runs_In_Editor : Boolean := False;",
            "      --  Every notification the object receives, as _notification in GDScript: What is one of the",
            "      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.",
            "      Notification : access procedure (Self : in out Extended; What : Integer) := null;",
        ]
        for formal, owner, method in formals:
            parameters, typed, result_ty = self.virtual_profile(owner, method, "Extended")
            spec.append(f"      {formal} :")
            spec += self.access_profile(parameters, result_ty, 8)
            spec[-1] += " := null;"
        spec += [
            "   package Extension is",
            "",
            "      procedure Register;",
            "",
            "      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.",
            "      procedure Add_Signal",
            "        (Signal    : Standard.String;",
            "         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);",
            "",
            "      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);",
            "",
            "      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to",
            "      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.",
            "      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;",
            "",
            "      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the",
            "      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any",
            "      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to",
            "      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves",
            "      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);",
            "",
            "      type Function_Method is access procedure",
            "        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);",
            "",
            "      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Function_Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);",
            "",
            "      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Procedure_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);",
            "",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Function_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);",
            "",
            "      type Getter is access function (Self : Extended) return Godot.Variant;",
            "      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);",
            "",
            "      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as",
            "      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The",
            "      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor",
            "      --  edits it (PROPERTY_HINT_RANGE with \"0,100,1\" for @export_range (0, 100, 1)). Call after Register.",
            "      procedure Add_Property",
            "        (Property    : Standard.String;",
            "         Kind        : Godot.Variant_Type;",
            "         Get         : not null Getter;",
            "         Set         : Setter := null;",
            "         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;",
            "         Hint_String : Standard.String := \"\";",
            "         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);",
            "",
            "      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the",
            "      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another",
            "      --  thread may have freed the object.",
            "      function Get (Item : Godot.Wrapper'Class) return access Extended;",
            "",
            "   end Extension;",
            "",
        ]
        body = [
            "   package body Extension is",
            "",
            "      package Conversions is new System.Address_To_Access_Conversions (Extended);",
            "      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);",
            "",
            "      Class : Registry.Class_Access;",
            "",
            "      function New_Instance (Object : System.Address) return System.Address is",
            "         Instance : constant Conversions.Object_Pointer := new Extended;",
            "      begin",
            "         Godot.Wrapper (Instance.all).Handle := Object;",
            "         return Conversions.To_Address (Instance);",
            "      end New_Instance;",
            "",
            "      pragma Warnings (Off, \"*is not modified, could be declared constant\");",
            "      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;",
            "      pragma Warnings (On, \"*is not modified, could be declared constant\");",
            "",
            "      procedure Notify (Instance : System.Address; What : Integer) is",
            "      begin",
            "         Notification_Callback (Conversions.To_Pointer (Instance).all, What);",
            "      end Notify;",
            "",
            "      procedure Free_Instance (Instance : System.Address) is",
            "         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);",
            "      begin",
            "         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;",
            "         Deallocate (Pointer);",
            "      end Free_Instance;",
            "",
        ]
        #  Variables, not the formals: GNAT warns about the call in a thunk instantiated with a static null.
        if formals:
            body.append('      pragma Warnings (Off, "*is not modified, could be declared constant");')
        for formal, owner, method in formals:
            parameters, typed, result_ty = self.virtual_profile(owner, method, "Extended")
            body.append(f"      {formal}_Callback :")
            body += self.access_profile(parameters, result_ty, 8)
            body[-1] += f" := {formal};"
            body += [f"      procedure {formal}_Thunk",
                     f"        is new {self.virtuals_package_name(owner)}.{Names.subprogram(method['name'])}",
                     f"          (Extended, {formal}_Callback);"]
        if formals:
            body.append('      pragma Warnings (On, "*is not modified, could be declared constant");')
        body += [
            "",
            "      procedure Register is",
            "      begin",
            f"         Class := Registry.New_Class (Name, \"{godot}\", New_Instance'Unrestricted_Access, "
            "Free_Instance'Unrestricted_Access, Runs_In_Editor);",
        ]
        for formal, owner, method in formals:
            body += [f"         if {formal} /= null then",
                     f"            Registry.Add_Virtual (Class, \"{method['name']}\", {formal}_Thunk'Unrestricted_Access);",
                     "         end if;"]
        body += [
            "         if Notification /= null then",
            "            Registry.Set_Notification (Class, Notify'Unrestricted_Access);",
            "         end if;",
            "         Registry.Register (Class);",
            "         Run_Queued;",
            "      end Register;",
            "",
            "      procedure Add_Signal",
            "        (Signal    : Standard.String;",
            "         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is",
            "      begin",
            "         Registry.Add_Signal (Class, Signal, Arguments);",
            "      end Add_Signal;",
            "",
            "      type Method_Handler is new Godot.Callables.Handler with record",
            "         Object : System.Address;",
            "         Run    : Method;",
            "      end record;",
            "",
            "      overriding procedure Call",
            "        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);",
            "",
            "      overriding procedure Call",
            "        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)",
            "      is",
            "         pragma Unreferenced (Result);",
            "         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);",
            "      begin",
            "         if System.\"=\" (Instance, System.Null_Address) then",
            "            raise Godot.Godot_Error with Name & \": the object of this Callable is gone\";",
            "         end if;",
            "         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);",
            "      end Call;",
            "",
            "      type Procedure_Binding is new Registry.Method_Binding with record",
            "         Call : Method;",
            "      end record;",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Procedure_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant);",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Procedure_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant)",
            "      is",
            "         pragma Unreferenced (Result);",
            "      begin",
            "         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);",
            "      end Invoke;",
            "",
            "      type Function_Binding is new Registry.Method_Binding with record",
            "         Call : Function_Method;",
            "      end record;",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Function_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant);",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Function_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant) is",
            "      begin",
            "         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);",
            "      end Invoke;",
            "",
            "      type Getter_Binding is new Registry.Method_Binding with record",
            "         Get : Getter;",
            "      end record;",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Getter_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant);",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Getter_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant)",
            "      is",
            "         pragma Unreferenced (Arguments);",
            "      begin",
            "         Result := Self.Get (Conversions.To_Pointer (Instance).all);",
            "      end Invoke;",
            "",
            "      type Setter_Binding is new Registry.Method_Binding with record",
            "         Set : Setter;",
            "      end record;",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Setter_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant);",
            "",
            "      overriding procedure Invoke",
            "        (Self      : Setter_Binding;",
            "         Instance  : System.Address;",
            "         Arguments : Godot.Variant_Array;",
            "         Result    : in out Godot.Variant)",
            "      is",
            "         pragma Unreferenced (Result);",
            "      begin",
            "         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));",
            "      end Invoke;",
            "",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is",
            "      begin",
            "         Registry.Add_Method",
            "           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,",
            "            Result => Godot.TYPE_NIL, Defaults => Defaults);",
            "      end Add_Method;",
            "",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Function_Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is",
            "      begin",
            "         Registry.Add_Method",
            "           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,",
            "            Result => Result, Defaults => Defaults);",
            "      end Add_Method;",
            "",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Procedure_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is",
            "      begin",
            "         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);",
            "      end Add_Static_Method;",
            "",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Function_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is",
            "      begin",
            "         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);",
            "      end Add_Static_Method;",
            "",
            "      procedure Add_Property",
            "        (Property    : Standard.String;",
            "         Kind        : Godot.Variant_Type;",
            "         Get         : not null Getter;",
            "         Set         : Setter := null;",
            "         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;",
            "         Hint_String : Standard.String := \"\";",
            "         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is",
            "      begin",
            "         Registry.Add_Method",
            "           (Class, \"get_\" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,",
            "            Returns => True, Result => Kind);",
            "         if Set /= null then",
            "            Registry.Add_Method",
            "              (Class, \"set_\" & Property, new Setter_Binding'(Set => Set), [(\"value\", Kind)],",
            "               Returns => False, Result => Godot.TYPE_NIL);",
            "         end if;",
            "         Registry.Add_Property",
            "           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),",
            "            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then \"\" else \"set_\" & Property),",
            "            \"get_\" & Property);",
            "      end Add_Property;",
            "",
            "      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is",
            "        (Godot.Callables.To_Callable",
            "           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));",
            "",
            "      function Get (Item : Godot.Wrapper'Class) return access Extended is",
            "        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));",
            "",
            "   end Extension;",
            "",
        ]
        typed_spec, typed_queue, typed_body = typed_generics()
        after_class = body.index("      Class : Registry.Class_Access;") + 2
        body[after_class:after_class] = typed_queue
        end = spec.index("   end Extension;")
        spec[end:end] = typed_spec
        end = len(body) - 1 - body[::-1].index("   end Extension;")
        body[end:end] = typed_body
        return spec, body

    def engine_hashes(self):
        def find(class_name, method_name):
            item = self.types.classes[class_name]
            return next(m["hash"] for m in item["methods"] if m["name"] == method_name)

        return header("extension_api.json") + [
            "--  Method hashes the hand-written runtime needs.",
            "private package Godot.Engine_Hashes is",
            f"   REFERENCE        : constant := {find('RefCounted', 'reference')};",
            f"   UNREFERENCE      : constant := {find('RefCounted', 'unreference')};",
            f"   GET_PARENT_CLASS : constant := {find('ClassDB', 'get_parent_class')};",
            f"   NOTIFICATION     : constant := {find('Object', 'notification')};",
            "end Godot.Engine_Hashes;",
        ]


def fill(template, **sections):
    """The template's lines, each `--  @@name@@` line replaced by the section of that name."""
    lines = []
    for line in template.read_text().splitlines():
        match = re.fullmatch(r"--  @@(\w+)@@", line.strip())
        if match:
            lines += sections.get(match.group(1), [])
        else:
            lines.append(line)
    return lines


def wrap_line(line, continuation_indent):
    """Break a long statement at `, ` boundaries so it fits LINE_LENGTH."""
    if len(line) <= LINE_LENGTH:
        return [line]
    pieces = []
    current = line
    while len(current) > LINE_LENGTH:
        cut = current.rfind(", ", 0, LINE_LENGTH - 1)
        if cut <= continuation_indent:
            break
        pieces.append(current[: cut + 1])
        current = " " * continuation_indent + current[cut + 2:]
    pieces.append(current)
    return pieces
