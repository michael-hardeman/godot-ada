--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Geometry2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Geometry2D.Geometry2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Geometry2D is
   begin
      return Geometry2D (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Geometry2D"), Geometry2D'Tag,
        Counted => False, Owned => False));
   end Singleton;

   function Create return Geometry2D'Class is
   begin
      return Geometry2D'Class (Runtime.Construct_Object ("Geometry2D", Geometry2D'Tag, Counted => False));
   end Create;

   Is_Point_In_Circle_Bind : Runtime.Method_Cache;

   function Is_Point_In_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Point           : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Circle_Position_Argument : aliased constant Godot.Vector2 := Circle_Position;
      Circle_Radius_Argument : aliased constant Long_Float := Long_Float (Circle_Radius);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_In_Circle_Bind, "Geometry2D", "is_point_in_circle", 2929491703, Godot.Handle (Self),
         [Point_Argument'Address, Circle_Position_Argument'Address, Circle_Radius_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Point_In_Circle;

   Segment_Intersects_Circle_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Segment_From    : Godot.Vector2;
      Segment_To      : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Float is
      Segment_From_Argument : aliased constant Godot.Vector2 := Segment_From;
      Segment_To_Argument : aliased constant Godot.Vector2 := Segment_To;
      Circle_Position_Argument : aliased constant Godot.Vector2 := Circle_Position;
      Circle_Radius_Argument : aliased constant Long_Float := Long_Float (Circle_Radius);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Segment_Intersects_Circle_Bind, "Geometry2D", "segment_intersects_circle", 1356928167,
         Godot.Handle (Self), [Segment_From_Argument'Address, Segment_To_Argument'Address,
         Circle_Position_Argument'Address, Circle_Radius_Argument'Address], Result'Address);
      return Float (Result);
   end Segment_Intersects_Circle;

   Segment_Intersects_Segment_Bind : Runtime.Method_Cache;

   function Segment_Intersects_Segment
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      To_A   : Godot.Vector2;
      From_B : Godot.Vector2;
      To_B   : Godot.Vector2) return Godot.Variant is
      From_A_Argument : aliased constant Godot.Vector2 := From_A;
      To_A_Argument : aliased constant Godot.Vector2 := To_A;
      From_B_Argument : aliased constant Godot.Vector2 := From_B;
      To_B_Argument : aliased constant Godot.Vector2 := To_B;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Segment_Intersects_Segment_Bind, "Geometry2D", "segment_intersects_segment", 2058025344,
         Godot.Handle (Self), [From_A_Argument'Address, To_A_Argument'Address, From_B_Argument'Address,
         To_B_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Segment_Intersects_Segment;

   Line_Intersects_Line_Bind : Runtime.Method_Cache;

   function Line_Intersects_Line
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      Dir_A  : Godot.Vector2;
      From_B : Godot.Vector2;
      Dir_B  : Godot.Vector2) return Godot.Variant is
      From_A_Argument : aliased constant Godot.Vector2 := From_A;
      Dir_A_Argument : aliased constant Godot.Vector2 := Dir_A;
      From_B_Argument : aliased constant Godot.Vector2 := From_B;
      Dir_B_Argument : aliased constant Godot.Vector2 := Dir_B;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Line_Intersects_Line_Bind, "Geometry2D", "line_intersects_line", 2058025344, Godot.Handle (Self),
         [From_A_Argument'Address, Dir_A_Argument'Address, From_B_Argument'Address, Dir_B_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Line_Intersects_Line;

   Get_Closest_Points_Between_Segments_Bind : Runtime.Method_Cache;

   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry2D.Geometry2D;
      P_1  : Godot.Vector2;
      Q_1  : Godot.Vector2;
      P_2  : Godot.Vector2;
      Q_2  : Godot.Vector2) return Godot.PackedVector2Array is
      P_1_Argument : aliased constant Godot.Vector2 := P_1;
      Q_1_Argument : aliased constant Godot.Vector2 := Q_1;
      P_2_Argument : aliased constant Godot.Vector2 := P_2;
      Q_2_Argument : aliased constant Godot.Vector2 := Q_2;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Closest_Points_Between_Segments_Bind, "Geometry2D", "get_closest_points_between_segments",
         3344690961, Godot.Handle (Self), [P_1_Argument'Address, Q_1_Argument'Address, P_2_Argument'Address,
         Q_2_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Closest_Points_Between_Segments;

   Get_Closest_Point_To_Segment_Bind : Runtime.Method_Cache;

   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2 is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      S_1_Argument : aliased constant Godot.Vector2 := S_1;
      S_2_Argument : aliased constant Godot.Vector2 := S_2;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Closest_Point_To_Segment_Bind, "Geometry2D", "get_closest_point_to_segment", 4172901909,
         Godot.Handle (Self), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address], Result'Address);
      return Result;
   end Get_Closest_Point_To_Segment;

   Get_Closest_Point_To_Segment_Uncapped_Bind : Runtime.Method_Cache;

   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2 is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      S_1_Argument : aliased constant Godot.Vector2 := S_1;
      S_2_Argument : aliased constant Godot.Vector2 := S_2;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Closest_Point_To_Segment_Uncapped_Bind, "Geometry2D", "get_closest_point_to_segment_uncapped",
         4172901909, Godot.Handle (Self), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address],
         Result'Address);
      return Result;
   end Get_Closest_Point_To_Segment_Uncapped;

   Point_Is_Inside_Triangle_Bind : Runtime.Method_Cache;

   function Point_Is_Inside_Triangle
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      A     : Godot.Vector2;
      B     : Godot.Vector2;
      C     : Godot.Vector2) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      A_Argument : aliased constant Godot.Vector2 := A;
      B_Argument : aliased constant Godot.Vector2 := B;
      C_Argument : aliased constant Godot.Vector2 := C;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Point_Is_Inside_Triangle_Bind, "Geometry2D", "point_is_inside_triangle", 1025948137,
         Godot.Handle (Self), [Point_Argument'Address, A_Argument'Address, B_Argument'Address, C_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Point_Is_Inside_Triangle;

   Is_Polygon_Clockwise_Bind : Runtime.Method_Cache;

   function Is_Polygon_Clockwise
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Polygon_Clockwise_Bind, "Geometry2D", "is_polygon_clockwise", 1361156557, Godot.Handle (Self),
         [Polygon.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Polygon_Clockwise;

   Is_Point_In_Polygon_Bind : Runtime.Method_Cache;

   function Is_Point_In_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Point   : Godot.Vector2;
      Polygon : Godot.PackedVector2Array) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Point_In_Polygon_Bind, "Geometry2D", "is_point_in_polygon", 738277916, Godot.Handle (Self),
         [Point_Argument'Address, Polygon.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Point_In_Polygon;

   Triangulate_Polygon_Bind : Runtime.Method_Cache;

   function Triangulate_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Triangulate_Polygon_Bind, "Geometry2D", "triangulate_polygon", 1389921771, Godot.Handle (Self),
         [Polygon.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Triangulate_Polygon;

   Triangulate_Delaunay_Bind : Runtime.Method_Cache;

   function Triangulate_Delaunay
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Triangulate_Delaunay_Bind, "Geometry2D", "triangulate_delaunay", 1389921771, Godot.Handle (Self),
         [Points.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Triangulate_Delaunay;

   Convex_Hull_Bind : Runtime.Method_Cache;

   function Convex_Hull
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Convex_Hull_Bind, "Geometry2D", "convex_hull", 2004331998, Godot.Handle (Self),
         [Points.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Convex_Hull;

   Decompose_Polygon_In_Convex_Bind : Runtime.Method_Cache;

   function Decompose_Polygon_In_Convex
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Decompose_Polygon_In_Convex_Bind, "Geometry2D", "decompose_polygon_in_convex", 3982393695,
         Godot.Handle (Self), [Polygon.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Decompose_Polygon_In_Convex;

   Merge_Polygons_Bind : Runtime.Method_Cache;

   function Merge_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Merge_Polygons_Bind, "Geometry2D", "merge_polygons", 3637387053, Godot.Handle (Self),
         [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Merge_Polygons;

   Clip_Polygons_Bind : Runtime.Method_Cache;

   function Clip_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Clip_Polygons_Bind, "Geometry2D", "clip_polygons", 3637387053, Godot.Handle (Self),
         [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Clip_Polygons;

   Intersect_Polygons_Bind : Runtime.Method_Cache;

   function Intersect_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Polygons_Bind, "Geometry2D", "intersect_polygons", 3637387053, Godot.Handle (Self),
         [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Polygons;

   Exclude_Polygons_Bind : Runtime.Method_Cache;

   function Exclude_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Exclude_Polygons_Bind, "Geometry2D", "exclude_polygons", 3637387053, Godot.Handle (Self),
         [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Exclude_Polygons;

   Clip_Polyline_With_Polygon_Bind : Runtime.Method_Cache;

   function Clip_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Clip_Polyline_With_Polygon_Bind, "Geometry2D", "clip_polyline_with_polygon", 3637387053,
         Godot.Handle (Self), [Polyline.Value.Native'Address, Polygon.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Clip_Polyline_With_Polygon;

   Intersect_Polyline_With_Polygon_Bind : Runtime.Method_Cache;

   function Intersect_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Polyline_With_Polygon_Bind, "Geometry2D", "intersect_polyline_with_polygon", 3637387053,
         Godot.Handle (Self), [Polyline.Value.Native'Address, Polygon.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Polyline_With_Polygon;

   Offset_Polygon_Bind : Runtime.Method_Cache;

   function Offset_Polygon
     (Self        : Godot.Geometry2D.Geometry2D;
      Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray is
      Delta_Value_Argument : aliased constant Long_Float := Long_Float (Delta_Value);
      Join_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Geometry2D.PolyJoinType'Enum_Rep (Join_Type);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Offset_Polygon_Bind, "Geometry2D", "offset_polygon", 1275354010, Godot.Handle (Self),
         [Polygon.Value.Native'Address, Delta_Value_Argument'Address, Join_Type_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Offset_Polygon;

   Offset_Polyline_Bind : Runtime.Method_Cache;

   function Offset_Polyline
     (Self        : Godot.Geometry2D.Geometry2D;
      Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray is
      Delta_Value_Argument : aliased constant Long_Float := Long_Float (Delta_Value);
      Join_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Geometry2D.PolyJoinType'Enum_Rep (Join_Type);
      End_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Geometry2D.PolyEndType'Enum_Rep (End_Type);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Offset_Polyline_Bind, "Geometry2D", "offset_polyline", 2328231778, Godot.Handle (Self),
         [Polyline.Value.Native'Address, Delta_Value_Argument'Address, Join_Type_Argument'Address,
         End_Type_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Offset_Polyline;

   Make_Atlas_Bind : Runtime.Method_Cache;

   function Make_Atlas (Self : Godot.Geometry2D.Geometry2D; Sizes : Godot.PackedVector2Array) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Atlas_Bind, "Geometry2D", "make_atlas", 1337682371, Godot.Handle (Self),
         [Sizes.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Make_Atlas;

   Bresenham_Line_Bind : Runtime.Method_Cache;

   function Bresenham_Line
     (Self : Godot.Geometry2D.Geometry2D;
      From : Godot.Vector2i;
      To   : Godot.Vector2i) return Godot.GArray is
      From_Argument : aliased constant Godot.Vector2i := From;
      To_Argument : aliased constant Godot.Vector2i := To;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Bresenham_Line_Bind, "Geometry2D", "bresenham_line", 1989391000, Godot.Handle (Self),
         [From_Argument'Address, To_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Bresenham_Line;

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
         Class := Registry.New_Class (Name, "Geometry2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Geometry2D", Godot.Geometry2D.Geometry2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Geometry2D;
