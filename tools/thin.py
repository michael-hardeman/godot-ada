"""Layer 1: Godot.Thin, from gdextension_interface.json.

Names stay exactly as in the C header so the spec can be read next to the Godot docs and the header.
"""

import re

from ada import LINE_LENGTH, GeneratorError, comment, header, safe

SCALARS = {
    "int8_t": "Interfaces.Integer_8",
    "int16_t": "Interfaces.Integer_16",
    "int32_t": "Interfaces.Integer_32",
    "int64_t": "Interfaces.Integer_64",
    "uint8_t": "Interfaces.Unsigned_8",
    "uint16_t": "Interfaces.Unsigned_16",
    "uint32_t": "Interfaces.Unsigned_32",
    "uint64_t": "Interfaces.Unsigned_64",
    "size_t": "Interfaces.C.size_t",
    "float": "Interfaces.C.C_float",
    "double": "Interfaces.C.double",
    "char": "Interfaces.C.char",
    "char16_t": "Interfaces.C.char16_t",
    "char32_t": "Interfaces.C.char32_t",
    "wchar_t": "Interfaces.C.wchar_t",
}

FORMAT_VERSION = 1


def version_tuple(text):
    return tuple(int(part) for part in text.split("."))


class Thin:
    def __init__(self, interface, godot_version, minimum_version):
        if interface.get("format_version") != FORMAT_VERSION:
            raise GeneratorError(f"gdextension_interface.json format_version {interface.get('format_version')}, "
                                 f"generator knows {FORMAT_VERSION}")
        self.interface = interface
        self.godot_version = godot_version
        self.minimum = version_tuple(minimum_version)
        self.minimum_text = minimum_version
        self.declared = set()

    # -- C type spellings -------------------------------------------------------------------------------------------

    def ada_type(self, spelling):
        """Map a C type spelling (`const T*`, `T`, `char32_t*`) to an Ada subtype mark or anonymous access."""
        match = re.fullmatch(r"(const\s+)?([A-Za-z_][A-Za-z0-9_]*)\s*(\**)", spelling.strip())
        if not match:
            raise GeneratorError(f"unknown C type spelling: {spelling!r}")
        is_const, base, stars = bool(match.group(1)), match.group(2), len(match.group(3))
        if stars == 0:
            if is_const:
                raise GeneratorError(f"const by-value type: {spelling!r}")
            return self.base(base)
        if stars > 1:
            raise GeneratorError(f"pointer to pointer: {spelling!r}")
        if base == "void":
            return "System.Address"
        if base == "char" and is_const:
            return "Interfaces.C.Strings.chars_ptr"
        return ("access constant " if is_const else "access ") + self.base(base)

    def base(self, name):
        if name in SCALARS:
            return SCALARS[name]
        if name in self.declared:
            return name
        raise GeneratorError(f"type used before it is declared, or unknown: {name!r}")

    # -- declarations -------------------------------------------------------------------------------------------------

    def parameters(self, arguments, indent):
        """Ada formal part, one parameter per line. Unnamed C parameters become Arg_1, Arg_2..."""
        if not arguments:
            return []
        names = [safe(argument.get("name") or f"Arg_{index}") for index, argument in enumerate(arguments, 1)]
        width = max(len(name) for name in names)
        pad = " " * indent
        lines = []
        for index, (name, argument) in enumerate(zip(names, arguments)):
            last = index == len(arguments) - 1
            lines.append(f"{pad}{'(' if index == 0 else ' '}{name.ljust(width)} : {self.ada_type(argument['type'])}"
                         f"{')' if last else ';'}")
        return lines

    def profile(self, keyword_indent, arguments, return_value):
        """`access procedure (...)` or `access function (...) return T` lines."""
        returns = None
        if return_value and return_value["type"] != "void":
            returns = self.ada_type(return_value["type"])
        lines = [" " * keyword_indent + ("access function" if returns else "access procedure")]
        lines += self.parameters(arguments, keyword_indent + 2)
        if returns:
            lines.append(" " * (keyword_indent + 2) + f"return {returns}")
        return lines

    def declare(self, item):
        kind, name = item["kind"], item["name"]
        lines = comment(item.get("description"), 3)
        if "deprecated" in item:
            lines += comment([f"Deprecated since {item['deprecated'].get('since', '?')}."], 3)
        if kind == "enum":
            parent = "Interfaces.C.unsigned" if item.get("is_bitfield") else "Interfaces.C.int"
            lines.append(f"   type {name} is new {parent};")
            self.declared.add(name)
            values = item["values"]
            width = max(len(value["name"]) for value in values)
            for value in values:
                lines += comment(value.get("description"), 3)
                lines.append(f"   {value['name'].ljust(width)} : constant {name} := {value['value']};")
        elif kind == "handle":
            lines.append(f"   type {name} is new System.Address;")
            self.declared.add(name)
        elif kind == "alias":
            target = self.base(item["type"])
            lines.append(f"   subtype {name} is {target};")
            self.declared.add(name)
        elif kind == "struct":
            self.declared.add(name)
            members = item["members"]
            names = [safe(member["name"]) for member in members]
            width = max(len(member) for member in names)
            lines.append(f"   type {name} is record")
            for member_name, member in zip(names, members):
                lines += comment(member.get("description"), 6)
                lines.append(f"      {member_name.ljust(width)} : {self.ada_type(member['type'])};")
            lines += ["   end record", "     with Convention => C;"]
        elif kind == "function":
            profile = self.profile(5, item.get("arguments"), item.get("return_value"))
            lines.append(f"   type {name} is")
            lines += profile + ["     with Convention => C;"]
            self.declared.add(name)
        else:
            raise GeneratorError(f"unknown type kind {kind!r} for {name}")
        return lines + [""]

    @staticmethod
    def function_type_name(name):
        return "GDExtensionInterface" + "".join(part.capitalize() for part in name.split("_"))

    def functions(self):
        """Interface functions the generator emits: every function not deprecated."""
        return [function for function in self.interface["interface"] if "deprecated" not in function]

    def required(self, function):
        return version_tuple(function["since"]) <= self.minimum

    # -- files --------------------------------------------------------------------------------------------------------

    def spec(self):
        lines = header("gdextension_interface.json")
        lines += [
            "with System;",
            "with Interfaces.C.Strings;",
            "",
            "--  The GDExtension C interface, one for one. Names match gdextension_interface.h.",
            "--  Interface functions are access-to-subprogram variables; Load fills them from the engine.",
            "package Godot.Thin is",
            "",
            f'   GENERATED_FROM_GODOT : constant String := "{self.godot_version}";',
            f'   MINIMUM_GODOT        : constant String := "{self.minimum_text}";',
            "",
        ]
        for item in self.interface["types"]:
            lines += self.declare(item)

        lines += ["   " + "-" * 70, "   --  Interface functions", "   " + "-" * 70, ""]
        for function in self.functions():
            type_name = self.function_type_name(function["name"])
            if type_name in self.declared:
                raise GeneratorError(f"interface type name collides with a declared type: {type_name}")
            lines += comment(function.get("description"), 3)
            for argument in function.get("arguments", []):
                if argument.get("description"):
                    lines += comment([f"{argument['name']}: " + " ".join(argument["description"])], 3)
            if function.get("return_value", {}).get("description"):
                lines += comment(["Returns: " + " ".join(function["return_value"]["description"])], 3)
            since = function["since"]
            lines += comment([f"Since {since}." + ("" if self.required(function)
                                                     else " May be null on engines older than that.")], 3)
            profile = self.profile(5, function.get("arguments"), function.get("return_value"))
            lines.append(f"   type {type_name} is")
            lines += profile + ["     with Convention => C;"]
            variable = f"   {function['name']} : {type_name};"
            lines.append(variable if len(variable) <= LINE_LENGTH else f"   {function['name']} :\n     {type_name};")
            lines.append("")
        lines += [
            "   --  Fill every interface function above from the engine.",
            "   --  Returns the names of required functions (since <= MINIMUM_GODOT) the engine does not have, separated",
            "   --  by spaces, or an empty string when all were found.",
            "   function Load (Get_Proc_Address : GDExtensionInterfaceGetProcAddress) return String;",
            "",
            "end Godot.Thin;",
        ]
        return lines

    def body(self):
        lines = header("gdextension_interface.json")
        lines += [
            "with Ada.Strings.Unbounded;",
            "with Ada.Unchecked_Conversion;",
            "",
            "package body Godot.Thin is",
            "",
            "   function Load (Get_Proc_Address : GDExtensionInterfaceGetProcAddress) return String is",
            "",
            "      Missing : Ada.Strings.Unbounded.Unbounded_String;",
            "",
            "      generic",
            "         type Function_Access is private;",
            "      procedure Bind (Target : out Function_Access; Name : String; Required : Boolean);",
            "",
            "      procedure Bind (Target : out Function_Access; Name : String; Required : Boolean) is",
            "         function Convert is new Ada.Unchecked_Conversion",
            "           (Source => GDExtensionInterfaceFunctionPtr, Target => Function_Access);",
            "         C_Name : aliased Interfaces.C.char_array := Interfaces.C.To_C (Name);",
            "         Found  : constant GDExtensionInterfaceFunctionPtr :=",
            "           Get_Proc_Address (Interfaces.C.Strings.To_Chars_Ptr (C_Name'Unchecked_Access));",
            "      begin",
            "         Target := Convert (Found);",
            "         if Found = null and then Required then",
            "            if Ada.Strings.Unbounded.Length (Missing) > 0 then",
            "               Ada.Strings.Unbounded.Append (Missing, ' ');",
            "            end if;",
            "            Ada.Strings.Unbounded.Append (Missing, Name);",
            "         end if;",
            "      end Bind;",
            "",
        ]
        for function in self.functions():
            type_name = self.function_type_name(function["name"])
            lines.append(f"      procedure Bind_{function['name']} is new Bind")
            lines.append(f"        ({type_name});")
        lines += ["", "   begin"]
        for function in self.functions():
            name = function["name"]
            call = f'      Bind_{name} ({name}, "{name}", Required => {self.required(function)});'
            if len(call) > LINE_LENGTH:
                call = (f'      Bind_{name}\n        ({name},\n         "{name}",\n'
                        f'         Required => {self.required(function)});')
            lines.append(call)
        lines += [
            "      return Ada.Strings.Unbounded.To_String (Missing);",
            "   end Load;",
            "",
            "end Godot.Thin;",
        ]
        return lines
