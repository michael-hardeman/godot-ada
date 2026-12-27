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
import unicodedata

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


#  Packed arrays of plain values: (Godot type, Thin name, Ada element, whether Thin's index gives an access value).
PACKED_VIEWS = (
    ("PackedByteArray", "byte", "Interfaces.Unsigned_8", True),
    ("PackedInt32Array", "int32", "Interfaces.Integer_32", True),
    ("PackedInt64Array", "int64", "Interfaces.Integer_64", True),
    ("PackedFloat32Array", "float32", "Float", True),
    ("PackedFloat64Array", "float64", "Long_Float", True),
    ("PackedVector2Array", "vector2", "Godot.Vector2", False),
    ("PackedVector3Array", "vector3", "Godot.Vector3", False),
    ("PackedVector4Array", "vector4", "Godot.Vector4", False),
    ("PackedColorArray", "color", "Godot.Color", False),
)
PACKED_VIEWS_ARRAY = {godot: godot[len("Packed"):-len("Array")] + "_Array" for godot, *_ in PACKED_VIEWS}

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


# Godot's class reference is BBCode; Ada comments get plain ASCII text.
DOC_ASCII = {"\u00d7": "x", "\u00b2": "^2", "\u00b3": "^3", "\u2192": "->", "\u2190": "<-", "\u22c5": "*",
             "\u2264": "<=", "\u2265": ">=", "\u2260": "/=", "\u00b0": " degrees", "\u2013": "-", "\u2014": "-",
             "\u2018": "'", "\u2019": "'", "\u201c": '"', "\u201d": '"', "\u2026": "...", "\u00a0": " "}
DOC_REFERENCES = r"method|member|signal|constant|enum|annotation|theme_item|constructor|operator|param"


def code_text(lines):
    """The lines without the comment lines, to look for the units they name."""
    return "\n".join(line for line in lines if not line.lstrip().startswith("--"))


def doc_ascii(text):
    out = []
    for character in unicodedata.normalize("NFKD", text):
        if ord(character) < 128:
            out.append(character)
        elif character in DOC_ASCII:
            out.append(DOC_ASCII[character])
        elif unicodedata.combining(character):
            continue
        elif "BOX DRAWINGS" in unicodedata.name(character, ""):
            out.append("|" if "VERTICAL" in unicodedata.name(character) and "HORIZONTAL" not in
                       unicodedata.name(character) else "-" if "HORIZONTAL" in unicodedata.name(character)
                       and "VERTICAL" not in unicodedata.name(character) else "+")
        else:
            out.append("?")
    return "".join(out)


def doc_reference(kind, target):
    """A [method x], [param y]... reference, named as an Ada user would write it."""
    if kind == "param":
        return Names.parameter(target)
    if kind == "method":
        *owner, method = target.split(".")
        return ".".join(owner + [Names.subprogram(method)])
    return target


def doc_inline(text):
    spans = []

    def keep(match):
        spans.append(match.group(1))
        return f"\x01{len(spans) - 1}\x02"
    text = re.sub(r"\[code\](.*?)\[/code\]", keep, text, flags=re.S)
    text = re.sub(rf"\[({DOC_REFERENCES}) ([^\]]+)\]", lambda m: doc_reference(m.group(1), m.group(2)), text)
    text = re.sub(r"\[url=([^\]]+)\](.*?)\[/url\]", r"\2 (\1)", text, flags=re.S)
    text = re.sub(r"\[/?(?:b|i|u|s|kbd|url|center|color|font|font_size)(?:=[^\]]*)?\]", "", text)
    text = re.sub(r"\[([A-Z][A-Za-z0-9_]*|int|float|bool)\]", r"\1", text)
    text = text.replace("[br]", "\n")
    text = re.sub(r"\x01(\d+)\x02", lambda m: spans[int(m.group(1))], text)
    return text


def doc(text):
    """A class reference description as comment lines: prose lines, and code lines (GDScript only) indented by two."""
    if not text:
        return []
    text = text.replace("\r", "")
    text = re.sub(r"\[csharp\].*?\[/csharp\]", "", text, flags=re.S)
    text = re.sub(r"\[/?codeblocks\]", "", text).replace("[gdscript]", "[codeblock]")
    text = text.replace("[/gdscript]", "[/codeblock]")
    lines = []
    for index, part in enumerate(re.split(r"\[codeblock(?: [^\]]*)?\](.*?)\[/codeblock\]", text, flags=re.S)):
        if index % 2:
            code = [line.expandtabs(4).rstrip() for line in part.strip("\n").split("\n")]
            if any(line.strip() for line in code):
                lines += [""] + ["  " + line if line.strip() else "" for line in code] + [""]
        else:
            for line in doc_inline(part).split("\n"):
                if line.strip():
                    lines.append(" ".join(line.split()))
    while lines and not lines[-1]:
        lines.pop()
    return [doc_ascii(line.replace("[lb]", "[").replace("[rb]", "]")) for line in lines]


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
        #  Godot stores a Basis by rows, though GDScript's basis.x is the X axis, a column: Row_X says which.
        for member in self.members.get("Basis", []):
            member["member"] = "row_" + member["member"]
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


MAX_TYPED_ARGUMENTS = 4  # Godot.Classes has Function_0 .. Function_4 and the like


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


class Natives:
    """The Ada bodies of tools/templates/native.adb, which take the place of engine calls: the math of the value
    types. Each is found by its profile (whitespace aside), which must be the generated one."""

    MARKER = "--  natives"

    def __init__(self, path):
        lines = path.read_text().splitlines()
        cut = lines.index(self.MARKER)
        self.helpers = lines[:cut]
        self.bodies = {}
        chunk = None
        chunks = []
        for line in lines[cut + 1:]:
            if re.match(r"   (function|procedure) ", line):
                chunk = [line]
                chunks.append(chunk)
            elif chunk is not None:
                chunk.append(line)
            elif line.strip() and not line.strip().startswith("--"):
                raise GeneratorError(f"{path.name}: text before the first native body: {line.strip()}")
        for chunk in chunks:
            text = "\n".join(chunk)
            header = re.match(r"(.*?\breturn\s+[\w.]+|.*?\))\s+is\b", text, re.S)
            if not header:
                raise GeneratorError(f"{path.name}: no profile in {chunk[0].strip()}")
            key = self.key(header.group(1))
            if key in self.bodies:
                raise GeneratorError(f"{path.name}: two bodies for {chunk[0].strip()}")
            while chunk and not chunk[-1].strip():
                chunk.pop()
            self.bodies[key] = chunk + [""]

    @staticmethod
    def key(profile):
        return re.sub(r"\s+", "", profile.rstrip().rstrip(";"))

    def take(self, subprogram):
        """The native body of the subprogram, or None; each body is given once."""
        return self.bodies.pop(self.key(" ".join(subprogram.declaration())), None)

    def check_used(self):
        if self.bodies:
            first = next(iter(self.bodies.values()))[0].strip()
            raise GeneratorError(f"native.adb: {len(self.bodies)} bodies match no generated subprogram, as {first}")


#  Arguments the engine's math expects in a range, for Godot.Engine_Math's check: unit axes and normals, Euler orders,
#  rotations (where Godot turns a Basis into a Quaternion), and well-conditioned bases (where it orthonormalizes one;
#  Godot's debug builds refuse a Basis whose axes stay more than 1e-5 from perpendicular, which a random one can).
UNIT_PARAMETERS = {"Axis", "N", "Normal", "Line"}
ROTATION_ARGUMENTS = {("Basis", "slerp"): "Rotation", ("Quaternion", "Quaternion"): "Rotation",
                      ("Basis", "get_rotation_quaternion"): "Scaled", ("Transform3D", "interpolate_with"): "Scaled"}


class Generator:
    def __init__(self, api, interface, build_configuration="float_64", classes=None):
        load_variant_types(interface)
        self.api = api
        self.types = TypeMap(api, build_configuration)
        self.selected = self.closure(classes)
        # shortcut: native math is single precision only; double builds keep the engine calls.
        self.natives = None if self.real_is_double() else Natives(TEMPLATES / "native.adb")
        self.engine_math = []  # (label, subprogram, engine body, typed parameters, result type, domains)

    def nativize(self, label, subprogram, doc_lines, lines, typed, result_ty, rotation=None):
        """(spec, body) of a subprogram: with its native body if native.adb has one, else as generated."""
        native = self.natives.take(subprogram) if self.natives else None
        if native is None:
            return doc_lines + subprogram.declaration(), lines
        domains = []
        for name, ty in typed:
            if rotation and ty.parameter in ("Godot.Basis", "Godot.Transform3D"):
                domains.append(rotation)
            elif name in UNIT_PARAMETERS and ty.parameter in ("Godot.Vector2", "Godot.Vector3"):
                domains.append("Unit")
            elif name == "Order":
                domains.append("Order")
            else:
                domains.append(None)
        self.engine_math.append((label, subprogram, lines, typed, result_ty, domains))
        note = ["   --  Computed in Ada: needs no engine."]
        return doc_lines + (["   --"] if doc_lines else []) + note + subprogram.declaration(), native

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
                lines += comment(doc(value.get("description")), indent)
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
            lines += comment(doc(value.get("description")), indent + 3)
            lines.append(f"{pad}  {opener}{value['name']}{closer}")
        lines.append(f"{pad}for {name} use")
        for index, value in enumerate(unique):
            opener = "(" if index == 0 else " "
            closer = ");" if index == len(unique) - 1 else ","
            lines.append(f"{pad}  {opener}{value['name']} => {value['value']}{closer}")
        lines.append(f"{pad}for {name}'Size use 64;")
        descriptions = {value["name"]: value.get("description") for value in values}
        for alias, target in aliases:
            lines += comment(doc(descriptions[alias]), indent)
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
            builtin = types.builtins.get(godot, {})
            visible += comment(doc(builtin.get("brief_description")), 3)
            if builtin.get("description"):
                visible += comment([""] + doc(builtin["description"]), 3)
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
                    visible += comment(doc(constant.get("description")), 3)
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

        if self.natives:
            self.natives.check_used()
            body = self.natives.helpers + [""] + body
        spec = header("extension_api.json") + fill(TEMPLATES / "godot.ads", visible=visible, private=private)
        body_lines = header("extension_api.json") + fill(TEMPLATES / "godot.adb", body=body)
        return spec, body_lines

    def engine_math_package(self):
        """Godot.Engine_Math: the engine's versions of the native subprograms, and a check that both agree. Call it
        after root()."""
        visible, body, check, exercise = [], [], [], []
        for label, subprogram, lines, typed, result_ty, domains in self.engine_math:
            visible += subprogram.declaration() + [""]
            body += lines
            names = [f"A{index + 1}" for index in range(len(typed))]
            arguments = f" ({', '.join(names)})" if names else ""
            designator = f'"{subprogram.name}"' if subprogram.name in OPERATOR_SYMBOLS else subprogram.name
            declarations = [f"            {name} : constant {ty.parameter} := Next{'_' + domain if domain else ''};"
                            for name, ty, domain in zip(names, (ty for _, ty in typed), domains)]
            check += [
                f"      --  {label}",
                "      Checked := Checked + 1;",
                "      for Trial in 1 .. Trials loop",
                "         declare",
            ] + declarations + [
                f"            Native : constant {result_ty.parameter} := Godot.{designator}{arguments};",
                f"            Engine : constant {result_ty.parameter} := Engine_Math.{designator}{arguments};",
                "         begin",
                "            if not Close (Native, Engine) then",
                f"               Report (\"{label} (\""] + [
                f"                       & {name}'Image" + (" & \" ; \"" if index < len(names) - 1 else "")
                for index, name in enumerate(names)] + [
                "                       & \") is \" & Native'Image",
                "                       & \" but the engine says \" & Engine'Image);",
                "               Failed := Failed + 1;",
                "               exit;",
                "            end if;",
                "         end;",
                "      end loop;",
                "",
            ]
            exercise += [
                f"      --  {label}",
                "      for Trial in 1 .. Trials loop",
                "         declare",
            ] + declarations + [
                f"            Native : constant {result_ty.parameter} := Godot.{designator}{arguments};",
                "         begin",
                "            Sink (Native'Image);",
                "         end;",
                "      end loop;",
                "      Calls := Calls + Trials;",
                "",
            ]
        wrap = lambda lines: [piece for line in lines for piece in wrap_line(line, 9)]
        spec = header("extension_api.json") + fill(TEMPLATES / "engine_math.ads", visible=wrap(visible))
        body_lines = header("extension_api.json") + fill(TEMPLATES / "engine_math.adb", body=body, check=check,
                                                       exercise=wrap(exercise))
        return spec, body_lines

    def packed_arrays_package(self):
        """Godot.Packed_Arrays: Ada arrays of the elements of the packed arrays of plain values, and copies and views
        between them. A child package, so that its array names do not meet a user's own under use Godot."""
        body = []
        visible = [
            "--  The packed arrays of plain values as Ada arrays, indexed from 0 as Godot indexes them. To_Packed and",
            "--  To_Array copy. Read and Update give Process the packed array's own elements, with no copy (Update gives",
            "--  Item storage of its own first, as Data does); Process must not resize or assign Item.",
            "package Godot.Packed_Arrays is",
        ]
        for godot, thin, element, pointer in PACKED_VIEWS:
            if godot not in self.types.builtins:
                continue
            array = PACKED_VIEWS_ARRAY[godot]
            visible += [
                "",
                f"   type {array} is array (Natural range <>) of aliased {element}",
                "     with Convention => C;",
                f"   function To_Packed (Items : {array}) return {godot};",
                f"   function To_Array (Item : {godot}) return {array};",
                f"   procedure Read (Item : {godot}; Process : not null access procedure (Items : {array}));",
                f"   procedure Update",
                f"     (Item    : in out {godot};",
                f"      Process : not null access procedure (Items : in out {array}));",
            ]
            first = (f"Thin.packed_{thin}_array_operator_index_const (Thin.GDExtensionConstTypePtr "
                     f"(Item.Value.Native'Address), 0)")
            address = f"{first}.all'Address" if pointer else f"System.Address ({first})"
            body += [
                f"   function To_Packed (Items : {array}) return {godot} is",
                "      procedure Fill (View : in out " + array + ") is",
                "      begin",
                "         View := Items;",
                "      end Fill;",
                "   begin",
                f"      return Result : {godot} do",
                f"         Resize (Result, Items'Length);",
                "         Update (Result, Fill'Access);",
                "      end return;",
                "   end To_Packed;",
                "",
                f"   function To_Array (Item : {godot}) return {array} is",
                f"      Result : {array} (0 .. Natural (Size (Item)) - 1);",
                f"      procedure Copy (View : {array}) is",
                "      begin",
                "         Result := View;",
                "      end Copy;",
                "   begin",
                "      Read (Item, Copy'Access);",
                "      return Result;",
                "   end To_Array;",
                "",
                f"   procedure Read (Item : {godot}; Process : not null access procedure (Items : {array})) is",
                "      Count : constant Natural := Natural (Size (Item));",
                "   begin",
                "      if Count = 0 then",
                "         Process ([]);",
                "         return;",
                "      end if;",
                "      declare",
                f"         View : constant {array} (0 .. Count - 1)",
                f"           with Import, Address => {address};",
                "      begin",
                "         Process (View);",
                "      end;",
                "   end Read;",
                "",
                "   procedure Update",
                f"     (Item    : in out {godot};",
                f"      Process : not null access procedure (Items : in out {array})) is",
                "      Count : constant Natural := Natural (Size (Item));",
                "   begin",
                "      if Count = 0 then",
                "         declare",
                f"            Nothing : {array} (1 .. 0);",
                "         begin",
                "            Process (Nothing);",
                "         end;",
                "         return;",
                "      end if;",
                "      declare",
                f"         View : {array} (0 .. Count - 1)",
                "           with Import, Address => Data (Item);",
                "      begin",
                "         Process (View);",
                "      end;",
                "   end Update;",
                "",
            ]
        visible += ["", "end Godot.Packed_Arrays;"]
        body = ["with Godot.Thin;", "", "package body Godot.Packed_Arrays is", ""] + body + ["end Godot.Packed_Arrays;"]
        wrap = lambda lines: [wrapped for line in lines for wrapped in wrap_line(line, 9)]
        return header("extension_api.json") + wrap(visible), header("extension_api.json") + wrap(body)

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
        visible += [
            "",
            "   --  The axes of a Basis, its columns, as GDScript's basis.x, basis.y and basis.z. Godot stores a Basis by",
            "   --  rows (Row_X gives the X of B * V); To_Basis (X_Axis, Y_Axis, Z_Axis) builds one from its axes.",
            "   function X_Axis (B : Basis) return Vector3 is ((B.Row_X.X, B.Row_Y.X, B.Row_Z.X));",
            "   function Y_Axis (B : Basis) return Vector3 is ((B.Row_X.Y, B.Row_Y.Y, B.Row_Z.Y));",
            "   function Z_Axis (B : Basis) return Vector3 is ((B.Row_X.Z, B.Row_Y.Z, B.Row_Z.Z));",
        ]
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
            if godot != "Basis" and types.is_pod(godot) and len(arguments) == len(member_types) and all(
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
            result_ty = types.resolve(godot)
            result.append(self.nativize(
                f"{godot} ({' ; '.join(argument_types)})", subprogram, comment(doc(constructor.get("description")), 3),
                lines, typed, result_ty,
                rotation=ROTATION_ARGUMENTS.get((godot, godot)) if argument_types == ["Basis"] else None))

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
            if not vararg:
                full_typed = ([("Self", types.resolve(godot))] if not is_static else []) + typed
                result.append(self.nativize(
                    f"{godot}.{method['name']}", subprogram, comment(doc(method.get("description")), 3), lines,
                    full_typed, result_ty, rotation=ROTATION_ARGUMENTS.get((godot, method["name"]))))
            else:
                result.append((comment(doc(method.get("description")), 3) + subprogram.declaration(), lines))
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
            result.append(self.nativize(f"{left_godot} {operator['name']} {right_godot or ''}".rstrip(), subprogram,
                                        [], lines, typed, result_ty))
        return result

    # -- global scope -------------------------------------------------------------------------------------------------

    def global_scope(self):
        visible, body = [], []
        scope = Scope()
        for constant in self.api["global_constants"]:
            if scope.add_object(constant["name"]):
                visible += comment(doc(constant.get("description")), 3)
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
            visible += comment(doc(function.get("description")), 3)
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

        visible += comment(doc(item.get("brief_description")), 3)
        if item.get("description"):
            visible += comment([""] + doc(item["description"]), 3)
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
                visible += comment(doc(constant.get("description")), 3)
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

        # A getter or setter without its own description gets its property's.
        property_docs = {}
        for item_property in item.get("properties", []):
            for accessor in (item_property.get("getter"), item_property.get("setter")):
                if accessor and item_property.get("description"):
                    property_docs.setdefault(accessor, item_property["description"])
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
            description = doc(method.get("description") or property_docs.get(method["name"]))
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
        spec_text = code_text(visible)
        spec_withs, limited = set(), set()
        for unit in set(re.findall(r"\b(Godot\.\w+)\.", spec_text)) - {package, "Godot.Runtime"}:
            if unit in ancestor_packages or unit in ("Godot.Global_Scope", "Godot.Signals", "Godot.Callables",
                                                     "Godot.Properties"):
                spec_withs.add(unit)
            else:
                limited.add(unit)
        body_text = code_text(body)
        withs = (set(re.findall(r"\b(Godot\.\w+)\.", body_text)) | {"Godot.Runtime"}) - {package}
        spec_lines = header("extension_api.json")
        if "is new Godot.Classes" in spec_text:
            spec_withs.add("Godot.Classes")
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
        body_lines += [f"with {unit};" for unit in sorted(set(re.findall(r"\bGodot\.Virtuals\.\w+", "\n".join(body))))] + [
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
                    "add_static_method", "property", "read_only_property", "shared", "is_abstract", "is_virtual",
                    "icon", "image", "revert_property", "validate_property", "get_property", "set_property",
                    "property_list",
                    "add_constant", "add_group", "add_subgroup", "add_editor_plugin", "enumeration", "group",
                    "subgroup"}
        reserved |= {f"{kind}_{n}" for kind in ("function", "procedure", "signal", "script_procedure",
                                                "script_function") for n in range(MAX_TYPED_ARGUMENTS + 1)}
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
            "      --  The class options and object callbacks below are documented in Godot.Classes.",
            "      Is_Abstract : Boolean := False;",
            "      Is_Virtual : Boolean := False;",
            "      Icon : Standard.String := \"\";",
            "      Image : access function (Self : Extended) return Standard.String := null;",
            "      Revert_Property : access function",
            "        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;",
            "      Validate_Property : access procedure",
            "        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)",
            "        := null;",
            "      Get_Property : access function",
            "        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;",
            "      Set_Property : access function",
            "        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;",
            "      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;",
        ]
        for formal, owner, method in formals:
            parameters, typed, result_ty = self.virtual_profile(owner, method, "Extended")
            # In full in the class that declares it; elsewhere the first paragraph, since these formals repeat in
            # every class derived from it.
            text = doc(method.get("description"))
            if owner != godot and text:
                text = [text[0] + f" (Godot's {method['name']}; in full: Godot.{type_name(owner)}.Extension)"]
            spec += comment(text, 6)
            spec.append(f"      {formal} :")
            spec += self.access_profile(parameters, result_ty, 8)
            spec[-1] += " := null;"
        shared_profiles = [
            "      --  Methods, properties and signals: see Godot.Classes, which documents them.",
            "      procedure Add_Signal",
            "        (Signal    : Standard.String;",
            "         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;",
            "      subtype Method is Shared.Method;",
            "      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable",
            "        renames Shared.To_Callable;",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;",
            "      subtype Function_Method is Shared.Function_Method;",
            "      procedure Add_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Function_Method;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Procedure_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;",
            "      procedure Add_Static_Method",
            "        (Method_Name : Standard.String;",
            "         Call        : not null Godot.Callables.Function_Access;",
            "         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;",
            "         Result      : Godot.Variant_Type := Godot.TYPE_NIL;",
            "         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;",
            "      subtype Getter is Shared.Getter;",
            "      subtype Setter is Shared.Setter;",
            "      procedure Add_Property",
            "        (Property    : Standard.String;",
            "         Kind        : Godot.Variant_Type;",
            "         Get         : not null Getter;",
            "         Set         : Setter := null;",
            "         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;",
            "         Hint_String : Standard.String := \"\";",
            "         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)",
            "        renames Shared.Add_Property;",
            "      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;",
        ]
        shared_profiles += [
            "      procedure Add_Constant",
            "        (Constant_Name : Standard.String;",
            "         Value         : Long_Long_Integer;",
            "         Enum_Name     : Standard.String := \"\";",
            "         Bitfield      : Boolean := False) renames Shared.Add_Constant;",
            "      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := \"\")",
            "        renames Shared.Add_Group;",
            "      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := \"\")",
            "        renames Shared.Add_Subgroup;",
            "      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;",
        ]
        shared_profiles += [
            "",
            "      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).",
            "      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "      package Integers is new Shared.Typed",
            "        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "      package Strings is new Shared.Typed",
            "        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "      package Vector2s is new Shared.Typed",
            "        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "      package Vector3s is new Shared.Typed",
            "        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);",
            "",
        ]
        shared_profiles += [f"      generic package {unit} renames Shared.{unit};" for unit in
                            ["Property", "Read_Only_Property", "Indexed_Property", "Typed", "Enumeration", "Group",
                             "Subgroup"]
                            + [f"{kind}_{n}" for kind in ("Function", "Procedure", "Signal", "Script_Procedure",
                                                          "Script_Function")
                               for n in range(MAX_TYPED_ARGUMENTS + 1)]]
        spec += [
            "   package Extension is",
            "",
            "      package Shared is new Godot.Classes",
            f"        (Extended, Name, \"{godot}\", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,",
            "         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);",
            "",
            "      --  Make the class known to Godot, with the overrides given and every method, property and signal",
            "      --  instantiated so far.",
            "      procedure Register;",
            "",
        ] + shared_profiles + [
            "",
            "   end Extension;",
            "",
        ]
        body = ["   package body Extension is", ""]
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
        body += ["", "      procedure Register is", "      begin", "         Shared.Start_Class;"]
        for formal, owner, method in formals:
            body += [f"         if {formal} /= null then",
                     f"            Shared.Add_Virtual (\"{method['name']}\", {formal}_Thunk'Unrestricted_Access);",
                     "         end if;"]
        body += ["         Shared.Finish_Class;", "      end Register;", "", "   end Extension;", ""]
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
