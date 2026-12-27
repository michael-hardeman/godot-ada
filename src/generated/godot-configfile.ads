--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.ConfigFile is

   --  Helper class to handle INI-style files.
   --
   --  This helper class can be used to store Variant values on the filesystem using INI-style formatting. The
   --  stored values are identified by a section and a key:
   --
   --    [section]
   --    some_key=42
   --    string_example="Hello World3D!"
   --    a_vector=Vector3(1, 0, 2)
   --
   --  The stored data can be saved to or parsed from a file, though ConfigFile objects can also be used directly
   --  without accessing the filesystem.
   --  The following example shows how to create a simple ConfigFile and save it on disc:
   --
   --    # Create new ConfigFile object.
   --    var config = ConfigFile.new()
   --
   --    # Store some values.
   --    config.set_value("Player1", "player_name", "Steve")
   --    config.set_value("Player1", "best_score", 10)
   --    config.set_value("Player2", "player_name", "V3geta")
   --    config.set_value("Player2", "best_score", 9001)
   --
   --    # Save it to a file (overwrite if already exists).
   --    config.save("user://scores.cfg")
   --
   --  This example shows how the above file could be loaded:
   --
   --    var score_data = {}
   --    var config = ConfigFile.new()
   --
   --    # Load data from a file.
   --    var err = config.load("user://scores.cfg")
   --
   --    # If the file didn't load, ignore it.
   --    if err != OK:
   --        return
   --
   --    # Iterate over all sections.
   --    for player in config.get_sections():
   --        # Fetch the data for each section.
   --        var player_name = config.get_value(player, "player_name")
   --        var player_score = config.get_value(player, "best_score")
   --        score_data[player_name] = player_score
   --
   --  Any operation that mutates the ConfigFile such as Set_Value, Clear, or Erase_Section, only changes what is
   --  loaded in memory. If you want to write the change to a file, you have to save the changes with Save,
   --  Save_Encrypted, or Save_Encrypted_Pass.
   --  Keep in mind that section and property names can't contain spaces. Anything after a space will be ignored
   --  on save and on load.
   --  ConfigFiles can also contain manually written comment lines starting with a semicolon (;). Those lines
   --  will be ignored when parsing the file. Note that comments will be lost when saving the ConfigFile. This
   --  can still be useful for dedicated server configuration files, which are typically never overwritten
   --  without explicit user action.
   --  Note: The file extension given to a ConfigFile does not have any impact on its formatting or behavior. By
   --  convention, the .cfg extension is used here, but any other extension such as .ini is also valid. Since
   --  neither .cfg nor .ini are standardized, Godot's ConfigFile formatting may differ from files written by
   --  other programs.
   type ConfigFile is new Godot.RefCounted.RefCounted with null record;

   --  A new ConfigFile, like ConfigFile.new () in GDScript.
   function Create return ConfigFile'Class;

   --  Assigns a value to the specified key of the specified section. If either the section or the key do not
   --  exist, they are created. Passing a null value deletes the specified key if it exists, and deletes the
   --  section if it ends up empty once the key has been removed.
   procedure Set_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Value   : Godot.Variant);

   --  Returns the current value for the specified section and key. If either the section or the key do not
   --  exist, the method returns the fallback Default value. If Default is not specified or set to null, an error
   --  is also raised.
   function Get_Value
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString;
      Default : Godot.Variant := Godot.NIL) return Godot.Variant;

   --  Returns true if the specified section exists.
   function Has_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString) return Boolean;

   --  Returns true if the specified section-key pair exists.
   function Has_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString) return Boolean;

   --  Returns an array of all defined section identifiers.
   function Get_Sections (Self : Godot.ConfigFile.ConfigFile) return Godot.PackedStringArray;

   --  Returns an array of all defined key identifiers in the specified section. Raises an error and returns an
   --  empty array if the section does not exist.
   function Get_Section_Keys
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString) return Godot.PackedStringArray;

   --  Deletes the specified section along with all the key-value pairs inside. Raises an error if the section
   --  does not exist.
   procedure Erase_Section (Self : Godot.ConfigFile.ConfigFile; Section : Godot.GString);

   --  Deletes the specified key in a section. Raises an error if either the section or the key do not exist.
   procedure Erase_Section_Key
     (Self    : Godot.ConfigFile.ConfigFile;
      Section : Godot.GString;
      Key     : Godot.GString);

   --  Loads the config file specified as a parameter. The file's contents are parsed and loaded in the
   --  ConfigFile object which the method was called on.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Load (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load, raising Godot_Error unless the result is OK.
   procedure Load (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString);

   --  Parses the passed string as the contents of a config file. The string is parsed and loaded in the
   --  ConfigFile object which the method was called on.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Parse (Self : Godot.ConfigFile.ConfigFile; Data : Godot.GString) return Godot.Global_Scope.Error;

   --  Parse, raising Godot_Error unless the result is OK.
   procedure Parse (Self : Godot.ConfigFile.ConfigFile; Data : Godot.GString);

   --  Saves the contents of the ConfigFile object to the file specified as a parameter. The output file uses an
   --  INI-style structure.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Save (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save, raising Godot_Error unless the result is OK.
   procedure Save (Self : Godot.ConfigFile.ConfigFile; Path : Godot.GString);

   --  Obtain the text version of this config file (the same text that would be written to a file).
   function Encode_To_Text (Self : Godot.ConfigFile.ConfigFile) return Godot.GString;

   --  Loads the encrypted config file specified as a parameter, using the provided Key to decrypt it. The file's
   --  contents are parsed and loaded in the ConfigFile object which the method was called on.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Load_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Encrypted, raising Godot_Error unless the result is OK.
   procedure Load_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray);

   --  Loads the encrypted config file specified as a parameter, using the provided Password to decrypt it. The
   --  file's contents are parsed and loaded in the ConfigFile object which the method was called on.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Load_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error;

   --  Load_Encrypted_Pass, raising Godot_Error unless the result is OK.
   procedure Load_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString);

   --  Saves the contents of the ConfigFile object to the AES-256 encrypted file specified as a parameter, using
   --  the provided Key to encrypt it. The output file uses an INI-style structure.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Save_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Save_Encrypted, raising Godot_Error unless the result is OK.
   procedure Save_Encrypted
     (Self : Godot.ConfigFile.ConfigFile;
      Path : Godot.GString;
      Key  : Godot.PackedByteArray);

   --  Saves the contents of the ConfigFile object to the AES-256 encrypted file specified as a parameter, using
   --  the provided Password to encrypt it. The output file uses an INI-style structure.
   --  Returns OK on success, or one of the other Error values if the operation failed.
   function Save_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_Encrypted_Pass, raising Godot_Error unless the result is OK.
   procedure Save_Encrypted_Pass
     (Self     : Godot.ConfigFile.ConfigFile;
      Path     : Godot.GString;
      Password : Godot.GString);

   --  Removes the entire contents of the config.
   procedure Clear (Self : Godot.ConfigFile.ConfigFile);

   --  Make Extended, an Ada type derived from ConfigFile, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ConfigFile.ConfigFile with private;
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
        (Extended, Name, "ConfigFile", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ConfigFile;
