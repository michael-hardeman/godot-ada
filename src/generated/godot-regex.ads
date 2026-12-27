--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.RegExMatch;

package Godot.RegEx is

   --  Class for searching text for patterns using regular expressions.
   --
   --  A regular expression (or regex) is a compact language that can be used to recognize strings that follow a
   --  specific pattern, such as URLs, email addresses, complete sentences, etc. For example, a regex of ab[0-9]
   --  would find any string that is ab followed by any number from 0 to 9. For a more in-depth look, you can
   --  easily find various tutorials and detailed explanations on the Internet.
   --  To begin, the RegEx object needs to be compiled with the search pattern using Compile before it can be
   --  used. Alternatively, the static method Create_From_String can be used to create and compile a RegEx object
   --  in a single method call.
   --
   --    var regex = RegEx.new()
   --    regex.compile("\\w-(\\d+)")
   --    # Shorthand to create and compile a regex (used in the examples below):
   --    var regex2 = RegEx.create_from_string("\\w-(\\d+)")
   --
   --  The search pattern must be escaped first for GDScript before it is escaped for the expression. For
   --  example, compile("\\d+") would be read by RegEx as \d+. Similarly, compile("\"(?:\\\\.|[^\"])*\"") would
   --  be read as "(?:\\.|[^"])*". In GDScript, you can also use raw string literals (r-strings). For example,
   --  compile(r'"(?:\\.|[^"])*"') would be read the same.
   --  Using Search, you can find the pattern within the given text. If a pattern is found, RegExMatch is
   --  returned and you can retrieve details of the results using methods such as RegExMatch.Get_String and
   --  RegExMatch.Get_Start.
   --
   --    var regex = RegEx.create_from_string("\\w-(\\d+)")
   --    var result = regex.search("abc n-0123")
   --    if result:
   --        print(result.get_string()) # Prints "n-0123"
   --
   --  The results of capturing groups () can be retrieved by passing the group number to the various methods in
   --  RegExMatch. Group 0 is the default and will always refer to the entire pattern. In the above example,
   --  calling result.get_string(1) would give you 0123.
   --  This version of RegEx also supports named capturing groups, and the names can be used to retrieve the
   --  results. If two or more groups have the same name, the name would only refer to the first one with a
   --  match.
   --
   --    var regex = RegEx.create_from_string("d(?<digit>[0-9]+)|x(?<digit>[0-9a-f]+)")
   --    var result = regex.search("the number is x2f")
   --    if result:
   --        print(result.get_string("digit")) # Prints "2f"
   --
   --  If you need to process multiple results, Search_All generates a list of all non-overlapping results. This
   --  can be combined with a for loop for convenience.
   --
   --    # Prints "01 03 0 3f 42"
   --    for result in regex.search_all("d01, d03, d0c, x3f and x42"):
   --        print(result.get_string("digit"))
   --
   --  Example: Split a string using a RegEx:
   --
   --    var regex = RegEx.create_from_string("\\S+") # Negated whitespace character class.
   --    var results = []
   --    for result in regex.search_all("One  Two \n\tThree"):
   --        results.push_back(result.get_string())
   --    print(results) # Prints ["One", "Two", "Three"]
   --
   --  Note: Godot's regex implementation is based on the PCRE2 (https://pcre2project.github.io/pcre2/) library.
   --  You can view the full pattern reference here (https://pcre2project.github.io/pcre2/doc/pcre2pattern/).
   --  Tip: You can use Regexr (https://regexr.com/) to test regular expressions online.
   type RegEx is new Godot.RefCounted.RefCounted with null record;

   --  A new RegEx, like RegEx.new () in GDScript.
   function Create return RegEx'Class;

   --  Creates and compiles a new RegEx object. See also Compile.
   function Create_From_String (Pattern : Godot.GString; Show_Error : Boolean := True) return Godot.RegEx.RegEx'Class;

   --  This method resets the state of the object, as if it was freshly created. Namely, it unassigns the regular
   --  expression of this object.
   procedure Clear (Self : Godot.RegEx.RegEx);

   --  Compiles and assign the search pattern to use. Returns OK if the compilation is successful. If compilation
   --  fails, returns FAILED and when Show_Error is true, details are printed to standard output.
   function Compile
     (Self       : Godot.RegEx.RegEx;
      Pattern    : Godot.GString;
      Show_Error : Boolean := True) return Godot.Global_Scope.Error;

   --  Compile, raising Godot_Error unless the result is OK.
   procedure Compile
     (Self       : Godot.RegEx.RegEx;
      Pattern    : Godot.GString;
      Show_Error : Boolean := True);

   --  Searches the text for the compiled pattern. Returns a RegExMatch container of the first matching result if
   --  found, otherwise null.
   --  The region to search within can be specified with Offset and End_Value. This is useful when searching for
   --  another match in the same Subject by calling this method again after a previous success. Note that setting
   --  these parameters differs from passing over a shortened string. For example, the start anchor ^ is not
   --  affected by Offset, and the character before Offset will be checked for the word boundary \b.
   function Search
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.RegExMatch.RegExMatch'Class;

   --  Searches the text for the compiled pattern. Returns an array of RegExMatch containers for each
   --  non-overlapping result. If no results were found, an empty array is returned instead.
   --  The region to search within can be specified with Offset and End_Value. This is useful when searching for
   --  another match in the same Subject by calling this method again after a previous success. Note that setting
   --  these parameters differs from passing over a shortened string. For example, the start anchor ^ is not
   --  affected by Offset, and the character before Offset will be checked for the word boundary \b.
   --  Godot types: the result is Array[RegExMatch].
   function Search_All
     (Self      : Godot.RegEx.RegEx;
      Subject   : Godot.GString;
      Offset    : Integer := 0;
      End_Value : Integer := -1) return Godot.GArray;

   --  Searches the text for the compiled pattern and replaces it with the specified string. Escapes and
   --  backreferences such as $1 and $name are expanded and resolved. By default, only the first instance is
   --  replaced, but it can be changed for all instances (global replacement).
   --  The region to search within can be specified with Offset and End_Value. This is useful when searching for
   --  another match in the same Subject by calling this method again after a previous success. Note that setting
   --  these parameters differs from passing over a shortened string. For example, the start anchor ^ is not
   --  affected by Offset, and the character before Offset will be checked for the word boundary \b.
   function Sub
     (Self        : Godot.RegEx.RegEx;
      Subject     : Godot.GString;
      Replacement : Godot.GString;
      All_Value   : Boolean := False;
      Offset      : Integer := 0;
      End_Value   : Integer := -1) return Godot.GString;

   --  Returns whether this object has a valid search pattern assigned.
   function Is_Valid (Self : Godot.RegEx.RegEx) return Boolean;

   --  Returns the original search pattern that was compiled.
   function Get_Pattern (Self : Godot.RegEx.RegEx) return Godot.GString;

   --  Returns the number of capturing groups in compiled pattern.
   function Get_Group_Count (Self : Godot.RegEx.RegEx) return Integer;

   --  Returns an array of names of named capturing groups in the compiled pattern. They are ordered by
   --  appearance.
   function Get_Names (Self : Godot.RegEx.RegEx) return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from RegEx, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RegEx.RegEx with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "RegEx", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RegEx;
