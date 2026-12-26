--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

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

   --  Godot types: the result is Array[PackedVector2Array].
   function Decompose_Polygon_In_Convex
     (Self    : Godot.Geometry2D.Geometry2D;
      Polygon : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Merge_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Clip_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Intersect_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Exclude_Polygons
     (Self      : Godot.Geometry2D.Geometry2D;
      Polygon_A : Godot.PackedVector2Array;
      Polygon_B : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Clip_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Intersect_Polyline_With_Polygon
     (Self     : Godot.Geometry2D.Geometry2D;
      Polyline : Godot.PackedVector2Array;
      Polygon  : Godot.PackedVector2Array) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Offset_Polygon
     (Self        : Godot.Geometry2D.Geometry2D;
      Polygon     : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE) return Godot.GArray;

   --  Godot types: the result is Array[PackedVector2Array].
   function Offset_Polyline
     (Self        : Godot.Geometry2D.Geometry2D;
      Polyline    : Godot.PackedVector2Array;
      Delta_Value : Float;
      Join_Type   : Godot.Geometry2D.PolyJoinType := Godot.Geometry2D.JOIN_SQUARE;
      End_Type    : Godot.Geometry2D.PolyEndType := Godot.Geometry2D.END_SQUARE) return Godot.GArray;

   function Make_Atlas (Self : Godot.Geometry2D.Geometry2D; Sizes : Godot.PackedVector2Array) return Godot.Dictionary;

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Geometry2D;
