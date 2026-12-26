--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GodotInstance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GodotInstance.GodotInstance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Start_Bind : Runtime.Method_Cache;

   function Start (Self : Godot.GodotInstance.GodotInstance) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Start_Bind, "GodotInstance", "start", 2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Start;

   Is_Started_Bind : Runtime.Method_Cache;

   function Is_Started (Self : Godot.GodotInstance.GodotInstance) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Started_Bind, "GodotInstance", "is_started", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Started;

   Iteration_Bind : Runtime.Method_Cache;

   function Iteration (Self : Godot.GodotInstance.GodotInstance) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Iteration_Bind, "GodotInstance", "iteration", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Iteration;

   Focus_In_Bind : Runtime.Method_Cache;

   procedure Focus_In (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Focus_In_Bind, "GodotInstance", "focus_in", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Focus_In;

   Focus_Out_Bind : Runtime.Method_Cache;

   procedure Focus_Out (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Focus_Out_Bind, "GodotInstance", "focus_out", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Focus_Out;

   Pause_Bind : Runtime.Method_Cache;

   procedure Pause (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Pause_Bind, "GodotInstance", "pause", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Pause;

   Resume_Bind : Runtime.Method_Cache;

   procedure Resume (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Resume_Bind, "GodotInstance", "resume", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Resume;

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
         Class := Registry.New_Class (Name, "GodotInstance", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GodotInstance", Godot.GodotInstance.GodotInstance'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.GodotInstance;
