--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.RefCounted is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RefCounted.RefCounted do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RefCounted'Class is
   begin
      return RefCounted'Class (Runtime.Construct_Object ("RefCounted", RefCounted'Tag));
   end Create;

   Init_Ref_Bind : Runtime.Method_Cache;

   function Init_Ref (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Init_Ref_Bind, "RefCounted", "init_ref", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Init_Ref;

   Reference_Bind : Runtime.Method_Cache;

   function Reference (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Reference_Bind, "RefCounted", "reference", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Reference;

   Unreference_Bind : Runtime.Method_Cache;

   function Unreference (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Unreference_Bind, "RefCounted", "unreference", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Unreference;

   Get_Reference_Count_Bind : Runtime.Method_Cache;

   function Get_Reference_Count (Self : Godot.RefCounted.RefCounted) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reference_Count_Bind, "RefCounted", "get_reference_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Reference_Count;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RefCounted", Godot.RefCounted.RefCounted'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RefCounted;
