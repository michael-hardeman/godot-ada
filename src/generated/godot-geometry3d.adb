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
        Owned => False));
   end Singleton;

   function Create return Geometry3D'Class is
   begin
      return Geometry3D'Class (Runtime.Construct_Object ("Geometry3D", Geometry3D'Tag));
   end Create;

   Compute_Convex_Mesh_Points_Bind : Runtime.Method_Cache;

   function Compute_Convex_Mesh_Points
     (Self   : Godot.Geometry3D.Geometry3D;
      Planes : Godot.GArray) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Compute_Convex_Mesh_Points_Bind, "Geometry3D", "compute_convex_mesh_points", 1936902142,
         Runtime.Not_Null (Godot.Handle (Self)), [Planes.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Compute_Convex_Mesh_Points;

   Build_Box_Planes_Bind : Runtime.Method_Cache;

   function Build_Box_Planes (Self : Godot.Geometry3D.Geometry3D; Extents : Godot.Vector3) return Godot.GArray is
      Extents_Argument : aliased constant Godot.Vector3 := Extents;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Build_Box_Planes_Bind, "Geometry3D", "build_box_planes", 3622277145,
         Runtime.Not_Null (Godot.Handle (Self)), [Extents_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Build_Cylinder_Planes_Bind, "Geometry3D", "build_cylinder_planes", 449920067,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address, Height_Argument'Address,
         Sides_Argument'Address, Axis_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Build_Capsule_Planes_Bind, "Geometry3D", "build_capsule_planes", 2113592876,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address, Height_Argument'Address,
         Sides_Argument'Address, Lats_Argument'Address, Axis_Argument'Address], Result.Value.Native'Address);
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
         1056373962, Runtime.Not_Null (Godot.Handle (Self)), [P_1_Argument'Address, P_2_Argument'Address,
         Q_1_Argument'Address, Q_2_Argument'Address], Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address],
         Result'Address);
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
         2168193209, Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, S_1_Argument'Address,
         S_2_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, A_Argument'Address, B_Argument'Address,
         C_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, Dir_Argument'Address, A_Argument'Address,
         B_Argument'Address, C_Argument'Address], Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address, A_Argument'Address,
         B_Argument'Address, C_Argument'Address], Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address,
         Sphere_Position_Argument'Address, Sphere_Radius_Argument'Address], Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address, Height_Argument'Address,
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address,
         Planes.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Clip_Polygon_Bind, "Geometry3D", "clip_polygon", 2603188319,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Plane_Value_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Clip_Polygon;

   Tetrahedralize_Delaunay_Bind : Runtime.Method_Cache;

   function Tetrahedralize_Delaunay
     (Self   : Godot.Geometry3D.Geometry3D;
      Points : Godot.PackedVector3Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Tetrahedralize_Delaunay_Bind, "Geometry3D", "tetrahedralize_delaunay", 1230191221,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Tetrahedralize_Delaunay;

   function Compute_Convex_Mesh_Points (Planes : Godot.GArray) return Godot.PackedVector3Array is
   begin
      return Compute_Convex_Mesh_Points (Singleton, Planes => Planes);
   end Compute_Convex_Mesh_Points;

   function Build_Box_Planes (Extents : Godot.Vector3) return Godot.GArray is
   begin
      return Build_Box_Planes (Singleton, Extents => Extents);
   end Build_Box_Planes;

   function Build_Cylinder_Planes
     (Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray is
   begin
      return Build_Cylinder_Planes (Singleton, Radius => Radius, Height => Height, Sides => Sides, Axis => Axis);
   end Build_Cylinder_Planes;

   function Build_Capsule_Planes
     (Radius : Float;
      Height : Float;
      Sides  : Integer;
      Lats   : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray is
   begin
      return Build_Capsule_Planes (Singleton, Radius => Radius, Height => Height, Sides => Sides, Lats => Lats,
        Axis => Axis);
   end Build_Capsule_Planes;

   function Get_Closest_Points_Between_Segments
     (P_1 : Godot.Vector3;
      P_2 : Godot.Vector3;
      Q_1 : Godot.Vector3;
      Q_2 : Godot.Vector3) return Godot.PackedVector3Array is
   begin
      return Get_Closest_Points_Between_Segments (Singleton, P_1 => P_1, P_2 => P_2, Q_1 => Q_1, Q_2 => Q_2);
   end Get_Closest_Points_Between_Segments;

   function Get_Closest_Point_To_Segment
     (Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3 is
   begin
      return Get_Closest_Point_To_Segment (Singleton, Point => Point, S_1 => S_1, S_2 => S_2);
   end Get_Closest_Point_To_Segment;

   function Get_Closest_Point_To_Segment_Uncapped
     (Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3 is
   begin
      return Get_Closest_Point_To_Segment_Uncapped (Singleton, Point => Point, S_1 => S_1, S_2 => S_2);
   end Get_Closest_Point_To_Segment_Uncapped;

   function Get_Triangle_Barycentric_Coords
     (Point : Godot.Vector3;
      A     : Godot.Vector3;
      B     : Godot.Vector3;
      C     : Godot.Vector3) return Godot.Vector3 is
   begin
      return Get_Triangle_Barycentric_Coords (Singleton, Point => Point, A => A, B => B, C => C);
   end Get_Triangle_Barycentric_Coords;

   function Ray_Intersects_Triangle
     (From : Godot.Vector3;
      Dir  : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant is
   begin
      return Ray_Intersects_Triangle (Singleton, From => From, Dir => Dir, A => A, B => B, C => C);
   end Ray_Intersects_Triangle;

   function Segment_Intersects_Triangle
     (From : Godot.Vector3;
      To   : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant is
   begin
      return Segment_Intersects_Triangle (Singleton, From => From, To => To, A => A, B => B, C => C);
   end Segment_Intersects_Triangle;

   function Segment_Intersects_Sphere
     (From            : Godot.Vector3;
      To              : Godot.Vector3;
      Sphere_Position : Godot.Vector3;
      Sphere_Radius   : Float) return Godot.PackedVector3Array is
   begin
      return Segment_Intersects_Sphere (Singleton, From => From, To => To, Sphere_Position => Sphere_Position,
        Sphere_Radius => Sphere_Radius);
   end Segment_Intersects_Sphere;

   function Segment_Intersects_Cylinder
     (From   : Godot.Vector3;
      To     : Godot.Vector3;
      Height : Float;
      Radius : Float) return Godot.PackedVector3Array is
   begin
      return Segment_Intersects_Cylinder (Singleton, From => From, To => To, Height => Height, Radius => Radius);
   end Segment_Intersects_Cylinder;

   function Segment_Intersects_Convex
     (From   : Godot.Vector3;
      To     : Godot.Vector3;
      Planes : Godot.GArray) return Godot.PackedVector3Array is
   begin
      return Segment_Intersects_Convex (Singleton, From => From, To => To, Planes => Planes);
   end Segment_Intersects_Convex;

   function Clip_Polygon
     (Points      : Godot.PackedVector3Array;
      Plane_Value : Godot.Plane) return Godot.PackedVector3Array is
   begin
      return Clip_Polygon (Singleton, Points => Points, Plane_Value => Plane_Value);
   end Clip_Polygon;

   function Tetrahedralize_Delaunay (Points : Godot.PackedVector3Array) return Godot.PackedInt32Array is
   begin
      return Tetrahedralize_Delaunay (Singleton, Points => Points);
   end Tetrahedralize_Delaunay;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Geometry3D", Godot.Geometry3D.Geometry3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Geometry3D;
