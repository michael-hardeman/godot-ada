--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
        PhysicsCastMotionResult2D'Tag));
   end Create;

   Get_Safe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Safe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Safe_Fraction_Bind, "PhysicsCastMotionResult2D", "get_safe_fraction", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Safe_Fraction;

   Get_Unsafe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Unsafe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Unsafe_Fraction_Bind, "PhysicsCastMotionResult2D", "get_unsafe_fraction", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Unsafe_Fraction;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsCastMotionResult2D",
        Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PhysicsCastMotionResult2D;
