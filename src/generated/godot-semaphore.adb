--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.Semaphore is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Semaphore.Semaphore do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Semaphore'Class is
   begin
      return Semaphore'Class (Runtime.Construct_Object ("Semaphore", Semaphore'Tag));
   end Create;

   Wait_Bind : Runtime.Method_Cache;

   procedure Wait (Self : Godot.Semaphore.Semaphore) is
   begin
      Runtime.Call (Wait_Bind, "Semaphore", "wait", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Wait;

   Try_Wait_Bind : Runtime.Method_Cache;

   function Try_Wait (Self : Godot.Semaphore.Semaphore) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Try_Wait_Bind, "Semaphore", "try_wait", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Try_Wait;

   Post_Bind : Runtime.Method_Cache;

   procedure Post (Self : Godot.Semaphore.Semaphore; Count : Integer := 1) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Post_Bind, "Semaphore", "post", 1667783136, Runtime.Not_Null (Godot.Handle (Self)),
         [Count_Argument'Address], System.Null_Address);
   end Post;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Semaphore", Godot.Semaphore.Semaphore'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Semaphore;
