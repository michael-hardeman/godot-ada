--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.Mutex is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Mutex.Mutex do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Mutex'Class is
   begin
      return Mutex'Class (Runtime.Construct_Object ("Mutex", Mutex'Tag));
   end Create;

   Lock_Bind : Runtime.Method_Cache;

   procedure Lock (Self : Godot.Mutex.Mutex) is
   begin
      Runtime.Call (Lock_Bind, "Mutex", "lock", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Lock;

   Try_Lock_Bind : Runtime.Method_Cache;

   function Try_Lock (Self : Godot.Mutex.Mutex) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Try_Lock_Bind, "Mutex", "try_lock", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Try_Lock;

   Unlock_Bind : Runtime.Method_Cache;

   procedure Unlock (Self : Godot.Mutex.Mutex) is
   begin
      Runtime.Call (Unlock_Bind, "Mutex", "unlock", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Unlock;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Mutex", Godot.Mutex.Mutex'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Mutex;
