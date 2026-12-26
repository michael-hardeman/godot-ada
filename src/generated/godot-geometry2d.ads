--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.Geometry2D is

   type Geometry2D is new Godot.Object.Object with null record;

   type PolyBooleanOperation is
     (OPERATION_UNION,
      OPERATION_DIFFERENCE,
      OPERATION_INTERSECTION,
      OPERATION_XOR);
   for PolyBooleanOperation use
     (OPERATION_UNION => 0,
      OPERATION_DIFFERENCE => 1,
      OPERATION_INTERSECTION => 2,
      OPERATION_XOR => 3);
   for PolyBooleanOperation'Size use 64;

   type PolyJoinType is
     (JOIN_SQUARE,
      JOIN_ROUND,
      JOIN_MITER);
   for PolyJoinType use
     (JOIN_SQUARE => 0,
      JOIN_ROUND => 1,
      JOIN_MITER => 2);
   for PolyJoinType'Size use 64;

   type PolyEndType is
     (END_POLYGON,
      END_JOINED,
      END_BUTT,
      END_SQUARE,
      END_ROUND);
   for PolyEndType use
     (END_POLYGON => 0,
      END_JOINED => 1,
      END_BUTT => 2,
      END_SQUARE => 3,
      END_ROUND => 4);
   for PolyEndType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return Geometry2D;

   --  A new Geometry2D, like Geometry2D.new () in GDScript.
   function Create return Geometry2D'Class;

   function Is_Point_In_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Point           : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Boolean;

   function Segment_Intersects_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Segment_From    : Godot.Vector2;
      Segment_To      : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Float;

   function Segment_Intersects_Segment
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      To_A   : Godot.Vector2;
      From_B : Godot.Vector2;
      To_B   : Godot.Vector2) return Godot.Variant;

   function Line_Intersects_Line
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      Dir_A  : Godot.Vector2;
      From_B : Godot.Vector2;
      Dir_B  : Godot.Vector2) return Godot.Variant;

   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry2D.Geometry2D;
      P_1  : Godot.Vector2;
      Q_1  : Godot.Vector2;
      P_2  : Godot.Vector2;
      Q_2  : Godot.Vector2) return Godot.PackedVector2Array;

   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;

   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;

   function Point_Is_Inside_Triangle
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      A     : Godot.Vector2;
      B     : Godot.Vector2;
      C     : Godot.Vector2) return Boolean;

   function Is_Polygon_Clockwise
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Boolean;

   function Is_Point_In_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Point   : Godot.Vector2;
      Polygon : Godot.PackedVector2Array) return Boolean;

   function Triangulate_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array;

   function Triangulate_Delaunay
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedInt32Array;

   function Convex_Hull
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   function Decompose_Polygon_In_Convex
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.GArray;

   function Merge_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   function Clip_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   function Intersect_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   function Exclude_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   function Clip_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   function Intersect_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   function Offset_Polygon
     (Self        : Godot.Geometry2D.Geometry2D;
      Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray;

   function Offset_Polyline
     (Self        : Godot.Geometry2D.Geometry2D;
      Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray;

   function Make_Atlas (Self : Godot.Geometry2D.Geometry2D; Sizes : Godot.PackedVector2Array) return Godot.Dictionary;

   function Bresenham_Line
     (Self : Godot.Geometry2D.Geometry2D;
      From : Godot.Vector2i;
      To   : Godot.Vector2i) return Godot.GArray;

   --  Make Extended, an Ada type derived from Geometry2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Geometry2D.Geometry2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Geometry2D;
