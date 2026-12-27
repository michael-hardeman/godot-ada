--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.Geometry3D is

   --  Provides methods for some common 3D geometric operations.
   --
   --  Provides a set of helper functions to create geometric shapes, compute intersections between shapes, and
   --  process various other geometric operations in 3D.
   type Geometry3D is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Geometry3D;

   --  A new Geometry3D, like Geometry3D.new () in GDScript.
   function Create return Geometry3D'Class;

   --  Calculates and returns all the vertex points of a convex shape defined by an array of Planes.
   --  Godot types: Planes is Array[Plane].
   function Compute_Convex_Mesh_Points
     (Self   : Godot.Geometry3D.Geometry3D;
      Planes : Godot.GArray) return Godot.PackedVector3Array;

   --  Returns an array with 6 Planes that describe the sides of a box centered at the origin. The box size is
   --  defined by Extents, which represents one (positive) corner of the box (i.e. half its actual size).
   --  Godot types: the result is Array[Plane].
   function Build_Box_Planes (Self : Godot.Geometry3D.Geometry3D; Extents : Godot.Vector3) return Godot.GArray;

   --  Returns an array of Planes closely bounding a faceted cylinder centered at the origin with radius Radius
   --  and height Height. The parameter Sides defines how many planes will be generated for the round part of the
   --  cylinder. The parameter Axis describes the axis along which the cylinder is oriented (0 for X, 1 for Y, 2
   --  for Z).
   --  Godot types: the result is Array[Plane].
   function Build_Cylinder_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;

   --  Returns an array of Planes closely bounding a faceted capsule centered at the origin with radius Radius
   --  and height Height. The parameter Sides defines how many planes will be generated for the side part of the
   --  capsule, whereas Lats gives the number of latitudinal steps at the bottom and top of the capsule. The
   --  parameter Axis describes the axis along which the capsule is oriented (0 for X, 1 for Y, 2 for Z).
   --  Godot types: the result is Array[Plane].
   function Build_Capsule_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Lats   : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;

   --  Given the two 3D segments (P_1, P_2) and (Q_1, Q_2), finds those two points on the two segments that are
   --  closest to each other. Returns a PackedVector3Array that contains this point on (P_1, P_2) as well the
   --  accompanying point on (Q_1, Q_2).
   function Get_Closest_Points_Between_Segments
     (Self : Godot.Geometry3D.Geometry3D;
      P_1  : Godot.Vector3;
      P_2  : Godot.Vector3;
      Q_1  : Godot.Vector3;
      Q_2  : Godot.Vector3) return Godot.PackedVector3Array;

   --  Returns the 3D point on the 3D segment (S_1, S_2) that is closest to Point. The returned point will always
   --  be inside the specified segment.
   function Get_Closest_Point_To_Segment
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;

   --  Returns the 3D point on the 3D line defined by (S_1, S_2) that is closest to Point. The returned point can
   --  be inside the segment (S_1, S_2) or outside of it, i.e. somewhere on the line extending from the segment.
   function Get_Closest_Point_To_Segment_Uncapped
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      S_1   : Godot.Vector3;
      S_2   : Godot.Vector3) return Godot.Vector3;

   --  Returns a Vector3 containing weights based on how close a 3D position (Point) is to a triangle's different
   --  vertices (A, B and C). This is useful for interpolating between the data of different vertices in a
   --  triangle. One example use case is using this to smoothly rotate over a mesh instead of relying solely on
   --  face normals.
   --  Here is a more detailed explanation of barycentric coordinates.
   --  (https://en.wikipedia.org/wiki/Barycentric_coordinate_system)
   function Get_Triangle_Barycentric_Coords
     (Self  : Godot.Geometry3D.Geometry3D;
      Point : Godot.Vector3;
      A     : Godot.Vector3;
      B     : Godot.Vector3;
      C     : Godot.Vector3) return Godot.Vector3;

   --  Tests if the 3D ray starting at From with the direction of Dir intersects the triangle specified by A, B
   --  and C. If yes, returns the point of intersection as Vector3. If no intersection takes place, returns null.
   function Ray_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      Dir  : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;

   --  Tests if the segment (From, To) intersects the triangle A, B, C. If yes, returns the point of intersection
   --  as Vector3. If no intersection takes place, returns null.
   function Segment_Intersects_Triangle
     (Self : Godot.Geometry3D.Geometry3D;
      From : Godot.Vector3;
      To   : Godot.Vector3;
      A    : Godot.Vector3;
      B    : Godot.Vector3;
      C    : Godot.Vector3) return Godot.Variant;

   --  Checks if the segment (From, To) intersects the sphere that is located at Sphere_Position and has radius
   --  Sphere_Radius. If no, returns an empty PackedVector3Array. If yes, returns a PackedVector3Array containing
   --  the point of intersection and the sphere's normal at the point of intersection.
   function Segment_Intersects_Sphere
     (Self            : Godot.Geometry3D.Geometry3D;
      From            : Godot.Vector3;
      To              : Godot.Vector3;
      Sphere_Position : Godot.Vector3;
      Sphere_Radius   : Float) return Godot.PackedVector3Array;

   --  Checks if the segment (From, To) intersects the cylinder with height Height that is centered at the origin
   --  and has radius Radius. If no, returns an empty PackedVector3Array. If an intersection takes place, the
   --  returned array contains the point of intersection and the cylinder's normal at the point of intersection.
   function Segment_Intersects_Cylinder
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Height : Float;
      Radius : Float) return Godot.PackedVector3Array;

   --  Given a convex hull defined though the Planes in the array Planes, tests if the segment (From, To)
   --  intersects with that hull. If an intersection is found, returns a PackedVector3Array containing the point
   --  the intersection and the hull's normal. Otherwise, returns an empty array.
   --  Godot types: Planes is Array[Plane].
   function Segment_Intersects_Convex
     (Self   : Godot.Geometry3D.Geometry3D;
      From   : Godot.Vector3;
      To     : Godot.Vector3;
      Planes : Godot.GArray) return Godot.PackedVector3Array;

   --  Clips the polygon defined by the points in Points against the Plane and returns the points of the clipped
   --  polygon.
   function Clip_Polygon
     (Self        : Godot.Geometry3D.Geometry3D;
      Points      : Godot.PackedVector3Array;
      Plane_Value : Godot.Plane) return Godot.PackedVector3Array;

   --  Tetrahedralizes the volume specified by a discrete set of Points in 3D space, ensuring that no point lies
   --  within the circumsphere of any resulting tetrahedron. The method returns a PackedInt32Array where each
   --  tetrahedron consists of four consecutive point indices into the Points array (resulting in an array with n
   --  * 4 elements, where n is the number of tetrahedra found). If the tetrahedralization is unsuccessful, an
   --  empty PackedInt32Array is returned.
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
        (Extended, Name, "Geometry3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Geometry3D;
