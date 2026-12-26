--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
        PhysicsCollideShapeResult2D'Tag, Counted => True));
   end Create;

   Get_Max_Collisions_Bind : Runtime.Method_Cache;

   function Get_Max_Collisions (Self : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Collisions_Bind, "PhysicsCollideShapeResult2D", "get_max_collisions", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Collisions;

   Set_Max_Collisions_Bind : Runtime.Method_Cache;

   procedure Set_Max_Collisions
     (Self           : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D;
      Max_Collisions : Integer) is
      Max_Collisions_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Collisions);
   begin
      Runtime.Call (Set_Max_Collisions_Bind, "PhysicsCollideShapeResult2D", "set_max_collisions", 1286410249,
         Godot.Handle (Self), [Max_Collisions_Argument'Address], System.Null_Address);
   end Set_Max_Collisions;

   Get_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Collision_Count (Self : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Count_Bind, "PhysicsCollideShapeResult2D", "get_collision_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         2299179447, Godot.Handle (Self), [Collision_Index_Argument'Address], Result'Address);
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
         2299179447, Godot.Handle (Self), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Point_On_Colliding_Shape;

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
         Class := Registry.New_Class (Name, "PhysicsCollideShapeResult2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsCollideShapeResult2D",
        Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsCollideShapeResult2D;
