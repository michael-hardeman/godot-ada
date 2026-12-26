--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;

package Godot.Geometry3D is

   type Geometry3D is new Godot.Object.Object with null record;

   --  The engine's one instance of this class.
   function Singleton return Geometry3D;

   --  A new Geometry3D, like Geometry3D.new () in GDScript.
   function Create return Geometry3D'Class;

   function Compute_Convex_Mesh_Points
     (Self   : Godot.Geometry3D.Geometry3D;
      Planes : Godot.GArray) return Godot.PackedVector3Array;

   function Build_Box_Planes (Self : Godot.Geometry3D.Geometry3D; Extents : Godot.Vector3) return Godot.GArray;

   function Build_Cylinder_Planes
     (Self   : Godot.Geometry3D.Geometry3D;
      Radius : Float;
      Height : Float;
      Sides  : Integer;
      Axis   : Godot.Vector3_Axis := Godot.AXIS_Z) return Godot.GArray;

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

   --  Make Extended, an Ada type derived from Geometry3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Geometry3D.Geometry3D with private;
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

end Godot.Geometry3D;
