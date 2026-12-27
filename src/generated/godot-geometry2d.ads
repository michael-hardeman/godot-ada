--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.Geometry2D is

   --  Provides methods for some common 2D geometric operations.
   --
   --  Provides a set of helper functions to create geometric shapes, compute intersections between shapes, and
   --  process various other geometric operations in 2D.
   type Geometry2D is new Godot.Object.Object with null record;

   type PolyBooleanOperation is
      --  Create regions where either subject or clip polygons (or both) are filled.
     (OPERATION_UNION,
      --  Create regions where subject polygons are filled except where clip polygons are filled.
      OPERATION_DIFFERENCE,
      --  Create regions where both subject and clip polygons are filled.
      OPERATION_INTERSECTION,
      --  Create regions where either subject or clip polygons are filled but not where both are filled.
      OPERATION_XOR);
   for PolyBooleanOperation use
     (OPERATION_UNION => 0,
      OPERATION_DIFFERENCE => 1,
      OPERATION_INTERSECTION => 2,
      OPERATION_XOR => 3);
   for PolyBooleanOperation'Size use 64;

   type PolyJoinType is
      --  Squaring is applied uniformally at all convex edge joins at 1 * delta.
     (JOIN_SQUARE,
      --  While flattened paths can never perfectly trace an arc, they are approximated by a series of arc
      --  chords.
      JOIN_ROUND,
      --  There's a necessary limit to mitered joins since offsetting edges that join at very acute angles
      --  will produce excessively long and narrow "spikes". For any given edge join, when miter offsetting
      --  would exceed that maximum distance, "square" joining is applied.
      JOIN_MITER);
   for PolyJoinType use
     (JOIN_SQUARE => 0,
      JOIN_ROUND => 1,
      JOIN_MITER => 2);
   for PolyJoinType'Size use 64;

   type PolyEndType is
      --  Endpoints are joined using the PolyJoinType value and the path filled as a polygon.
     (END_POLYGON,
      --  Endpoints are joined using the PolyJoinType value and the path filled as a polyline.
      END_JOINED,
      --  Endpoints are squared off with no extension.
      END_BUTT,
      --  Endpoints are squared off and extended by delta units.
      END_SQUARE,
      --  Endpoints are rounded off and extended by delta units.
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

   --  Returns true if Point is inside the circle or if it's located exactly on the circle's boundary, otherwise
   --  returns false.
   function Is_Point_In_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Point           : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Boolean;

   --  Given the 2D segment (Segment_From, Segment_To), returns the position on the segment (as a number between
   --  0 and 1) at which the segment hits the circle that is located at position Circle_Position and has radius
   --  Circle_Radius. If the segment does not intersect the circle, -1 is returned (this is also the case if the
   --  line extending the segment would intersect the circle, but the segment does not).
   function Segment_Intersects_Circle
     (Self            : Godot.Geometry2D.Geometry2D;
      Segment_From    : Godot.Vector2;
      Segment_To      : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Float;

   --  Checks if two line segments intersect, with line a between From_A and To_A and line b between From_B and
   --  To_B. If the line segments intersect, the point of intersection is returned as a Vector2. If no
   --  intersection takes place, null is returned.
   function Segment_Intersects_Segment
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      To_A   : Godot.Vector2;
      From_B : Godot.Vector2;
      To_B   : Godot.Vector2) return Godot.Variant;

   --  Returns the point of intersection between the two lines (From_A, Dir_A) and (From_B, Dir_B). Returns a
   --  Vector2, or null if the lines are parallel.
   --  from and dir are not endpoints of a line segment or ray but the slope (dir) and a known point (from) on
   --  that line. To get the intersection between two line segments, use Segment_Intersects_Segment.
   --
   --    var from_a = Vector2.ZERO
   --    var dir_a = Vector2.RIGHT
   --    var from_b = Vector2.DOWN
   --
   --    # Returns Vector2(1, 0)
   --    Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2(1, -1))
   --    # Returns Vector2(-1, 0)
   --    Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2(-1, -1))
   --    # Returns null
   --    Geometry2D.line_intersects_line(from_a, dir_a, from_b, Vector2.RIGHT)
   function Line_Intersects_Line
     (Self   : Godot.Geometry2D.Geometry2D;
      From_A : Godot.Vector2;
      Dir_A  : Godot.Vector2;
      From_B : Godot.Vector2;
      Dir_B  : Godot.Vector2) return Godot.Variant;

   --  Given the two 2D segments (P_1, Q_1) and (P_2, Q_2), finds those two points on the two segments that are
   --  closest to each other. Returns a PackedVector2Array that contains this point on (P_1, Q_1) as well the
   --  accompanying point on (P_2, Q_2).
   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry2D.Geometry2D;
      P_1  : Godot.Vector2;
      Q_1  : Godot.Vector2;
      P_2  : Godot.Vector2;
      Q_2  : Godot.Vector2) return Godot.PackedVector2Array;

   --  Returns the 2D point on the 2D segment (S_1, S_2) that is closest to Point. The returned point will always
   --  be inside the specified segment.
   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;

   --  Returns the 2D point on the 2D line defined by (S_1, S_2) that is closest to Point. The returned point can
   --  be inside the segment (S_1, S_2) or outside of it, i.e. somewhere on the line extending from the segment.
   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;

   --  Returns if Point is inside the triangle specified by A, B and C.
   function Point_Is_Inside_Triangle
     (Self  : Godot.Geometry2D.Geometry2D;
      Point : Godot.Vector2;
      A     : Godot.Vector2;
      B     : Godot.Vector2;
      C     : Godot.Vector2) return Boolean;

   --  Returns true if Polygon's vertices are ordered in clockwise order, otherwise returns false.
   --  Note: Assumes a Cartesian coordinate system where +x is right and +y is up. If using screen coordinates
   --  (+y is down), the result will need to be flipped (i.e. a true result will indicate counter-clockwise).
   function Is_Polygon_Clockwise
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Boolean;

   --  Returns true if Point is inside Polygon or if it's located exactly on polygon's boundary, otherwise
   --  returns false.
   function Is_Point_In_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Point   : Godot.Vector2;
      Polygon : Godot.PackedVector2Array) return Boolean;

   --  Triangulates the polygon specified by the points in Polygon. Returns a PackedInt32Array where each
   --  triangle consists of three consecutive point indices into Polygon (i.e. the returned array will have n * 3
   --  elements, with n being the number of found triangles). Output triangles will always be counter clockwise,
   --  and the contour will be flipped if it's clockwise. If the triangulation did not succeed, an empty
   --  PackedInt32Array is returned.
   function Triangulate_Polygon
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array;

   --  Triangulates the area specified by discrete set of Points such that no point is inside the circumcircle of
   --  any resulting triangle. Returns a PackedInt32Array where each triangle consists of three consecutive point
   --  indices into Points (i.e. the returned array will have n * 3 elements, with n being the number of found
   --  triangles). If the triangulation did not succeed, an empty PackedInt32Array is returned.
   function Triangulate_Delaunay
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedInt32Array;

   --  Given an array of Vector2s, returns the convex hull as a list of points in counterclockwise order. The
   --  last point is the same as the first one.
   function Convex_Hull
     (Self   : Godot.Geometry2D.Geometry2D;
      Points : Godot.PackedVector2Array) return Godot.PackedVector2Array;

   --  Decomposes the Polygon into multiple convex hulls and returns an array of PackedVector2Array.
   --  Godot types: the result is Array[PackedVector2Array].
   function Decompose_Polygon_In_Convex
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.GArray;

   --  Merges (combines) Polygon_A and Polygon_B and returns an array of merged polygons. This performs
   --  OPERATION_UNION between polygons.
   --  The operation may result in an outer polygon (boundary) and multiple inner polygons (holes) produced which
   --  could be distinguished by calling Is_Polygon_Clockwise.
   --  Godot types: the result is Array[PackedVector2Array].
   function Merge_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Clips Polygon_A against Polygon_B and returns an array of clipped polygons. This performs
   --  OPERATION_DIFFERENCE between polygons. Returns an empty array if Polygon_B completely overlaps Polygon_A.
   --  If Polygon_B is enclosed by Polygon_A, returns an outer polygon (boundary) and inner polygon (hole) which
   --  could be distinguished by calling Is_Polygon_Clockwise.
   --  Godot types: the result is Array[PackedVector2Array].
   function Clip_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Intersects Polygon_A with Polygon_B and returns an array of intersected polygons. This performs
   --  OPERATION_INTERSECTION between polygons. In other words, returns common area shared by polygons. Returns
   --  an empty array if no intersection occurs.
   --  The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be
   --  distinguished by calling Is_Polygon_Clockwise.
   --  Godot types: the result is Array[PackedVector2Array].
   function Intersect_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Mutually excludes common area defined by intersection of Polygon_A and Polygon_B (see Intersect_Polygons)
   --  and returns an array of excluded polygons. This performs OPERATION_XOR between polygons. In other words,
   --  returns all but common area between polygons.
   --  The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be
   --  distinguished by calling Is_Polygon_Clockwise.
   --  Godot types: the result is Array[PackedVector2Array].
   function Exclude_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Clips Polyline against Polygon and returns an array of clipped polylines. This performs
   --  OPERATION_DIFFERENCE between the polyline and the polygon. This operation can be thought of as cutting a
   --  line with a closed shape.
   --  Godot types: the result is Array[PackedVector2Array].
   function Clip_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   --  Intersects Polyline with Polygon and returns an array of intersected polylines. This performs
   --  OPERATION_INTERSECTION between the polyline and the polygon. This operation can be thought of as chopping
   --  a line with a closed shape.
   --  Godot types: the result is Array[PackedVector2Array].
   function Intersect_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   --  Inflates or deflates Polygon by Delta_Value units (pixels). If Delta_Value is positive, makes the polygon
   --  grow outward. If Delta_Value is negative, shrinks the polygon inward. Returns an array of polygons because
   --  inflating/deflating may result in multiple discrete polygons. Returns an empty array if Delta_Value is
   --  negative and the absolute value of it approximately exceeds the minimum bounding rectangle dimensions of
   --  the polygon.
   --  Each polygon's vertices will be rounded as determined by Join_Type.
   --  The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be
   --  distinguished by calling Is_Polygon_Clockwise.
   --  Note: To translate the polygon's vertices specifically, multiply them to a Transform2D:
   --
   --    var polygon = PackedVector2Array([Vector2(0, 0), Vector2(100, 0), Vector2(100, 100), Vector2(0, 100)])
   --    var offset = Vector2(50, 50)
   --    polygon = Transform2D(0, offset) * polygon
   --    print(polygon) # Prints [(50.0, 50.0), (150.0, 50.0), (150.0, 150.0), (50.0, 150.0)]
   --  Godot types: the result is Array[PackedVector2Array].
   function Offset_Polygon
     (Self        : Godot.Geometry2D.Geometry2D;
      Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray;

   --  Inflates or deflates Polyline by Delta_Value units (pixels), producing polygons. If Delta_Value is
   --  positive, makes the polyline grow outward. Returns an array of polygons because inflating/deflating may
   --  result in multiple discrete polygons. If Delta_Value is negative, returns an empty array.
   --  Each polygon's vertices will be rounded as determined by Join_Type.
   --  Each polygon's endpoints will be rounded as determined by End_Type.
   --  The operation may result in an outer polygon (boundary) and inner polygon (hole) produced which could be
   --  distinguished by calling Is_Polygon_Clockwise.
   --  Godot types: the result is Array[PackedVector2Array].
   function Offset_Polyline
     (Self        : Godot.Geometry2D.Geometry2D;
      Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray;

   --  Given an array of Vector2s representing tiles, builds an atlas. The returned dictionary has two keys:
   --  points is a PackedVector2Array that specifies the positions of each tile, size contains the overall size
   --  of the whole atlas as Vector2i.
   function Make_Atlas (Self : Godot.Geometry2D.Geometry2D; Sizes : Godot.PackedVector2Array) return Godot.Dictionary;

   --  Returns the Bresenham line (https://en.wikipedia.org/wiki/Bresenham%27s_line_algorithm) between the From
   --  and To points. A Bresenham line is a series of pixels that draws a line and is always 1-pixel thick on
   --  every row and column of the drawing (never more, never less).
   --  Example code to draw a line between two Marker2D nodes using a series of CanvasItem.Draw_Rect calls:
   --
   --    func _draw():
   --        for pixel in Geometry2D.bresenham_line($MarkerA.position, $MarkerB.position):
   --            draw_rect(Rect2(pixel, Vector2.ONE), Color.WHITE)
   --  Godot types: the result is Array[Vector2i].
   function Bresenham_Line
     (Self : Godot.Geometry2D.Geometry2D;
      From : Godot.Vector2i;
      To   : Godot.Vector2i) return Godot.GArray;

   --  The methods above, called on the Singleton.
   function Is_Point_In_Circle
     (Point           : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Boolean;
   function Segment_Intersects_Circle
     (Segment_From    : Godot.Vector2;
      Segment_To      : Godot.Vector2;
      Circle_Position : Godot.Vector2;
      Circle_Radius   : Float) return Float;
   function Segment_Intersects_Segment
     (From_A : Godot.Vector2;
      To_A   : Godot.Vector2;
      From_B : Godot.Vector2;
      To_B   : Godot.Vector2) return Godot.Variant;
   function Line_Intersects_Line
     (From_A : Godot.Vector2;
      Dir_A  : Godot.Vector2;
      From_B : Godot.Vector2;
      Dir_B  : Godot.Vector2) return Godot.Variant;
   function Get_Closest_Points_Between_Segments
     (P_1 : Godot.Vector2;
      Q_1 : Godot.Vector2;
      P_2 : Godot.Vector2;
      Q_2 : Godot.Vector2) return Godot.PackedVector2Array;
   function Get_Closest_Point_To_Segment
     (Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;
   function Get_Closest_Point_To_Segment_Uncapped
     (Point : Godot.Vector2;
      S_1   : Godot.Vector2;
      S_2   : Godot.Vector2) return Godot.Vector2;
   function Point_Is_Inside_Triangle
     (Point : Godot.Vector2;
      A     : Godot.Vector2;
      B     : Godot.Vector2;
      C     : Godot.Vector2) return Boolean;
   function Is_Polygon_Clockwise (Polygon : Godot.PackedVector2Array) return Boolean;
   function Is_Point_In_Polygon (Point : Godot.Vector2; Polygon : Godot.PackedVector2Array) return Boolean;
   function Triangulate_Polygon (Polygon : Godot.PackedVector2Array) return Godot.PackedInt32Array;
   function Triangulate_Delaunay (Points : Godot.PackedVector2Array) return Godot.PackedInt32Array;
   function Convex_Hull (Points : Godot.PackedVector2Array) return Godot.PackedVector2Array;
   function Decompose_Polygon_In_Convex (Polygon : Godot.PackedVector2Array) return Godot.GArray;
   function Merge_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;
   function Clip_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;
   function Intersect_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;
   function Exclude_Polygons
     (Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;
   function Clip_Polyline_With_Polygon
     (Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;
   function Intersect_Polyline_With_Polygon
     (Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;
   function Offset_Polygon
     (Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray;
   function Offset_Polyline
     (Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray;
   function Make_Atlas (Sizes : Godot.PackedVector2Array) return Godot.Dictionary;
   function Bresenham_Line (From : Godot.Vector2i; To : Godot.Vector2i) return Godot.GArray;

   --  Make Extended, an Ada type derived from Geometry2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Geometry2D.Geometry2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Geometry2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Geometry2D;
