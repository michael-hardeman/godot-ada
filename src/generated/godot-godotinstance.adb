--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      Runtime.Call (Start_Bind, "GodotInstance", "start", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Start;

   Is_Started_Bind : Runtime.Method_Cache;

   function Is_Started (Self : Godot.GodotInstance.GodotInstance) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Started_Bind, "GodotInstance", "is_started", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Started;

   Iteration_Bind : Runtime.Method_Cache;

   function Iteration (Self : Godot.GodotInstance.GodotInstance) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Iteration_Bind, "GodotInstance", "iteration", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Iteration;

   Focus_In_Bind : Runtime.Method_Cache;

   procedure Focus_In (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Focus_In_Bind, "GodotInstance", "focus_in", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Focus_In;

   Focus_Out_Bind : Runtime.Method_Cache;

   procedure Focus_Out (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Focus_Out_Bind, "GodotInstance", "focus_out", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Focus_Out;

   Pause_Bind : Runtime.Method_Cache;

   procedure Pause (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Pause_Bind, "GodotInstance", "pause", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pause;

   Resume_Bind : Runtime.Method_Cache;

   procedure Resume (Self : Godot.GodotInstance.GodotInstance) is
   begin
      Runtime.Call (Resume_Bind, "GodotInstance", "resume", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Resume;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GodotInstance", Godot.GodotInstance.GodotInstance'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GodotInstance;
