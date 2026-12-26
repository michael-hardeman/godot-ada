--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.Geometry3D is

   type Geometry3D is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Geometry3D;

   --  A new Geometry3D, like Geometry3D.new () in GDScript.
   function Create return Geometry3D'Class;

   --  Godot types: Planes is Array[Plane].
   function Compute_Convex_Mesh_Points
     (Self   : Godot.Geometry3D.Geometry3D;
      Planes : Godot.GArray) return Godot.PackedVector3Array;

   --  Godot types: the result is Array[Plane].
   function Build_Box_Planes (Self : Godot.Geometry3D.Geometry3D; Extents : Godot.Vector3) return Godot.GArray;

   --  Godot types: the result is Array[Plane].
   function Build_Cylinder_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;

   --  Godot types: the result is Array[Plane].
   function Build_Capsule_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Lats   : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;

   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry3D.Geometry3D;
      P_1  : Godot.Vector3;
      P_2  : Godot.Vector3;
      Q_1  : Godot.Vector3;
      Q_2  : Godot.Vector3) return Godot.PackedVector3Array;

   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;

   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;

   function Get_Triangle_Barycentric_Coords
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      A     : Godot.Vector3;
      B     : Godot.Vector3;
      C     : Godot.Vector3) return Godot.Vector3;

   function Ray_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      Dir  : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;

   function Segment_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      To   : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;

   function Segment_Intersects_Sphere
     (Self            : Godot.Geometry3D.Geometry3D;
      From            : Godot.Vector3;
      To              : Godot.Vector3;
      Sphere_Position : Godot.Vector3;
      Sphere_Radius   : Float) return Godot.PackedVector3Array;

   function Segment_Intersects_Cylinder
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Height : Float;
      Radius : Float) return Godot.PackedVector3Array;

   --  Godot types: Planes is Array[Plane].
   function Segment_Intersects_Convex
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Planes : Godot.GArray) return Godot.PackedVector3Array;

   function Clip_Polygon
     (Self        : Godot.Geometry3D.Geometry3D;
      Points      : Godot.PackedVector3Array;
      Plane_Value : Godot.Plane) return Godot.PackedVector3Array;

   function Tetrahedralize_Delaunay
     (Self   : Godot.Geometry3D.Geometry3D;
      Points : Godot.PackedVector3Array) return Godot.PackedInt32Array;

   --  The methods above, called on the Singleton.
   function Compute_Convex_Mesh_Points (Planes : Godot.GArray) return Godot.PackedVector3Array;
   function Build_Box_Planes (Extents : Godot.Vector3) return Godot.GArray;
   function Build_Cylinder_Planes
     (Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;
   function Build_Capsule_Planes
     (Radius : Float;
      Height : Float;
      Sides  : Integer;
      Lats   : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;
   function Get_Closest_Points_Between_Segments
     (P_1 : Godot.Vector3;
      P_2 : Godot.Vector3;
      Q_1 : Godot.Vector3;
      Q_2 : Godot.Vector3) return Godot.PackedVector3Array;
   function Get_Closest_Point_To_Segment
     (Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;
   function Get_Closest_Point_To_Segment_Uncapped
     (Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;
   function Get_Triangle_Barycentric_Coords
     (Point : Godot.Vector3;
      A     : Godot.Vector3;
      B     : Godot.Vector3;
      C     : Godot.Vector3) return Godot.Vector3;
   function Ray_Intersects_Triangle
     (From : Godot.Vector3;
      Dir  : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;
   function Segment_Intersects_Triangle
     (From : Godot.Vector3;
      To   : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;
   function Segment_Intersects_Sphere
     (From            : Godot.Vector3;
      To              : Godot.Vector3;
      Sphere_Position : Godot.Vector3;
      Sphere_Radius   : Float) return Godot.PackedVector3Array;
   function Segment_Intersects_Cylinder
     (From   : Godot.Vector3;
      To     : Godot.Vector3;
      Height : Float;
      Radius : Float) return Godot.PackedVector3Array;
   function Segment_Intersects_Convex
     (From   : Godot.Vector3;
      To     : Godot.Vector3;
      Planes : Godot.GArray) return Godot.PackedVector3Array;
   function Clip_Polygon
     (Points      : Godot.PackedVector3Array;
      Plane_Value : Godot.Plane) return Godot.PackedVector3Array;
   function Tetrahedralize_Delaunay (Points : Godot.PackedVector3Array) return Godot.PackedInt32Array;

   --  Make Extended, an Ada type derived from Geometry3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Geometry3D.Geometry3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "Geometry3D", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Geometry3D;
