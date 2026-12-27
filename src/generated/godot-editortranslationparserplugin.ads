--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.EditorTranslationParserPlugin is

   --  Plugin for adding custom parsers to extract strings that are to be translated from custom files (.csv,
   --  .json etc.).
   --
   --  EditorTranslationParserPlugin is invoked when a file is being parsed to extract strings that require
   --  translation. To define the parsing and string extraction logic, override the Parse_File method in script.
   --  The return value should be an Array of PackedStringArrays, one for each extracted translatable string.
   --  Each entry should contain [msgid, msgctxt, msgid_plural, comment, source_line], where all except msgid are
   --  optional. Empty strings will be ignored.
   --  The extracted strings will be written into a translation template file selected by user under "Template
   --  Generation" in "Localization" tab in "Project Settings" menu.
   --  Below shows an example of a custom parser that extracts strings from a CSV file to write into a template.
   --
   --    @tool
   --    extends EditorTranslationParserPlugin
   --
   --    func _parse_file(path):
   --        var ret: Array[PackedStringArray] = []
   --        var file = FileAccess.open(path, FileAccess.READ)
   --        var text = file.get_as_text()
   --        var split_strs = text.split(",", false)
   --        for s in split_strs:
   --            ret.append(PackedStringArray([s]))
   --            #print("Extracted string: " + s)
   --
   --        return ret
   --
   --    func _get_recognized_extensions():
   --        return ["csv"]
   --
   --  To add a translatable string associated with a context, plural, comment, or source line:
   --
   --    # This will add a message with msgid "Test 1", msgctxt "context", msgid_plural "test 1 plurals", comment "test 
   --  1 comment", and source line "7".
   --    ret.append(PackedStringArray(["Test 1", "context", "test 1 plurals", "test 1 comment", "7"]))
   --    # This will add a message with msgid "A test without context" and msgid_plural "plurals".
   --    ret.append(PackedStringArray(["A test without context", "", "plurals"]))
   --    # This will add a message with msgid "Only with context" and msgctxt "a friendly context".
   --    ret.append(PackedStringArray(["Only with context", "a friendly context"]))
   --
   --  Note: If you override parsing logic for standard script types (GDScript, C#, etc.), it would be better to
   --  load the path argument using ResourceLoader.Load. This is because built-in scripts are loaded as Resource
   --  type, not FileAccess type. For example:
   --
   --    func _parse_file(path):
   --        var res = ResourceLoader.load(path, "Script")
   --        var text = res.source_code
   --        # Parsing logic.
   --
   --    func _get_recognized_extensions():
   --        return ["gd"]
   --
   --  Alternatively, the plugin can directly modify the final list of strings, by implementing
   --  Customize_Strings.
   --  To use EditorTranslationParserPlugin, register it using the EditorPlugin.Add_Translation_Parser_Plugin
   --  method first.
   type EditorTranslationParserPlugin is new Godot.RefCounted.RefCounted with null record;

   --  A new EditorTranslationParserPlugin, like EditorTranslationParserPlugin.new () in GDScript.
   function Create return EditorTranslationParserPlugin'Class;

   --  Make Extended, an Ada type derived from EditorTranslationParserPlugin, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorTranslationParserPlugin.EditorTranslationParserPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to define a custom parsing logic to extract the translatable strings.
      Parse_File :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.GArray := null;
      --  Gets the list of file extensions to associate with this parser, e.g. ["csv"].
      Get_Recognized_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called after parsing all files. You can modify the Strings array to add or remove entries from the
      --  final list of strings, then return it after modifications. Each entry is a PackedStringArray like
      --  explained in the EditorTranslationParserPlugin's description.
      --
      --    @tool
      --    extends EditorTranslationParserPlugin
      --
      --    func _customize_strings(strings):
      --        # Add new string.
      --        strings.append(["Test 1", "context", "test 1 plurals", "test 1 comment"])
      --
      --        # Remove all strings that begin with $.
      --        strings = strings.filter(func(s): return not s[0].begins_with("$"))
      --
      --        return strings
      Customize_Strings :
        access function
          (Self    : in out Extended;
           Strings : Godot.GArray)
          return Godot.GArray := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "EditorTranslationParserPlugin", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon,
          Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorTranslationParserPlugin;
