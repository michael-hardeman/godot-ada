--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Logger;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OS is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OS.OS do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return OS is
   begin
      return OS (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "OS"), OS'Tag, Owned => False));
   end Singleton;

   function Create return OS'Class is
   begin
      return OS'Class (Runtime.Construct_Object ("OS", OS'Tag));
   end Create;

   Get_Entropy_Bind : Runtime.Method_Cache;

   function Get_Entropy (Self : Godot.OS.OS; Size : Integer) return Godot.PackedByteArray is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Entropy_Bind, "OS", "get_entropy", 47165747, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Entropy;

   Get_System_Ca_Certificates_Bind : Runtime.Method_Cache;

   function Get_System_Ca_Certificates (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Ca_Certificates_Bind, "OS", "get_system_ca_certificates", 2841200299,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_System_Ca_Certificates;

   Get_Connected_Midi_Inputs_Bind : Runtime.Method_Cache;

   function Get_Connected_Midi_Inputs (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Connected_Midi_Inputs_Bind, "OS", "get_connected_midi_inputs", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Midi_Inputs;

   Open_Midi_Inputs_Bind : Runtime.Method_Cache;

   procedure Open_Midi_Inputs (Self : Godot.OS.OS) is
   begin
      Runtime.Call (Open_Midi_Inputs_Bind, "OS", "open_midi_inputs", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Open_Midi_Inputs;

   Close_Midi_Inputs_Bind : Runtime.Method_Cache;

   procedure Close_Midi_Inputs (Self : Godot.OS.OS) is
   begin
      Runtime.Call (Close_Midi_Inputs_Bind, "OS", "close_midi_inputs", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close_Midi_Inputs;

   Alert_Bind : Runtime.Method_Cache;

   procedure Alert
     (Self  : Godot.OS.OS;
      Text  : Godot.GString;
      Title : Godot.GString := "Alert!") is
   begin
      Runtime.Call (Alert_Bind, "OS", "alert", 1783970740, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Title.Value.Native'Address], System.Null_Address);
   end Alert;

   Crash_Bind : Runtime.Method_Cache;

   procedure Crash (Self : Godot.OS.OS; Message : Godot.GString) is
   begin
      Runtime.Call (Crash_Bind, "OS", "crash", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address], System.Null_Address);
   end Crash;

   Set_Low_Processor_Usage_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Low_Processor_Usage_Mode (Self : Godot.OS.OS; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Low_Processor_Usage_Mode_Bind, "OS", "set_low_processor_usage_mode", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Low_Processor_Usage_Mode;

   Is_In_Low_Processor_Usage_Mode_Bind : Runtime.Method_Cache;

   function Is_In_Low_Processor_Usage_Mode (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Low_Processor_Usage_Mode_Bind, "OS", "is_in_low_processor_usage_mode", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_In_Low_Processor_Usage_Mode;

   Set_Low_Processor_Usage_Mode_Sleep_Usec_Bind : Runtime.Method_Cache;

   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS; Usec : Integer) is
      Usec_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usec);
   begin
      Runtime.Call (Set_Low_Processor_Usage_Mode_Sleep_Usec_Bind, "OS", "set_low_processor_usage_mode_sleep_usec",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Usec_Argument'Address], System.Null_Address);
   end Set_Low_Processor_Usage_Mode_Sleep_Usec;

   Get_Low_Processor_Usage_Mode_Sleep_Usec_Bind : Runtime.Method_Cache;

   function Get_Low_Processor_Usage_Mode_Sleep_Usec (Self : Godot.OS.OS) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Low_Processor_Usage_Mode_Sleep_Usec_Bind, "OS", "get_low_processor_usage_mode_sleep_usec",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Low_Processor_Usage_Mode_Sleep_Usec;

   Set_Delta_Smoothing_Bind : Runtime.Method_Cache;

   procedure Set_Delta_Smoothing (Self : Godot.OS.OS; Delta_Smoothing_Enabled : Boolean) is
      Delta_Smoothing_Enabled_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Delta_Smoothing_Enabled);
   begin
      Runtime.Call (Set_Delta_Smoothing_Bind, "OS", "set_delta_smoothing", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Delta_Smoothing_Enabled_Argument'Address], System.Null_Address);
   end Set_Delta_Smoothing;

   Is_Delta_Smoothing_Enabled_Bind : Runtime.Method_Cache;

   function Is_Delta_Smoothing_Enabled (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Delta_Smoothing_Enabled_Bind, "OS", "is_delta_smoothing_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Delta_Smoothing_Enabled;

   Get_Processor_Count_Bind : Runtime.Method_Cache;

   function Get_Processor_Count (Self : Godot.OS.OS) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Processor_Count_Bind, "OS", "get_processor_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Processor_Count;

   Get_Processor_Name_Bind : Runtime.Method_Cache;

   function Get_Processor_Name (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Processor_Name_Bind, "OS", "get_processor_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Processor_Name;

   Get_System_Fonts_Bind : Runtime.Method_Cache;

   function Get_System_Fonts (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_System_Fonts_Bind, "OS", "get_system_fonts", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_System_Fonts;

   Get_System_Font_Path_Bind : Runtime.Method_Cache;

   function Get_System_Font_Path
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString is
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stretch);
      Italic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Italic);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Font_Path_Bind, "OS", "get_system_font_path", 626580860,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Name.Value.Native'Address, Weight_Argument'Address,
         Stretch_Argument'Address, Italic_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Font_Path;

   Get_System_Font_Path_For_Text_Bind : Runtime.Method_Cache;

   function Get_System_Font_Path_For_Text
     (Self      : Godot.OS.OS;
      Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray is
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stretch);
      Italic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Italic);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_System_Font_Path_For_Text_Bind, "OS", "get_system_font_path_for_text", 197317981,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Name.Value.Native'Address, Text.Value.Native'Address,
         Locale.Value.Native'Address, Script.Value.Native'Address, Weight_Argument'Address, Stretch_Argument'Address,
         Italic_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Font_Path_For_Text;

   Get_Executable_Path_Bind : Runtime.Method_Cache;

   function Get_Executable_Path (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Executable_Path_Bind, "OS", "get_executable_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Executable_Path;

   Read_String_From_Stdin_Bind : Runtime.Method_Cache;

   function Read_String_From_Stdin (Self : Godot.OS.OS; Buffer_Size : Long_Long_Integer := 1024) return Godot.GString is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Read_String_From_Stdin_Bind, "OS", "read_string_from_stdin", 723587915,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Read_String_From_Stdin;

   Read_Buffer_From_Stdin_Bind : Runtime.Method_Cache;

   function Read_Buffer_From_Stdin
     (Self        : Godot.OS.OS;
      Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Read_Buffer_From_Stdin_Bind, "OS", "read_buffer_from_stdin", 3249455752,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Read_Buffer_From_Stdin;

   Get_Stdin_Type_Bind : Runtime.Method_Cache;

   function Get_Stdin_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stdin_Type_Bind, "OS", "get_stdin_type", 1704816237, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OS.StdHandleType'Enum_Val (Result);
   end Get_Stdin_Type;

   Get_Stdout_Type_Bind : Runtime.Method_Cache;

   function Get_Stdout_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stdout_Type_Bind, "OS", "get_stdout_type", 1704816237, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OS.StdHandleType'Enum_Val (Result);
   end Get_Stdout_Type;

   Get_Stderr_Type_Bind : Runtime.Method_Cache;

   function Get_Stderr_Type (Self : Godot.OS.OS) return Godot.OS.StdHandleType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stderr_Type_Bind, "OS", "get_stderr_type", 1704816237, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OS.StdHandleType'Enum_Val (Result);
   end Get_Stderr_Type;

   Execute_Bind : Runtime.Method_Cache;

   function Execute
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer is
      Read_Stderr_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Read_Stderr);
      Open_Console_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Open_Console);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Execute_Bind, "OS", "execute", 1488299882, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Arguments.Value.Native'Address, Output.Value.Native'Address,
         Read_Stderr_Argument'Address, Open_Console_Argument'Address], Result'Address);
      return Integer (Result);
   end Execute;

   Execute_With_Pipe_Bind : Runtime.Method_Cache;

   function Execute_With_Pipe
     (Self      : Godot.OS.OS;
      Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary is
      Blocking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Blocking);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Execute_With_Pipe_Bind, "OS", "execute_with_pipe", 2851312030,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Arguments.Value.Native'Address,
         Blocking_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Execute_With_Pipe;

   Create_Process_Bind : Runtime.Method_Cache;

   function Create_Process
     (Self         : Godot.OS.OS;
      Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer is
      Open_Console_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Open_Console);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Process_Bind, "OS", "create_process", 2903767230, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Arguments.Value.Native'Address, Open_Console_Argument'Address], Result'Address);
      return Integer (Result);
   end Create_Process;

   Create_Instance_Bind : Runtime.Method_Cache;

   function Create_Instance (Self : Godot.OS.OS; Arguments : Godot.PackedStringArray) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Instance_Bind, "OS", "create_instance", 1080601263, Runtime.Not_Null (Godot.Handle (Self)),
         [Arguments.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Create_Instance;

   Open_With_Program_Bind : Runtime.Method_Cache;

   function Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Open_With_Program_Bind, "OS", "open_with_program", 2848259907,
         Runtime.Not_Null (Godot.Handle (Self)), [Program_Path.Value.Native'Address, Paths.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Open_With_Program;

   procedure Open_With_Program
     (Self         : Godot.OS.OS;
      Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Open_With_Program (Self => Self,
        Program_Path => Program_Path, Paths => Paths);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.open_with_program: " & Status_Of_Call'Image;
      end if;
   end Open_With_Program;

   Kill_Bind : Runtime.Method_Cache;

   function Kill (Self : Godot.OS.OS; Pid : Integer) return Godot.Global_Scope.Error is
      Pid_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pid);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Kill_Bind, "OS", "kill", 844576869, Runtime.Not_Null (Godot.Handle (Self)),
         [Pid_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Kill;

   procedure Kill (Self : Godot.OS.OS; Pid : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Kill (Self => Self, Pid => Pid);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.kill: " & Status_Of_Call'Image;
      end if;
   end Kill;

   Shell_Open_Bind : Runtime.Method_Cache;

   function Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shell_Open_Bind, "OS", "shell_open", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Uri.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Shell_Open;

   procedure Shell_Open (Self : Godot.OS.OS; Uri : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Shell_Open (Self => Self, Uri => Uri);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.shell_open: " & Status_Of_Call'Image;
      end if;
   end Shell_Open;

   Shell_Show_In_File_Manager_Bind : Runtime.Method_Cache;

   function Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error is
      Open_Folder_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Open_Folder);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shell_Show_In_File_Manager_Bind, "OS", "shell_show_in_file_manager", 3565188097,
         Runtime.Not_Null (Godot.Handle (Self)), [File_Or_Dir_Path.Value.Native'Address,
         Open_Folder_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Shell_Show_In_File_Manager;

   procedure Shell_Show_In_File_Manager
     (Self             : Godot.OS.OS;
      File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Shell_Show_In_File_Manager (Self => Self,
        File_Or_Dir_Path => File_Or_Dir_Path, Open_Folder => Open_Folder);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.shell_show_in_file_manager: " & Status_Of_Call'Image;
      end if;
   end Shell_Show_In_File_Manager;

   Is_Process_Running_Bind : Runtime.Method_Cache;

   function Is_Process_Running (Self : Godot.OS.OS; Pid : Integer) return Boolean is
      Pid_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pid);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Process_Running_Bind, "OS", "is_process_running", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Pid_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Process_Running;

   Get_Process_Exit_Code_Bind : Runtime.Method_Cache;

   function Get_Process_Exit_Code (Self : Godot.OS.OS; Pid : Integer) return Integer is
      Pid_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pid);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Exit_Code_Bind, "OS", "get_process_exit_code", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Pid_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Process_Exit_Code;

   Get_Process_Id_Bind : Runtime.Method_Cache;

   function Get_Process_Id (Self : Godot.OS.OS) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Id_Bind, "OS", "get_process_id", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Process_Id;

   Has_Environment_Bind : Runtime.Method_Cache;

   function Has_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Environment_Bind, "OS", "has_environment", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [Variable.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Environment;

   Get_Environment_Bind : Runtime.Method_Cache;

   function Get_Environment (Self : Godot.OS.OS; Variable : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Environment_Bind, "OS", "get_environment", 3135753539, Runtime.Not_Null (Godot.Handle (Self)),
         [Variable.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Environment;

   Set_Environment_Bind : Runtime.Method_Cache;

   procedure Set_Environment
     (Self     : Godot.OS.OS;
      Variable : Godot.GString;
      Value    : Godot.GString) is
   begin
      Runtime.Call (Set_Environment_Bind, "OS", "set_environment", 3605043004, Runtime.Not_Null (Godot.Handle (Self)),
         [Variable.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Environment;

   Unset_Environment_Bind : Runtime.Method_Cache;

   procedure Unset_Environment (Self : Godot.OS.OS; Variable : Godot.GString) is
   begin
      Runtime.Call (Unset_Environment_Bind, "OS", "unset_environment", 3089850668,
         Runtime.Not_Null (Godot.Handle (Self)), [Variable.Value.Native'Address], System.Null_Address);
   end Unset_Environment;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "OS", "get_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Get_Distribution_Name_Bind : Runtime.Method_Cache;

   function Get_Distribution_Name (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Distribution_Name_Bind, "OS", "get_distribution_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Distribution_Name;

   Get_Version_Bind : Runtime.Method_Cache;

   function Get_Version (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Version_Bind, "OS", "get_version", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version;

   Get_Version_Alias_Bind : Runtime.Method_Cache;

   function Get_Version_Alias (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Version_Alias_Bind, "OS", "get_version_alias", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version_Alias;

   Get_Cmdline_Args_Bind : Runtime.Method_Cache;

   function Get_Cmdline_Args (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Cmdline_Args_Bind, "OS", "get_cmdline_args", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cmdline_Args;

   Get_Cmdline_User_Args_Bind : Runtime.Method_Cache;

   function Get_Cmdline_User_Args (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Cmdline_User_Args_Bind, "OS", "get_cmdline_user_args", 2981934095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cmdline_User_Args;

   Get_Video_Adapter_Driver_Info_Bind : Runtime.Method_Cache;

   function Get_Video_Adapter_Driver_Info (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Video_Adapter_Driver_Info_Bind, "OS", "get_video_adapter_driver_info", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Video_Adapter_Driver_Info;

   Set_Restart_On_Exit_Bind : Runtime.Method_Cache;

   procedure Set_Restart_On_Exit
     (Self      : Godot.OS.OS;
      Restart   : Boolean;
      Arguments : Godot.PackedStringArray := Godot.Empty) is
      Restart_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Restart);
   begin
      Runtime.Call (Set_Restart_On_Exit_Bind, "OS", "set_restart_on_exit", 3331453935,
         Runtime.Not_Null (Godot.Handle (Self)), [Restart_Argument'Address, Arguments.Value.Native'Address],
         System.Null_Address);
   end Set_Restart_On_Exit;

   Is_Restart_On_Exit_Set_Bind : Runtime.Method_Cache;

   function Is_Restart_On_Exit_Set (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Restart_On_Exit_Set_Bind, "OS", "is_restart_on_exit_set", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Restart_On_Exit_Set;

   Get_Restart_On_Exit_Arguments_Bind : Runtime.Method_Cache;

   function Get_Restart_On_Exit_Arguments (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Restart_On_Exit_Arguments_Bind, "OS", "get_restart_on_exit_arguments", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Restart_On_Exit_Arguments;

   Delay_Usec_Bind : Runtime.Method_Cache;

   procedure Delay_Usec (Self : Godot.OS.OS; Usec : Integer) is
      Usec_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Usec);
   begin
      Runtime.Call (Delay_Usec_Bind, "OS", "delay_usec", 998575451, Runtime.Not_Null (Godot.Handle (Self)),
         [Usec_Argument'Address], System.Null_Address);
   end Delay_Usec;

   Delay_Msec_Bind : Runtime.Method_Cache;

   procedure Delay_Msec (Self : Godot.OS.OS; Msec : Integer) is
      Msec_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msec);
   begin
      Runtime.Call (Delay_Msec_Bind, "OS", "delay_msec", 998575451, Runtime.Not_Null (Godot.Handle (Self)),
         [Msec_Argument'Address], System.Null_Address);
   end Delay_Msec;

   Get_Locale_Bind : Runtime.Method_Cache;

   function Get_Locale (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Bind, "OS", "get_locale", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale;

   Get_Preferred_Locales_Bind : Runtime.Method_Cache;

   function Get_Preferred_Locales (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Preferred_Locales_Bind, "OS", "get_preferred_locales", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Preferred_Locales;

   Get_Locale_Language_Bind : Runtime.Method_Cache;

   function Get_Locale_Language (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Locale_Language_Bind, "OS", "get_locale_language", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Locale_Language;

   Get_Model_Name_Bind : Runtime.Method_Cache;

   function Get_Model_Name (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Model_Name_Bind, "OS", "get_model_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Model_Name;

   Is_Userfs_Persistent_Bind : Runtime.Method_Cache;

   function Is_Userfs_Persistent (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Userfs_Persistent_Bind, "OS", "is_userfs_persistent", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Userfs_Persistent;

   Is_Stdout_Verbose_Bind : Runtime.Method_Cache;

   function Is_Stdout_Verbose (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stdout_Verbose_Bind, "OS", "is_stdout_verbose", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Stdout_Verbose;

   Is_Debug_Build_Bind : Runtime.Method_Cache;

   function Is_Debug_Build (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Debug_Build_Bind, "OS", "is_debug_build", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Debug_Build;

   Get_Static_Memory_Usage_Bind : Runtime.Method_Cache;

   function Get_Static_Memory_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Static_Memory_Usage_Bind, "OS", "get_static_memory_usage", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Static_Memory_Usage;

   Get_Static_Memory_Peak_Usage_Bind : Runtime.Method_Cache;

   function Get_Static_Memory_Peak_Usage (Self : Godot.OS.OS) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Static_Memory_Peak_Usage_Bind, "OS", "get_static_memory_peak_usage", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Static_Memory_Peak_Usage;

   Get_Memory_Info_Bind : Runtime.Method_Cache;

   function Get_Memory_Info (Self : Godot.OS.OS) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Memory_Info_Bind, "OS", "get_memory_info", 3102165223, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Memory_Info;

   Move_To_Trash_Bind : Runtime.Method_Cache;

   function Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Move_To_Trash_Bind, "OS", "move_to_trash", 2113323047, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Move_To_Trash;

   procedure Move_To_Trash (Self : Godot.OS.OS; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Move_To_Trash (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.move_to_trash: " & Status_Of_Call'Image;
      end if;
   end Move_To_Trash;

   Get_User_Data_Dir_Bind : Runtime.Method_Cache;

   function Get_User_Data_Dir (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_User_Data_Dir_Bind, "OS", "get_user_data_dir", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_User_Data_Dir;

   Get_System_Dir_Bind : Runtime.Method_Cache;

   function Get_System_Dir
     (Self           : Godot.OS.OS;
      Dir            : Godot.OS.SystemDir;
      Shared_Storage : Boolean := True) return Godot.GString is
      Dir_Argument : aliased constant Interfaces.Integer_64 := Godot.OS.SystemDir'Enum_Rep (Dir);
      Shared_Storage_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Shared_Storage);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Dir_Bind, "OS", "get_system_dir", 3073895123, Runtime.Not_Null (Godot.Handle (Self)),
         [Dir_Argument'Address, Shared_Storage_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Dir;

   Get_Config_Dir_Bind : Runtime.Method_Cache;

   function Get_Config_Dir (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Config_Dir_Bind, "OS", "get_config_dir", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Config_Dir;

   Get_Data_Dir_Bind : Runtime.Method_Cache;

   function Get_Data_Dir (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Data_Dir_Bind, "OS", "get_data_dir", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data_Dir;

   Get_Cache_Dir_Bind : Runtime.Method_Cache;

   function Get_Cache_Dir (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Cache_Dir_Bind, "OS", "get_cache_dir", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cache_Dir;

   Get_Temp_Dir_Bind : Runtime.Method_Cache;

   function Get_Temp_Dir (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Temp_Dir_Bind, "OS", "get_temp_dir", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Temp_Dir;

   Get_Unique_Id_Bind : Runtime.Method_Cache;

   function Get_Unique_Id (Self : Godot.OS.OS) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Unique_Id_Bind, "OS", "get_unique_id", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unique_Id;

   Get_Keycode_String_Bind : Runtime.Method_Cache;

   function Get_Keycode_String (Self : Godot.OS.OS; Code : Godot.Global_Scope.Key) return Godot.GString is
      Code_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Code);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Keycode_String_Bind, "OS", "get_keycode_string", 2261993717,
         Runtime.Not_Null (Godot.Handle (Self)), [Code_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Keycode_String;

   Is_Keycode_Unicode_Bind : Runtime.Method_Cache;

   function Is_Keycode_Unicode (Self : Godot.OS.OS; Code : Wide_Wide_Character) return Boolean is
      Code_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Code);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Keycode_Unicode_Bind, "OS", "is_keycode_unicode", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Code_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Keycode_Unicode;

   Find_Keycode_From_String_Bind : Runtime.Method_Cache;

   function Find_Keycode_From_String (Self : Godot.OS.OS; String : Godot.GString) return Godot.Global_Scope.Key is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Keycode_From_String_Bind, "OS", "find_keycode_from_string", 1084858572,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Find_Keycode_From_String;

   Set_Use_File_Access_Save_And_Swap_Bind : Runtime.Method_Cache;

   procedure Set_Use_File_Access_Save_And_Swap (Self : Godot.OS.OS; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_File_Access_Save_And_Swap_Bind, "OS", "set_use_file_access_save_and_swap", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_File_Access_Save_And_Swap;

   Set_Thread_Name_Bind : Runtime.Method_Cache;

   function Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Thread_Name_Bind, "OS", "set_thread_name", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Set_Thread_Name;

   procedure Set_Thread_Name (Self : Godot.OS.OS; Name : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Set_Thread_Name (Self => Self, Name => Name);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "OS.set_thread_name: " & Status_Of_Call'Image;
      end if;
   end Set_Thread_Name;

   Get_Thread_Caller_Id_Bind : Runtime.Method_Cache;

   function Get_Thread_Caller_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Thread_Caller_Id_Bind, "OS", "get_thread_caller_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Thread_Caller_Id;

   Get_Main_Thread_Id_Bind : Runtime.Method_Cache;

   function Get_Main_Thread_Id (Self : Godot.OS.OS) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Main_Thread_Id_Bind, "OS", "get_main_thread_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Main_Thread_Id;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature (Self : Godot.OS.OS; Tag_Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "OS", "has_feature", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [Tag_Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Is_Sandboxed_Bind : Runtime.Method_Cache;

   function Is_Sandboxed (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sandboxed_Bind, "OS", "is_sandboxed", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sandboxed;

   Request_Permission_Bind : Runtime.Method_Cache;

   function Request_Permission (Self : Godot.OS.OS; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Request_Permission_Bind, "OS", "request_permission", 2323990056,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Request_Permission;

   Request_Permissions_Bind : Runtime.Method_Cache;

   function Request_Permissions (Self : Godot.OS.OS) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Request_Permissions_Bind, "OS", "request_permissions", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Request_Permissions;

   Get_Granted_Permissions_Bind : Runtime.Method_Cache;

   function Get_Granted_Permissions (Self : Godot.OS.OS) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Granted_Permissions_Bind, "OS", "get_granted_permissions", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Granted_Permissions;

   Revoke_Granted_Permissions_Bind : Runtime.Method_Cache;

   procedure Revoke_Granted_Permissions (Self : Godot.OS.OS) is
   begin
      Runtime.Call (Revoke_Granted_Permissions_Bind, "OS", "revoke_granted_permissions", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Revoke_Granted_Permissions;

   Add_Logger_Bind : Runtime.Method_Cache;

   procedure Add_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class) is
      Logger_Value_Argument : aliased constant System.Address := Godot.Handle (Logger_Value);
   begin
      Runtime.Call (Add_Logger_Bind, "OS", "add_logger", 4261188958, Runtime.Not_Null (Godot.Handle (Self)),
         [Logger_Value_Argument'Address], System.Null_Address);
   end Add_Logger;

   Remove_Logger_Bind : Runtime.Method_Cache;

   procedure Remove_Logger (Self : Godot.OS.OS; Logger_Value : Godot.Logger.Logger'Class) is
      Logger_Value_Argument : aliased constant System.Address := Godot.Handle (Logger_Value);
   begin
      Runtime.Call (Remove_Logger_Bind, "OS", "remove_logger", 4261188958, Runtime.Not_Null (Godot.Handle (Self)),
         [Logger_Value_Argument'Address], System.Null_Address);
   end Remove_Logger;

   function Get_Entropy (Size : Integer) return Godot.PackedByteArray is
   begin
      return Get_Entropy (Singleton, Size => Size);
   end Get_Entropy;

   function Get_System_Ca_Certificates return Godot.GString is
   begin
      return Get_System_Ca_Certificates (Singleton);
   end Get_System_Ca_Certificates;

   function Get_Connected_Midi_Inputs return Godot.PackedStringArray is
   begin
      return Get_Connected_Midi_Inputs (Singleton);
   end Get_Connected_Midi_Inputs;

   procedure Open_Midi_Inputs is
   begin
      Open_Midi_Inputs (Singleton);
   end Open_Midi_Inputs;

   procedure Close_Midi_Inputs is
   begin
      Close_Midi_Inputs (Singleton);
   end Close_Midi_Inputs;

   procedure Alert (Text : Godot.GString; Title : Godot.GString := "Alert!") is
   begin
      Alert (Singleton, Text => Text, Title => Title);
   end Alert;

   procedure Crash (Message : Godot.GString) is
   begin
      Crash (Singleton, Message => Message);
   end Crash;

   procedure Set_Low_Processor_Usage_Mode (Enable : Boolean) is
   begin
      Set_Low_Processor_Usage_Mode (Singleton, Enable => Enable);
   end Set_Low_Processor_Usage_Mode;

   function Is_In_Low_Processor_Usage_Mode return Boolean is
   begin
      return Is_In_Low_Processor_Usage_Mode (Singleton);
   end Is_In_Low_Processor_Usage_Mode;

   procedure Set_Low_Processor_Usage_Mode_Sleep_Usec (Usec : Integer) is
   begin
      Set_Low_Processor_Usage_Mode_Sleep_Usec (Singleton, Usec => Usec);
   end Set_Low_Processor_Usage_Mode_Sleep_Usec;

   function Get_Low_Processor_Usage_Mode_Sleep_Usec return Integer is
   begin
      return Get_Low_Processor_Usage_Mode_Sleep_Usec (Singleton);
   end Get_Low_Processor_Usage_Mode_Sleep_Usec;

   procedure Set_Delta_Smoothing (Delta_Smoothing_Enabled : Boolean) is
   begin
      Set_Delta_Smoothing (Singleton, Delta_Smoothing_Enabled => Delta_Smoothing_Enabled);
   end Set_Delta_Smoothing;

   function Is_Delta_Smoothing_Enabled return Boolean is
   begin
      return Is_Delta_Smoothing_Enabled (Singleton);
   end Is_Delta_Smoothing_Enabled;

   function Get_Processor_Count return Integer is
   begin
      return Get_Processor_Count (Singleton);
   end Get_Processor_Count;

   function Get_Processor_Name return Godot.GString is
   begin
      return Get_Processor_Name (Singleton);
   end Get_Processor_Name;

   function Get_System_Fonts return Godot.PackedStringArray is
   begin
      return Get_System_Fonts (Singleton);
   end Get_System_Fonts;

   function Get_System_Font_Path
     (Font_Name : Godot.GString;
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.GString is
   begin
      return Get_System_Font_Path (Singleton, Font_Name => Font_Name, Weight => Weight, Stretch => Stretch,
        Italic => Italic);
   end Get_System_Font_Path;

   function Get_System_Font_Path_For_Text
     (Font_Name : Godot.GString;
      Text      : Godot.GString;
      Locale    : Godot.GString := "";
      Script    : Godot.GString := "";
      Weight    : Integer := 400;
      Stretch   : Integer := 100;
      Italic    : Boolean := False) return Godot.PackedStringArray is
   begin
      return Get_System_Font_Path_For_Text (Singleton, Font_Name => Font_Name, Text => Text, Locale => Locale,
        Script => Script, Weight => Weight, Stretch => Stretch, Italic => Italic);
   end Get_System_Font_Path_For_Text;

   function Get_Executable_Path return Godot.GString is
   begin
      return Get_Executable_Path (Singleton);
   end Get_Executable_Path;

   function Read_String_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.GString is
   begin
      return Read_String_From_Stdin (Singleton, Buffer_Size => Buffer_Size);
   end Read_String_From_Stdin;

   function Read_Buffer_From_Stdin (Buffer_Size : Long_Long_Integer := 1024) return Godot.PackedByteArray is
   begin
      return Read_Buffer_From_Stdin (Singleton, Buffer_Size => Buffer_Size);
   end Read_Buffer_From_Stdin;

   function Get_Stdin_Type return Godot.OS.StdHandleType is
   begin
      return Get_Stdin_Type (Singleton);
   end Get_Stdin_Type;

   function Get_Stdout_Type return Godot.OS.StdHandleType is
   begin
      return Get_Stdout_Type (Singleton);
   end Get_Stdout_Type;

   function Get_Stderr_Type return Godot.OS.StdHandleType is
   begin
      return Get_Stderr_Type (Singleton);
   end Get_Stderr_Type;

   function Execute
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Output       : Godot.GArray := Godot.Empty;
      Read_Stderr  : Boolean := False;
      Open_Console : Boolean := False) return Integer is
   begin
      return Execute (Singleton, Path => Path, Arguments => Arguments, Output => Output, Read_Stderr => Read_Stderr,
        Open_Console => Open_Console);
   end Execute;

   function Execute_With_Pipe
     (Path      : Godot.GString;
      Arguments : Godot.PackedStringArray;
      Blocking  : Boolean := True) return Godot.Dictionary is
   begin
      return Execute_With_Pipe (Singleton, Path => Path, Arguments => Arguments, Blocking => Blocking);
   end Execute_With_Pipe;

   function Create_Process
     (Path         : Godot.GString;
      Arguments    : Godot.PackedStringArray;
      Open_Console : Boolean := False) return Integer is
   begin
      return Create_Process (Singleton, Path => Path, Arguments => Arguments, Open_Console => Open_Console);
   end Create_Process;

   function Create_Instance (Arguments : Godot.PackedStringArray) return Integer is
   begin
      return Create_Instance (Singleton, Arguments => Arguments);
   end Create_Instance;

   function Open_With_Program
     (Program_Path : Godot.GString;
      Paths        : Godot.PackedStringArray) return Godot.Global_Scope.Error is
   begin
      return Open_With_Program (Singleton, Program_Path => Program_Path, Paths => Paths);
   end Open_With_Program;

   procedure Open_With_Program (Program_Path : Godot.GString; Paths : Godot.PackedStringArray) is
   begin
      Open_With_Program (Singleton, Program_Path => Program_Path, Paths => Paths);
   end Open_With_Program;

   function Kill (Pid : Integer) return Godot.Global_Scope.Error is
   begin
      return Kill (Singleton, Pid => Pid);
   end Kill;

   procedure Kill (Pid : Integer) is
   begin
      Kill (Singleton, Pid => Pid);
   end Kill;

   function Shell_Open (Uri : Godot.GString) return Godot.Global_Scope.Error is
   begin
      return Shell_Open (Singleton, Uri => Uri);
   end Shell_Open;

   procedure Shell_Open (Uri : Godot.GString) is
   begin
      Shell_Open (Singleton, Uri => Uri);
   end Shell_Open;

   function Shell_Show_In_File_Manager
     (File_Or_Dir_Path : Godot.GString;
      Open_Folder      : Boolean := True) return Godot.Global_Scope.Error is
   begin
      return Shell_Show_In_File_Manager (Singleton, File_Or_Dir_Path => File_Or_Dir_Path, Open_Folder => Open_Folder);
   end Shell_Show_In_File_Manager;

   procedure Shell_Show_In_File_Manager (File_Or_Dir_Path : Godot.GString; Open_Folder : Boolean := True) is
   begin
      Shell_Show_In_File_Manager (Singleton, File_Or_Dir_Path => File_Or_Dir_Path, Open_Folder => Open_Folder);
   end Shell_Show_In_File_Manager;

   function Is_Process_Running (Pid : Integer) return Boolean is
   begin
      return Is_Process_Running (Singleton, Pid => Pid);
   end Is_Process_Running;

   function Get_Process_Exit_Code (Pid : Integer) return Integer is
   begin
      return Get_Process_Exit_Code (Singleton, Pid => Pid);
   end Get_Process_Exit_Code;

   function Get_Process_Id return Integer is
   begin
      return Get_Process_Id (Singleton);
   end Get_Process_Id;

   function Has_Environment (Variable : Godot.GString) return Boolean is
   begin
      return Has_Environment (Singleton, Variable => Variable);
   end Has_Environment;

   function Get_Environment (Variable : Godot.GString) return Godot.GString is
   begin
      return Get_Environment (Singleton, Variable => Variable);
   end Get_Environment;

   procedure Set_Environment (Variable : Godot.GString; Value : Godot.GString) is
   begin
      Set_Environment (Singleton, Variable => Variable, Value => Value);
   end Set_Environment;

   procedure Unset_Environment (Variable : Godot.GString) is
   begin
      Unset_Environment (Singleton, Variable => Variable);
   end Unset_Environment;

   function Get_Name return Godot.GString is
   begin
      return Get_Name (Singleton);
   end Get_Name;

   function Get_Distribution_Name return Godot.GString is
   begin
      return Get_Distribution_Name (Singleton);
   end Get_Distribution_Name;

   function Get_Version return Godot.GString is
   begin
      return Get_Version (Singleton);
   end Get_Version;

   function Get_Version_Alias return Godot.GString is
   begin
      return Get_Version_Alias (Singleton);
   end Get_Version_Alias;

   function Get_Cmdline_Args return Godot.PackedStringArray is
   begin
      return Get_Cmdline_Args (Singleton);
   end Get_Cmdline_Args;

   function Get_Cmdline_User_Args return Godot.PackedStringArray is
   begin
      return Get_Cmdline_User_Args (Singleton);
   end Get_Cmdline_User_Args;

   function Get_Video_Adapter_Driver_Info return Godot.PackedStringArray is
   begin
      return Get_Video_Adapter_Driver_Info (Singleton);
   end Get_Video_Adapter_Driver_Info;

   procedure Set_Restart_On_Exit (Restart : Boolean; Arguments : Godot.PackedStringArray := Godot.Empty) is
   begin
      Set_Restart_On_Exit (Singleton, Restart => Restart, Arguments => Arguments);
   end Set_Restart_On_Exit;

   function Is_Restart_On_Exit_Set return Boolean is
   begin
      return Is_Restart_On_Exit_Set (Singleton);
   end Is_Restart_On_Exit_Set;

   function Get_Restart_On_Exit_Arguments return Godot.PackedStringArray is
   begin
      return Get_Restart_On_Exit_Arguments (Singleton);
   end Get_Restart_On_Exit_Arguments;

   procedure Delay_Usec (Usec : Integer) is
   begin
      Delay_Usec (Singleton, Usec => Usec);
   end Delay_Usec;

   procedure Delay_Msec (Msec : Integer) is
   begin
      Delay_Msec (Singleton, Msec => Msec);
   end Delay_Msec;

   function Get_Locale return Godot.GString is
   begin
      return Get_Locale (Singleton);
   end Get_Locale;

   function Get_Preferred_Locales return Godot.PackedStringArray is
   begin
      return Get_Preferred_Locales (Singleton);
   end Get_Preferred_Locales;

   function Get_Locale_Language return Godot.GString is
   begin
      return Get_Locale_Language (Singleton);
   end Get_Locale_Language;

   function Get_Model_Name return Godot.GString is
   begin
      return Get_Model_Name (Singleton);
   end Get_Model_Name;

   function Is_Userfs_Persistent return Boolean is
   begin
      return Is_Userfs_Persistent (Singleton);
   end Is_Userfs_Persistent;

   function Is_Stdout_Verbose return Boolean is
   begin
      return Is_Stdout_Verbose (Singleton);
   end Is_Stdout_Verbose;

   function Is_Debug_Build return Boolean is
   begin
      return Is_Debug_Build (Singleton);
   end Is_Debug_Build;

   function Get_Static_Memory_Usage return Interfaces.Unsigned_64 is
   begin
      return Get_Static_Memory_Usage (Singleton);
   end Get_Static_Memory_Usage;

   function Get_Static_Memory_Peak_Usage return Interfaces.Unsigned_64 is
   begin
      return Get_Static_Memory_Peak_Usage (Singleton);
   end Get_Static_Memory_Peak_Usage;

   function Get_Memory_Info return Godot.Dictionary is
   begin
      return Get_Memory_Info (Singleton);
   end Get_Memory_Info;

   function Move_To_Trash (Path : Godot.GString) return Godot.Global_Scope.Error is
   begin
      return Move_To_Trash (Singleton, Path => Path);
   end Move_To_Trash;

   procedure Move_To_Trash (Path : Godot.GString) is
   begin
      Move_To_Trash (Singleton, Path => Path);
   end Move_To_Trash;

   function Get_User_Data_Dir return Godot.GString is
   begin
      return Get_User_Data_Dir (Singleton);
   end Get_User_Data_Dir;

   function Get_System_Dir (Dir : Godot.OS.SystemDir; Shared_Storage : Boolean := True) return Godot.GString is
   begin
      return Get_System_Dir (Singleton, Dir => Dir, Shared_Storage => Shared_Storage);
   end Get_System_Dir;

   function Get_Config_Dir return Godot.GString is
   begin
      return Get_Config_Dir (Singleton);
   end Get_Config_Dir;

   function Get_Data_Dir return Godot.GString is
   begin
      return Get_Data_Dir (Singleton);
   end Get_Data_Dir;

   function Get_Cache_Dir return Godot.GString is
   begin
      return Get_Cache_Dir (Singleton);
   end Get_Cache_Dir;

   function Get_Temp_Dir return Godot.GString is
   begin
      return Get_Temp_Dir (Singleton);
   end Get_Temp_Dir;

   function Get_Unique_Id return Godot.GString is
   begin
      return Get_Unique_Id (Singleton);
   end Get_Unique_Id;

   function Get_Keycode_String (Code : Godot.Global_Scope.Key) return Godot.GString is
   begin
      return Get_Keycode_String (Singleton, Code => Code);
   end Get_Keycode_String;

   function Is_Keycode_Unicode (Code : Wide_Wide_Character) return Boolean is
   begin
      return Is_Keycode_Unicode (Singleton, Code => Code);
   end Is_Keycode_Unicode;

   function Find_Keycode_From_String (String : Godot.GString) return Godot.Global_Scope.Key is
   begin
      return Find_Keycode_From_String (Singleton, String => String);
   end Find_Keycode_From_String;

   procedure Set_Use_File_Access_Save_And_Swap (Enabled : Boolean) is
   begin
      Set_Use_File_Access_Save_And_Swap (Singleton, Enabled => Enabled);
   end Set_Use_File_Access_Save_And_Swap;

   function Set_Thread_Name (Name : Godot.GString) return Godot.Global_Scope.Error is
   begin
      return Set_Thread_Name (Singleton, Name => Name);
   end Set_Thread_Name;

   procedure Set_Thread_Name (Name : Godot.GString) is
   begin
      Set_Thread_Name (Singleton, Name => Name);
   end Set_Thread_Name;

   function Get_Thread_Caller_Id return Interfaces.Unsigned_64 is
   begin
      return Get_Thread_Caller_Id (Singleton);
   end Get_Thread_Caller_Id;

   function Get_Main_Thread_Id return Interfaces.Unsigned_64 is
   begin
      return Get_Main_Thread_Id (Singleton);
   end Get_Main_Thread_Id;

   function Has_Feature (Tag_Name : Godot.GString) return Boolean is
   begin
      return Has_Feature (Singleton, Tag_Name => Tag_Name);
   end Has_Feature;

   function Is_Sandboxed return Boolean is
   begin
      return Is_Sandboxed (Singleton);
   end Is_Sandboxed;

   function Request_Permission (Name : Godot.GString) return Boolean is
   begin
      return Request_Permission (Singleton, Name => Name);
   end Request_Permission;

   function Request_Permissions return Boolean is
   begin
      return Request_Permissions (Singleton);
   end Request_Permissions;

   function Get_Granted_Permissions return Godot.PackedStringArray is
   begin
      return Get_Granted_Permissions (Singleton);
   end Get_Granted_Permissions;

   procedure Revoke_Granted_Permissions is
   begin
      Revoke_Granted_Permissions (Singleton);
   end Revoke_Granted_Permissions;

   procedure Add_Logger (Logger_Value : Godot.Logger.Logger'Class) is
   begin
      Add_Logger (Singleton, Logger_Value => Logger_Value);
   end Add_Logger;

   procedure Remove_Logger (Logger_Value : Godot.Logger.Logger'Class) is
   begin
      Remove_Logger (Singleton, Logger_Value => Logger_Value);
   end Remove_Logger;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OS", New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access,
           Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OS", Godot.OS.OS'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OS;
