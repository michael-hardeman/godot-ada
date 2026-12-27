--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;
limited with Godot.Tween;

package Godot.LookAtModifier3D is

   --  The LookAtModifier3D rotates a bone to look at a target.
   --
   --  This SkeletonModifier3D rotates a bone to look at a target. This is helpful for moving a character's head
   --  to look at the player, rotating a turret to look at a target, or any other case where you want to make a
   --  bone rotate towards something quickly and easily.
   --  When applying multiple LookAtModifier3Ds, the LookAtModifier3D assigned to the parent bone must be put
   --  above the LookAtModifier3D assigned to the child bone in the list in order for the child bone results to
   --  be correct.
   type LookAtModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type OriginFrom is
      --  The bone rest position of the bone specified in bone is used as origin.
     (ORIGIN_FROM_SELF,
      --  The bone global pose position of the bone specified in origin_bone is used as origin.
      --  Note: It is recommended that you select only the parent bone unless you are familiar with the bone
      --  processing process. The specified bone pose at the time the LookAtModifier3D is processed is used as
      --  a reference. In other words, if you specify a child bone and the LookAtModifier3D causes the child
      --  bone to move, the rendered result and direction will not match.
      ORIGIN_FROM_SPECIFIC_BONE,
      --  The global position of the Node3D specified in origin_external_node is used as origin.
      --  Note: Same as ORIGIN_FROM_SPECIFIC_BONE, when specifying a BoneAttachment3D with a child bone
      --  assigned, the rendered result and direction will not match.
      ORIGIN_FROM_EXTERNAL_NODE);
   for OriginFrom use
     (ORIGIN_FROM_SELF => 0,
      ORIGIN_FROM_SPECIFIC_BONE => 1,
      ORIGIN_FROM_EXTERNAL_NODE => 2);
   for OriginFrom'Size use 64;

   --  A new LookAtModifier3D, like LookAtModifier3D.new () in GDScript.
   function Create return LookAtModifier3D'Class;

   --  The NodePath to the node that is the target for the look at modification. This node is what the
   --  modification will rotate the bone to.
   procedure Set_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D; Target_Node : Godot.NodePath);

   --  The NodePath to the node that is the target for the look at modification. This node is what the
   --  modification will rotate the bone to.
   function Get_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   --  The bone name of the Skeleton3D that the modification will operate on.
   procedure Set_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   --  The bone name of the Skeleton3D that the modification will operate on.
   function Get_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   --  Index of the bone_name in the parent Skeleton3D.
   procedure Set_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   --  Index of the bone_name in the parent Skeleton3D.
   function Get_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   --  The forward axis of the bone. This SkeletonModifier3D modifies the bone so that this axis points toward
   --  the target_node.
   procedure Set_Forward_Axis
     (Self         : Godot.LookAtModifier3D.LookAtModifier3D;
      Forward_Axis : Godot.SkeletonModifier3D.BoneAxis);

   --  The forward axis of the bone. This SkeletonModifier3D modifies the bone so that this axis points toward
   --  the target_node.
   function Get_Forward_Axis
     (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.SkeletonModifier3D.BoneAxis;

   --  The axis of the first rotation. This SkeletonModifier3D works by compositing the rotation by Euler angles
   --  to prevent to rotate the forward_axis.
   --  Note: Since LookAtModifier3D never modifies the twist when use_secondary_rotation is false and relative is
   --  true, the twist is not fixed even if use_rest_for_limitation is true.
   procedure Set_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D; Axis : Godot.Vector3_Axis);

   --  The axis of the first rotation. This SkeletonModifier3D works by compositing the rotation by Euler angles
   --  to prevent to rotate the forward_axis.
   --  Note: Since LookAtModifier3D never modifies the twist when use_secondary_rotation is false and relative is
   --  true, the twist is not fixed even if use_rest_for_limitation is true.
   function Get_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3_Axis;

   --  If true, provides rotation by two axes.
   procedure Set_Use_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   --  If true, provides rotation by two axes.
   function Is_Using_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  The relative option. If true, the rotation is applied relative to the pose. If false, the rotation is
   --  applied relative to the rest. It means to replace the current pose with the LookAtModifier3D's result.
   procedure Set_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   --  The relative option. If true, the rotation is applied relative to the pose. If false, the rotation is
   --  applied relative to the rest. It means to replace the current pose with the LookAtModifier3D's result.
   function Is_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  If the target passes through too close to the origin than this value, time-based interpolation is used
   --  even if the target is within the angular limitations, to prevent the angular velocity from becoming too
   --  high.
   procedure Set_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D; Margin : Float);

   --  If the target passes through too close to the origin than this value, time-based interpolation is used
   --  even if the target is within the angular limitations, to prevent the angular velocity from becoming too
   --  high.
   function Get_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  This value determines from what origin is retrieved for use in the calculation of the forward vector.
   procedure Set_Origin_From
     (Self        : Godot.LookAtModifier3D.LookAtModifier3D;
      Origin_From : Godot.LookAtModifier3D.OriginFrom);

   --  This value determines from what origin is retrieved for use in the calculation of the forward vector.
   function Get_Origin_From (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.LookAtModifier3D.OriginFrom;

   --  If origin_from is ORIGIN_FROM_SPECIFIC_BONE, the bone global pose position specified for this is used as
   --  origin.
   procedure Set_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   --  If origin_from is ORIGIN_FROM_SPECIFIC_BONE, the bone global pose position specified for this is used as
   --  origin.
   function Get_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   --  Index of the origin_bone_name in the parent Skeleton3D.
   procedure Set_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   --  Index of the origin_bone_name in the parent Skeleton3D.
   function Get_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   --  If origin_from is ORIGIN_FROM_EXTERNAL_NODE, the global position of the Node3D specified for this is used
   --  as origin.
   procedure Set_Origin_External_Node
     (Self          : Godot.LookAtModifier3D.LookAtModifier3D;
      External_Node : Godot.NodePath);

   --  If origin_from is ORIGIN_FROM_EXTERNAL_NODE, the global position of the Node3D specified for this is used
   --  as origin.
   function Get_Origin_External_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   --  The offset of the bone pose origin. Matching the origins by offset is useful for cases where multiple
   --  bones must always face the same direction, such as the eyes.
   --  Note: This value indicates the local position of the object set in origin_from.
   procedure Set_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D; Offset : Godot.Vector3);

   --  The offset of the bone pose origin. Matching the origins by offset is useful for cases where multiple
   --  bones must always face the same direction, such as the eyes.
   --  Note: This value indicates the local position of the object set in origin_from.
   function Get_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3;

   --  The duration of the time-based interpolation. Interpolation is triggered at the following cases:
   --  - When the target node is changed
   --  - When an axis is flipped due to angle limitation
   --  Note: The flipping occurs when the target is outside the angle limitation and the internally computed
   --  secondary rotation axis of the forward vector is flipped. Visually, it occurs when the target is outside
   --  the angle limitation and crosses the plane of the forward_axis and primary_rotation_axis.
   procedure Set_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D; Duration : Float);

   --  The duration of the time-based interpolation. Interpolation is triggered at the following cases:
   --  - When the target node is changed
   --  - When an axis is flipped due to angle limitation
   --  Note: The flipping occurs when the target is outside the angle limitation and the internally computed
   --  secondary rotation axis of the forward vector is flipped. Visually, it occurs when the target is outside
   --  the angle limitation and crosses the plane of the forward_axis and primary_rotation_axis.
   function Get_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The transition type of the time-based interpolation. See also Tween.TransitionType.
   procedure Set_Transition_Type
     (Self            : Godot.LookAtModifier3D.LookAtModifier3D;
      Transition_Type : Godot.Tween.TransitionType);

   --  The transition type of the time-based interpolation. See also Tween.TransitionType.
   function Get_Transition_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.TransitionType;

   --  The ease type of the time-based interpolation. See also Tween.EaseType.
   procedure Set_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D; Ease_Type : Godot.Tween.EaseType);

   --  The ease type of the time-based interpolation. See also Tween.EaseType.
   function Get_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.EaseType;

   --  If true, limits the amount of rotation. For example, this helps to prevent a character's neck from
   --  rotating 360 degrees.
   --  Note: As with AnimationTree blending, interpolation is provided that favors Skeleton3D.Get_Bone_Rest or
   --  Skeleton3D.Get_Bone_Pose depends on the relative option. This means that interpolation does not select the
   --  shortest path in some cases.
   --  Note: Some values for transition_type (such as Tween.TRANS_BACK, Tween.TRANS_ELASTIC, and
   --  Tween.TRANS_SPRING) may exceed the limitations. If interpolation occurs while overshooting the
   --  limitations, the result might not respect the bone rest.
   procedure Set_Use_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   --  If true, limits the amount of rotation. For example, this helps to prevent a character's neck from
   --  rotating 360 degrees.
   --  Note: As with AnimationTree blending, interpolation is provided that favors Skeleton3D.Get_Bone_Rest or
   --  Skeleton3D.Get_Bone_Pose depends on the relative option. This means that interpolation does not select the
   --  shortest path in some cases.
   --  Note: Some values for transition_type (such as Tween.TRANS_BACK, Tween.TRANS_ELASTIC, and
   --  Tween.TRANS_SPRING) may exceed the limitations. If interpolation occurs while overshooting the
   --  limitations, the result might not respect the bone rest.
   function Is_Using_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  If true, the limitations are spread from the bone symmetrically.
   --  If false, the limitation can be specified separately for each side of the reference pose. In here, the
   --  reference pose is the bone pose immediately before processing this modifier.
   procedure Set_Symmetry_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   --  If true, the limitations are spread from the bone symmetrically.
   --  If false, the limitation can be specified separately for each side of the reference pose. In here, the
   --  reference pose is the bone pose immediately before processing this modifier.
   function Is_Limitation_Symmetry (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  If true, the angle limitation and the rotation axes are applied based on the Skeleton3D.Get_Bone_Rest.
   --  If false, the angle limitation is applied based on the reference pose. In here, the reference pose is the
   --  bone pose immediately before processing this modifier.
   --  Note: The limitation is applied to the rotation computed by this modifier. If the reference pose is
   --  rotated around the same axis, the limitation behaves as if it also limits the rotation of the reference
   --  pose. A rotation that this modifier does not change, such as the twist, is not limited.
   procedure Set_Use_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   --  If true, the angle limitation and the rotation axes are applied based on the Skeleton3D.Get_Bone_Rest.
   --  If false, the angle limitation is applied based on the reference pose. In here, the reference pose is the
   --  bone pose immediately before processing this modifier.
   --  Note: The limitation is applied to the rotation computed by this modifier. If the reference pose is
   --  rotated around the same axis, the limitation behaves as if it also limits the rotation of the reference
   --  pose. A rotation that this modifier does not change, such as the twist, is not limited.
   function Is_Using_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  The limit angle of the primary rotation when symmetry_limitation is true, in radians.
   procedure Set_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of the primary rotation when symmetry_limitation is true, in radians.
   function Get_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for primary_limit_angle. It provides non-linear (b-spline) interpolation,
   --  let it feel more resistance the more it rotate to the edge limit. This is useful for simulating the limits
   --  of human motion.
   --  If 1.0, no damping is performed. If 0.0, damping is always performed.
   procedure Set_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for primary_limit_angle. It provides non-linear (b-spline) interpolation,
   --  let it feel more resistance the more it rotate to the edge limit. This is useful for simulating the limits
   --  of human motion.
   --  If 1.0, no damping is performed. If 0.0, damping is always performed.
   function Get_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The limit angle of positive side of the primary rotation when symmetry_limitation is false, in radians.
   procedure Set_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of positive side of the primary rotation when symmetry_limitation is false, in radians.
   function Get_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for primary_positive_limit_angle.
   procedure Set_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for primary_positive_limit_angle.
   function Get_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The limit angle of negative side of the primary rotation when symmetry_limitation is false, in radians.
   procedure Set_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of negative side of the primary rotation when symmetry_limitation is false, in radians.
   function Get_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for primary_negative_limit_angle.
   procedure Set_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for primary_negative_limit_angle.
   function Get_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The limit angle of the secondary rotation when symmetry_limitation is true, in radians.
   procedure Set_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of the secondary rotation when symmetry_limitation is true, in radians.
   function Get_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for secondary_limit_angle.
   procedure Set_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for secondary_limit_angle.
   function Get_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The limit angle of positive side of the secondary rotation when symmetry_limitation is false, in radians.
   procedure Set_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of positive side of the secondary rotation when symmetry_limitation is false, in radians.
   function Get_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for secondary_positive_limit_angle.
   procedure Set_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for secondary_positive_limit_angle.
   function Get_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The limit angle of negative side of the secondary rotation when symmetry_limitation is false, in radians.
   procedure Set_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   --  The limit angle of negative side of the secondary rotation when symmetry_limitation is false, in radians.
   function Get_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  The threshold to start damping for secondary_negative_limit_angle.
   procedure Set_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   --  The threshold to start damping for secondary_negative_limit_angle.
   function Get_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  Returns the remaining seconds of the time-based interpolation.
   function Get_Interpolation_Remaining (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   --  Returns true if time-based interpolation is running. If false, it is equivalent to
   --  Get_Interpolation_Remaining returning 0.0.
   --  This is useful to determine whether a LookAtModifier3D can be removed safely.
   function Is_Interpolating (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  Returns whether the target is within the angle limitations. It is useful for unsetting the target_node
   --  when the target is outside of the angle limitations.
   --  Note: The value is updated after SkeletonModifier3D.Process_Modification. To retrieve this value
   --  correctly, we recommend using the signal SkeletonModifier3D.modification_processed.
   function Is_Target_Within_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  Make Extended, an Ada type derived from LookAtModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LookAtModifier3D.LookAtModifier3D with private;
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
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification_with_delta; in
      --  full: Godot.SkeletonModifier3D.Extension)
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Override this virtual method to implement a custom skeleton modifier. You should do things like get
      --  the Skeleton3D's current pose and apply the pose here. (Godot's _process_modification; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the skeleton is changed. (Godot's _skeleton_changed; in full:
      --  Godot.SkeletonModifier3D.Extension)
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      --  Called when bone names and indices need to be validated, such as when entering the scene tree or
      --  changing skeleton. (Godot's _validate_bone_names; in full: Godot.SkeletonModifier3D.Extension)
      Validate_Bone_Names :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "LookAtModifier3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.LookAtModifier3D;
