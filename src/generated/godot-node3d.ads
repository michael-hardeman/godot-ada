--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Node3DGizmo;
limited with Godot.World3D;

package Godot.Node3D is

   --  Base object in 3D space, inherited by all 3D nodes.
   --
   --  The Node3D node is the base representation of a node in 3D space. All other 3D nodes inherit from this
   --  class.
   --  Affine operations (translation, rotation, scale) are calculated in the coordinate system relative to the
   --  parent, unless the Node3D's top_level is true. In this coordinate system, affine operations correspond to
   --  direct affine operations on the Node3D's transform. The term parent space refers to this coordinate
   --  system. The coordinate system that is attached to the Node3D itself is referred to as object-local
   --  coordinate system, or local space.
   --  Note: Unless otherwise specified, all methods that need angle parameters must receive angles in radians.
   --  To convert degrees to radians, use @GlobalScope.Deg_To_Rad.
   --  Note: In Godot 3 and older, Node3D was named Spatial.
   type Node3D is new Godot.Node.Node with null record;

   --  Notification received when this node's global_transform changes, if Is_Transform_Notification_Enabled is
   --  true. See also Set_Notify_Transform.
   --  Note: Most 3D nodes such as VisualInstance3D or CollisionObject3D automatically enable this to function
   --  correctly.
   --  Note: In the editor, nodes will propagate this notification to their children if a gizmo is attached (see
   --  Add_Gizmo).
   NOTIFICATION_TRANSFORM_CHANGED : constant := 2000;
   --  Notification received when this node is registered to a new World3D (see Get_World_3d).
   NOTIFICATION_ENTER_WORLD : constant := 41;
   --  Notification received when this node is unregistered from the current World3D (see Get_World_3d).
   --  This notification is sent in reversed order.
   NOTIFICATION_EXIT_WORLD : constant := 42;
   --  Notification received when this node's visibility changes (see visible and Is_Visible_In_Tree).
   --  This notification is received before the related visibility_changed signal.
   NOTIFICATION_VISIBILITY_CHANGED : constant := 43;
   --  Notification received when this node's transform changes, if Is_Local_Transform_Notification_Enabled is
   --  true. This is not received when a parent Node3D's transform changes. See also Set_Notify_Local_Transform.
   --  Note: Some 3D nodes such as CSGShape3D or CollisionShape3D automatically enable this to function
   --  correctly.
   NOTIFICATION_LOCAL_TRANSFORM_CHANGED : constant := 44;

   type RotationEditMode is
      --  The rotation is edited using a Vector3 in Euler angles (https://en.wikipedia.org/wiki/Euler_angles).
      --  In Godot, Euler angles always use intrinsic order, meaning that rotation happens around the local
      --  axes of the object.
     (ROTATION_EDIT_MODE_EULER,
      --  The rotation is edited using a Quaternion. Quaternions avoid gimbal lock
      --  ($DOCS_URL/tutorials/3d/using_transforms.html) and having to choose an order of rotation, but are
      --  less intuitive. Quaternion rotation is mostly the same as rotors in 3D geometric algebra, except
      --  that the numbers are labeled differently.
      ROTATION_EDIT_MODE_QUATERNION,
      --  The rotation is edited using a Basis. In this mode, the raw basis's axes can be freely modified, but
      --  the scale property is not available.
      ROTATION_EDIT_MODE_BASIS);
   for RotationEditMode use
     (ROTATION_EDIT_MODE_EULER => 0,
      ROTATION_EDIT_MODE_QUATERNION => 1,
      ROTATION_EDIT_MODE_BASIS => 2);
   for RotationEditMode'Size use 64;

   --  A new Node3D, like Node3D.new () in GDScript.
   function Create return Node3D'Class;

   --  The local transformation of this node, in parent space (relative to the parent node). Contains and
   --  represents this node's position, rotation, and scale.
   procedure Set_Transform (Self : Godot.Node3D.Node3D; Local : Godot.Transform3D);

   --  The local transformation of this node, in parent space (relative to the parent node). Contains and
   --  represents this node's position, rotation, and scale.
   function Get_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   --  Position (translation) of this node in parent space (relative to the parent node). This is equivalent to
   --  the transform's Transform3D.origin.
   procedure Set_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3);

   --  Position (translation) of this node in parent space (relative to the parent node). This is equivalent to
   --  the transform's Transform3D.origin.
   function Get_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  Rotation of this node as Euler angles (https://en.wikipedia.org/wiki/Euler_angles), in radians and in
   --  parent space (relative to the parent node). This value is obtained from basis's rotation.
   --  - The Vector3.x is the angle around the local X axis (pitch);
   --  - The Vector3.y is the angle around the local Y axis (yaw);
   --  - The Vector3.z is the angle around the local Z axis (roll).
   --  The order of each consecutive rotation can be changed with rotation_order (see EulerOrder constants). In
   --  Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used
   --  (EULER_ORDER_YXZ).
   --  Note: This property is edited in degrees in the inspector. If you want to use degrees in a script, use
   --  rotation_degrees.
   procedure Set_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3);

   --  Rotation of this node as Euler angles (https://en.wikipedia.org/wiki/Euler_angles), in radians and in
   --  parent space (relative to the parent node). This value is obtained from basis's rotation.
   --  - The Vector3.x is the angle around the local X axis (pitch);
   --  - The Vector3.y is the angle around the local Y axis (yaw);
   --  - The Vector3.z is the angle around the local Z axis (roll).
   --  The order of each consecutive rotation can be changed with rotation_order (see EulerOrder constants). In
   --  Godot, Euler angles always use intrinsic order. By default, the intrinsic YXZ convention is used
   --  (EULER_ORDER_YXZ).
   --  Note: This property is edited in degrees in the inspector. If you want to use degrees in a script, use
   --  rotation_degrees.
   function Get_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  The rotation of this node, in degrees instead of radians.
   --  Note: This is not the property available in the Inspector dock.
   procedure Set_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3);

   --  The rotation of this node, in degrees instead of radians.
   --  Note: This is not the property available in the Inspector dock.
   function Get_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  The axis rotation order of the rotation property. In Godot, Euler angles always use intrinsic order,
   --  meaning that the final orientation is calculated by rotating around the local axes in this order.
   procedure Set_Rotation_Order (Self : Godot.Node3D.Node3D; Order : Godot.Global_Scope.EulerOrder);

   --  The axis rotation order of the rotation property. In Godot, Euler angles always use intrinsic order,
   --  meaning that the final orientation is calculated by rotating around the local axes in this order.
   function Get_Rotation_Order (Self : Godot.Node3D.Node3D) return Godot.Global_Scope.EulerOrder;

   --  How this node's rotation and scale are displayed in the Inspector dock.
   procedure Set_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D; Edit_Mode : Godot.Node3D.RotationEditMode);

   --  How this node's rotation and scale are displayed in the Inspector dock.
   function Get_Rotation_Edit_Mode (Self : Godot.Node3D.Node3D) return Godot.Node3D.RotationEditMode;

   --  Scale of this node in local space (relative to this node). This value is obtained from basis's scale.
   --  Note: The behavior of some 3D node types is not affected by this property. These include Light3D,
   --  Camera3D, AudioStreamPlayer3D, and more.
   --  Warning: The scale's components must either be all positive or all negative, and not exactly 0.0.
   --  Otherwise, it won't be possible to obtain the scale from the basis. This may cause the intended scale to
   --  be lost when reloaded from disk, and potentially other unstable behavior.
   procedure Set_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   --  Scale of this node in local space (relative to this node). This value is obtained from basis's scale.
   --  Note: The behavior of some 3D node types is not affected by this property. These include Light3D,
   --  Camera3D, AudioStreamPlayer3D, and more.
   --  Warning: The scale's components must either be all positive or all negative, and not exactly 0.0.
   --  Otherwise, it won't be possible to obtain the scale from the basis. This may cause the intended scale to
   --  be lost when reloaded from disk, and potentially other unstable behavior.
   function Get_Scale (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  Rotation of this node represented as a Quaternion in parent space (relative to the parent node). This
   --  value is obtained from basis's rotation.
   --  Note: Quaternions are much more suitable for 3D math but are less intuitive. Setting this property can be
   --  useful for interpolation (see Quaternion.Slerp).
   procedure Set_Quaternion (Self : Godot.Node3D.Node3D; Quaternion_Value : Godot.Quaternion);

   --  Rotation of this node represented as a Quaternion in parent space (relative to the parent node). This
   --  value is obtained from basis's rotation.
   --  Note: Quaternions are much more suitable for 3D math but are less intuitive. Setting this property can be
   --  useful for interpolation (see Quaternion.Slerp).
   function Get_Quaternion (Self : Godot.Node3D.Node3D) return Godot.Quaternion;

   --  Basis of the transform property. Represents the rotation, scale, and shear of this node in parent space
   --  (relative to the parent node).
   procedure Set_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis);

   --  Basis of the transform property. Represents the rotation, scale, and shear of this node in parent space
   --  (relative to the parent node).
   function Get_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis;

   --  The transformation of this node, in global space (relative to the world). Contains and represents this
   --  node's global_position, global_rotation, and global scale.
   --  Note: If the node is not inside the tree, getting this property fails and returns Transform3D.IDENTITY.
   procedure Set_Global_Transform (Self : Godot.Node3D.Node3D; Global : Godot.Transform3D);

   --  The transformation of this node, in global space (relative to the world). Contains and represents this
   --  node's global_position, global_rotation, and global scale.
   --  Note: If the node is not inside the tree, getting this property fails and returns Transform3D.IDENTITY.
   function Get_Global_Transform (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   --  When using physics interpolation, there will be circumstances in which you want to know the interpolated
   --  (displayed) transform of a node rather than the standard transform (which may only be accurate to the most
   --  recent physics tick).
   --  This is particularly important for frame-based operations that take place in Node.Process, rather than
   --  Node.Physics_Process. Examples include Camera3Ds focusing on a node, or finding where to fire lasers from
   --  on a frame rather than physics tick.
   --  Note: This function creates an interpolation pump on the Node3D the first time it is called, which can
   --  respond to physics interpolation resets. If you get problems with "streaking" when initially following a
   --  Node3D, be sure to call Get_Global_Transform_Interpolated at least once before resetting the Node3D
   --  physics interpolation.
   function Get_Global_Transform_Interpolated (Self : Godot.Node3D.Node3D) return Godot.Transform3D;

   --  Global position (translation) of this node in global space (relative to the world). This is equivalent to
   --  the global_transform's Transform3D.origin.
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   procedure Set_Global_Position (Self : Godot.Node3D.Node3D; Position : Godot.Vector3);

   --  Global position (translation) of this node in global space (relative to the world). This is equivalent to
   --  the global_transform's Transform3D.origin.
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   function Get_Global_Position (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  Basis of the global_transform property. Represents the rotation, scale, and shear of this node in global
   --  space (relative to the world).
   --  Note: If the node is not inside the tree, getting this property fails and returns Basis.IDENTITY.
   procedure Set_Global_Basis (Self : Godot.Node3D.Node3D; Basis_Value : Godot.Basis);

   --  Basis of the global_transform property. Represents the rotation, scale, and shear of this node in global
   --  space (relative to the world).
   --  Note: If the node is not inside the tree, getting this property fails and returns Basis.IDENTITY.
   function Get_Global_Basis (Self : Godot.Node3D.Node3D) return Godot.Basis;

   --  Global rotation of this node as Euler angles (https://en.wikipedia.org/wiki/Euler_angles), in radians and
   --  in global space (relative to the world). This value is obtained from global_basis's rotation.
   --  - The Vector3.x is the angle around the global X axis (pitch);
   --  - The Vector3.y is the angle around the global Y axis (yaw);
   --  - The Vector3.z is the angle around the global Z axis (roll).
   --  Note: Unlike rotation, this property always follows the YXZ convention (EULER_ORDER_YXZ).
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   procedure Set_Global_Rotation (Self : Godot.Node3D.Node3D; Euler_Radians : Godot.Vector3);

   --  Global rotation of this node as Euler angles (https://en.wikipedia.org/wiki/Euler_angles), in radians and
   --  in global space (relative to the world). This value is obtained from global_basis's rotation.
   --  - The Vector3.x is the angle around the global X axis (pitch);
   --  - The Vector3.y is the angle around the global Y axis (yaw);
   --  - The Vector3.z is the angle around the global Z axis (roll).
   --  Note: Unlike rotation, this property always follows the YXZ convention (EULER_ORDER_YXZ).
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   function Get_Global_Rotation (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  The global_rotation of this node, in degrees instead of radians.
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   procedure Set_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D; Euler_Degrees : Godot.Vector3);

   --  The global_rotation of this node, in degrees instead of radians.
   --  Note: If the node is not inside the tree, getting this property fails and returns Vector3.ZERO.
   function Get_Global_Rotation_Degrees (Self : Godot.Node3D.Node3D) return Godot.Vector3;

   --  Returns the parent Node3D that directly affects this node's global_transform. Returns null if no parent
   --  exists, the parent is not a Node3D, or top_level is true.
   --  Note: This method is not always equivalent to Node.Get_Parent, which does not take top_level into account.
   function Get_Parent_Node_3d (Self : Godot.Node3D.Node3D) return Godot.Node3D.Node3D'Class;

   --  If true, the node will not receive NOTIFICATION_TRANSFORM_CHANGED or NOTIFICATION_LOCAL_TRANSFORM_CHANGED.
   --  It may useful to call this method when handling these notifications to prevent infinite recursion.
   procedure Set_Ignore_Transform_Notification (Self : Godot.Node3D.Node3D; Enabled : Boolean);

   --  If true, the node does not inherit its transformations from its parent. As such, node transformations will
   --  only be in global space, which also means that global_transform and transform will be identical.
   procedure Set_As_Top_Level (Self : Godot.Node3D.Node3D; Enable : Boolean);

   --  If true, the node does not inherit its transformations from its parent. As such, node transformations will
   --  only be in global space, which also means that global_transform and transform will be identical.
   function Is_Set_As_Top_Level (Self : Godot.Node3D.Node3D) return Boolean;

   --  If true, this node's global_transform is automatically orthonormalized. This results in this node not
   --  appearing distorted, as if its global scale were set to Vector3.ONE (or its negative counterpart). See
   --  also Is_Scale_Disabled and Orthonormalize.
   --  Note: transform is not affected by this setting.
   procedure Set_Disable_Scale (Self : Godot.Node3D.Node3D; Disable : Boolean);

   --  Returns true if this node's global_transform is automatically orthonormalized. This results in this node
   --  not appearing distorted, as if its global scale were set to Vector3.ONE (or its negative counterpart). See
   --  also Set_Disable_Scale and Orthonormalize.
   --  Note: transform is not affected by this setting.
   function Is_Scale_Disabled (Self : Godot.Node3D.Node3D) return Boolean;

   --  Returns the World3D this node is registered to.
   --  Usually, this is the same as the world used by this node's viewport (see Node.Get_Viewport and
   --  Viewport.Find_World_3d).
   function Get_World_3d (Self : Godot.Node3D.Node3D) return Godot.World3D.World3D'Class;

   --  Forces the node's global_transform to update, by sending NOTIFICATION_TRANSFORM_CHANGED. Fails if the node
   --  is not inside the tree.
   --  Note: For performance reasons, transform changes are usually accumulated and applied once at the end of
   --  the frame. The update propagates through Node3D children, as well. Therefore, use this method only when
   --  you need an up-to-date transform (such as during physics operations).
   procedure Force_Update_Transform (Self : Godot.Node3D.Node3D);

   --  Path to the visibility range parent for this node and its descendants. The visibility parent must be a
   --  GeometryInstance3D.
   --  Any visual instance will only be visible if the visibility parent (and all of its visibility ancestors) is
   --  hidden by being closer to the camera than its own GeometryInstance3D.visibility_range_begin. Nodes hidden
   --  via the Node3D.visible property are essentially removed from the visibility dependency tree, so dependent
   --  instances will not take the hidden node or its descendants into account.
   procedure Set_Visibility_Parent (Self : Godot.Node3D.Node3D; Path : Godot.NodePath);

   --  Path to the visibility range parent for this node and its descendants. The visibility parent must be a
   --  GeometryInstance3D.
   --  Any visual instance will only be visible if the visibility parent (and all of its visibility ancestors) is
   --  hidden by being closer to the camera than its own GeometryInstance3D.visibility_range_begin. Nodes hidden
   --  via the Node3D.visible property are essentially removed from the visibility dependency tree, so dependent
   --  instances will not take the hidden node or its descendants into account.
   function Get_Visibility_Parent (Self : Godot.Node3D.Node3D) return Godot.NodePath;

   --  Updates all the EditorNode3DGizmo objects attached to this node. Only works in the editor.
   procedure Update_Gizmos (Self : Godot.Node3D.Node3D);

   --  Attaches the given Gizmo to this node. Only works in the editor.
   --  Note: Gizmo should be an EditorNode3DGizmo. The argument type is Node3DGizmo to avoid depending on editor
   --  classes in Node3D.
   procedure Add_Gizmo (Self : Godot.Node3D.Node3D; Gizmo : Godot.Node3DGizmo.Node3DGizmo'Class);

   --  Returns all the EditorNode3DGizmo objects attached to this node. Only works in the editor.
   --  Godot types: the result is Array[Node3DGizmo].
   function Get_Gizmos (Self : Godot.Node3D.Node3D) return Godot.GArray;

   --  Clears all EditorNode3DGizmo objects attached to this node. Only works in the editor.
   procedure Clear_Gizmos (Self : Godot.Node3D.Node3D);

   --  Selects the Gizmo's subgizmo with the given Id and sets its transform. Only works in the editor.
   --  Note: The gizmo object would typically be an instance of EditorNode3DGizmo, but the argument type is kept
   --  generic to avoid creating a dependency on editor classes in Node3D.
   procedure Set_Subgizmo_Selection
     (Self      : Godot.Node3D.Node3D;
      Gizmo     : Godot.Node3DGizmo.Node3DGizmo'Class;
      Id        : Integer;
      Transform : Godot.Transform3D);

   --  Deselects all subgizmos for this node. Useful to call when the selected subgizmo may no longer exist after
   --  a property change. Only works in the editor.
   procedure Clear_Subgizmo_Selection (Self : Godot.Node3D.Node3D);

   --  If true, this node can be visible. The node is only rendered when all of its ancestors are visible, as
   --  well. That means Is_Visible_In_Tree must return true.
   procedure Set_Visible (Self : Godot.Node3D.Node3D; Visible : Boolean);

   --  If true, this node can be visible. The node is only rendered when all of its ancestors are visible, as
   --  well. That means Is_Visible_In_Tree must return true.
   function Is_Visible (Self : Godot.Node3D.Node3D) return Boolean;

   --  Returns true if this node is inside the scene tree and the visible property is true for this node and all
   --  of its Node3D ancestors in sequence. An ancestor of any other type (such as Node or Node2D) breaks the
   --  sequence. See also Node.Get_Parent.
   --  Note: This method cannot take VisualInstance3D.layers into account, so even if this method returns true,
   --  the node may not be rendered.
   function Is_Visible_In_Tree (Self : Godot.Node3D.Node3D) return Boolean;

   --  Allows this node to be rendered. Equivalent to setting visible to true. This is the opposite of Hide.
   procedure Show (Self : Godot.Node3D.Node3D);

   --  Prevents this node from being rendered. Equivalent to setting visible to false. This is the opposite of
   --  Show.
   procedure Hide (Self : Godot.Node3D.Node3D);

   --  If true, the node will receive NOTIFICATION_LOCAL_TRANSFORM_CHANGED whenever transform changes.
   --  Note: Some 3D nodes such as CSGShape3D or CollisionShape3D automatically enable this to function
   --  correctly.
   procedure Set_Notify_Local_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean);

   --  Returns true if the node receives NOTIFICATION_LOCAL_TRANSFORM_CHANGED whenever transform changes. This is
   --  enabled with Set_Notify_Local_Transform.
   function Is_Local_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean;

   --  If true, the node will receive NOTIFICATION_TRANSFORM_CHANGED whenever global_transform changes.
   --  Note: Most 3D nodes such as VisualInstance3D or CollisionObject3D automatically enable this to function
   --  correctly.
   --  Note: In the editor, nodes will propagate this notification to their children if a gizmo is attached (see
   --  Add_Gizmo).
   procedure Set_Notify_Transform (Self : Godot.Node3D.Node3D; Enable : Boolean);

   --  Returns true if the node receives NOTIFICATION_TRANSFORM_CHANGED whenever global_transform changes. This
   --  is enabled with Set_Notify_Transform.
   function Is_Transform_Notification_Enabled (Self : Godot.Node3D.Node3D) return Boolean;

   --  Rotates this node's basis around the Axis by the given Angle, in radians. This operation is calculated in
   --  parent space (relative to the parent) and preserves the position.
   procedure Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   --  Rotates this node's global_basis around the global Axis by the given Angle, in radians. This operation is
   --  calculated in global space (relative to the world) and preserves the global_position.
   procedure Global_Rotate
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   --  Scales this node's global_basis by the given Scale factor. This operation is calculated in global space
   --  (relative to the world) and preserves the global_position.
   --  Note: This method is not to be confused with the scale property.
   procedure Global_Scale (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   --  Adds the given translation Offset to the node's global_position in global space (relative to the world).
   procedure Global_Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   --  Rotates this node's basis around the Axis by the given Angle, in radians. This operation is calculated in
   --  local space (relative to this node) and preserves the position.
   procedure Rotate_Object_Local
     (Self  : Godot.Node3D.Node3D;
      Axis  : Godot.Vector3;
      Angle : Float);

   --  Scales this node's basis by the given Scale factor. This operation is calculated in local space (relative
   --  to this node) and preserves the position.
   procedure Scale_Object_Local (Self : Godot.Node3D.Node3D; Scale : Godot.Vector3);

   --  Adds the given translation Offset to the node's position, in local space (relative to this node).
   procedure Translate_Object_Local (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   --  Rotates this node's basis around the X axis by the given Angle, in radians. This operation is calculated
   --  in parent space (relative to the parent) and preserves the position.
   procedure Rotate_X (Self : Godot.Node3D.Node3D; Angle : Float);

   --  Rotates this node's basis around the Y axis by the given Angle, in radians. This operation is calculated
   --  in parent space (relative to the parent) and preserves the position.
   procedure Rotate_Y (Self : Godot.Node3D.Node3D; Angle : Float);

   --  Rotates this node's basis around the Z axis by the given Angle, in radians. This operation is calculated
   --  in parent space (relative to the parent) and preserves the position.
   procedure Rotate_Z (Self : Godot.Node3D.Node3D; Angle : Float);

   --  Adds the given translation Offset to the node's position, in local space (relative to this node).
   --  Note: Prefer using Translate_Object_Local, instead, as this method may be changed in a future release.
   --  Note: Despite the naming convention, this operation is not calculated in parent space for compatibility
   --  reasons. To translate in parent space, add Offset to the position (node_3d.position += offset).
   procedure Translate (Self : Godot.Node3D.Node3D; Offset : Godot.Vector3);

   --  Orthonormalizes this node's basis. This method sets this node's scale to Vector3.ONE (or its negative
   --  counterpart), but preserves the position and rotation. See also Transform3D.Orthonormalized.
   procedure Orthonormalize (Self : Godot.Node3D.Node3D);

   --  Sets this node's transform to Transform3D.IDENTITY, which resets all transformations in parent space
   --  (position, rotation, and scale).
   procedure Set_Identity (Self : Godot.Node3D.Node3D);

   --  Rotates the node so that the local forward axis (-Z, Vector3.FORWARD) points toward the Target position.
   --  This operation is calculated in global space (relative to the world).
   --  The local up axis (+Y) points as close to the Up vector as possible while staying perpendicular to the
   --  local forward axis. The resulting transform is orthogonal, and the scale is preserved. Non-uniform scaling
   --  may not work correctly.
   --  The Target position cannot be the same as the node's position, the Up vector cannot be Vector3.ZERO.
   --  Furthermore, the direction from the node's position to the Target position cannot be parallel to the Up
   --  vector, to avoid an unintended rotation around the local Z axis.
   --  If Use_Model_Front is true, the +Z axis (asset front) is treated as forward (implies +X is left) and
   --  points toward the Target position. By default, the -Z axis (camera forward) is treated as forward (implies
   --  +X is right).
   --  Note: This method fails if the node is not in the scene tree. If necessary, use Look_At_From_Position
   --  instead.
   procedure Look_At
     (Self            : Godot.Node3D.Node3D;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False);

   --  Moves the node to the specified Position, then rotates the node to point toward the Target position,
   --  similar to Look_At. This operation is calculated in global space (relative to the world).
   procedure Look_At_From_Position
     (Self            : Godot.Node3D.Node3D;
      Position        : Godot.Vector3;
      Target          : Godot.Vector3;
      Up              : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0);
      Use_Model_Front : Boolean := False);

   --  Returns the Global_Point converted from global space to this node's local space. This is the opposite of
   --  To_Global.
   function To_Local (Self : Godot.Node3D.Node3D; Global_Point : Godot.Vector3) return Godot.Vector3;

   --  Returns the Local_Point converted from this node's local space to global space. This is the opposite of
   --  To_Local.
   function To_Global (Self : Godot.Node3D.Node3D; Local_Point : Godot.Vector3) return Godot.Vector3;

   --  Make Extended, an Ada type derived from Node3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Node3D.Node3D with private;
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
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Node3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Node3D;
