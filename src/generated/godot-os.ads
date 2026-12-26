--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.Logger;

package Godot.OS is

   type OS is new Godot.Object.Object with null record;

   type RenderingDriver is
     (RENDERING_DRIVER_VULKAN,
      RENDERING_DRIVER_OPENGL3,
      RENDERING_DRIVER_D3D12,
      RENDERING_DRIVER_METAL);
   for RenderingDriver use
     (RENDERING_DRIVER_VULKAN => 0,
      RENDERING_DRIVER_OPENGL3 => 1,
      RENDERING_DRIVER_D3D12 => 2,
      RENDERING_DRIVER_METAL => 3);
   for RenderingDriver'Size use 64;

   type SystemDir is
     (SYSTEM_DIR_DESKTOP,
      SYSTEM_DIR_DCIM,
      SYSTEM_DIR_DOCUMENTS,
      SYSTEM_DIR_DOWNLOADS,
      SYSTEM_DIR_MOVIES,
      SYSTEM_DIR_MUSIC,
      SYSTEM_DIR_PICTURES,
      SYSTEM_DIR_RINGTONES);
   for SystemDir use
     (SYSTEM_DIR_DESKTOP => 0,
      SYSTEM_DIR_DCIM => 1,
      SYSTEM_DIR_DOCUMENTS => 2,
      SYSTEM_DIR_DOWNLOADS => 3,
      SYSTEM_DIR_MOVIES => 4,
      SYSTEM_DIR_MUSIC => 5,
      SYSTEM_DIR_PICTURES => 6,
      SYSTEM_DIR_RINGTONES => 7);
   for SystemDir'Size use 64;

   type StdHandleType is
     (STD_HANDLE_INVALID,
      STD_HANDLE_CONSOLE,
      STD_HANDLE_FILE,
      STD_HANDLE_PIPE,
      STD_HANDLE_UNKNOWN);
   for StdHandleType use
     (STD_HANDLE_INVALID => 0,
      STD_HANDLE_CONSOLE => 1,
      STD_HANDLE_FILE => 2,
      STD_HANDLE_PIPE => 3,
      STD_HANDLE_UNKNOWN => 4);
   for StdHandleType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return OS;

   --  A new OS, like OS.new () in GDScript.
   function Create return OS'Class;

   function Get_Entropy (Self : Godot.OS.OS; Size : Integer) return Godot.PackedByteArray;

   function Get_System_Ca_Certificates (Self : Godot.OS.OS) return Godot.GString;

   function Get_Connected_Midi_Inputs (Self : Godot.OS.OS) return Godot.PackedStringArray;

   procedure Open_Midi_Inputs (Self : Godot.OS.OS);

   procedure Close_Midi_Inputs (Self : Godot.OS.OS);

   procedure Alert
     (Self  : Godot.OS.OS;
      Text  : Godot.GString;
      Title : Godot.GString := "Alert!");

   procedure Crash (Self : Godot.OS.OS; Message : Godot.GString);

   procedure Set_Low_Processor_Usage_Mode (Self : Godot.OS.OS; Enable : Boolean);

   function Is_In_Low_Processor_Usage_Mode (Self : Godot.OS.OS) return Boolean;

   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS; Usec : Integer);

   function Get_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS) return Integer;

   procedure Set_Delta_Smoothing (Self : Godot.OS.OS; Delta_Smoothing_Enabled : Boolean);

   function Is_Delta_Smoothing_Enabled (Self : Godot.OS.OS) return Boolean;

   function Get_Processor_Count (Self : Godot.OS.OS) return Integer;

   function Get_Processor_Name (Self : Godot.OS.OS) return Godot.GString;

   function Get_System_Fonts (Self : Godot.OS.OS) return Godot.PackedStringArray;

   function Get_System_Font_Path
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString;

   function Get_System_Font_Path_For_Text
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray;

   function Get_Executable_Path (Self : Godot.OS.OS) return Godot.GString;

   function Read_String_From_Stdin (Self : Godot.OS.OS; Buffer_Size : Long_Long_Integer := 1024) return Godot.GString;

   function Read_Buffer_From_Stdin
     (Self        : Godot.OS.OS;
      Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray;

   function Get_Stdin_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   function Get_Stdout_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   function Get_Stderr_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType;

   function Execute
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer;

   function Execute_With_Pipe
     (Self      : Godot.OS.OS;
      Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary;

   function Create_Process
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer;

   function Create_Instance (Self : Godot.OS.OS; Arguments : Godot.PackedStringArray) return Integer;

   function Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error;

   --  Open_With_Program, raising Godot_Error unless the result is OK.
   procedure Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray);

   function Kill (Self : Godot.OS.OS; Pid : Integer) return Godot.Global_Scope.Error;

   --  Kill, raising Godot_Error unless the result is OK.
   procedure Kill (Self : Godot.OS.OS; Pid : Integer);

   function Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString) return Godot.Global_Scope.Error;

   --  Shell_Open, raising Godot_Error unless the result is OK.
   procedure Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString);

   function Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error;

   --  Shell_Show_In_File_Manager, raising Godot_Error unless the result is OK.
   procedure Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True);

   function Is_Process_Running (Self : Godot.OS.OS; Pid : Integer) return Boolean;

   function Get_Process_Exit_Code (Self : Godot.OS.OS; Pid : Integer) return Integer;

   function Get_Process_Id (Self : Godot.OS.OS) return Integer;

   function Has_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Boolean;

   function Get_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Godot.GString;

   procedure Set_Environment
     (Self     : Godot.OS.OS;
      Variable : Godot.GString;
      Value    : Godot.GString);

   procedure Unset_Environment (Self : Godot.OS.OS; Variable : Godot.GString);

   function Get_Name (Self : Godot.OS.OS) return Godot.GString;

   function Get_Distribution_Name (Self : Godot.OS.OS) return Godot.GString;

   function Get_Version (Self : Godot.OS.OS) return Godot.GString;

   function Get_Version_Alias (Self : Godot.OS.OS) return Godot.GString;

   function Get_Cmdline_Args (Self : Godot.OS.OS) return Godot.PackedStringArray;

   function Get_Cmdline_User_Args (Self : Godot.OS.OS) return Godot.PackedStringArray;

   function Get_Video_Adapter_Driver_Info (Self : Godot.OS.OS) return Godot.PackedStringArray;

   procedure Set_Restart_On_Exit
     (Self      : Godot.OS.OS;
      Restart   : Boolean;
      Arguments : Godot.PackedStringArray := Godot.Empty);

   function Is_Restart_On_Exit_Set (Self : Godot.OS.OS) return Boolean;

   function Get_Restart_On_Exit_Arguments (Self : Godot.OS.OS) return Godot.PackedStringArray;

   procedure Delay_Usec (Self : Godot.OS.OS; Usec : Integer);

   procedure Delay_Msec (Self : Godot.OS.OS; Msec : Integer);

   function Get_Locale (Self : Godot.OS.OS) return Godot.GString;

   function Get_Preferred_Locales (Self : Godot.OS.OS) return Godot.PackedStringArray;

   function Get_Locale_Language (Self : Godot.OS.OS) return Godot.GString;

   function Get_Model_Name (Self : Godot.OS.OS) return Godot.GString;

   function Is_Userfs_Persistent (Self : Godot.OS.OS) return Boolean;

   function Is_Stdout_Verbose (Self : Godot.OS.OS) return Boolean;

   function Is_Debug_Build (Self : Godot.OS.OS) return Boolean;

   function Get_Static_Memory_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   function Get_Static_Memory_Peak_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   function Get_Memory_Info (Self : Godot.OS.OS) return Godot.Dictionary;

   function Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Move_To_Trash, raising Godot_Error unless the result is OK.
   procedure Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString);

   function Get_User_Data_Dir (Self : Godot.OS.OS) return Godot.GString;

   function Get_System_Dir
     (Self           : Godot.OS.OS;
      Dir            : Godot.OS.SystemDir;
      Shared_Storage : Boolean := True) return Godot.GString;

   function Get_Config_Dir (Self : Godot.OS.OS) return Godot.GString;

   function Get_Data_Dir (Self : Godot.OS.OS) return Godot.GString;

   function Get_Cache_Dir (Self : Godot.OS.OS) return Godot.GString;

   function Get_Temp_Dir (Self : Godot.OS.OS) return Godot.GString;

   function Get_Unique_Id (Self : Godot.OS.OS) return Godot.GString;

   function Get_Keycode_String (Self : Godot.OS.OS; Code : Godot.Global_Scope.Key) return Godot.GString;

   function Is_Keycode_Unicode (Self : Godot.OS.OS; Code : Wide_Wide_Character) return Boolean;

   function Find_Keycode_From_String (Self : Godot.OS.OS; String : Godot.GString) return Godot.Global_Scope.Key;

   procedure Set_Use_File_Access_Save_And_Swap (Self : Godot.OS.OS; Enabled : Boolean);

   function Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Thread_Name, raising Godot_Error unless the result is OK.
   procedure Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString);

   function Get_Thread_Caller_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   function Get_Main_Thread_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64;

   function Has_Feature (Self : Godot.OS.OS; Tag_Name : Godot.GString) return Boolean;

   function Is_Sandboxed (Self : Godot.OS.OS) return Boolean;

   function Request_Permission (Self : Godot.OS.OS; Name : Godot.GString) return Boolean;

   function Request_Permissions (Self : Godot.OS.OS) return Boolean;

   function Get_Granted_Permissions (Self : Godot.OS.OS) return Godot.PackedStringArray;

   procedure Revoke_Granted_Permissions (Self : Godot.OS.OS);

   procedure Add_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class);

   procedure Remove_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class);

   --  The methods above, called on the Singleton.
   function Get_Entropy (Size : Integer) return Godot.PackedByteArray;
   function Get_System_Ca_Certificates return Godot.GString;
   function Get_Connected_Midi_Inputs return Godot.PackedStringArray;
   procedure Open_Midi_Inputs;
   procedure Close_Midi_Inputs;
   procedure Alert (Text : Godot.GString; Title : Godot.GString := "Alert!");
   procedure Crash (Message : Godot.GString);
   procedure Set_Low_Processor_Usage_Mode (Enable : Boolean);
   function Is_In_Low_Processor_Usage_Mode return Boolean;
   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Usec : Integer);
   function Get_Low_Processor_Usage_Mode_Sleep_Usec return Integer;
   procedure Set_Delta_Smoothing (Delta_Smoothing_Enabled : Boolean);
   function Is_Delta_Smoothing_Enabled return Boolean;
   function Get_Processor_Count return Integer;
   function Get_Processor_Name return Godot.GString;
   function Get_System_Fonts return Godot.PackedStringArray;
   function Get_System_Font_Path
     (Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString;
   function Get_System_Font_Path_For_Text
     (Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray;
   function Get_Executable_Path return Godot.GString;
   function Read_String_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.GString;
   function Read_Buffer_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray;
   function Get_Stdin_Type return Godot.OS.StdHandleType;
   function Get_Stdout_Type return Godot.OS.StdHandleType;
   function Get_Stderr_Type return Godot.OS.StdHandleType;
   function Execute
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer;
   function Execute_With_Pipe
     (Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary;
   function Create_Process
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer;
   function Create_Instance (Arguments : Godot.PackedStringArray) return Integer;
   function Open_With_Program
     (Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error;
   procedure Open_With_Program (Program_Path : Godot.GString; Paths : Godot.PackedStringArray);
   function Kill (Pid : Integer) return Godot.Global_Scope.Error;
   procedure Kill (Pid : Integer);
   function Shell_Open (Uri : Godot.GString) return Godot.Global_Scope.Error;
   procedure Shell_Open (Uri : Godot.GString);
   function Shell_Show_In_File_Manager
     (File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error;
   procedure Shell_Show_In_File_Manager (File_Or_Dir_Path : Godot.GString; Open_Folder : Boolean := True);
   function Is_Process_Running (Pid : Integer) return Boolean;
   function Get_Process_Exit_Code (Pid : Integer) return Integer;
   function Get_Process_Id return Integer;
   function Has_Environment (Variable : Godot.GString) return Boolean;
   function Get_Environment (Variable : Godot.GString) return Godot.GString;
   procedure Set_Environment (Variable : Godot.GString; Value : Godot.GString);
   procedure Unset_Environment (Variable : Godot.GString);
   function Get_Name return Godot.GString;
   function Get_Distribution_Name return Godot.GString;
   function Get_Version return Godot.GString;
   function Get_Version_Alias return Godot.GString;
   function Get_Cmdline_Args return Godot.PackedStringArray;
   function Get_Cmdline_User_Args return Godot.PackedStringArray;
   function Get_Video_Adapter_Driver_Info return Godot.PackedStringArray;
   procedure Set_Restart_On_Exit (Restart : Boolean; Arguments : Godot.PackedStringArray := Godot.Empty);
   function Is_Restart_On_Exit_Set return Boolean;
   function Get_Restart_On_Exit_Arguments return Godot.PackedStringArray;
   procedure Delay_Usec (Usec : Integer);
   procedure Delay_Msec (Msec : Integer);
   function Get_Locale return Godot.GString;
   function Get_Preferred_Locales return Godot.PackedStringArray;
   function Get_Locale_Language return Godot.GString;
   function Get_Model_Name return Godot.GString;
   function Is_Userfs_Persistent return Boolean;
   function Is_Stdout_Verbose return Boolean;
   function Is_Debug_Build return Boolean;
   function Get_Static_Memory_Usage return Interfaces.Unsigned_64;
   function Get_Static_Memory_Peak_Usage return Interfaces.Unsigned_64;
   function Get_Memory_Info return Godot.Dictionary;
   function Move_To_Trash (Path : Godot.GString) return Godot.Global_Scope.Error;
   procedure Move_To_Trash (Path : Godot.GString);
   function Get_User_Data_Dir return Godot.GString;
   function Get_System_Dir (Dir : Godot.OS.SystemDir; Shared_Storage : Boolean := True) return Godot.GString;
   function Get_Config_Dir return Godot.GString;
   function Get_Data_Dir return Godot.GString;
   function Get_Cache_Dir return Godot.GString;
   function Get_Temp_Dir return Godot.GString;
   function Get_Unique_Id return Godot.GString;
   function Get_Keycode_String (Code : Godot.Global_Scope.Key) return Godot.GString;
   function Is_Keycode_Unicode (Code : Wide_Wide_Character) return Boolean;
   function Find_Keycode_From_String (String : Godot.GString) return Godot.Global_Scope.Key;
   procedure Set_Use_File_Access_Save_And_Swap (Enabled : Boolean);
   function Set_Thread_Name (Name : Godot.GString) return Godot.Global_Scope.Error;
   procedure Set_Thread_Name (Name : Godot.GString);
   function Get_Thread_Caller_Id return Interfaces.Unsigned_64;
   function Get_Main_Thread_Id return Interfaces.Unsigned_64;
   function Has_Feature (Tag_Name : Godot.GString) return Boolean;
   function Is_Sandboxed return Boolean;
   function Request_Permission (Name : Godot.GString) return Boolean;
   function Request_Permissions return Boolean;
   function Get_Granted_Permissions return Godot.PackedStringArray;
   procedure Revoke_Granted_Permissions;
   procedure Add_Logger (Logger_Value : Godot.Logger.Logger'Class);
   procedure Remove_Logger (Logger_Value : Godot.Logger.Logger'Class);

   --  Make Extended, an Ada type derived from OS, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OS.OS with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OS;
