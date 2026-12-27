--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;

package Godot.EditorExportPreset is

   --  Export preset configuration.
   --
   --  Represents the configuration of an export preset, as created by the editor's export dialog. An
   --  EditorExportPreset instance is intended to be used a read-only configuration passed to the
   --  EditorExportPlatform methods when exporting the project.
   type EditorExportPreset is new Godot.RefCounted.RefCounted with null record;

   type ExportFilter is
     (EXPORT_ALL_RESOURCES,
      EXPORT_SELECTED_SCENES,
      EXPORT_SELECTED_RESOURCES,
      EXCLUDE_SELECTED_RESOURCES,
      EXPORT_CUSTOMIZED);
   for ExportFilter use
     (EXPORT_ALL_RESOURCES => 0,
      EXPORT_SELECTED_SCENES => 1,
      EXPORT_SELECTED_RESOURCES => 2,
      EXCLUDE_SELECTED_RESOURCES => 3,
      EXPORT_CUSTOMIZED => 4);
   for ExportFilter'Size use 64;

   type FileExportMode is
     (MODE_FILE_NOT_CUSTOMIZED,
      MODE_FILE_STRIP,
      MODE_FILE_KEEP,
      MODE_FILE_REMOVE);
   for FileExportMode use
     (MODE_FILE_NOT_CUSTOMIZED => 0,
      MODE_FILE_STRIP => 1,
      MODE_FILE_KEEP => 2,
      MODE_FILE_REMOVE => 3);
   for FileExportMode'Size use 64;

   type ScriptExportMode is
     (MODE_SCRIPT_TEXT,
      MODE_SCRIPT_BINARY_TOKENS,
      MODE_SCRIPT_BINARY_TOKENS_COMPRESSED);
   for ScriptExportMode use
     (MODE_SCRIPT_TEXT => 0,
      MODE_SCRIPT_BINARY_TOKENS => 1,
      MODE_SCRIPT_BINARY_TOKENS_COMPRESSED => 2);
   for ScriptExportMode'Size use 64;

   --  Returns true if the preset has the property named Property.
   function Has (Self : Godot.EditorExportPreset.EditorExportPreset; Property : Godot.StringName) return Boolean;

   --  Returns array of files to export.
   function Get_Files_To_Export (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray;

   --  Returns a dictionary of files selected in the "Resources" tab of the export dialog. The dictionary's keys
   --  are file paths, and its values are the corresponding export modes: "strip", "keep", or "remove". See also
   --  Get_File_Export_Mode.
   function Get_Customized_Files (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.Dictionary;

   --  Returns the number of files selected in the "Resources" tab of the export dialog.
   function Get_Customized_Files_Count (Self : Godot.EditorExportPreset.EditorExportPreset) return Integer;

   --  Returns true if the file at the specified Path will be exported.
   function Has_Export_File (Self : Godot.EditorExportPreset.EditorExportPreset; Path : Godot.GString) return Boolean;

   --  Returns file export mode for the specified file.
   function Get_File_Export_Mode
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Path    : Godot.GString;
      Default : Godot.EditorExportPreset.FileExportMode := Godot.EditorExportPreset.MODE_FILE_NOT_CUSTOMIZED)
     return Godot.EditorExportPreset.FileExportMode;

   --  Returns the value of the setting identified by Name using export preset feature tag overrides instead of
   --  current OS features.
   function Get_Project_Setting
     (Self : Godot.EditorExportPreset.EditorExportPreset;
      Name : Godot.StringName) return Godot.Variant;

   --  Returns this export preset's name.
   function Get_Preset_Name (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns true if the "Runnable" toggle is enabled in the export dialog.
   function Is_Runnable (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   --  Returns true if the "Advanced" toggle is enabled in the export dialog.
   function Are_Advanced_Options_Enabled (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   --  Returns true if the dedicated server export mode is selected in the export dialog.
   function Is_Dedicated_Server (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   --  Returns export file filter mode selected in the "Resources" tab of the export dialog.
   function Get_Export_Filter
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ExportFilter;

   --  Returns file filters to include during export.
   function Get_Include_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns file filters to exclude during export.
   function Get_Exclude_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns a comma-separated list of custom features added to this preset, as a string. See Feature tags
   --  ($DOCS_URL/tutorials/export/feature_tags.html) in the documentation for more information.
   function Get_Custom_Features (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns the list of packs on which to base a patch export on.
   function Get_Patches (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedStringArray;

   --  Returns export target path.
   function Get_Export_Path (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns file filters to include during PCK encryption.
   function Get_Encryption_In_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns file filters to exclude during PCK encryption.
   function Get_Encryption_Ex_Filter (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns true if PCK encryption is enabled in the export dialog.
   function Get_Encrypt_Pck (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   --  Returns true if PCK directory encryption is enabled in the export dialog.
   function Get_Encrypt_Directory (Self : Godot.EditorExportPreset.EditorExportPreset) return Boolean;

   --  Returns PCK encryption key. This will only return the value set in the export preset and not the value of
   --  the GODOT_SCRIPT_ENCRYPTION_KEY environment variable. See also Resolve_Encryption_Key.
   function Get_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.GString;

   --  Returns PCK encryption key as a PackedByteArray. If the GODOT_SCRIPT_ENCRYPTION_KEY environment variable
   --  is set, this will return that key instead of the key set in the export preset. See also
   --  Get_Encryption_Key.
   function Resolve_Encryption_Key (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.PackedByteArray;

   --  Returns the export mode used by GDScript files. 0 for "Text", 1 for "Binary tokens", and 2 for "Compressed
   --  binary tokens (smaller files)".
   function Get_Script_Export_Mode
     (Self : Godot.EditorExportPreset.EditorExportPreset) return Godot.EditorExportPreset.ScriptExportMode;

   --  Returns export option value or value of environment variable if it is set.
   function Get_Or_Env
     (Self    : Godot.EditorExportPreset.EditorExportPreset;
      Name    : Godot.StringName;
      Env_Var : Godot.GString) return Godot.Variant;

   --  Returns the preset's version number, or fall back to the ProjectSettings.application/config/version
   --  project setting if set to an empty string.
   --  If Windows_Version is true, formats the returned version number to be compatible with Windows executable
   --  metadata.
   function Get_Version
     (Self            : Godot.EditorExportPreset.EditorExportPreset;
      Name            : Godot.StringName;
      Windows_Version : Boolean) return Godot.GString;

   --  Make Extended, an Ada type derived from EditorExportPreset, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPreset.EditorExportPreset with private;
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
        (Extended, Name, "EditorExportPreset", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorExportPreset;
