--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.EditorNode3DGizmoPlugin is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Has_Gizmo (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      For_Node_3d_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.Node3D.Node3D'Class (Runtime.Wrap (For_Node_3d_Value,
           Godot.Node3D.Node3D'Tag, Counted => False, Owned => False)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Gizmo;

   procedure Create_Gizmo (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      For_Node_3d_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class := Callback (Self,
           Godot.Node3D.Node3D'Class (Runtime.Wrap (For_Node_3d_Value, Godot.Node3D.Node3D'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Create_Gizmo;

   procedure Get_Gizmo_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Gizmo_Name;

   procedure Get_Priority (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Priority;

   procedure Can_Be_Hidden (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Be_Hidden;

   procedure Is_Selectable_When_Hidden (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Selectable_When_Hidden;

   procedure Can_Commit_Handle_On_Click (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Can_Commit_Handle_On_Click;

   procedure Redraw (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)));
   end Redraw;

   procedure Get_Handle_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
        Secondary_Value /= 0));
   end Get_Handle_Name;

   procedure Is_Handle_Highlighted (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
           Secondary_Value /= 0);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Handle_Highlighted;

   procedure Get_Handle_Value (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
        Secondary_Value /= 0));
   end Get_Handle_Value;

   procedure Begin_Handle_Action (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
        Secondary_Value /= 0);
   end Begin_Handle_Action;

   procedure Set_Handle (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Camera_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
      Screen_Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
        Secondary_Value /= 0, Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Camera_Value, Godot.Camera3D.Camera3D'Tag,
        Counted => False, Owned => False)), Screen_Pos_Value);
   end Set_Handle;

   procedure Commit_Handle (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Handle_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Secondary_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
      Cancel_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Handle_Id_Value),
        Secondary_Value /= 0, Godot.Variant_At (Registry.Argument (Arguments, 4)), Cancel_Value /= 0);
   end Commit_Handle;

   procedure Subgizmos_Intersect_Ray (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Camera_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Screen_Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)),
           Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Camera_Value, Godot.Camera3D.Camera3D'Tag, Counted => False,
           Owned => False)), Screen_Pos_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Subgizmos_Intersect_Ray;

   procedure Subgizmos_Intersect_Frustum (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Camera_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)),
        Godot.Camera3D.Camera3D'Class (Runtime.Wrap (Camera_Value, Godot.Camera3D.Camera3D'Tag, Counted => False,
        Owned => False)), Godot.GArray_At (Registry.Argument (Arguments, 3))));
   end Subgizmos_Intersect_Frustum;

   procedure Get_Subgizmo_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Subgizmo_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform3D with Import, Address => Result;
         Value  : constant Godot.Transform3D := Callback (Self,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
           Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)),
           Integer (Subgizmo_Id_Value));
      begin
         Stored := Value;
      end;
   end Get_Subgizmo_Transform;

   procedure Set_Subgizmo_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Subgizmo_Id_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Transform_Value : Godot.Transform3D with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)), Integer (Subgizmo_Id_Value),
        Transform_Value);
   end Set_Subgizmo_Transform;

   procedure Commit_Subgizmos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Gizmo_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Cancel_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.EditorNode3DGizmo.EditorNode3DGizmo'Class (Runtime.Wrap (Gizmo_Value,
        Godot.EditorNode3DGizmo.EditorNode3DGizmo'Tag, Counted => True, Owned => False)),
        Godot.PackedInt32Array_At (Registry.Argument (Arguments, 2)), Godot.GArray_At (Registry.Argument (Arguments,
        3)), Cancel_Value /= 0);
   end Commit_Subgizmos;

end Godot.Virtuals.EditorNode3DGizmoPlugin;
