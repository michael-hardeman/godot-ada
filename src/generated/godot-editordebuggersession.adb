--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.EditorDebuggerSession is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.EditorDebuggerSession.EditorDebuggerSession do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Send_Message_Bind : Runtime.Method_Cache;

   procedure Send_Message
     (Self    : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Message : Godot.GString;
      Data    : Godot.GArray := Godot.Empty) is
   begin
      Runtime.Call (Send_Message_Bind, "EditorDebuggerSession", "send_message", 85656714, Godot.Handle (Self),
         [Message.Value.Native'Address, Data.Value.Native'Address], System.Null_Address);
   end Send_Message;

   Toggle_Profiler_Bind : Runtime.Method_Cache;

   procedure Toggle_Profiler
     (Self     : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Profiler : Godot.GString;
      Enable   : Boolean;
      Data     : Godot.GArray := Godot.Empty) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Toggle_Profiler_Bind, "EditorDebuggerSession", "toggle_profiler", 1198443697, Godot.Handle (Self),
         [Profiler.Value.Native'Address, Enable_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Toggle_Profiler;

   Is_Breaked_Bind : Runtime.Method_Cache;

   function Is_Breaked (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Breaked_Bind, "EditorDebuggerSession", "is_breaked", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Breaked;

   Is_Debuggable_Bind : Runtime.Method_Cache;

   function Is_Debuggable (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Debuggable_Bind, "EditorDebuggerSession", "is_debuggable", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Debuggable;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.EditorDebuggerSession.EditorDebuggerSession) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "EditorDebuggerSession", "is_active", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

   Add_Session_Tab_Bind : Runtime.Method_Cache;

   procedure Add_Session_Tab
     (Self          : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Add_Session_Tab_Bind, "EditorDebuggerSession", "add_session_tab", 1496901182, Godot.Handle (Self),
         [Control_Value_Argument'Address], System.Null_Address);
   end Add_Session_Tab;

   Remove_Session_Tab_Bind : Runtime.Method_Cache;

   procedure Remove_Session_Tab
     (Self          : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Control_Value : Godot.Control.Control'Class) is
      Control_Value_Argument : aliased constant System.Address := Godot.Handle (Control_Value);
   begin
      Runtime.Call (Remove_Session_Tab_Bind, "EditorDebuggerSession", "remove_session_tab", 1496901182,
         Godot.Handle (Self), [Control_Value_Argument'Address], System.Null_Address);
   end Remove_Session_Tab;

   Set_Breakpoint_Bind : Runtime.Method_Cache;

   procedure Set_Breakpoint
     (Self    : Godot.EditorDebuggerSession.EditorDebuggerSession;
      Path    : Godot.GString;
      Line    : Integer;
      Enabled : Boolean) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Breakpoint_Bind, "EditorDebuggerSession", "set_breakpoint", 4108344793, Godot.Handle (Self),
         [Path.Value.Native'Address, Line_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Breakpoint;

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
         Class := Registry.New_Class (Name, "EditorDebuggerSession", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("EditorDebuggerSession", Godot.EditorDebuggerSession.EditorDebuggerSession'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.EditorDebuggerSession;
