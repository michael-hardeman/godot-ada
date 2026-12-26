--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Camera3D;
with Godot.EditorNode3DGizmo;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorNode3DGizmo.
package Godot.Virtuals.EditorNode3DGizmo is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Redraw (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.GString;
   procedure Get_Handle_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Boolean;
   procedure Is_Handle_Highlighted (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean)
          return Godot.Variant;
   procedure Get_Handle_Value (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean);
   procedure Begin_Handle_Action (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Camera    : Godot.Camera3D.Camera3D'Class;
           Point     : Godot.Vector2);
   procedure Set_Handle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Secondary : Boolean;
           Restore   : Godot.Variant;
           Cancel    : Boolean);
   procedure Commit_Handle (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self   : in out Extended;
           Camera : Godot.Camera3D.Camera3D'Class;
           Point  : Godot.Vector2)
          return Integer;
   procedure Subgizmos_Intersect_Ray (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self    : in out Extended;
           Camera  : Godot.Camera3D.Camera3D'Class;
           Frustum : Godot.GArray)
          return Godot.PackedInt32Array;
   procedure Subgizmos_Intersect_Frustum (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Id        : Integer;
           Transform : Godot.Transform3D);
   procedure Set_Subgizmo_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access function
          (Self : in out Extended;
           Id   : Integer)
          return Godot.Transform3D;
   procedure Get_Subgizmo_Transform (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorNode3DGizmo.EditorNode3DGizmo with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Ids      : Godot.PackedInt32Array;
           Restores : Godot.GArray;
           Cancel   : Boolean);
   procedure Commit_Subgizmos (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorNode3DGizmo;
