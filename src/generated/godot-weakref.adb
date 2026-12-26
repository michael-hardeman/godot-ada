--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.WeakRef is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WeakRef.WeakRef do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WeakRef'Class is
   begin
      return WeakRef'Class (Runtime.Construct_Object ("WeakRef", WeakRef'Tag));
   end Create;

   Get_Ref_Bind : Runtime.Method_Cache;

   function Get_Ref (Self : Godot.WeakRef.WeakRef) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Ref_Bind, "WeakRef", "get_ref", 1214101251, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Ref;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WeakRef", Godot.WeakRef.WeakRef'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WeakRef;
