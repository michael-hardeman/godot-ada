--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EngineProfiler;
with Godot.Runtime;
with Godot.ScriptLanguage;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EngineDebugger is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EngineDebugger.EngineDebugger do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return EngineDebugger is
   begin
      return EngineDebugger (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "EngineDebugger"), EngineDebugger'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return EngineDebugger'Class is
   begin
      return EngineDebugger'Class (Runtime.Construct_Object ("EngineDebugger", EngineDebugger'Tag, Counted => False));
   end Create;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.EngineDebugger.EngineDebugger) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "EngineDebugger", "is_active", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

   Register_Profiler_Bind : Runtime.Method_Cache;

   procedure Register_Profiler
     (Self     : Godot.EngineDebugger.EngineDebugger;
      Name     : Godot.StringName;
      Profiler : Godot.EngineProfiler.EngineProfiler'Class) is
      Profiler_Argument : aliased constant System.Address := Godot.Handle (Profiler);
   begin
      Runtime.Call (Register_Profiler_Bind, "EngineDebugger", "register_profiler", 3651669560, Godot.Handle (Self),
         [Name.Value.Native'Address, Profiler_Argument'Address], System.Null_Address);
   end Register_Profiler;

   Unregister_Profiler_Bind : Runtime.Method_Cache;

   procedure Unregister_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Profiler_Bind, "EngineDebugger", "unregister_profiler", 3304788590,
         Godot.Handle (Self), [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Profiler;

   Is_Profiling_Bind : Runtime.Method_Cache;

   function Is_Profiling (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Profiling_Bind, "EngineDebugger", "is_profiling", 2041966384, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Profiling;

   Has_Profiler_Bind : Runtime.Method_Cache;

   function Has_Profiler (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Profiler_Bind, "EngineDebugger", "has_profiler", 2041966384, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Profiler;

   Profiler_Add_Frame_Data_Bind : Runtime.Method_Cache;

   procedure Profiler_Add_Frame_Data
     (Self : Godot.EngineDebugger.EngineDebugger;
      Name : Godot.StringName;
      Data : Godot.GArray) is
   begin
      Runtime.Call (Profiler_Add_Frame_Data_Bind, "EngineDebugger", "profiler_add_frame_data", 1895267858,
         Godot.Handle (Self), [Name.Value.Native'Address, Data.Value.Native'Address], System.Null_Address);
   end Profiler_Add_Frame_Data;

   Profiler_Enable_Bind : Runtime.Method_Cache;

   procedure Profiler_Enable
     (Self      : Godot.EngineDebugger.EngineDebugger;
      Name      : Godot.StringName;
      Enable    : Boolean;
      Arguments : Godot.GArray := Godot.Empty) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Profiler_Enable_Bind, "EngineDebugger", "profiler_enable", 3192561009, Godot.Handle (Self),
         [Name.Value.Native'Address, Enable_Argument'Address, Arguments.Value.Native'Address], System.Null_Address);
   end Profiler_Enable;

   Register_Message_Capture_Bind : Runtime.Method_Cache;

   procedure Register_Message_Capture
     (Self           : Godot.EngineDebugger.EngineDebugger;
      Name           : Godot.StringName;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Register_Message_Capture_Bind, "EngineDebugger", "register_message_capture", 1874754934,
         Godot.Handle (Self), [Name.Value.Native'Address, Callable_Value.Value.Native'Address], System.Null_Address);
   end Register_Message_Capture;

   Unregister_Message_Capture_Bind : Runtime.Method_Cache;

   procedure Unregister_Message_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) is
   begin
      Runtime.Call (Unregister_Message_Capture_Bind, "EngineDebugger", "unregister_message_capture", 3304788590,
         Godot.Handle (Self), [Name.Value.Native'Address], System.Null_Address);
   end Unregister_Message_Capture;

   Has_Capture_Bind : Runtime.Method_Cache;

   function Has_Capture (Self : Godot.EngineDebugger.EngineDebugger; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Capture_Bind, "EngineDebugger", "has_capture", 2041966384, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Capture;

   Line_Poll_Bind : Runtime.Method_Cache;

   procedure Line_Poll (Self : Godot.EngineDebugger.EngineDebugger) is
   begin
      Runtime.Call (Line_Poll_Bind, "EngineDebugger", "line_poll", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Line_Poll;

   Send_Message_Bind : Runtime.Method_Cache;

   procedure Send_Message
     (Self    : Godot.EngineDebugger.EngineDebugger;
      Message : Godot.GString;
      Data    : Godot.GArray) is
   begin
      Runtime.Call (Send_Message_Bind, "EngineDebugger", "send_message", 1209351045, Godot.Handle (Self),
         [Message.Value.Native'Address, Data.Value.Native'Address], System.Null_Address);
   end Send_Message;

   Debug_Bind : Runtime.Method_Cache;

   procedure Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False) is
      Can_Continue_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Continue);
      Is_Error_Breakpoint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Error_Breakpoint);
   begin
      Runtime.Call (Debug_Bind, "EngineDebugger", "debug", 2751962654, Godot.Handle (Self),
         [Can_Continue_Argument'Address, Is_Error_Breakpoint_Argument'Address], System.Null_Address);
   end Debug;

   Script_Debug_Bind : Runtime.Method_Cache;

   procedure Script_Debug
     (Self                : Godot.EngineDebugger.EngineDebugger;
      Language            : Godot.ScriptLanguage.ScriptLanguage'Class;
      Can_Continue        : Boolean := True;
      Is_Error_Breakpoint : Boolean := False) is
      Language_Argument : aliased constant System.Address := Godot.Handle (Language);
      Can_Continue_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Can_Continue);
      Is_Error_Breakpoint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Error_Breakpoint);
   begin
      Runtime.Call (Script_Debug_Bind, "EngineDebugger", "script_debug", 2442343672, Godot.Handle (Self),
         [Language_Argument'Address, Can_Continue_Argument'Address, Is_Error_Breakpoint_Argument'Address],
         System.Null_Address);
   end Script_Debug;

   Set_Lines_Left_Bind : Runtime.Method_Cache;

   procedure Set_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger; Lines : Integer) is
      Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lines);
   begin
      Runtime.Call (Set_Lines_Left_Bind, "EngineDebugger", "set_lines_left", 1286410249, Godot.Handle (Self),
         [Lines_Argument'Address], System.Null_Address);
   end Set_Lines_Left;

   Get_Lines_Left_Bind : Runtime.Method_Cache;

   function Get_Lines_Left (Self : Godot.EngineDebugger.EngineDebugger) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Lines_Left_Bind, "EngineDebugger", "get_lines_left", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Lines_Left;

   Set_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Depth (Self : Godot.EngineDebugger.EngineDebugger; Depth : Integer) is
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
   begin
      Runtime.Call (Set_Depth_Bind, "EngineDebugger", "set_depth", 1286410249, Godot.Handle (Self),
         [Depth_Argument'Address], System.Null_Address);
   end Set_Depth;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.EngineDebugger.EngineDebugger) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Bind, "EngineDebugger", "get_depth", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Depth;

   Is_Breakpoint_Bind : Runtime.Method_Cache;

   function Is_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) return Boolean is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Breakpoint_Bind, "EngineDebugger", "is_breakpoint", 921227809, Godot.Handle (Self),
         [Line_Argument'Address, Source.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Breakpoint;

   Is_Skipping_Breakpoints_Bind : Runtime.Method_Cache;

   function Is_Skipping_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Skipping_Breakpoints_Bind, "EngineDebugger", "is_skipping_breakpoints", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Skipping_Breakpoints;

   Insert_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Insert_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Insert_Breakpoint_Bind, "EngineDebugger", "insert_breakpoint", 3780747571, Godot.Handle (Self),
         [Line_Argument'Address, Source.Value.Native'Address], System.Null_Address);
   end Insert_Breakpoint;

   Remove_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Remove_Breakpoint
     (Self   : Godot.EngineDebugger.EngineDebugger;
      Line   : Integer;
      Source : Godot.StringName) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Remove_Breakpoint_Bind, "EngineDebugger", "remove_breakpoint", 3780747571, Godot.Handle (Self),
         [Line_Argument'Address, Source.Value.Native'Address], System.Null_Address);
   end Remove_Breakpoint;

   Clear_Breakpoints_Bind : Runtime.Method_Cache;

   procedure Clear_Breakpoints (Self : Godot.EngineDebugger.EngineDebugger) is
   begin
      Runtime.Call (Clear_Breakpoints_Bind, "EngineDebugger", "clear_breakpoints", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Breakpoints;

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
         Class := Registry.New_Class (Name, "EngineDebugger", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EngineDebugger", Godot.EngineDebugger.EngineDebugger'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.EngineDebugger;
