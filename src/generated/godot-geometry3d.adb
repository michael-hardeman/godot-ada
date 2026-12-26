--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Geometry3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Geometry3D.Geometry3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Geometry3D is
   begin
      return Geometry3D (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Geometry3D"), Geometry3D'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return Geometry3D'Class is
   begin
      return Geometry3D'Class (Runtime.Construct_Object ("Geometry3D", Geometry3D'Tag, Counted => False));
   end Create;

   Compute_Convex_Mesh_Points_Bind : Runtime.Method_Cache;

   function Compute_Convex_Mesh_Points
     (Self   : Godot.Geometry3D.Geometry3D;
      Planes : Godot.GArray) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Compute_Convex_Mesh_Points_Bind, "Geometry3D", "compute_convex_mesh_points", 1936902142,
         Godot.Handle (Self), [Planes.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Compute_Convex_Mesh_Points;

   Build_Box_Planes_Bind : Runtime.Method_Cache;

   function Build_Box_Planes (Self : Godot.Geometry3D.Geometry3D; Extents : Godot.Vector3) return Godot.GArray is
      Extents_Argument : aliased constant Godot.Vector3 := Extents;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Build_Box_Planes_Bind, "Geometry3D", "build_box_planes", 3622277145, Godot.Handle (Self),
         [Extents_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Build_Box_Planes;

   Build_Cylinder_Planes_Bind : Runtime.Method_Cache;

   function Build_Cylinder_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Sides_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sides);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Build_Cylinder_Planes_Bind, "Geometry3D", "build_cylinder_planes", 449920067, Godot.Handle (Self),
         [Radius_Argument'Address, Height_Argument'Address, Sides_Argument'Address, Axis_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Build_Cylinder_Planes;

   Build_Capsule_Planes_Bind : Runtime.Method_Cache;

   function Build_Capsule_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Lats   : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Sides_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sides);
      Lats_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lats);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Vector3_Axis'Enum_Rep (Axis);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Build_Capsule_Planes_Bind, "Geometry3D", "build_capsule_planes", 2113592876, Godot.Handle (Self),
         [Radius_Argument'Address, Height_Argument'Address, Sides_Argument'Address, Lats_Argument'Address,
         Axis_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Build_Capsule_Planes;

   Get_Closest_Points_Between_Segments_Bind : Runtime.Method_Cache;

   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry3D.Geometry3D;
      P_1  : Godot.Vector3;
      P_2  : Godot.Vector3;
      Q_1  : Godot.Vector3;
      Q_2  : Godot.Vector3) return Godot.PackedVector3Array is
      P_1_Argument : aliased constant Godot.Vector3 := P_1;
      P_2_Argument : aliased constant Godot.Vector3 := P_2;
      Q_1_Argument : aliased constant Godot.Vector3 := Q_1;
      Q_2_Argument : aliased constant Godot.Vector3 := Q_2;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Closest_Points_Between_Segments_Bind, "Geometry3D", "get_closest_points_between_segments",
         1056373962, Godot.Handle (Self), [P_1_Argument'Address, P_2_Argument'Address, Q_1_Argument'Address,
         Q_2_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Closest_Points_Between_Segments;

   Get_Closest_Point_To_Segment_Bind : Runtime.Method_Cache;

   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3 is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      S_1_Argument : aliased constant Godot.Vector3 := S_1;
      S_2_Argument : aliased constant Godot.Vector3 := S_2;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Closest_Point_To_Segment_Bind, "Geometry3D", "get_closest_point_to_segment", 2168193209,
         Godot.Handle (Self), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Point_To_Segment;

   Get_Closest_Point_To_Segment_Uncapped_Bind : Runtime.Method_Cache;

   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3 is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      S_1_Argument : aliased constant Godot.Vector3 := S_1;
      S_2_Argument : aliased constant Godot.Vector3 := S_2;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Closest_Point_To_Segment_Uncapped_Bind, "Geometry3D", "get_closest_point_to_segment_uncapped",
         2168193209, Godot.Handle (Self), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address],
         Result'Address);
      return Result;
   end Get_Closest_Point_To_Segment_Uncapped;

   Get_Triangle_Barycentric_Coords_Bind : Runtime.Method_Cache;

   function Get_Triangle_Barycentric_Coords
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      A     : Godot.Vector3;
      B     : Godot.Vector3;
      C     : Godot.Vector3) return Godot.Vector3 is
      Point_Argument : aliased constant Godot.Vector3 := Point;
      A_Argument : aliased constant Godot.Vector3 := A;
      B_Argument : aliased constant Godot.Vector3 := B;
      C_Argument : aliased constant Godot.Vector3 := C;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Triangle_Barycentric_Coords_Bind, "Geometry3D", "get_triangle_barycentric_coords", 1362048029,
         Godot.Handle (Self), [Point_Argument'Address, A_Argument'Address, B_Argument'Address, C_Argument'Address],
         Result'Address);
      return Result;
   end Get_Triangle_Barycentric_Coords;

   Ray_Intersects_Triangle_Bind : Runtime.Method_Cache;

   function Ray_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      Dir  : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      Dir_Argument : aliased constant Godot.Vector3 := Dir;
      A_Argument : aliased constant Godot.Vector3 := A;
      B_Argument : aliased constant Godot.Vector3 := B;
      C_Argument : aliased constant Godot.Vector3 := C;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Ray_Intersects_Triangle_Bind, "Geometry3D", "ray_intersects_triangle", 1718655448,
         Godot.Handle (Self), [From_Argument'Address, Dir_Argument'Address, A_Argument'Address, B_Argument'Address,
         C_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Ray_Intersects_Triangle;

   Segment_Intersects_Triangle_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      To   : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      A_Argument : aliased constant Godot.Vector3 := A;
      B_Argument : aliased constant Godot.Vector3 := B;
      C_Argument : aliased constant Godot.Vector3 := C;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Segment_Intersects_Triangle_Bind, "Geometry3D", "segment_intersects_triangle", 1718655448,
         Godot.Handle (Self), [From_Argument'Address, To_Argument'Address, A_Argument'Address, B_Argument'Address,
         C_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Segment_Intersects_Triangle;

   Segment_Intersects_Sphere_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Sphere
     (Self            : Godot.Geometry3D.Geometry3D;
      From            : Godot.Vector3;
      To              : Godot.Vector3;
      Sphere_Position : Godot.Vector3;
      Sphere_Radius   : Float) return Godot.PackedVector3Array is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Sphere_Position_Argument : aliased constant Godot.Vector3 := Sphere_Position;
      Sphere_Radius_Argument : aliased constant Long_Float := Long_Float (Sphere_Radius);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Segment_Intersects_Sphere_Bind, "Geometry3D", "segment_intersects_sphere", 4080141172,
         Godot.Handle (Self), [From_Argument'Address, To_Argument'Address, Sphere_Position_Argument'Address,
         Sphere_Radius_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Segment_Intersects_Sphere;

   Segment_Intersects_Cylinder_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Cylinder
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Height : Float;
      Radius : Float) return Godot.PackedVector3Array is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Segment_Intersects_Cylinder_Bind, "Geometry3D", "segment_intersects_cylinder", 2361316491,
         Godot.Handle (Self), [From_Argument'Address, To_Argument'Address, Height_Argument'Address,
         Radius_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Segment_Intersects_Cylinder;

   Segment_Intersects_Convex_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Convex
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Planes : Godot.GArray) return Godot.PackedVector3Array is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Segment_Intersects_Convex_Bind, "Geometry3D", "segment_intersects_convex", 537425332,
         Godot.Handle (Self), [From_Argument'Address, To_Argument'Address, Planes.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Segment_Intersects_Convex;

   Clip_Polygon_Bind : Runtime.Method_Cache;

   function Clip_Polygon
     (Self        : Godot.Geometry3D.Geometry3D;
      Points      : Godot.PackedVector3Array;
      Plane_Value : Godot.Plane) return Godot.PackedVector3Array is
      Plane_Value_Argument : aliased constant Godot.Plane := Plane_Value;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Clip_Polygon_Bind, "Geometry3D", "clip_polygon", 2603188319, Godot.Handle (Self),
         [Points.Value.Native'Address, Plane_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Clip_Polygon;

   Tetrahedralize_Delaunay_Bind : Runtime.Method_Cache;

   function Tetrahedralize_Delaunay
     (Self   : Godot.Geometry3D.Geometry3D;
      Points : Godot.PackedVector3Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Tetrahedralize_Delaunay_Bind, "Geometry3D", "tetrahedralize_delaunay", 1230191221,
         Godot.Handle (Self), [Points.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Tetrahedralize_Delaunay;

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
         Class := Registry.New_Class (Name, "Geometry3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Geometry3D", Godot.Geometry3D.Geometry3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Geometry3D;
