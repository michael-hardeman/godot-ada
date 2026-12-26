--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.PhysicsCollideShapeResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsCollideShapeResult2D'Class is
   begin
      return PhysicsCollideShapeResult2D'Class (Runtime.Construct_Object ("PhysicsCollideShapeResult2D",
        PhysicsCollideShapeResult2D'Tag));
   end Create;

   Get_Max_Collisions_Bind : Runtime.Method_Cache;

   function Get_Max_Collisions (Self : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Collisions_Bind, "PhysicsCollideShapeResult2D", "get_max_collisions", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Collisions;

   Set_Max_Collisions_Bind : Runtime.Method_Cache;

   procedure Set_Max_Collisions
     (Self           : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D;
      Max_Collisions : Integer) is
      Max_Collisions_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Collisions);
   begin
      Runtime.Call (Set_Max_Collisions_Bind, "PhysicsCollideShapeResult2D", "set_max_collisions", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Collisions_Argument'Address], System.Null_Address);
   end Set_Max_Collisions;

   Get_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Collision_Count (Self : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Count_Bind, "PhysicsCollideShapeResult2D", "get_collision_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collision_Count;

   Get_Point_On_Queried_Shape_Bind : Runtime.Method_Cache;

   function Get_Point_On_Queried_Shape
     (Self            : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D;
      Collision_Index : Integer) return Godot.Vector2 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_On_Queried_Shape_Bind, "PhysicsCollideShapeResult2D", "get_point_on_queried_shape",
         2299179447, Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_On_Queried_Shape;

   Get_Point_On_Colliding_Shape_Bind : Runtime.Method_Cache;

   function Get_Point_On_Colliding_Shape
     (Self            : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D;
      Collision_Index : Integer) return Godot.Vector2 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_On_Colliding_Shape_Bind, "PhysicsCollideShapeResult2D", "get_point_on_colliding_shape",
         2299179447, Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_On_Colliding_Shape;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsCollideShapeResult2D",
        Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PhysicsCollideShapeResult2D;
