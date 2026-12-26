--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.PhysicsIntersectPointResult3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsIntersectPointResult3D'Class is
   begin
      return PhysicsIntersectPointResult3D'Class (Runtime.Construct_Object ("PhysicsIntersectPointResult3D",
        PhysicsIntersectPointResult3D'Tag));
   end Create;

   Get_Max_Intersections_Bind : Runtime.Method_Cache;

   function Get_Max_Intersections
     (Self : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Intersections_Bind, "PhysicsIntersectPointResult3D", "get_max_intersections", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Intersections;

   Set_Max_Intersections_Bind : Runtime.Method_Cache;

   procedure Set_Max_Intersections
     (Self              : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Max_Intersections : Integer) is
      Max_Intersections_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Intersections);
   begin
      Runtime.Call (Set_Max_Intersections_Bind, "PhysicsIntersectPointResult3D", "set_max_intersections", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Intersections_Argument'Address], System.Null_Address);
   end Set_Max_Intersections;

   Get_Intersection_Count_Bind : Runtime.Method_Cache;

   function Get_Intersection_Count
     (Self : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Intersection_Count_Bind, "PhysicsIntersectPointResult3D", "get_intersection_count",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Intersection_Count;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Interfaces.Unsigned_64 is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "PhysicsIntersectPointResult3D", "get_collider_id", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Intersection_Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Godot.RID is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "PhysicsIntersectPointResult3D", "get_collider_rid", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Intersection_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Bind : Runtime.Method_Cache;

   function Get_Collider
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Godot.Object.Object'Class is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Collider_Bind, "PhysicsIntersectPointResult3D", "get_collider", 3332903315,
         Runtime.Not_Null (Godot.Handle (Self)), [Intersection_Index_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Collider;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Integer is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "PhysicsIntersectPointResult3D", "get_collider_shape", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Intersection_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Collider_Shape;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsIntersectPointResult3D",
        Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PhysicsIntersectPointResult3D;
