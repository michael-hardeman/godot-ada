--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MainLoop;
with Godot.Runtime;
with Godot.ScriptLanguage;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Engine is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Engine.Engine do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Engine is
   begin
      return Engine (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Engine"), Engine'Tag, Owned => False));
   end Singleton;

   function Create return Engine'Class is
   begin
      return Engine'Class (Runtime.Construct_Object ("Engine", Engine'Tag));
   end Create;

   Set_Physics_Ticks_Per_Second_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine; Physics_Ticks_Per_Second : Integer) is
      Physics_Ticks_Per_Second_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Physics_Ticks_Per_Second);
   begin
      Runtime.Call (Set_Physics_Ticks_Per_Second_Bind, "Engine", "set_physics_ticks_per_second", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Physics_Ticks_Per_Second_Argument'Address], System.Null_Address);
   end Set_Physics_Ticks_Per_Second;

   Get_Physics_Ticks_Per_Second_Bind : Runtime.Method_Cache;

   function Get_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Ticks_Per_Second_Bind, "Engine", "get_physics_ticks_per_second", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Physics_Ticks_Per_Second;

   Set_Max_Physics_Steps_Per_Frame_Bind : Runtime.Method_Cache;

   procedure Set_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine; Max_Physics_Steps : Integer) is
      Max_Physics_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Physics_Steps);
   begin
      Runtime.Call (Set_Max_Physics_Steps_Per_Frame_Bind, "Engine", "set_max_physics_steps_per_frame", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Physics_Steps_Argument'Address], System.Null_Address);
   end Set_Max_Physics_Steps_Per_Frame;

   Get_Max_Physics_Steps_Per_Frame_Bind : Runtime.Method_Cache;

   function Get_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Physics_Steps_Per_Frame_Bind, "Engine", "get_max_physics_steps_per_frame", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Physics_Steps_Per_Frame;

   Set_Physics_Jitter_Fix_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Jitter_Fix (Self : Godot.Engine.Engine; Physics_Jitter_Fix : Long_Float) is
      Physics_Jitter_Fix_Argument : aliased constant Long_Float := Physics_Jitter_Fix;
   begin
      Runtime.Call (Set_Physics_Jitter_Fix_Bind, "Engine", "set_physics_jitter_fix", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Physics_Jitter_Fix_Argument'Address], System.Null_Address);
   end Set_Physics_Jitter_Fix;

   Get_Physics_Jitter_Fix_Bind : Runtime.Method_Cache;

   function Get_Physics_Jitter_Fix (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Jitter_Fix_Bind, "Engine", "get_physics_jitter_fix", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Jitter_Fix;

   Get_Physics_Interpolation_Fraction_Bind : Runtime.Method_Cache;

   function Get_Physics_Interpolation_Fraction (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Interpolation_Fraction_Bind, "Engine", "get_physics_interpolation_fraction",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Interpolation_Fraction;

   Set_Max_Fps_Bind : Runtime.Method_Cache;

   procedure Set_Max_Fps (Self : Godot.Engine.Engine; Max_Fps : Integer) is
      Max_Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Fps);
   begin
      Runtime.Call (Set_Max_Fps_Bind, "Engine", "set_max_fps", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Fps_Argument'Address], System.Null_Address);
   end Set_Max_Fps;

   Get_Max_Fps_Bind : Runtime.Method_Cache;

   function Get_Max_Fps (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Fps_Bind, "Engine", "get_max_fps", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Fps;

   Set_Time_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Time_Scale (Self : Godot.Engine.Engine; Time_Scale : Long_Float) is
      Time_Scale_Argument : aliased constant Long_Float := Time_Scale;
   begin
      Runtime.Call (Set_Time_Scale_Bind, "Engine", "set_time_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Scale_Argument'Address], System.Null_Address);
   end Set_Time_Scale;

   Get_Time_Scale_Bind : Runtime.Method_Cache;

   function Get_Time_Scale (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Scale_Bind, "Engine", "get_time_scale", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_Scale;

   Get_Frames_Drawn_Bind : Runtime.Method_Cache;

   function Get_Frames_Drawn (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frames_Drawn_Bind, "Engine", "get_frames_drawn", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frames_Drawn;

   Get_Frames_Per_Second_Bind : Runtime.Method_Cache;

   function Get_Frames_Per_Second (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frames_Per_Second_Bind, "Engine", "get_frames_per_second", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Frames_Per_Second;

   Get_Physics_Frames_Bind : Runtime.Method_Cache;

   function Get_Physics_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Frames_Bind, "Engine", "get_physics_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Physics_Frames;

   Get_Process_Frames_Bind : Runtime.Method_Cache;

   function Get_Process_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Frames_Bind, "Engine", "get_process_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Process_Frames;

   Get_Main_Loop_Bind : Runtime.Method_Cache;

   function Get_Main_Loop (Self : Godot.Engine.Engine) return Godot.MainLoop.MainLoop'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Main_Loop_Bind, "Engine", "get_main_loop", 1016888095, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MainLoop.MainLoop'Class (Runtime.Wrap (Result, Godot.MainLoop.MainLoop'Tag, Owned => False));
   end Get_Main_Loop;

   Get_Version_Info_Bind : Runtime.Method_Cache;

   function Get_Version_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Version_Info_Bind, "Engine", "get_version_info", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version_Info;

   Get_Author_Info_Bind : Runtime.Method_Cache;

   function Get_Author_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Author_Info_Bind, "Engine", "get_author_info", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Author_Info;

   Get_Copyright_Info_Bind : Runtime.Method_Cache;

   function Get_Copyright_Info (Self : Godot.Engine.Engine) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Copyright_Info_Bind, "Engine", "get_copyright_info", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Copyright_Info;

   Get_Donor_Info_Bind : Runtime.Method_Cache;

   function Get_Donor_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Donor_Info_Bind, "Engine", "get_donor_info", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Donor_Info;

   Get_License_Info_Bind : Runtime.Method_Cache;

   function Get_License_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_License_Info_Bind, "Engine", "get_license_info", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_License_Info;

   Get_License_Text_Bind : Runtime.Method_Cache;

   function Get_License_Text (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_License_Text_Bind, "Engine", "get_license_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_License_Text;

   Get_Architecture_Name_Bind : Runtime.Method_Cache;

   function Get_Architecture_Name (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Architecture_Name_Bind, "Engine", "get_architecture_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Architecture_Name;

   Is_In_Physics_Frame_Bind : Runtime.Method_Cache;

   function Is_In_Physics_Frame (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Physics_Frame_Bind, "Engine", "is_in_physics_frame", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_In_Physics_Frame;

   Has_Singleton_Bind : Runtime.Method_Cache;

   function Has_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Singleton_Bind, "Engine", "has_singleton", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Singleton;

   Get_Singleton_Bind : Runtime.Method_Cache;

   function Get_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Godot.Object.Object'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Singleton_Bind, "Engine", "get_singleton", 1371597918, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Singleton;

   Register_Singleton_Bind : Runtime.Method_Cache;

   procedure Register_Singleton
     (Self     : Godot.Engine.Engine;
      Name     : Godot.StringName;
      Instance : Godot.Object.Object'Class) is
      Instance_Argument : aliased constant System.Address := Godot.Handle (Instance);
   begin
      Runtime.Call (Register_Singleton_Bind, "Engine", "register_singleton", 965313290,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Instance_Argument'Address],
         System.Null_Address);
   end Register_Singleton;

   Unregister_Singleton_Bind : Runtime.Method_Cache;

   procedure Unregister_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Singleton_Bind, "Engine", "unregister_singleton", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Singleton;

   Get_Singleton_List_Bind : Runtime.Method_Cache;

   function Get_Singleton_List (Self : Godot.Engine.Engine) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Singleton_List_Bind, "Engine", "get_singleton_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Singleton_List;

   Register_Script_Language_Bind : Runtime.Method_Cache;

   function Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error is
      Language_Argument : aliased constant System.Address := Godot.Handle (Language);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Register_Script_Language_Bind, "Engine", "register_script_language", 1850254898,
         Runtime.Not_Null (Godot.Handle (Self)), [Language_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Register_Script_Language;

   procedure Register_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Register_Script_Language (Self => Self,
        Language => Language);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Engine.register_script_language: " & Status_Of_Call'Image;
      end if;
   end Register_Script_Language;

   Unregister_Script_Language_Bind : Runtime.Method_Cache;

   function Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error is
      Language_Argument : aliased constant System.Address := Godot.Handle (Language);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Unregister_Script_Language_Bind, "Engine", "unregister_script_language", 1850254898,
         Runtime.Not_Null (Godot.Handle (Self)), [Language_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Unregister_Script_Language;

   procedure Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Unregister_Script_Language (Self => Self,
        Language => Language);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Engine.unregister_script_language: " & Status_Of_Call'Image;
      end if;
   end Unregister_Script_Language;

   Get_Script_Language_Count_Bind : Runtime.Method_Cache;

   function Get_Script_Language_Count (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Script_Language_Count_Bind, "Engine", "get_script_language_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Script_Language_Count;

   Get_Script_Language_Bind : Runtime.Method_Cache;

   function Get_Script_Language
     (Self  : Godot.Engine.Engine;
      Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Script_Language_Bind, "Engine", "get_script_language", 2151255799,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.ScriptLanguage.ScriptLanguage'Class (Runtime.Wrap (Result, Godot.ScriptLanguage.ScriptLanguage'Tag,
         Owned => False));
   end Get_Script_Language;

   Capture_Script_Backtraces_Bind : Runtime.Method_Cache;

   function Capture_Script_Backtraces
     (Self              : Godot.Engine.Engine;
      Include_Variables : Boolean := False) return Godot.GArray is
      Include_Variables_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Variables);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Capture_Script_Backtraces_Bind, "Engine", "capture_script_backtraces", 873284517,
         Runtime.Not_Null (Godot.Handle (Self)), [Include_Variables_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Capture_Script_Backtraces;

   Is_Editor_Hint_Bind : Runtime.Method_Cache;

   function Is_Editor_Hint (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editor_Hint_Bind, "Engine", "is_editor_hint", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editor_Hint;

   Is_Embedded_In_Editor_Bind : Runtime.Method_Cache;

   function Is_Embedded_In_Editor (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Embedded_In_Editor_Bind, "Engine", "is_embedded_in_editor", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Embedded_In_Editor;

   Get_Write_Movie_Path_Bind : Runtime.Method_Cache;

   function Get_Write_Movie_Path (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Write_Movie_Path_Bind, "Engine", "get_write_movie_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Write_Movie_Path;

   Set_Print_To_Stdout_Bind : Runtime.Method_Cache;

   procedure Set_Print_To_Stdout (Self : Godot.Engine.Engine; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Print_To_Stdout_Bind, "Engine", "set_print_to_stdout", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Print_To_Stdout;

   Is_Printing_To_Stdout_Bind : Runtime.Method_Cache;

   function Is_Printing_To_Stdout (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Printing_To_Stdout_Bind, "Engine", "is_printing_to_stdout", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Printing_To_Stdout;

   Set_Print_Error_Messages_Bind : Runtime.Method_Cache;

   procedure Set_Print_Error_Messages (Self : Godot.Engine.Engine; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Print_Error_Messages_Bind, "Engine", "set_print_error_messages", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Print_Error_Messages;

   Is_Printing_Error_Messages_Bind : Runtime.Method_Cache;

   function Is_Printing_Error_Messages (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Printing_Error_Messages_Bind, "Engine", "is_printing_error_messages", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Printing_Error_Messages;

   procedure Set_Physics_Ticks_Per_Second (Physics_Ticks_Per_Second : Integer) is
   begin
      Set_Physics_Ticks_Per_Second (Singleton, Physics_Ticks_Per_Second => Physics_Ticks_Per_Second);
   end Set_Physics_Ticks_Per_Second;

   function Get_Physics_Ticks_Per_Second return Integer is
   begin
      return Get_Physics_Ticks_Per_Second (Singleton);
   end Get_Physics_Ticks_Per_Second;

   procedure Set_Max_Physics_Steps_Per_Frame (Max_Physics_Steps : Integer) is
   begin
      Set_Max_Physics_Steps_Per_Frame (Singleton, Max_Physics_Steps => Max_Physics_Steps);
   end Set_Max_Physics_Steps_Per_Frame;

   function Get_Max_Physics_Steps_Per_Frame return Integer is
   begin
      return Get_Max_Physics_Steps_Per_Frame (Singleton);
   end Get_Max_Physics_Steps_Per_Frame;

   procedure Set_Physics_Jitter_Fix (Physics_Jitter_Fix : Long_Float) is
   begin
      Set_Physics_Jitter_Fix (Singleton, Physics_Jitter_Fix => Physics_Jitter_Fix);
   end Set_Physics_Jitter_Fix;

   function Get_Physics_Jitter_Fix return Long_Float is
   begin
      return Get_Physics_Jitter_Fix (Singleton);
   end Get_Physics_Jitter_Fix;

   function Get_Physics_Interpolation_Fraction return Long_Float is
   begin
      return Get_Physics_Interpolation_Fraction (Singleton);
   end Get_Physics_Interpolation_Fraction;

   procedure Set_Max_Fps (Max_Fps : Integer) is
   begin
      Set_Max_Fps (Singleton, Max_Fps => Max_Fps);
   end Set_Max_Fps;

   function Get_Max_Fps return Integer is
   begin
      return Get_Max_Fps (Singleton);
   end Get_Max_Fps;

   procedure Set_Time_Scale (Time_Scale : Long_Float) is
   begin
      Set_Time_Scale (Singleton, Time_Scale => Time_Scale);
   end Set_Time_Scale;

   function Get_Time_Scale return Long_Float is
   begin
      return Get_Time_Scale (Singleton);
   end Get_Time_Scale;

   function Get_Frames_Drawn return Integer is
   begin
      return Get_Frames_Drawn (Singleton);
   end Get_Frames_Drawn;

   function Get_Frames_Per_Second return Long_Float is
   begin
      return Get_Frames_Per_Second (Singleton);
   end Get_Frames_Per_Second;

   function Get_Physics_Frames return Interfaces.Unsigned_64 is
   begin
      return Get_Physics_Frames (Singleton);
   end Get_Physics_Frames;

   function Get_Process_Frames return Interfaces.Unsigned_64 is
   begin
      return Get_Process_Frames (Singleton);
   end Get_Process_Frames;

   function Get_Main_Loop return Godot.MainLoop.MainLoop'Class is
   begin
      return Get_Main_Loop (Singleton);
   end Get_Main_Loop;

   function Get_Version_Info return Godot.Dictionary is
   begin
      return Get_Version_Info (Singleton);
   end Get_Version_Info;

   function Get_Author_Info return Godot.Dictionary is
   begin
      return Get_Author_Info (Singleton);
   end Get_Author_Info;

   function Get_Copyright_Info return Godot.GArray is
   begin
      return Get_Copyright_Info (Singleton);
   end Get_Copyright_Info;

   function Get_Donor_Info return Godot.Dictionary is
   begin
      return Get_Donor_Info (Singleton);
   end Get_Donor_Info;

   function Get_License_Info return Godot.Dictionary is
   begin
      return Get_License_Info (Singleton);
   end Get_License_Info;

   function Get_License_Text return Godot.GString is
   begin
      return Get_License_Text (Singleton);
   end Get_License_Text;

   function Get_Architecture_Name return Godot.GString is
   begin
      return Get_Architecture_Name (Singleton);
   end Get_Architecture_Name;

   function Is_In_Physics_Frame return Boolean is
   begin
      return Is_In_Physics_Frame (Singleton);
   end Is_In_Physics_Frame;

   function Has_Singleton (Name : Godot.StringName) return Boolean is
   begin
      return Has_Singleton (Singleton, Name => Name);
   end Has_Singleton;

   function Get_Singleton (Name : Godot.StringName) return Godot.Object.Object'Class is
   begin
      return Get_Singleton (Singleton, Name => Name);
   end Get_Singleton;

   procedure Register_Singleton (Name : Godot.StringName; Instance : Godot.Object.Object'Class) is
   begin
      Register_Singleton (Singleton, Name => Name, Instance => Instance);
   end Register_Singleton;

   procedure Unregister_Singleton (Name : Godot.StringName) is
   begin
      Unregister_Singleton (Singleton, Name => Name);
   end Unregister_Singleton;

   function Get_Singleton_List return Godot.PackedStringArray is
   begin
      return Get_Singleton_List (Singleton);
   end Get_Singleton_List;

   function Register_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error is
   begin
      return Register_Script_Language (Singleton, Language => Language);
   end Register_Script_Language;

   procedure Register_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class) is
   begin
      Register_Script_Language (Singleton, Language => Language);
   end Register_Script_Language;

   function Unregister_Script_Language
     (Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error is
   begin
      return Unregister_Script_Language (Singleton, Language => Language);
   end Unregister_Script_Language;

   procedure Unregister_Script_Language (Language : Godot.ScriptLanguage.ScriptLanguage'Class) is
   begin
      Unregister_Script_Language (Singleton, Language => Language);
   end Unregister_Script_Language;

   function Get_Script_Language_Count return Integer is
   begin
      return Get_Script_Language_Count (Singleton);
   end Get_Script_Language_Count;

   function Get_Script_Language (Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class is
   begin
      return Get_Script_Language (Singleton, Index => Index);
   end Get_Script_Language;

   function Capture_Script_Backtraces (Include_Variables : Boolean := False) return Godot.GArray is
   begin
      return Capture_Script_Backtraces (Singleton, Include_Variables => Include_Variables);
   end Capture_Script_Backtraces;

   function Is_Editor_Hint return Boolean is
   begin
      return Is_Editor_Hint (Singleton);
   end Is_Editor_Hint;

   function Is_Embedded_In_Editor return Boolean is
   begin
      return Is_Embedded_In_Editor (Singleton);
   end Is_Embedded_In_Editor;

   function Get_Write_Movie_Path return Godot.GString is
   begin
      return Get_Write_Movie_Path (Singleton);
   end Get_Write_Movie_Path;

   procedure Set_Print_To_Stdout (Enabled : Boolean) is
   begin
      Set_Print_To_Stdout (Singleton, Enabled => Enabled);
   end Set_Print_To_Stdout;

   function Is_Printing_To_Stdout return Boolean is
   begin
      return Is_Printing_To_Stdout (Singleton);
   end Is_Printing_To_Stdout;

   procedure Set_Print_Error_Messages (Enabled : Boolean) is
   begin
      Set_Print_Error_Messages (Singleton, Enabled => Enabled);
   end Set_Print_Error_Messages;

   function Is_Printing_Error_Messages return Boolean is
   begin
      return Is_Printing_Error_Messages (Singleton);
   end Is_Printing_Error_Messages;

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
         Class := Registry.New_Class (Name, "Engine", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("Engine", Godot.Engine.Engine'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Engine;
