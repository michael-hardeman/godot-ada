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
        Owned => False));
   end Singleton;

   function Create return Geometry2D'Class is
   begin
      return Geometry2D'Class (Runtime.Construct_Object ("Geometry2D", Geometry2D'Tag));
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
      Runtime.Call (Is_Point_In_Circle_Bind, "Geometry2D", "is_point_in_circle", 2929491703,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Circle_Position_Argument'Address,
         Circle_Radius_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Segment_From_Argument'Address, Segment_To_Argument'Address,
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
         Runtime.Not_Null (Godot.Handle (Self)), [From_A_Argument'Address, To_A_Argument'Address,
         From_B_Argument'Address, To_B_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Line_Intersects_Line_Bind, "Geometry2D", "line_intersects_line", 2058025344,
         Runtime.Not_Null (Godot.Handle (Self)), [From_A_Argument'Address, Dir_A_Argument'Address,
         From_B_Argument'Address, Dir_B_Argument'Address], Result.Value.Native'Address);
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
         3344690961, Runtime.Not_Null (Godot.Handle (Self)), [P_1_Argument'Address, Q_1_Argument'Address,
         P_2_Argument'Address, Q_2_Argument'Address], Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, S_1_Argument'Address, S_2_Argument'Address],
         Result'Address);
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
         4172901909, Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, S_1_Argument'Address,
         S_2_Argument'Address], Result'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, A_Argument'Address, B_Argument'Address,
         C_Argument'Address], Result'Address);
      return Result /= 0;
   end Point_Is_Inside_Triangle;

   Is_Polygon_Clockwise_Bind : Runtime.Method_Cache;

   function Is_Polygon_Clockwise
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Polygon_Clockwise_Bind, "Geometry2D", "is_polygon_clockwise", 1361156557,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address], Result'Address);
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
      Runtime.Call (Is_Point_In_Polygon_Bind, "Geometry2D", "is_point_in_polygon", 738277916,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Polygon.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Point_In_Polygon;

   Triangulate_Polygon_Bind : Runtime.Method_Cache;

   function Triangulate_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Triangulate_Polygon_Bind, "Geometry2D", "triangulate_polygon", 1389921771,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Triangulate_Polygon;

   Triangulate_Delaunay_Bind : Runtime.Method_Cache;

   function Triangulate_Delaunay
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Triangulate_Delaunay_Bind, "Geometry2D", "triangulate_delaunay", 1389921771,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Triangulate_Delaunay;

   Convex_Hull_Bind : Runtime.Method_Cache;

   function Convex_Hull
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Convex_Hull_Bind, "Geometry2D", "convex_hull", 2004331998, Runtime.Not_Null (Godot.Handle (Self)),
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
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Decompose_Polygon_In_Convex;

   Merge_Polygons_Bind : Runtime.Method_Cache;

   function Merge_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Merge_Polygons_Bind, "Geometry2D", "merge_polygons", 3637387053,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Merge_Polygons;

   Clip_Polygons_Bind : Runtime.Method_Cache;

   function Clip_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Clip_Polygons_Bind, "Geometry2D", "clip_polygons", 3637387053,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Clip_Polygons;

   Intersect_Polygons_Bind : Runtime.Method_Cache;

   function Intersect_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Polygons_Bind, "Geometry2D", "intersect_polygons", 3637387053,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Polygons;

   Exclude_Polygons_Bind : Runtime.Method_Cache;

   function Exclude_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Exclude_Polygons_Bind, "Geometry2D", "exclude_polygons", 3637387053,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon_A.Value.Native'Address, Polygon_B.Value.Native'Address],
         Result.Value.Native'Address);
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
         Runtime.Not_Null (Godot.Handle (Self)), [Polyline.Value.Native'Address, Polygon.Value.Native'Address],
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
         Runtime.Not_Null (Godot.Handle (Self)), [Polyline.Value.Native'Address, Polygon.Value.Native'Address],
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
      Runtime.Call (Offset_Polygon_Bind, "Geometry2D", "offset_polygon", 1275354010,
         Runtime.Not_Null (Godot.Handle (Self)), [Polygon.Value.Native'Address, Delta_Value_Argument'Address,
         Join_Type_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Offset_Polyline_Bind, "Geometry2D", "offset_polyline", 2328231778,
         Runtime.Not_Null (Godot.Handle (Self)), [Polyline.Value.Native'Address, Delta_Value_Argument'Address,
         Join_Type_Argument'Address, End_Type_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Offset_Polyline;

   Make_Atlas_Bind : Runtime.Method_Cache;

   function Make_Atlas (Self : Godot.Geometry2D.Geometry2D; Sizes : Godot.PackedVector2Array) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Make_Atlas_Bind, "Geometry2D", "make_atlas", 1337682371, Runtime.Not_Null (Godot.Handle (Self)),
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
      Runtime.Call (Bresenham_Line_Bind, "Geometry2D", "bresenham_line", 1989391000,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Bresenham_Line;

   function Is_Point_In_Circle
     (Point           : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Boolean is
   begin
      return Is_Point_In_Circle (Singleton, Point => Point, Circle_Position => Circle_Position,
        Circle_Radius => Circle_Radius);
   end Is_Point_In_Circle;

   function Segment_Intersects_Circle
     (Segment_From    : Godot.Vector2;
      Segment_To      : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Float is
   begin
      return Segment_Intersects_Circle (Singleton, Segment_From => Segment_From, Segment_To => Segment_To,
        Circle_Position => Circle_Position, Circle_Radius => Circle_Radius);
   end Segment_Intersects_Circle;

   function Segment_Intersects_Segment
     (From_A : Godot.Vector2;
      To_A   : Godot.Vector2;
      From_B : Godot.Vector2;
      To_B   : Godot.Vector2) return Godot.Variant is
   begin
      return Segment_Intersects_Segment (Singleton, From_A => From_A, To_A => To_A, From_B => From_B, To_B => To_B);
   end Segment_Intersects_Segment;

   function Line_Intersects_Line
     (From_A : Godot.Vector2;
      Dir_A  : Godot.Vector2;
      From_B : Godot.Vector2;
      Dir_B  : Godot.Vector2) return Godot.Variant is
   begin
      return Line_Intersects_Line (Singleton, From_A => From_A, Dir_A => Dir_A, From_B => From_B, Dir_B => Dir_B);
   end Line_Intersects_Line;

   function Get_Closest_Points_Between_Segments
     (P_1 : Godot.Vector2;
      Q_1 : Godot.Vector2;
      P_2 : Godot.Vector2;
      Q_2 : Godot.Vector2) return Godot.PackedVector2Array is
   begin
      return Get_Closest_Points_Between_Segments (Singleton, P_1 => P_1, Q_1 => Q_1, P_2 => P_2, Q_2 => Q_2);
   end Get_Closest_Points_Between_Segments;

   function Get_Closest_Point_To_Segment
     (Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2 is
   begin
      return Get_Closest_Point_To_Segment (Singleton, Point => Point, S_1 => S_1, S_2 => S_2);
   end Get_Closest_Point_To_Segment;

   function Get_Closest_Point_To_Segment_Uncapped
     (Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2 is
   begin
      return Get_Closest_Point_To_Segment_Uncapped (Singleton, Point => Point, S_1 => S_1, S_2 => S_2);
   end Get_Closest_Point_To_Segment_Uncapped;

   function Point_Is_Inside_Triangle
     (Point : Godot.Vector2;
      A     : Godot.Vector2;
      B     : Godot.Vector2;
      C     : Godot.Vector2) return Boolean is
   begin
      return Point_Is_Inside_Triangle (Singleton, Point => Point, A => A, B => B, C => C);
   end Point_Is_Inside_Triangle;

   function Is_Polygon_Clockwise (Polygon : Godot.PackedVector2Array) return Boolean is
   begin
      return Is_Polygon_Clockwise (Singleton, Polygon => Polygon);
   end Is_Polygon_Clockwise;

   function Is_Point_In_Polygon (Point : Godot.Vector2; Polygon : Godot.PackedVector2Array) return Boolean is
   begin
      return Is_Point_In_Polygon (Singleton, Point => Point, Polygon => Polygon);
   end Is_Point_In_Polygon;

   function Triangulate_Polygon (Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array is
   begin
      return Triangulate_Polygon (Singleton, Polygon => Polygon);
   end Triangulate_Polygon;

   function Triangulate_Delaunay (Points : Godot.PackedVector2Array) return Godot.PackedInt32Array is
   begin
      return Triangulate_Delaunay (Singleton, Points => Points);
   end Triangulate_Delaunay;

   function Convex_Hull (Points : Godot.PackedVector2Array) return Godot.PackedVector2Array is
   begin
      return Convex_Hull (Singleton, Points => Points);
   end Convex_Hull;

   function Decompose_Polygon_In_Convex (Polygon : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Decompose_Polygon_In_Convex (Singleton, Polygon => Polygon);
   end Decompose_Polygon_In_Convex;

   function Merge_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Merge_Polygons (Singleton, Polygon_A => Polygon_A, Polygon_B => Polygon_B);
   end Merge_Polygons;

   function Clip_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Clip_Polygons (Singleton, Polygon_A => Polygon_A, Polygon_B => Polygon_B);
   end Clip_Polygons;

   function Intersect_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Intersect_Polygons (Singleton, Polygon_A => Polygon_A, Polygon_B => Polygon_B);
   end Intersect_Polygons;

   function Exclude_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Exclude_Polygons (Singleton, Polygon_A => Polygon_A, Polygon_B => Polygon_B);
   end Exclude_Polygons;

   function Clip_Polyline_With_Polygon
     (Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Clip_Polyline_With_Polygon (Singleton, Polyline => Polyline, Polygon => Polygon);
   end Clip_Polyline_With_Polygon;

   function Intersect_Polyline_With_Polygon
     (Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray is
   begin
      return Intersect_Polyline_With_Polygon (Singleton, Polyline => Polyline, Polygon => Polygon);
   end Intersect_Polyline_With_Polygon;

   function Offset_Polygon
     (Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray is
   begin
      return Offset_Polygon (Singleton, Polygon => Polygon, Delta_Value => Delta_Value, Join_Type => Join_Type);
   end Offset_Polygon;

   function Offset_Polyline
     (Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray is
   begin
      return Offset_Polyline (Singleton, Polyline => Polyline, Delta_Value => Delta_Value, Join_Type => Join_Type,
        End_Type => End_Type);
   end Offset_Polyline;

   function Make_Atlas (Sizes : Godot.PackedVector2Array) return Godot.Dictionary is
   begin
      return Make_Atlas (Singleton, Sizes => Sizes);
   end Make_Atlas;

   function Bresenham_Line (From : Godot.Vector2i; To : Godot.Vector2i) return Godot.GArray is
   begin
      return Bresenham_Line (Singleton, From => From, To => To);
   end Bresenham_Line;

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
         Class := Registry.New_Class (Name, "Geometry2D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Geometry2D", Godot.Geometry2D.Geometry2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Geometry2D;
