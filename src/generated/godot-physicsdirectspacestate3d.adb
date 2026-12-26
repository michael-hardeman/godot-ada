--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsCastMotionResult3D;
with Godot.PhysicsCollideShapeResult3D;
with Godot.PhysicsGetRestInfoResult3D;
with Godot.PhysicsIntersectPointResult3D;
with Godot.PhysicsIntersectRayResult3D;
with Godot.PhysicsIntersectShapeResult3D;
with Godot.PhysicsPointQueryParameters3D;
with Godot.PhysicsRayQueryParameters3D;
with Godot.PhysicsShapeQueryParameters3D;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.PhysicsDirectSpaceState3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Intersect_Ray_Bind : Runtime.Method_Cache;

   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Intersect_Ray_Bind, "PhysicsDirectSpaceState3D", "intersect_ray", 3957970750,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Ray;

   Intersect_Point_Bind : Runtime.Method_Cache;

   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Point_Bind, "PhysicsDirectSpaceState3D", "intersect_point", 975173756,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Point;

   Intersect_Shape_Bind : Runtime.Method_Cache;

   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Shape_Bind, "PhysicsDirectSpaceState3D", "intersect_shape", 3762137681,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Shape;

   Cast_Motion_Bind : Runtime.Method_Cache;

   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class)
     return Godot.PackedFloat32Array is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Cast_Motion_Bind, "PhysicsDirectSpaceState3D", "cast_motion", 1778757334,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Cast_Motion;

   Collide_Shape_Bind : Runtime.Method_Cache;

   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Collide_Shape_Bind, "PhysicsDirectSpaceState3D", "collide_shape", 3762137681,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Collide_Shape;

   Get_Rest_Info_Bind : Runtime.Method_Cache;

   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Rest_Info_Bind, "PhysicsDirectSpaceState3D", "get_rest_info", 1376751592,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Rest_Info;

   Intersect_Ray_Into_Bind : Runtime.Method_Cache;

   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult3D.PhysicsIntersectRayResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Ray_Into_Bind, "PhysicsDirectSpaceState3D", "intersect_ray_into", 1101524092,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Ray_Into;

   Intersect_Point_Into_Bind : Runtime.Method_Cache;

   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsPointQueryParameters3D.PhysicsPointQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Point_Into_Bind, "PhysicsDirectSpaceState3D", "intersect_point_into", 4224456912,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Point_Into;

   Intersect_Shape_Into_Bind : Runtime.Method_Cache;

   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult3D.PhysicsIntersectShapeResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Shape_Into_Bind, "PhysicsDirectSpaceState3D", "intersect_shape_into", 2386936143,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Shape_Into;

   Cast_Motion_Into_Bind : Runtime.Method_Cache;

   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Cast_Motion_Into_Bind, "PhysicsDirectSpaceState3D", "cast_motion_into", 1750186052,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Cast_Motion_Into;

   Collide_Shape_Into_Bind : Runtime.Method_Cache;

   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Collide_Shape_Into_Bind, "PhysicsDirectSpaceState3D", "collide_shape_into", 117908487,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Collide_Shape_Into;

   Get_Rest_Info_Into_Bind : Runtime.Method_Cache;

   function Get_Rest_Info_Into
     (Self         : Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D;
      Parameters   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Class;
      Result_Value : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Rest_Info_Into_Bind, "PhysicsDirectSpaceState3D", "get_rest_info_into", 383425697,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Get_Rest_Info_Into;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsDirectSpaceState3D",
        Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsDirectSpaceState3D;
