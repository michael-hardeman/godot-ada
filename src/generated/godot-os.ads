--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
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
      Title : Godot.GString := +"Alert!");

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
      Locale    : Godot.GString := +"";
      Script    : Godot.GString := +"";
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

   function Kill (Self : Godot.OS.OS; Pid : Integer) return Godot.Global_Scope.Error;

   function Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString) return Godot.Global_Scope.Error;

   function Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error;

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

   --  Make Extended, an Ada type derived from OS, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OS.OS with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.OS;
