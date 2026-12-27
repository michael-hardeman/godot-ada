--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with Interfaces;
limited with Godot.EditorExportPreset;

package Godot.EditorExportPlatform is

   --  Identifies a supported export platform, and internally provides the functionality of exporting to that
   --  platform.
   --
   --  Base resource that provides the functionality of exporting a release build of a project to a platform,
   --  from the editor. Stores platform-specific metadata such as the name and supported features of the
   --  platform, and performs the exporting of projects, PCK files, and ZIP files. Uses an export template for
   --  the platform provided at the time of project exporting.
   --  Used in scripting by EditorExportPlugin to configure platform-specific customization of scenes and
   --  resources. See EditorExportPlugin.Begin_Customize_Scenes and EditorExportPlugin.Begin_Customize_Resources
   --  for more details.
   type EditorExportPlatform is new Godot.RefCounted.RefCounted with null record;

   type ExportMessageType is
      --  Invalid message type used as the default value when no type is specified.
     (EXPORT_MESSAGE_NONE,
      --  Message type for informational messages that have no effect on the export.
      EXPORT_MESSAGE_INFO,
      --  Message type for warning messages that should be addressed but still allow to complete the export.
      EXPORT_MESSAGE_WARNING,
      --  Message type for error messages that must be addressed and fail the export.
      EXPORT_MESSAGE_ERROR);
   for ExportMessageType use
     (EXPORT_MESSAGE_NONE => 0,
      EXPORT_MESSAGE_INFO => 1,
      EXPORT_MESSAGE_WARNING => 2,
      EXPORT_MESSAGE_ERROR => 3);
   for ExportMessageType'Size use 64;

   type DebugFlags is new Interfaces.Unsigned_64;
   --  Flag is set if the remotely debugged project is expected to use the remote file system. If set,
   --  Gen_Export_Flags will append --remote-fs and --remote-fs-password (if
   --  EditorSettings.filesystem/file_server/password is defined) command line arguments to the returned list.
   DEBUG_FLAG_DUMB_CLIENT            : constant DebugFlags := 1;
   --  Flag is set if remote debug is enabled. If set, Gen_Export_Flags will append --remote-debug and
   --  --breakpoints (if breakpoints are selected in the script editor or added by the plugin) command line
   --  arguments to the returned list.
   DEBUG_FLAG_REMOTE_DEBUG           : constant DebugFlags := 2;
   --  Flag is set if remotely debugged project is running on the localhost. If set, Gen_Export_Flags will use
   --  localhost instead of EditorSettings.network/debug/remote_host as remote debugger host.
   DEBUG_FLAG_REMOTE_DEBUG_LOCALHOST : constant DebugFlags := 4;
   --  Flag is set if the "Visible Collision Shapes" remote debug option is enabled. If set, Gen_Export_Flags
   --  will append the --debug-collisions command line argument to the returned list.
   DEBUG_FLAG_VIEW_COLLISIONS        : constant DebugFlags := 8;
   --  Flag is set if the "Visible Navigation" remote debug option is enabled. If set, Gen_Export_Flags will
   --  append the --debug-navigation command line argument to the returned list.
   DEBUG_FLAG_VIEW_NAVIGATION        : constant DebugFlags := 16;

   --  Returns the name of the export operating system handled by this EditorExportPlatform class, as a friendly
   --  string. Possible return values are Windows, Linux, macOS, Android, iOS, and Web.
   function Get_Os_Name (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GString;

   --  Create a new preset for this platform.
   function Create_Preset
     (Self : Godot.EditorExportPlatform.EditorExportPlatform)
     return Godot.EditorExportPreset.EditorExportPreset'Class;

   --  Locates export template for the platform, and returns Dictionary with the following keys: path: String and
   --  error: String. This method is provided for convenience and custom export platforms aren't required to use
   --  it or keep export templates stored in the same way official templates are.
   function Find_Export_Template
     (Self               : Godot.EditorExportPlatform.EditorExportPlatform;
      Template_File_Name : Godot.GString) return Godot.Dictionary;

   --  Returns array of EditorExportPresets for this platform.
   function Get_Current_Presets (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.GArray;

   --  Saves PCK archive and returns Dictionary with the following keys: result: Error, so_files: Array (array of
   --  the shared/static objects which contains dictionaries with the following keys: path: String, tags:
   --  PackedStringArray, and target_folder: String).
   --  If Embed is true, PCK content is appended to the end of Path file and return Dictionary additionally
   --  include following keys: embedded_start: int (embedded PCK offset) and embedded_size: int (embedded PCK
   --  size).
   function Save_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Embed  : Boolean := False) return Godot.Dictionary;

   --  Saves ZIP archive and returns Dictionary with the following keys: result: Error, so_files: Array (array of
   --  the shared/static objects which contains dictionaries with the following keys: path: String, tags:
   --  PackedStringArray, and target_folder: String).
   function Save_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   --  Saves patch PCK archive and returns Dictionary with the following keys: result: Error, so_files: Array
   --  (array of the shared/static objects which contains dictionaries with the following keys: path: String,
   --  tags: PackedStringArray, and target_folder: String).
   function Save_Pack_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   --  Saves patch ZIP archive and returns Dictionary with the following keys: result: Error, so_files: Array
   --  (array of the shared/static objects which contains dictionaries with the following keys: path: String,
   --  tags: PackedStringArray, and target_folder: String).
   function Save_Zip_Patch
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString) return Godot.Dictionary;

   --  Generates array of command line arguments for the default export templates for the debug flags and editor
   --  settings.
   function Gen_Export_Flags
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Flags : Godot.EditorExportPlatform.DebugFlags) return Godot.PackedStringArray;

   --  Exports project files for the specified preset. This method can be used to implement custom export format,
   --  other than PCK and ZIP. One of the callbacks is called for each exported file.
   --  Save_Cb is called for all exported files and have the following arguments: info: Dictionary, file_data:
   --  PackedByteArray. The info dictionary contains the following values: path: String, source_path: String,
   --  file_index: int, file_count: int.
   --  Shared_Cb is called for exported native shared/static libraries and have the following arguments:
   --  file_path: String, tags: PackedStringArray, target_folder: String.
   --  Note: file_index and file_count are intended for progress tracking only and aren't necessarily unique and
   --  precise.
   --  Note: The signature of Save_Cb changed in Godot 4.8. There is compatibility code to automatically handle
   --  the previous signature (https://docs.godotengine.org/en/4.7/classes/class_editorexportplatform.html#class-
   --  editorexportplatform-method-export-project-files) if the passed callable has 7 arguments.
   function Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty) return Godot.Global_Scope.Error;

   --  Export_Project_Files, raising Godot_Error unless the result is OK.
   procedure Export_Project_Files
     (Self      : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset    : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug     : Boolean;
      Save_Cb   : Godot.Callable;
      Shared_Cb : Godot.Callable := Godot.Empty);

   --  Creates a full project at Path for the specified Preset. If Notify is true, plugins using
   --  EditorExportPlugin.Export_Begin will be called during the process.
   function Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True) return Godot.Global_Scope.Error;

   --  Export_Project, raising Godot_Error unless the result is OK.
   procedure Export_Project
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0);
      Notify : Boolean := True);

   --  Creates a PCK archive at Path for the specified Preset.
   function Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Pack, raising Godot_Error unless the result is OK.
   procedure Export_Pack
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   --  Create a ZIP archive at Path for the specified Preset.
   function Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Zip, raising Godot_Error unless the result is OK.
   procedure Export_Zip
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean;
      Path   : Godot.GString;
      Flags  : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   --  Creates a patch PCK archive at Path for the specified Preset, containing only the files that have changed
   --  since the last patch.
   --  Note: Patches is an optional override of the set of patches defined in the export preset. When empty the
   --  patches defined in the export preset will be used instead.
   function Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Pack_Patch, raising Godot_Error unless the result is OK.
   procedure Export_Pack_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   --  Create a patch ZIP archive at Path for the specified Preset, containing only the files that have changed
   --  since the last patch.
   --  Note: Patches is an optional override of the set of patches defined in the export preset. When empty the
   --  patches defined in the export preset will be used instead.
   function Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0))
     return Godot.Global_Scope.Error;

   --  Export_Zip_Patch, raising Godot_Error unless the result is OK.
   procedure Export_Zip_Patch
     (Self    : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset  : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug   : Boolean;
      Path    : Godot.GString;
      Patches : Godot.PackedStringArray := Godot.Empty;
      Flags   : Godot.EditorExportPlatform.DebugFlags := Godot.EditorExportPlatform.DebugFlags (0));

   --  Clears the export log.
   procedure Clear_Messages (Self : Godot.EditorExportPlatform.EditorExportPlatform);

   --  Adds a message to the export log that will be displayed when exporting ends.
   procedure Add_Message
     (Self       : Godot.EditorExportPlatform.EditorExportPlatform;
      Type_Value : Godot.EditorExportPlatform.ExportMessageType;
      Category   : Godot.GString;
      Message    : Godot.GString);

   --  Returns the number of messages in the export log.
   function Get_Message_Count (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Integer;

   --  Returns the type for the message with the given Index.
   function Get_Message_Type
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.EditorExportPlatform.ExportMessageType;

   --  Returns the message category for the message with the given Index.
   function Get_Message_Category
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString;

   --  Returns the text for the message with the given Index.
   function Get_Message_Text
     (Self  : Godot.EditorExportPlatform.EditorExportPlatform;
      Index : Integer) return Godot.GString;

   --  Returns most severe message type currently present in the export log.
   function Get_Worst_Message_Type
     (Self : Godot.EditorExportPlatform.EditorExportPlatform) return Godot.EditorExportPlatform.ExportMessageType;

   --  Executes specified command on the remote host via SSH protocol and returns command output in the Output.
   function Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1) return Godot.Global_Scope.Error;

   --  Ssh_Run_On_Remote, raising Godot_Error unless the result is OK.
   procedure Ssh_Run_On_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Arg  : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Output   : Godot.GArray := Godot.Empty;
      Port_Fwd : Integer := -1);

   --  Executes specified command on the remote host via SSH protocol and returns process ID (on the remote host)
   --  without waiting for command to finish.
   function Ssh_Run_On_Remote_No_Wait
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Ssh_Args : Godot.PackedStringArray;
      Cmd_Args : Godot.GString;
      Port_Fwd : Integer := -1) return Long_Long_Integer;

   --  Uploads specified file over SCP protocol to the remote host.
   function Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString) return Godot.Global_Scope.Error;

   --  Ssh_Push_To_Remote, raising Godot_Error unless the result is OK.
   procedure Ssh_Push_To_Remote
     (Self     : Godot.EditorExportPlatform.EditorExportPlatform;
      Host     : Godot.GString;
      Port     : Godot.GString;
      Scp_Args : Godot.PackedStringArray;
      Src_File : Godot.GString;
      Dst_File : Godot.GString);

   --  Returns additional files that should always be exported regardless of preset configuration, and are not
   --  part of the project source. The returned Dictionary contains filename keys (String) and their
   --  corresponding raw data (PackedByteArray).
   function Get_Internal_Export_Files
     (Self   : Godot.EditorExportPlatform.EditorExportPlatform;
      Preset : Godot.EditorExportPreset.EditorExportPreset'Class;
      Debug  : Boolean) return Godot.Dictionary;

   --  Returns array of core file names that always should be exported regardless of preset config.
   function Get_Forced_Export_Files
     (Preset : Godot.EditorExportPreset.EditorExportPreset'Class) return Godot.PackedStringArray;

   --  Get_Forced_Export_Files with Preset at its default.
   function Get_Forced_Export_Files return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from EditorExportPlatform, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorExportPlatform.EditorExportPlatform with private;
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
        (Extended, Name, "EditorExportPlatform", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorExportPlatform;
