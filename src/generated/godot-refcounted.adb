--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      return RefCounted'Class (Runtime.Construct_Object ("RefCounted", RefCounted'Tag, Counted => True));
   end Create;

   Init_Ref_Bind : Runtime.Method_Cache;

   function Init_Ref (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Init_Ref_Bind, "RefCounted", "init_ref", 2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Init_Ref;

   Reference_Bind : Runtime.Method_Cache;

   function Reference (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Reference_Bind, "RefCounted", "reference", 2240911060, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Reference;

   Unreference_Bind : Runtime.Method_Cache;

   function Unreference (Self : Godot.RefCounted.RefCounted) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Unreference_Bind, "RefCounted", "unreference", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Unreference;

   Get_Reference_Count_Bind : Runtime.Method_Cache;

   function Get_Reference_Count (Self : Godot.RefCounted.RefCounted) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reference_Count_Bind, "RefCounted", "get_reference_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Reference_Count;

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
         Class := Registry.New_Class (Name, "RefCounted", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("RefCounted", Godot.RefCounted.RefCounted'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.RefCounted;
