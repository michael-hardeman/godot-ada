--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsCastMotionResult2D;
with Godot.PhysicsCollideShapeResult2D;
with Godot.PhysicsGetRestInfoResult2D;
with Godot.PhysicsIntersectPointResult2D;
with Godot.PhysicsIntersectRayResult2D;
with Godot.PhysicsIntersectShapeResult2D;
with Godot.PhysicsPointQueryParameters2D;
with Godot.PhysicsRayQueryParameters2D;
with Godot.PhysicsShapeQueryParameters2D;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsDirectSpaceState2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Intersect_Ray_Bind : Runtime.Method_Cache;

   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Intersect_Ray_Bind, "PhysicsDirectSpaceState2D", "intersect_ray", 1590275562, Godot.Handle (Self),
         [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Ray;

   Intersect_Point_Bind : Runtime.Method_Cache;

   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Point_Bind, "PhysicsDirectSpaceState2D", "intersect_point", 2118456068,
         Godot.Handle (Self), [Parameters_Argument'Address, Max_Results_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Point;

   Intersect_Shape_Bind : Runtime.Method_Cache;

   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Shape_Bind, "PhysicsDirectSpaceState2D", "intersect_shape", 2488867228,
         Godot.Handle (Self), [Parameters_Argument'Address, Max_Results_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Shape;

   Cast_Motion_Bind : Runtime.Method_Cache;

   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class)
     return Godot.PackedFloat32Array is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Cast_Motion_Bind, "PhysicsDirectSpaceState2D", "cast_motion", 711275086, Godot.Handle (Self),
         [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Cast_Motion;

   Collide_Shape_Bind : Runtime.Method_Cache;

   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Collide_Shape_Bind, "PhysicsDirectSpaceState2D", "collide_shape", 2488867228, Godot.Handle (Self),
         [Parameters_Argument'Address, Max_Results_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Collide_Shape;

   Get_Rest_Info_Bind : Runtime.Method_Cache;

   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Rest_Info_Bind, "PhysicsDirectSpaceState2D", "get_rest_info", 2803666496, Godot.Handle (Self),
         [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Rest_Info;

   Intersect_Ray_Into_Bind : Runtime.Method_Cache;

   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Ray_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_ray_into", 2480877099,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersect_Ray_Into;

   Intersect_Point_Into_Bind : Runtime.Method_Cache;

   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult2D.PhysicsIntersectPointResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Point_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_point_into", 2338147429,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersect_Point_Into;

   Intersect_Shape_Into_Bind : Runtime.Method_Cache;

   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Shape_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_shape_into", 1052395953,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Intersect_Shape_Into;

   Cast_Motion_Into_Bind : Runtime.Method_Cache;

   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Cast_Motion_Into_Bind, "PhysicsDirectSpaceState2D", "cast_motion_into", 1136743640,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Cast_Motion_Into;

   Collide_Shape_Into_Bind : Runtime.Method_Cache;

   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Collide_Shape_Into_Bind, "PhysicsDirectSpaceState2D", "collide_shape_into", 2406737026,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Collide_Shape_Into;

   Get_Rest_Info_Into_Bind : Runtime.Method_Cache;

   function Get_Rest_Info_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Rest_Info_Into_Bind, "PhysicsDirectSpaceState2D", "get_rest_info_into", 328042613,
         Godot.Handle (Self), [Parameters_Argument'Address, Result_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Rest_Info_Into;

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
         Class := Registry.New_Class (Name, "PhysicsDirectSpaceState2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsDirectSpaceState2D",
        Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsDirectSpaceState2D;
