--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.JSON is

   --  Helper class for creating and parsing JSON data.
   --
   --  The JSON class enables all data types to be converted to and from a JSON string. This is useful for
   --  serializing data, e.g. to save to a file or send over the network.
   --  Stringify is used to convert any data type into a JSON string.
   --  Parse is used to convert any existing JSON data into a Variant that can be used within Godot. If
   --  successfully parsed, use data to retrieve the Variant, and use @GlobalScope.Typeof to check if the
   --  Variant's type is what you expect. JSON Objects are converted into a Dictionary, but JSON data can be used
   --  to store Arrays, numbers, Strings and even just a boolean.
   --
   --    var data_to_send = ["a", "b", "c"]
   --    var json_string = JSON.stringify(data_to_send)
   --    # Save data
   --    # ...
   --    # Retrieve data
   --    var json = JSON.new()
   --    var error = json.parse(json_string)
   --    if error == OK:
   --        var data_received = json.data
   --        if typeof(data_received) == TYPE_ARRAY:
   --            print(data_received) # Prints the array.
   --        else:
   --            print("Unexpected data")
   --    else:
   --        print("JSON Parse Error: ", json.get_error_message(), " in ", json_string, " at line ", json.get_error_line
   --  ())
   --
   --  Alternatively, you can parse strings using the static Parse_String method, but it doesn't handle errors.
   --
   --    var data = JSON.parse_string(json_string) # Returns null if parsing failed.
   --
   --  Note: Both parse methods do not fully comply with the JSON specification:
   --  - Trailing commas in arrays or objects are ignored, instead of causing a parser error.
   --  - New line and tab characters are accepted in string literals, and are treated like their corresponding
   --  escape sequences \n and \t.
   --  - Numbers are parsed using String.To_Float which is generally more lax than the JSON specification.
   --  - Certain errors, such as invalid Unicode sequences, do not cause a parser error. Instead, the string is
   --  cleaned up and an error is logged to the console.
   type JSON is new Godot.Resource.Resource with null record;

   --  A new JSON, like JSON.new () in GDScript.
   function Create return JSON'Class;

   --  Converts a Variant var to JSON text and returns the result. Useful for serializing data to store or send
   --  over the network.
   --  If Sort_Keys is true, the keys of any Dictionarys are sorted alphabetically when converting to JSON. If
   --  Full_Precision is true, when stringifying floats, the unreliable digits are stringified in addition to the
   --  reliable digits to guarantee exact decoding.
   --  Note: The JSON specification does not define integer or float types, but only a number type. Therefore,
   --  converting a Variant to JSON text will convert all numerical values to float types.
   --  The Indent parameter controls if and how something is indented; its contents will be used where there
   --  should be an indent in the output. Even spaces like " " will work. \t and \n can also be used for a tab
   --  indent, or to make a newline for each indent respectively. If set to an empty string, the JSON will be on
   --  a single line with no spacing, which allows for smaller file sizes.
   --  Warning: Non-finite numbers are not supported in JSON. Any occurrences of @GDScript.INF will be replaced
   --  with 1e99999, and negative @GDScript.INF will be replaced with -1e99999, but they will be interpreted
   --  correctly as infinity by most JSON parsers. @GDScript.NAN will be replaced with null, and it will not be
   --  interpreted as NaN in JSON parsers. If you expect non-finite numbers, consider passing your data through
   --  From_Native first.
   --  Example output:
   --
   --    ## JSON.stringify(my_dictionary, "", false)
   --    {"name":"my_dictionary","version":"1.0.0","entities":[{"name":"entity_0","value":"value_0"},{"name":"entity_1",
   --  "value":"value_1"}]}
   --
   --    ## JSON.stringify(my_dictionary, "\t", false)
   --    {
   --        "name": "my_dictionary",
   --        "version": "1.0.0",
   --        "entities": [
   --            {
   --                "name": "entity_0",
   --                "value": "value_0"
   --            },
   --            {
   --                "name": "entity_1",
   --                "value": "value_1"
   --            }
   --        ]
   --    }
   --
   --    ## JSON.stringify(my_dictionary, "...", false)
   --    {
   --    ..."name": "my_dictionary",
   --    ..."version": "1.0.0",
   --    ..."entities": [
   --    ......{
   --    ........."name": "entity_0",
   --    ........."value": "value_0"
   --    ......},
   --    ......{
   --    ........."name": "entity_1",
   --    ........."value": "value_1"
   --    ......}
   --    ...]
   --    }
   function Stringify
     (Data           : Godot.Variant;
      Indent         : Godot.GString := "";
      Sort_Keys      : Boolean := True;
      Full_Precision : Boolean := False) return Godot.GString;

   --  Attempts to parse the Json_String provided and returns the parsed data. Returns null if parse failed.
   function Parse_String (Json_String : Godot.GString) return Godot.Variant;

   --  Attempts to parse the Json_Text provided.
   --  Returns an Error. If the parse was successful, it returns OK and the result can be retrieved using data.
   --  If unsuccessful, use Get_Error_Line and Get_Error_Message to identify the source of the failure.
   --  Non-static variant of Parse_String, if you want custom error handling.
   --  The optional Keep_Text argument instructs the parser to keep a copy of the original text. This text can be
   --  obtained later by using the Get_Parsed_Text function and is used when saving the resource (instead of
   --  generating new text from data).
   function Parse
     (Self      : Godot.JSON.JSON;
      Json_Text : Godot.GString;
      Keep_Text : Boolean := False) return Godot.Global_Scope.Error;

   --  Parse, raising Godot_Error unless the result is OK.
   procedure Parse
     (Self      : Godot.JSON.JSON;
      Json_Text : Godot.GString;
      Keep_Text : Boolean := False);

   --  Contains the parsed JSON data in Variant form.
   function Get_Data (Self : Godot.JSON.JSON) return Godot.Variant;

   --  Contains the parsed JSON data in Variant form.
   procedure Set_Data (Self : Godot.JSON.JSON; Data : Godot.Variant);

   --  Return the text parsed by Parse (requires passing keep_text to Parse).
   function Get_Parsed_Text (Self : Godot.JSON.JSON) return Godot.GString;

   --  Returns 0 if the last call to Parse was successful, or the line number where the parse failed.
   function Get_Error_Line (Self : Godot.JSON.JSON) return Integer;

   --  Returns an empty string if the last call to Parse was successful, or the error message if it failed.
   function Get_Error_Message (Self : Godot.JSON.JSON) return Godot.GString;

   --  Converts a native engine type to a JSON-compliant value.
   --  By default, objects are ignored for security reasons, unless Full_Objects is true.
   --  You can convert a native value to a JSON string like this:
   --
   --    func encode_data(value, full_objects = false):
   --        return JSON.stringify(JSON.from_native(value, full_objects))
   function From_Native (Variant_Value : Godot.Variant; Full_Objects : Boolean := False) return Godot.Variant;

   --  Converts a JSON-compliant value that was created with From_Native back to native engine types.
   --  By default, objects are ignored for security reasons, unless Allow_Objects is true.
   --  You can convert a JSON string back to a native value like this:
   --
   --    func decode_data(string, allow_objects = false):
   --        return JSON.to_native(JSON.parse_string(string), allow_objects)
   function To_Native (Json : Godot.Variant; Allow_Objects : Boolean := False) return Godot.Variant;

   --  Make Extended, an Ada type derived from JSON, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.JSON.JSON with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "JSON", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.JSON;
