--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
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

      package Shared is new Godot.Classes (Extended, Name, "OS", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OS;
