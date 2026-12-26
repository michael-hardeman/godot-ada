--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.EditorNode3DGizmo;
with Godot.EditorNode3DGizmoPlugin;
with Godot.Node3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorNode3DGizmoPlugin.
package Godot.Virtuals.EditorNode3DGizmoPlugin is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Boolean;
   procedure Has_Gizmo (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self        : in out Extended;
           For_Node_3d : Godot.Node3D.Node3D'Class)
          return Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
   procedure Create_Gizmo (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Gizmo_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Priority (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Be_Hidden (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Selectable_When_Hidden (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Can_Commit_Handle_On_Click (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Gizmo : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class);
   procedure Redraw (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.GString;
   procedure Get_Handle_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Boolean;
   procedure Is_Handle_Highlighted (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean)
          return Godot.Variant;
   procedure Get_Handle_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean);
   procedure Begin_Handle_Action (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id  : Integer;
           Secondary  : Boolean;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2);
   procedure Set_Handle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Gizmo     : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Handle_Id : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean);
   procedure Commit_Handle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self       : in out Extended;
           Gizmo      : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera     : Godot.Camera3D.Camera3D'Class;
           Screen_Pos : Godot.Vector2)
          return Integer;
   procedure Subgizmos_Intersect_Ray (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self           : in out Extended;
           Gizmo          : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Frustum_Planes : Godot.GArray)
          return Godot.PackedInt32Array;
   procedure Subgizmos_Intersect_Frustum (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access function
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer)
          return Godot.Transform3D;
   procedure Get_Subgizmo_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Gizmo       : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Subgizmo_Id : Integer;
           Transform   : Godot.Transform3D);
   procedure Set_Subgizmo_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmoPlugin.EditorNode3DGizmoPlugin with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Gizmo    : Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean);
   procedure Commit_Subgizmos (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorNode3DGizmoPlugin;
