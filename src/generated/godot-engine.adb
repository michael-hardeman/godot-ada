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
      return Engine (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Engine"), Engine'Tag, Counted => False,
        Owned => False));
   end Singleton;

   function Create return Engine'Class is
   begin
      return Engine'Class (Runtime.Construct_Object ("Engine", Engine'Tag, Counted => False));
   end Create;

   Set_Physics_Ticks_Per_Second_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine; Physics_Ticks_Per_Second : Integer) is
      Physics_Ticks_Per_Second_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Physics_Ticks_Per_Second);
   begin
      Runtime.Call (Set_Physics_Ticks_Per_Second_Bind, "Engine", "set_physics_ticks_per_second", 1286410249,
         Godot.Handle (Self), [Physics_Ticks_Per_Second_Argument'Address], System.Null_Address);
   end Set_Physics_Ticks_Per_Second;

   Get_Physics_Ticks_Per_Second_Bind : Runtime.Method_Cache;

   function Get_Physics_Ticks_Per_Second (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Ticks_Per_Second_Bind, "Engine", "get_physics_ticks_per_second", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Physics_Ticks_Per_Second;

   Set_Max_Physics_Steps_Per_Frame_Bind : Runtime.Method_Cache;

   procedure Set_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine; Max_Physics_Steps : Integer) is
      Max_Physics_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Physics_Steps);
   begin
      Runtime.Call (Set_Max_Physics_Steps_Per_Frame_Bind, "Engine", "set_max_physics_steps_per_frame", 1286410249,
         Godot.Handle (Self), [Max_Physics_Steps_Argument'Address], System.Null_Address);
   end Set_Max_Physics_Steps_Per_Frame;

   Get_Max_Physics_Steps_Per_Frame_Bind : Runtime.Method_Cache;

   function Get_Max_Physics_Steps_Per_Frame (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Physics_Steps_Per_Frame_Bind, "Engine", "get_max_physics_steps_per_frame", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Physics_Steps_Per_Frame;

   Set_Physics_Jitter_Fix_Bind : Runtime.Method_Cache;

   procedure Set_Physics_Jitter_Fix (Self : Godot.Engine.Engine; Physics_Jitter_Fix : Long_Float) is
      Physics_Jitter_Fix_Argument : aliased constant Long_Float := Physics_Jitter_Fix;
   begin
      Runtime.Call (Set_Physics_Jitter_Fix_Bind, "Engine", "set_physics_jitter_fix", 373806689, Godot.Handle (Self),
         [Physics_Jitter_Fix_Argument'Address], System.Null_Address);
   end Set_Physics_Jitter_Fix;

   Get_Physics_Jitter_Fix_Bind : Runtime.Method_Cache;

   function Get_Physics_Jitter_Fix (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Jitter_Fix_Bind, "Engine", "get_physics_jitter_fix", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Jitter_Fix;

   Get_Physics_Interpolation_Fraction_Bind : Runtime.Method_Cache;

   function Get_Physics_Interpolation_Fraction (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Physics_Interpolation_Fraction_Bind, "Engine", "get_physics_interpolation_fraction",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Physics_Interpolation_Fraction;

   Set_Max_Fps_Bind : Runtime.Method_Cache;

   procedure Set_Max_Fps (Self : Godot.Engine.Engine; Max_Fps : Integer) is
      Max_Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Fps);
   begin
      Runtime.Call (Set_Max_Fps_Bind, "Engine", "set_max_fps", 1286410249, Godot.Handle (Self),
         [Max_Fps_Argument'Address], System.Null_Address);
   end Set_Max_Fps;

   Get_Max_Fps_Bind : Runtime.Method_Cache;

   function Get_Max_Fps (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Fps_Bind, "Engine", "get_max_fps", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Get_Max_Fps;

   Set_Time_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Time_Scale (Self : Godot.Engine.Engine; Time_Scale : Long_Float) is
      Time_Scale_Argument : aliased constant Long_Float := Time_Scale;
   begin
      Runtime.Call (Set_Time_Scale_Bind, "Engine", "set_time_scale", 373806689, Godot.Handle (Self),
         [Time_Scale_Argument'Address], System.Null_Address);
   end Set_Time_Scale;

   Get_Time_Scale_Bind : Runtime.Method_Cache;

   function Get_Time_Scale (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Time_Scale_Bind, "Engine", "get_time_scale", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Time_Scale;

   Get_Frames_Drawn_Bind : Runtime.Method_Cache;

   function Get_Frames_Drawn (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Frames_Drawn_Bind, "Engine", "get_frames_drawn", 2455072627, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Frames_Drawn;

   Get_Frames_Per_Second_Bind : Runtime.Method_Cache;

   function Get_Frames_Per_Second (Self : Godot.Engine.Engine) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frames_Per_Second_Bind, "Engine", "get_frames_per_second", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Frames_Per_Second;

   Get_Physics_Frames_Bind : Runtime.Method_Cache;

   function Get_Physics_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Physics_Frames_Bind, "Engine", "get_physics_frames", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Physics_Frames;

   Get_Process_Frames_Bind : Runtime.Method_Cache;

   function Get_Process_Frames (Self : Godot.Engine.Engine) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Process_Frames_Bind, "Engine", "get_process_frames", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Process_Frames;

   Get_Main_Loop_Bind : Runtime.Method_Cache;

   function Get_Main_Loop (Self : Godot.Engine.Engine) return Godot.MainLoop.MainLoop'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Main_Loop_Bind, "Engine", "get_main_loop", 1016888095, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MainLoop.MainLoop'Class (Runtime.Wrap (Result, Godot.MainLoop.MainLoop'Tag, Counted => False,
         Owned => True));
   end Get_Main_Loop;

   Get_Version_Info_Bind : Runtime.Method_Cache;

   function Get_Version_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Version_Info_Bind, "Engine", "get_version_info", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Version_Info;

   Get_Author_Info_Bind : Runtime.Method_Cache;

   function Get_Author_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Author_Info_Bind, "Engine", "get_author_info", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Author_Info;

   Get_Copyright_Info_Bind : Runtime.Method_Cache;

   function Get_Copyright_Info (Self : Godot.Engine.Engine) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Copyright_Info_Bind, "Engine", "get_copyright_info", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Copyright_Info;

   Get_Donor_Info_Bind : Runtime.Method_Cache;

   function Get_Donor_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Donor_Info_Bind, "Engine", "get_donor_info", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Donor_Info;

   Get_License_Info_Bind : Runtime.Method_Cache;

   function Get_License_Info (Self : Godot.Engine.Engine) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_License_Info_Bind, "Engine", "get_license_info", 3102165223, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_License_Info;

   Get_License_Text_Bind : Runtime.Method_Cache;

   function Get_License_Text (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_License_Text_Bind, "Engine", "get_license_text", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_License_Text;

   Get_Architecture_Name_Bind : Runtime.Method_Cache;

   function Get_Architecture_Name (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Architecture_Name_Bind, "Engine", "get_architecture_name", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Architecture_Name;

   Is_In_Physics_Frame_Bind : Runtime.Method_Cache;

   function Is_In_Physics_Frame (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Physics_Frame_Bind, "Engine", "is_in_physics_frame", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_In_Physics_Frame;

   Has_Singleton_Bind : Runtime.Method_Cache;

   function Has_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Singleton_Bind, "Engine", "has_singleton", 2619796661, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Singleton;

   Get_Singleton_Bind : Runtime.Method_Cache;

   function Get_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) return Godot.Object.Object'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Singleton_Bind, "Engine", "get_singleton", 1371597918, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Counted => False,
         Owned => True));
   end Get_Singleton;

   Register_Singleton_Bind : Runtime.Method_Cache;

   procedure Register_Singleton
     (Self     : Godot.Engine.Engine;
      Name     : Godot.StringName;
      Instance : Godot.Object.Object'Class) is
      Instance_Argument : aliased constant System.Address := Godot.Handle (Instance);
   begin
      Runtime.Call (Register_Singleton_Bind, "Engine", "register_singleton", 965313290, Godot.Handle (Self),
         [Name.Value.Native'Address, Instance_Argument'Address], System.Null_Address);
   end Register_Singleton;

   Unregister_Singleton_Bind : Runtime.Method_Cache;

   procedure Unregister_Singleton (Self : Godot.Engine.Engine; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Singleton_Bind, "Engine", "unregister_singleton", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Singleton;

   Get_Singleton_List_Bind : Runtime.Method_Cache;

   function Get_Singleton_List (Self : Godot.Engine.Engine) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Singleton_List_Bind, "Engine", "get_singleton_list", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
         Godot.Handle (Self), [Language_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Register_Script_Language;

   Unregister_Script_Language_Bind : Runtime.Method_Cache;

   function Unregister_Script_Language
     (Self     : Godot.Engine.Engine;
      Language : Godot.ScriptLanguage.ScriptLanguage'Class) return Godot.Global_Scope.Error is
      Language_Argument : aliased constant System.Address := Godot.Handle (Language);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Unregister_Script_Language_Bind, "Engine", "unregister_script_language", 1850254898,
         Godot.Handle (Self), [Language_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Unregister_Script_Language;

   Get_Script_Language_Count_Bind : Runtime.Method_Cache;

   function Get_Script_Language_Count (Self : Godot.Engine.Engine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Script_Language_Count_Bind, "Engine", "get_script_language_count", 2455072627,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Script_Language_Count;

   Get_Script_Language_Bind : Runtime.Method_Cache;

   function Get_Script_Language
     (Self  : Godot.Engine.Engine;
      Index : Integer) return Godot.ScriptLanguage.ScriptLanguage'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Script_Language_Bind, "Engine", "get_script_language", 2151255799, Godot.Handle (Self),
         [Index_Argument'Address], Result'Address);
      return Godot.ScriptLanguage.ScriptLanguage'Class (Runtime.Wrap (Result, Godot.ScriptLanguage.ScriptLanguage'Tag,
         Counted => False, Owned => True));
   end Get_Script_Language;

   Capture_Script_Backtraces_Bind : Runtime.Method_Cache;

   function Capture_Script_Backtraces
     (Self              : Godot.Engine.Engine;
      Include_Variables : Boolean := False) return Godot.GArray is
      Include_Variables_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Include_Variables);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Capture_Script_Backtraces_Bind, "Engine", "capture_script_backtraces", 873284517,
         Godot.Handle (Self), [Include_Variables_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Capture_Script_Backtraces;

   Is_Editor_Hint_Bind : Runtime.Method_Cache;

   function Is_Editor_Hint (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editor_Hint_Bind, "Engine", "is_editor_hint", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Editor_Hint;

   Is_Embedded_In_Editor_Bind : Runtime.Method_Cache;

   function Is_Embedded_In_Editor (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Embedded_In_Editor_Bind, "Engine", "is_embedded_in_editor", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Embedded_In_Editor;

   Get_Write_Movie_Path_Bind : Runtime.Method_Cache;

   function Get_Write_Movie_Path (Self : Godot.Engine.Engine) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Write_Movie_Path_Bind, "Engine", "get_write_movie_path", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Write_Movie_Path;

   Set_Print_To_Stdout_Bind : Runtime.Method_Cache;

   procedure Set_Print_To_Stdout (Self : Godot.Engine.Engine; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Print_To_Stdout_Bind, "Engine", "set_print_to_stdout", 2586408642, Godot.Handle (Self),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Print_To_Stdout;

   Is_Printing_To_Stdout_Bind : Runtime.Method_Cache;

   function Is_Printing_To_Stdout (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Printing_To_Stdout_Bind, "Engine", "is_printing_to_stdout", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Printing_To_Stdout;

   Set_Print_Error_Messages_Bind : Runtime.Method_Cache;

   procedure Set_Print_Error_Messages (Self : Godot.Engine.Engine; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Print_Error_Messages_Bind, "Engine", "set_print_error_messages", 2586408642,
         Godot.Handle (Self), [Enabled_Argument'Address], System.Null_Address);
   end Set_Print_Error_Messages;

   Is_Printing_Error_Messages_Bind : Runtime.Method_Cache;

   function Is_Printing_Error_Messages (Self : Godot.Engine.Engine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Printing_Error_Messages_Bind, "Engine", "is_printing_error_messages", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Printing_Error_Messages;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Engine", Godot.Engine.Engine'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Engine;
