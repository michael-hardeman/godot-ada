--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialEntityTracker;
limited with Godot.Mesh;
limited with Godot.OpenXRSpatialComponentPlaneAlignmentList;
limited with Godot.Shape3D;

package Godot.OpenXRPlaneTracker is

   type OpenXRPlaneTracker is new Godot.OpenXRSpatialEntityTracker.OpenXRSpatialEntityTracker with null record;

   --  A new OpenXRPlaneTracker, like OpenXRPlaneTracker.new () in GDScript.
   function Create return OpenXRPlaneTracker'Class;

   procedure Set_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Bounds_Size : Godot.Vector2);

   function Get_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Vector2;

   procedure Set_Plane_Alignment
     (Self            : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Plane_Alignment : Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment);

   function Get_Plane_Alignment
     (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker)
     return Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment;

   procedure Set_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Plane_Label : Godot.GString);

   function Get_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.GString;

   procedure Set_Mesh_Data
     (Self     : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Origin   : Godot.Transform3D;
      Vertices : Godot.PackedVector2Array;
      Indices  : Godot.PackedInt32Array := Godot.Empty);

   procedure Clear_Mesh_Data (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker);

   function Get_Mesh_Offset (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Transform3D;

   function Get_Vertices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedVector2Array;

   function Get_Indices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedInt32Array;

   function Get_Mesh (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Mesh.Mesh'Class;

   function Get_Shape
     (Self      : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Thickness : Float := 0.01) return Godot.Shape3D.Shape3D'Class;

   --  Make Extended, an Ada type derived from OpenXRPlaneTracker, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRPlaneTracker.OpenXRPlaneTracker with private;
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

end Godot.OpenXRPlaneTracker;
