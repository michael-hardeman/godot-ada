--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Thread is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Thread.Thread do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Thread'Class is
   begin
      return Thread'Class (Runtime.Construct_Object ("Thread", Thread'Tag, Counted => True));
   end Create;

   Start_Bind : Runtime.Method_Cache;

   function Start
     (Self           : Godot.Thread.Thread;
      Callable_Value : Godot.Callable;
      Priority_Value : Godot.Thread.Priority := Godot.Thread.PRIORITY_NORMAL) return Godot.Global_Scope.Error is
      Priority_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Thread.Priority'Enum_Rep (Priority_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Start_Bind, "Thread", "start", 1327203254, Godot.Handle (Self),
         [Callable_Value.Value.Native'Address, Priority_Value_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Start;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id (Self : Godot.Thread.Thread) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Id_Bind, "Thread", "get_id", 201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Id;

   Is_Started_Bind : Runtime.Method_Cache;

   function Is_Started (Self : Godot.Thread.Thread) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Started_Bind, "Thread", "is_started", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Started;

   Is_Alive_Bind : Runtime.Method_Cache;

   function Is_Alive (Self : Godot.Thread.Thread) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Alive_Bind, "Thread", "is_alive", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Alive;

   Wait_To_Finish_Bind : Runtime.Method_Cache;

   function Wait_To_Finish (Self : Godot.Thread.Thread) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Wait_To_Finish_Bind, "Thread", "wait_to_finish", 1460262497, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Wait_To_Finish;

   Set_Thread_Safety_Checks_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Thread_Safety_Checks_Enabled (Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Thread_Safety_Checks_Enabled_Bind, "Thread", "set_thread_safety_checks_enabled", 2586408642,
         System.Null_Address, [Enabled_Argument'Address], System.Null_Address);
   end Set_Thread_Safety_Checks_Enabled;

   Is_Main_Thread_Bind : Runtime.Method_Cache;

   function Is_Main_Thread return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Main_Thread_Bind, "Thread", "is_main_thread", 2240911060, System.Null_Address,
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Main_Thread;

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
         Class := Registry.New_Class (Name, "Thread", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Thread", Godot.Thread.Thread'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Thread;
