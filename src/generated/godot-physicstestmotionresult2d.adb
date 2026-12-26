--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsTestMotionResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsTestMotionResult2D'Class is
   begin
      return PhysicsTestMotionResult2D'Class (Runtime.Construct_Object ("PhysicsTestMotionResult2D",
        PhysicsTestMotionResult2D'Tag, Counted => True));
   end Create;

   Get_Travel_Bind : Runtime.Method_Cache;

   function Get_Travel (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Travel_Bind, "PhysicsTestMotionResult2D", "get_travel", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Travel;

   Get_Remainder_Bind : Runtime.Method_Cache;

   function Get_Remainder (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Remainder_Bind, "PhysicsTestMotionResult2D", "get_remainder", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Remainder;

   Get_Collision_Point_Bind : Runtime.Method_Cache;

   function Get_Collision_Point
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Collision_Point_Bind, "PhysicsTestMotionResult2D", "get_collision_point", 3341600327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collision_Point;

   Get_Collision_Normal_Bind : Runtime.Method_Cache;

   function Get_Collision_Normal
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Collision_Normal_Bind, "PhysicsTestMotionResult2D", "get_collision_normal", 3341600327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collision_Normal;

   Get_Collider_Velocity_Bind : Runtime.Method_Cache;

   function Get_Collider_Velocity
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Collider_Velocity_Bind, "PhysicsTestMotionResult2D", "get_collider_velocity", 3341600327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Velocity;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "PhysicsTestMotionResult2D", "get_collider_id", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "PhysicsTestMotionResult2D", "get_collider_rid", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Bind : Runtime.Method_Cache;

   function Get_Collider
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Godot.Object.Object'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Collider_Bind, "PhysicsTestMotionResult2D", "get_collider", 1981248198, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Counted => False,
         Owned => True));
   end Get_Collider;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "PhysicsTestMotionResult2D", "get_collider_shape", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collider_Shape;

   Get_Collision_Local_Shape_Bind : Runtime.Method_Cache;

   function Get_Collision_Local_Shape
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Local_Shape_Bind, "PhysicsTestMotionResult2D", "get_collision_local_shape",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collision_Local_Shape;

   Get_Collision_Depth_Bind : Runtime.Method_Cache;

   function Get_Collision_Depth (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Depth_Bind, "PhysicsTestMotionResult2D", "get_collision_depth", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Depth;

   Get_Collision_Safe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Collision_Safe_Fraction
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Safe_Fraction_Bind, "PhysicsTestMotionResult2D", "get_collision_safe_fraction",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Safe_Fraction;

   Get_Collision_Unsafe_Fraction_Bind : Runtime.Method_Cache;

   function Get_Collision_Unsafe_Fraction
     (Self : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Unsafe_Fraction_Bind, "PhysicsTestMotionResult2D", "get_collision_unsafe_fraction",
         1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Unsafe_Fraction;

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
         Class := Registry.New_Class (Name, "PhysicsTestMotionResult2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsTestMotionResult2D",
        Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsTestMotionResult2D;
