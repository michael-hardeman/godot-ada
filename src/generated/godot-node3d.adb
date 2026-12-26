--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Node3DGizmo;
with Godot.Runtime;
with Godot.Virtuals;
with Godot.World3D;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.Node3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Node3D.Node3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Node3D'Class is
   begin
      return Node3D'Class (Runtime.Construct_Object ("Node3D", Node3D'Tag));
   end Create;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform (Self : Godot.Node3D.Node3D; Local : Godot.Transform3D) is
      Local_Argument : aliased constant Godot.Transform3D := Local;
   begin
      Runtime.Call (Set_Transform_Bind, "Node3D", "set_transform", 2952846383, Runtime.Not_Null (Godot.Handle (Self)),
         [Local_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "Node3D", "get_transform", 3229777777, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Position_Bind : Runtime.Method_Cache;

   procedure Set_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Position_Bind, "Node3D", "set_position", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address], System.Null_Address);
   end Set_Position;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Position_Bind, "Node3D", "get_position", 3360562783, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position;

   Set_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3) is
      Euler_Radians_Argument : aliased constant Godot.Vector3 := Euler_Radians;
   begin
      Runtime.Call (Set_Rotation_Bind, "Node3D", "set_rotation", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Euler_Radians_Argument'Address], System.Null_Address);
   end Set_Rotation;

   Get_Rotation_Bind : Runtime.Method_Cache;

   function Get_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_Bind, "Node3D", "get_rotation", 3360562783, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation;

   Set_Rotation_Degrees_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3) is
      Euler_Degrees_Argument : aliased constant Godot.Vector3 := Euler_Degrees;
   begin
      Runtime.Call (Set_Rotation_Degrees_Bind, "Node3D", "set_rotation_degrees", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Euler_Degrees_Argument'Address], System.Null_Address);
   end Set_Rotation_Degrees;

   Get_Rotation_Degrees_Bind : Runtime.Method_Cache;

   function Get_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_Degrees_Bind, "Node3D", "get_rotation_degrees", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_Degrees;

   Set_Rotation_Order_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Order (Self : Godot.Node3D.Node3D; Order : Godot.Global_Scope.EulerOrder) is
      Order_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.EulerOrder'Enum_Rep (Order);
   begin
      Runtime.Call (Set_Rotation_Order_Bind, "Node3D", "set_rotation_order", 1820889989,
         Runtime.Not_Null (Godot.Handle (Self)), [Order_Argument'Address], System.Null_Address);
   end Set_Rotation_Order;

   Get_Rotation_Order_Bind : Runtime.Method_Cache;

   function Get_Rotation_Order (Self : Godot.Node3D.Node3D) return Godot.Global_Scope.EulerOrder is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rotation_Order_Bind, "Node3D", "get_rotation_order", 916939469,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.EulerOrder'Enum_Val (Result);
   end Get_Rotation_Order;

   Set_Rotation_Edit_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D; Edit_Mode : Godot.Node3D.RotationEditMode) is
      Edit_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node3D.RotationEditMode'Enum_Rep (Edit_Mode);
   begin
      Runtime.Call (Set_Rotation_Edit_Mode_Bind, "Node3D", "set_rotation_edit_mode", 141483330,
         Runtime.Not_Null (Godot.Handle (Self)), [Edit_Mode_Argument'Address], System.Null_Address);
   end Set_Rotation_Edit_Mode;

   Get_Rotation_Edit_Mode_Bind : Runtime.Method_Cache;

   function Get_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D) return Godot.Node3D.RotationEditMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rotation_Edit_Mode_Bind, "Node3D", "get_rotation_edit_mode", 1572188370,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node3D.RotationEditMode'Enum_Val (Result);
   end Get_Rotation_Edit_Mode;

   Set_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Scale_Bind, "Node3D", "set_scale", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Scale_Argument'Address], System.Null_Address);
   end Set_Scale;

   Get_Scale_Bind : Runtime.Method_Cache;

   function Get_Scale (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Scale_Bind, "Node3D", "get_scale", 3360562783, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale;

   Set_Quaternion_Bind : Runtime.Method_Cache;

   procedure Set_Quaternion (Self : Godot.Node3D.Node3D; Quaternion_Value : Godot.Quaternion) is
      Quaternion_Value_Argument : aliased constant Godot.Quaternion := Quaternion_Value;
   begin
      Runtime.Call (Set_Quaternion_Bind, "Node3D", "set_quaternion", 1727505552,
         Runtime.Not_Null (Godot.Handle (Self)), [Quaternion_Value_Argument'Address], System.Null_Address);
   end Set_Quaternion;

   Get_Quaternion_Bind : Runtime.Method_Cache;

   function Get_Quaternion (Self : Godot.Node3D.Node3D) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Quaternion_Bind, "Node3D", "get_quaternion", 1222331677,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Quaternion;

   Set_Basis_Bind : Runtime.Method_Cache;

   procedure Set_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis) is
      Basis_Value_Argument : aliased constant Godot.Basis := Basis_Value;
   begin
      Runtime.Call (Set_Basis_Bind, "Node3D", "set_basis", 1055510324, Runtime.Not_Null (Godot.Handle (Self)),
         [Basis_Value_Argument'Address], System.Null_Address);
   end Set_Basis;

   Get_Basis_Bind : Runtime.Method_Cache;

   function Get_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Basis_Bind, "Node3D", "get_basis", 2716978435, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Basis;

   Set_Global_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Global_Transform (Self : Godot.Node3D.Node3D; Global : Godot.Transform3D) is
      Global_Argument : aliased constant Godot.Transform3D := Global;
   begin
      Runtime.Call (Set_Global_Transform_Bind, "Node3D", "set_global_transform", 2952846383,
         Runtime.Not_Null (Godot.Handle (Self)), [Global_Argument'Address], System.Null_Address);
   end Set_Global_Transform;

   Get_Global_Transform_Bind : Runtime.Method_Cache;

   function Get_Global_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Global_Transform_Bind, "Node3D", "get_global_transform", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Transform;

   Get_Global_Transform_Interpolated_Bind : Runtime.Method_Cache;

   function Get_Global_Transform_Interpolated (Self : Godot.Node3D.Node3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Global_Transform_Interpolated_Bind, "Node3D", "get_global_transform_interpolated", 4183770049,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Transform_Interpolated;

   Set_Global_Position_Bind : Runtime.Method_Cache;

   procedure Set_Global_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
   begin
      Runtime.Call (Set_Global_Position_Bind, "Node3D", "set_global_position", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Set_Global_Position;

   Get_Global_Position_Bind : Runtime.Method_Cache;

   function Get_Global_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Global_Position_Bind, "Node3D", "get_global_position", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Position;

   Set_Global_Basis_Bind : Runtime.Method_Cache;

   procedure Set_Global_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis) is
      Basis_Value_Argument : aliased constant Godot.Basis := Basis_Value;
   begin
      Runtime.Call (Set_Global_Basis_Bind, "Node3D", "set_global_basis", 1055510324,
         Runtime.Not_Null (Godot.Handle (Self)), [Basis_Value_Argument'Address], System.Null_Address);
   end Set_Global_Basis;

   Get_Global_Basis_Bind : Runtime.Method_Cache;

   function Get_Global_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis is
      Result : aliased Godot.Basis;
   begin
      Runtime.Call (Get_Global_Basis_Bind, "Node3D", "get_global_basis", 2716978435,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Basis;

   Set_Global_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Global_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3) is
      Euler_Radians_Argument : aliased constant Godot.Vector3 := Euler_Radians;
   begin
      Runtime.Call (Set_Global_Rotation_Bind, "Node3D", "set_global_rotation", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Euler_Radians_Argument'Address], System.Null_Address);
   end Set_Global_Rotation;

   Get_Global_Rotation_Bind : Runtime.Method_Cache;

   function Get_Global_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Global_Rotation_Bind, "Node3D", "get_global_rotation", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Rotation;

   Set_Global_Rotation_Degrees_Bind : Runtime.Method_Cache;

   procedure Set_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3) is
      Euler_Degrees_Argument : aliased constant Godot.Vector3 := Euler_Degrees;
   begin
      Runtime.Call (Set_Global_Rotation_Degrees_Bind, "Node3D", "set_global_rotation_degrees", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Euler_Degrees_Argument'Address], System.Null_Address);
   end Set_Global_Rotation_Degrees;

   Get_Global_Rotation_Degrees_Bind : Runtime.Method_Cache;

   function Get_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Global_Rotation_Degrees_Bind, "Node3D", "get_global_rotation_degrees", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Rotation_Degrees;

   Get_Parent_Node_3d_Bind : Runtime.Method_Cache;

   function Get_Parent_Node_3d (Self : Godot.Node3D.Node3D) return Godot.Node3D.Node3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Node_3d_Bind, "Node3D", "get_parent_node_3d", 151077316,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Node3D.Node3D'Class (Runtime.Wrap (Result, Godot.Node3D.Node3D'Tag, Owned => False));
   end Get_Parent_Node_3d;

   Set_Ignore_Transform_Notification_Bind : Runtime.Method_Cache;

   procedure Set_Ignore_Transform_Notification (Self : Godot.Node3D.Node3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Ignore_Transform_Notification_Bind, "Node3D", "set_ignore_transform_notification", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Ignore_Transform_Notification;

   Set_As_Top_Level_Bind : Runtime.Method_Cache;

   procedure Set_As_Top_Level (Self : Godot.Node3D.Node3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_As_Top_Level_Bind, "Node3D", "set_as_top_level", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_As_Top_Level;

   Is_Set_As_Top_Level_Bind : Runtime.Method_Cache;

   function Is_Set_As_Top_Level (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Set_As_Top_Level_Bind, "Node3D", "is_set_as_top_level", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Set_As_Top_Level;

   Set_Disable_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Scale (Self : Godot.Node3D.Node3D; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Scale_Bind, "Node3D", "set_disable_scale", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Scale;

   Is_Scale_Disabled_Bind : Runtime.Method_Cache;

   function Is_Scale_Disabled (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scale_Disabled_Bind, "Node3D", "is_scale_disabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scale_Disabled;

   Get_World_3d_Bind : Runtime.Method_Cache;

   function Get_World_3d (Self : Godot.Node3D.Node3D) return Godot.World3D.World3D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_World_3d_Bind, "Node3D", "get_world_3d", 317588385, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World3D.World3D'Class (Runtime.Wrap (Result, Godot.World3D.World3D'Tag, Owned => True));
   end Get_World_3d;

   Force_Update_Transform_Bind : Runtime.Method_Cache;

   procedure Force_Update_Transform (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Force_Update_Transform_Bind, "Node3D", "force_update_transform", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Update_Transform;

   Set_Visibility_Parent_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Parent (Self : Godot.Node3D.Node3D; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Visibility_Parent_Bind, "Node3D", "set_visibility_parent", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Visibility_Parent;

   Get_Visibility_Parent_Bind : Runtime.Method_Cache;

   function Get_Visibility_Parent (Self : Godot.Node3D.Node3D) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Visibility_Parent_Bind, "Node3D", "get_visibility_parent", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Visibility_Parent;

   Update_Gizmos_Bind : Runtime.Method_Cache;

   procedure Update_Gizmos (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Update_Gizmos_Bind, "Node3D", "update_gizmos", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Update_Gizmos;

   Add_Gizmo_Bind : Runtime.Method_Cache;

   procedure Add_Gizmo (Self : Godot.Node3D.Node3D; Gizmo : Godot.Node3DGizmo.Node3DGizmo'Class) is
      Gizmo_Argument : aliased constant System.Address := Godot.Handle (Gizmo);
   begin
      Runtime.Call (Add_Gizmo_Bind, "Node3D", "add_gizmo", 1544533845, Runtime.Not_Null (Godot.Handle (Self)),
         [Gizmo_Argument'Address], System.Null_Address);
   end Add_Gizmo;

   Get_Gizmos_Bind : Runtime.Method_Cache;

   function Get_Gizmos (Self : Godot.Node3D.Node3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Gizmos_Bind, "Node3D", "get_gizmos", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Gizmos;

   Clear_Gizmos_Bind : Runtime.Method_Cache;

   procedure Clear_Gizmos (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Clear_Gizmos_Bind, "Node3D", "clear_gizmos", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Gizmos;

   Set_Subgizmo_Selection_Bind : Runtime.Method_Cache;

   procedure Set_Subgizmo_Selection
     (Self      : Godot.Node3D.Node3D;
      Gizmo     : Godot.Node3DGizmo.Node3DGizmo'Class;
      Id        : Integer;
      Transform : Godot.Transform3D) is
      Gizmo_Argument : aliased constant System.Address := Godot.Handle (Gizmo);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Subgizmo_Selection_Bind, "Node3D", "set_subgizmo_selection", 3317607635,
         Runtime.Not_Null (Godot.Handle (Self)), [Gizmo_Argument'Address, Id_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Set_Subgizmo_Selection;

   Clear_Subgizmo_Selection_Bind : Runtime.Method_Cache;

   procedure Clear_Subgizmo_Selection (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Clear_Subgizmo_Selection_Bind, "Node3D", "clear_subgizmo_selection", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Subgizmo_Selection;

   Set_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Visible (Self : Godot.Node3D.Node3D; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visible_Bind, "Node3D", "set_visible", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Visible_Argument'Address], System.Null_Address);
   end Set_Visible;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "Node3D", "is_visible", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

   Is_Visible_In_Tree_Bind : Runtime.Method_Cache;

   function Is_Visible_In_Tree (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_In_Tree_Bind, "Node3D", "is_visible_in_tree", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible_In_Tree;

   Show_Bind : Runtime.Method_Cache;

   procedure Show (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Show_Bind, "Node3D", "show", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show;

   Hide_Bind : Runtime.Method_Cache;

   procedure Hide (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Hide_Bind, "Node3D", "hide", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Hide;

   Set_Notify_Local_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Notify_Local_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Notify_Local_Transform_Bind, "Node3D", "set_notify_local_transform", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Notify_Local_Transform;

   Is_Local_Transform_Notification_Enabled_Bind : Runtime.Method_Cache;

   function Is_Local_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Local_Transform_Notification_Enabled_Bind, "Node3D", "is_local_transform_notification_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Local_Transform_Notification_Enabled;

   Set_Notify_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Notify_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Notify_Transform_Bind, "Node3D", "set_notify_transform", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Notify_Transform;

   Is_Transform_Notification_Enabled_Bind : Runtime.Method_Cache;

   function Is_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transform_Notification_Enabled_Bind, "Node3D", "is_transform_notification_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Transform_Notification_Enabled;

   Rotate_Bind : Runtime.Method_Cache;

   procedure Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float) is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Rotate_Bind, "Node3D", "rotate", 3436291937, Runtime.Not_Null (Godot.Handle (Self)),
         [Axis_Argument'Address, Angle_Argument'Address], System.Null_Address);
   end Rotate;

   Global_Rotate_Bind : Runtime.Method_Cache;

   procedure Global_Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float) is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Global_Rotate_Bind, "Node3D", "global_rotate", 3436291937, Runtime.Not_Null (Godot.Handle (Self)),
         [Axis_Argument'Address, Angle_Argument'Address], System.Null_Address);
   end Global_Rotate;

   Global_Scale_Bind : Runtime.Method_Cache;

   procedure Global_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Global_Scale_Bind, "Node3D", "global_scale", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Scale_Argument'Address], System.Null_Address);
   end Global_Scale;

   Global_Translate_Bind : Runtime.Method_Cache;

   procedure Global_Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Global_Translate_Bind, "Node3D", "global_translate", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Global_Translate;

   Rotate_Object_Local_Bind : Runtime.Method_Cache;

   procedure Rotate_Object_Local
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float) is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Rotate_Object_Local_Bind, "Node3D", "rotate_object_local", 3436291937,
         Runtime.Not_Null (Godot.Handle (Self)), [Axis_Argument'Address, Angle_Argument'Address], System.Null_Address);
   end Rotate_Object_Local;

   Scale_Object_Local_Bind : Runtime.Method_Cache;

   procedure Scale_Object_Local (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Scale_Object_Local_Bind, "Node3D", "scale_object_local", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Scale_Object_Local;

   Translate_Object_Local_Bind : Runtime.Method_Cache;

   procedure Translate_Object_Local (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Translate_Object_Local_Bind, "Node3D", "translate_object_local", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Translate_Object_Local;

   Rotate_X_Bind : Runtime.Method_Cache;

   procedure Rotate_X (Self : Godot.Node3D.Node3D; Angle : Float) is
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Rotate_X_Bind, "Node3D", "rotate_x", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Angle_Argument'Address], System.Null_Address);
   end Rotate_X;

   Rotate_Y_Bind : Runtime.Method_Cache;

   procedure Rotate_Y (Self : Godot.Node3D.Node3D; Angle : Float) is
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Rotate_Y_Bind, "Node3D", "rotate_y", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Angle_Argument'Address], System.Null_Address);
   end Rotate_Y;

   Rotate_Z_Bind : Runtime.Method_Cache;

   procedure Rotate_Z (Self : Godot.Node3D.Node3D; Angle : Float) is
      Angle_Argument : aliased constant Long_Float := Long_Float (Angle);
   begin
      Runtime.Call (Rotate_Z_Bind, "Node3D", "rotate_z", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Angle_Argument'Address], System.Null_Address);
   end Rotate_Z;

   Translate_Bind : Runtime.Method_Cache;

   procedure Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Translate_Bind, "Node3D", "translate", 3460891852, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Translate;

   Orthonormalize_Bind : Runtime.Method_Cache;

   procedure Orthonormalize (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Orthonormalize_Bind, "Node3D", "orthonormalize", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Orthonormalize;

   Set_Identity_Bind : Runtime.Method_Cache;

   procedure Set_Identity (Self : Godot.Node3D.Node3D) is
   begin
      Runtime.Call (Set_Identity_Bind, "Node3D", "set_identity", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Set_Identity;

   Look_At_Bind : Runtime.Method_Cache;

   procedure Look_At
     (Self            : Godot.Node3D.Node3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) is
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
   begin
      Runtime.Call (Look_At_Bind, "Node3D", "look_at", 2882425029, Runtime.Not_Null (Godot.Handle (Self)),
         [Target_Argument'Address, Up_Argument'Address, Use_Model_Front_Argument'Address], System.Null_Address);
   end Look_At;

   Look_At_From_Position_Bind : Runtime.Method_Cache;

   procedure Look_At_From_Position
     (Self            : Godot.Node3D.Node3D;
      Position        : Godot.Vector3;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False) is
      Position_Argument : aliased constant Godot.Vector3 := Position;
      Target_Argument : aliased constant Godot.Vector3 := Target;
      Up_Argument : aliased constant Godot.Vector3 := Up;
      Use_Model_Front_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Model_Front);
   begin
      Runtime.Call (Look_At_From_Position_Bind, "Node3D", "look_at_from_position", 2086826090,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Target_Argument'Address,
         Up_Argument'Address, Use_Model_Front_Argument'Address], System.Null_Address);
   end Look_At_From_Position;

   To_Local_Bind : Runtime.Method_Cache;

   function To_Local (Self : Godot.Node3D.Node3D; Global_Point : Godot.Vector3) return Godot.Vector3 is
      Global_Point_Argument : aliased constant Godot.Vector3 := Global_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (To_Local_Bind, "Node3D", "to_local", 192990374, Runtime.Not_Null (Godot.Handle (Self)),
         [Global_Point_Argument'Address], Result'Address);
      return Result;
   end To_Local;

   To_Global_Bind : Runtime.Method_Cache;

   function To_Global (Self : Godot.Node3D.Node3D; Local_Point : Godot.Vector3) return Godot.Vector3 is
      Local_Point_Argument : aliased constant Godot.Vector3 := Local_Point;
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (To_Global_Bind, "Node3D", "to_global", 192990374, Runtime.Not_Null (Godot.Handle (Self)),
         [Local_Point_Argument'Address], Result'Address);
      return Result;
   end To_Global;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Node3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Node3D", Godot.Node3D.Node3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Node3D;
