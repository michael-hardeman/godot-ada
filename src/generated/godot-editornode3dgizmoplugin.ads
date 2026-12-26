--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Camera3D;
limited with Godot.EditorNode3DGizmo;
limited with Godot.Node3D;
limited with Godot.StandardMaterial3D;
limited with Godot.Texture2D;

package Godot.EditorNode3DGizmoPlugin is

   type EditorNode3DGizmoPlugin is new Godot.Resource.Resource with null record;

   --  A new EditorNode3DGizmoPlugin, like EditorNode3DGizmoPlugin.new () in GDScript.
   function Create return EditorNode3DGizmoPlugin'Class;

   procedure Create_Material
     (Self             : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name             : Godot.GString;
      Color_Value      : Godot.Color;
      Billboard        : Boolean := False;
      On_Top           : Boolean := False;
      Use_Vertex_Color : Boolean := False);

   procedure Create_Icon_Material
     (Self        : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name        : Godot.GString;
      Texture     : Godot.Texture2D.Texture2D'Class;
      On_Top      : Boolean := False;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   procedure Create_Handle_Material
     (Self      : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name      : Godot.GString;
      Billboard : Boolean := False;
      Texture   : Godot.Texture2D.Texture2D'Class);

   procedure Add_Material
     (Self     : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name     : Godot.GString;
      Material : Godot.StandardMaterial3D.StandardMaterial3D'Class);

   function Get_Material
     (Self  : Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin;
      Name  : Godot.GString;
      Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class)
     return Godot.StandardMaterial3D.StandardMaterial3D'Class;

   --  Make Extended, an Ada type derived from EditorNode3DGizmoPlugin, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Has_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Boolean := null;
      Create_Gizmo :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class := null;
      Get_Gizmo_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Priority :
        access function
          (Self : in out Extended)
          return Integer := null;
      Can_Be_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Selectable_When_Hidden :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Commit_Handle_On_Click :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Redraw :
        access procedure
          (Self  : in out Extended;
           Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class) := null;
      Get_Handle_Name :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.GString := null;
      Is_Handle_Highlighted :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Boolean := null;
      Get_Handle_Value :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.Variant := null;
      Begin_Handle_Action :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean) := null;
      Set_Handle :
        access procedure
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id  : Integer;
           Secondary  : Boolean;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2) := null;
      Commit_Handle :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean) := null;
      Subgizmos_Intersect_Ray :
        access function
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2)
          return Integer := null;
      Subgizmos_Intersect_Frustum :
        access function
          (Self           : in out Extended;
           Gizmo          : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Frustum_Planes : Godot.GArray)
          return Godot.PackedInt32Array := null;
      Get_Subgizmo_Transform :
        access function
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer)
          return Godot.Transform3D := null;
      Set_Subgizmo_Transform :
        access procedure
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer;
           Transform   : Godot.Transform3D) := null;
      Commit_Subgizmos :
        access procedure
          (Self     : in out Extended;
           Gizmo    : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.EditorNode3DGizmoPlugin;
