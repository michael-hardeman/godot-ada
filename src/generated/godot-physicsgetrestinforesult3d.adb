--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsGetRestInfoResult3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsGetRestInfoResult3D'Class is
   begin
      return PhysicsGetRestInfoResult3D'Class (Runtime.Construct_Object ("PhysicsGetRestInfoResult3D",
        PhysicsGetRestInfoResult3D'Tag, Counted => True));
   end Create;

   Get_Point_Bind : Runtime.Method_Cache;

   function Get_Point (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Point_Bind, "PhysicsGetRestInfoResult3D", "get_point", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Point;

   Get_Normal_Bind : Runtime.Method_Cache;

   function Get_Normal (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Normal_Bind, "PhysicsGetRestInfoResult3D", "get_normal", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Normal;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "PhysicsGetRestInfoResult3D", "get_collider_rid", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "PhysicsGetRestInfoResult3D", "get_collider_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "PhysicsGetRestInfoResult3D", "get_collider_shape", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collider_Shape;

   Get_Collider_Velocity_Bind : Runtime.Method_Cache;

   function Get_Collider_Velocity
     (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Collider_Velocity_Bind, "PhysicsGetRestInfoResult3D", "get_collider_velocity", 3360562783,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Velocity;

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
         Class := Registry.New_Class (Name, "PhysicsGetRestInfoResult3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsGetRestInfoResult3D",
        Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsGetRestInfoResult3D;
