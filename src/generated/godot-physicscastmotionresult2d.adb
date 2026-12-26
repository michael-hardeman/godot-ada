--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsCastMotionResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsCastMotionResult2D'Class is
   begin
      return PhysicsCastMotionResult2D'Class (Runtime.Construct_Object ("PhysicsCastMotionResult2D",
        PhysicsCastMotionResult2D'Tag, Counted => True));
   end Create;

   Get_Safe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Safe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Safe_Fraction_Bind, "PhysicsCastMotionResult2D", "get_safe_fraction", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Safe_Fraction;

   Get_Unsafe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Unsafe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Unsafe_Fraction_Bind, "PhysicsCastMotionResult2D", "get_unsafe_fraction", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Unsafe_Fraction;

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
         Class := Registry.New_Class (Name, "PhysicsCastMotionResult2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsCastMotionResult2D",
        Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsCastMotionResult2D;
