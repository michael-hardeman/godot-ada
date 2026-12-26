--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3DGizmo;
limited with Godot.Camera3D;
limited with Godot.EditorNode3DGizmoPlugin;
limited with Godot.Material;
limited with Godot.Mesh;
limited with Godot.Node;
limited with Godot.Node3D;
limited with Godot.SkinReference;
limited with Godot.TriangleMesh;

package Godot.EditorNode3DGizmo is

   type EditorNode3DGizmo is new Godot.Node3DGizmo.Node3DGizmo with null record;

   --  A new EditorNode3DGizmo, like EditorNode3DGizmo.new () in GDScript.
   function Create return EditorNode3DGizmo'Class;

   procedure Add_Lines
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Lines          : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Billboard      : Boolean := False;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Add_Mesh
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Mesh_Value     : Godot.Mesh.Mesh'Class;
      Material_Value : Godot.Material.Material'Class;
      Transform      : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)),
        (0.0, 0.0, 0.0));
      Skeleton       : Godot.SkinReference.SkinReference'Class);

   procedure Add_Collision_Segments
     (Self     : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Segments : Godot.PackedVector3Array);

   procedure Add_Collision_Triangles
     (Self      : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Triangles : Godot.TriangleMesh.TriangleMesh'Class);

   procedure Add_Unscaled_Billboard
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Material_Value : Godot.Material.Material'Class;
      Default_Scale  : Float := 1.0;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Add_Handles
     (Self           : Godot.EditorNode3DGizmo.EditorNode3DGizmo;
      Handles        : Godot.PackedVector3Array;
      Material_Value : Godot.Material.Material'Class;
      Ids            : Godot.PackedInt32Array;
      Billboard      : Boolean := False;
      Secondary      : Boolean := False);

   procedure Set_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Node_Value : Godot.Node.Node'Class);

   function Get_Node_3d (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.Node3D.Node3D'Class;

   function Get_Plugin
     (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo)
     return Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin'Class;

   procedure Clear (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo);

   procedure Set_Hidden (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Hidden : Boolean);

   function Is_Subgizmo_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo; Id : Integer) return Boolean;

   function Get_Subgizmo_Selection (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Godot.PackedInt32Array;

   function Is_Selected (Self : Godot.EditorNode3DGizmo.EditorNode3DGizmo) return Boolean;

   --  Make Extended, an Ada type derived from EditorNode3DGizmo, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Redraw :
        access procedure
          (Self : in out Extended) := null;
      Get_Handle_Name :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.GString := null;
      Is_Handle_Highlighted :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Boolean := null;
      Get_Handle_Value :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.Variant := null;
      Begin_Handle_Action :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean) := null;
      Set_Handle :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Camera    : Godot.Camera3D.Camera3D'Class;
           Point     : Godot.Vector2) := null;
      Commit_Handle :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := null;
      Subgizmos_Intersect_Ray :
        access function
          (Self   : in out Extended;
           Camera : Godot.Camera3D.Camera3D'Class;
           Point  : Godot.Vector2)
          return Integer := null;
      Subgizmos_Intersect_Frustum :
        access function
          (Self    : in out Extended;
           Camera  : Godot.Camera3D.Camera3D'Class;
           Frustum : Godot.GArray)
          return Godot.PackedInt32Array := null;
      Set_Subgizmo_Transform :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Transform : Godot.Transform3D) := null;
      Get_Subgizmo_Transform :
        access function
          (Self : in out Extended;
           Id   : Integer)
          return Godot.Transform3D := null;
      Commit_Subgizmos :
        access procedure
          (Self     : in out Extended;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorNode3DGizmo;
