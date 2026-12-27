--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.SkeletonModifier3D;
limited with Godot.Curve;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SpringBoneSimulator3D is

   --  A SkeletonModifier3D to apply inertial wavering to bone chains.
   --
   --  This SkeletonModifier3D can be used to wiggle hair, cloth, and tails. This modifier behaves differently
   --  from PhysicalBoneSimulator3D as it attempts to return the original pose after modification.
   --  If you setup Set_Root_Bone and Set_End_Bone, it is treated as one bone chain. Note that it does not
   --  support a branched chain like Y-shaped chains.
   --  When a bone chain is created, an array is generated from the bones that exist in between and listed in the
   --  joint list.
   --  Several properties can be applied to each joint, such as Set_Joint_Stiffness, Set_Joint_Drag, and
   --  Set_Joint_Gravity.
   --  For simplicity, you can set values to all joints at the same time by using a Curve. If you want to specify
   --  detailed values individually, set Set_Individual_Config to true.
   --  For physical simulation, SpringBoneSimulator3D can have children as self-standing collisions that are not
   --  related to PhysicsServer3D, see also SpringBoneCollision3D.
   --  Warning: A scaled SpringBoneSimulator3D will likely not behave as expected. Make sure that the parent
   --  Skeleton3D and its bones are not scaled.
   --  Note: Most methods in this class take an index parameter. This parameter specifies which setting list
   --  entry to return if the IK has multiple entries (e.g. settings/<index>/root_bone_name).
   type SpringBoneSimulator3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type CenterFrom is
      --  The world origin is defined as center.
     (CENTER_FROM_WORLD_ORIGIN,
      --  The Node3D specified by Set_Center_Node is defined as center.
      --  If Node3D is not found, the parent Skeleton3D is treated as center.
      CENTER_FROM_NODE,
      --  The bone pose origin of the parent Skeleton3D specified by Set_Center_Bone is defined as center.
      --  If Node3D is not found, the parent Skeleton3D is treated as center.
      CENTER_FROM_BONE);
   for CenterFrom use
     (CENTER_FROM_WORLD_ORIGIN => 0,
      CENTER_FROM_NODE => 1,
      CENTER_FROM_BONE => 2);
   for CenterFrom'Size use 64;

   --  A new SpringBoneSimulator3D, like SpringBoneSimulator3D.new () in GDScript.
   function Create return SpringBoneSimulator3D'Class;

   --  Sets the root bone name of the bone chain.
   procedure Set_Root_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the root bone name of the bone chain.
   function Get_Root_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   --  Sets the root bone index of the bone chain.
   procedure Set_Root_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the root bone index of the bone chain.
   function Get_Root_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   --  Sets the end bone name of the bone chain.
   --  Note: End bone must be the root bone or a child of the root bone. If they are the same, the tail must be
   --  extended by Set_Extend_End_Bone to jiggle the bone.
   procedure Set_End_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the end bone name of the bone chain.
   function Get_End_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   --  Sets the end bone index of the bone chain.
   procedure Set_End_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the end bone index of the bone chain.
   function Get_End_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   --  If Enabled is true, the end bone is extended to have a tail.
   --  The extended tail config is allocated to the last element in the joint list. In other words, if you set
   --  Enabled to false, the config of the last element in the joint list has no effect in the simulated result.
   procedure Set_Extend_End_Bone
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the end bone is extended to have a tail.
   function Is_End_Bone_Extended
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   --  Sets the end bone tail direction of the bone chain when Is_End_Bone_Extended is true.
   procedure Set_End_Bone_Direction
     (Self           : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   --  Returns the tail direction of the end bone of the bone chain when Is_End_Bone_Extended is true.
   function Get_End_Bone_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   --  Sets the end bone tail length of the bone chain when Is_End_Bone_Extended is true.
   procedure Set_End_Bone_Length
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Length : Float);

   --  Returns the end bone tail length of the bone chain when Is_End_Bone_Extended is true.
   function Get_End_Bone_Length
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Float;

   --  Sets what the center originates from in the bone chain.
   --  Bone movement is calculated based on the difference in relative distance between center and bone in the
   --  previous and next frames.
   --  For example, if the parent Skeleton3D is used as the center, the bones are considered to have not moved if
   --  the Skeleton3D moves in the world.
   --  In this case, only a change in the bone pose is considered to be a bone movement.
   procedure Set_Center_From
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Center_From : Godot.SpringBoneSimulator3D.CenterFrom);

   --  Returns what the center originates from in the bone chain.
   function Get_Center_From
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SpringBoneSimulator3D.CenterFrom;

   --  Sets the center node path of the bone chain.
   procedure Set_Center_Node
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Node_Path : Godot.NodePath);

   --  Returns the center node path of the bone chain.
   function Get_Center_Node
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.NodePath;

   --  Sets the center bone name of the bone chain.
   procedure Set_Center_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   --  Returns the center bone name of the bone chain.
   function Get_Center_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   --  Sets the center bone index of the bone chain.
   procedure Set_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   --  Returns the center bone index of the bone chain.
   function Get_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   --  Sets the joint radius of the bone chain. It is used to move and slide with the SpringBoneCollision3D in
   --  the collision list.
   --  The value is scaled by Set_Radius_Damping_Curve and cached in each joint setting in the joint list.
   procedure Set_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Radius : Float);

   --  Returns the joint radius of the bone chain.
   function Get_Radius (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   --  Sets the rotation axis of the bone chain. If set to a specific axis, it acts like a hinge joint. The value
   --  is cached in each joint setting in the joint list.
   --  The axes are based on the reference pose's space, if Axis is SkeletonModifier3D.ROTATION_AXIS_CUSTOM, you
   --  can specify any axis.
   --  In here, the reference pose is the bone pose immediately before the simulation.
   --  Note: The rotation axis vector and the forward vector shouldn't be colinear to avoid unintended rotation
   --  since SpringBoneSimulator3D does not factor in twisting forces.
   procedure Set_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   --  Returns the rotation axis of the bone chain.
   function Get_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   --  Sets the rotation axis vector of the bone chain. The value is cached in each joint setting in the joint
   --  list.
   --  This vector is normalized by an internal process and represents the axis around which the bone chain can
   --  rotate.
   --  If the vector length is 0, it is considered synonymous with SkeletonModifier3D.ROTATION_AXIS_ALL.
   procedure Set_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Vector : Godot.Vector3);

   --  Returns the rotation axis vector of the bone chain. This vector represents the axis around which the bone
   --  chain can rotate. It is determined based on the rotation axis set for the bone chain.
   --  If Get_Rotation_Axis is SkeletonModifier3D.ROTATION_AXIS_ALL, this method returns Vector3(0, 0, 0).
   function Get_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   --  Sets the joint radius damping curve of the bone chain.
   procedure Set_Radius_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the joint radius damping curve of the bone chain.
   function Get_Radius_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   --  Sets the stiffness force of the bone chain. The greater the value, the faster it recovers to its initial
   --  pose.
   --  If Stiffness is 0, the modified pose will not return to the original pose.
   --  The value is scaled by Set_Stiffness_Damping_Curve and cached in each joint setting in the joint list.
   procedure Set_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Stiffness : Float);

   --  Returns the stiffness force of the bone chain.
   function Get_Stiffness (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   --  Sets the stiffness force damping curve of the bone chain.
   procedure Set_Stiffness_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the stiffness force damping curve of the bone chain.
   function Get_Stiffness_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   --  Sets the drag force of the bone chain. The greater the value, the more suppressed the wiggling.
   --  The value is scaled by Set_Drag_Damping_Curve and cached in each joint setting in the joint list.
   procedure Set_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Drag  : Float);

   --  Returns the drag force damping curve of the bone chain.
   function Get_Drag (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   --  Sets the drag force damping curve of the bone chain.
   procedure Set_Drag_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the drag force damping curve of the bone chain.
   function Get_Drag_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   --  Sets the gravity amount of the bone chain. This value is not an acceleration, but a constant velocity of
   --  movement in Set_Gravity_Direction.
   --  If Gravity is not 0, the modified pose will not return to the original pose since it is always affected by
   --  gravity.
   --  The value is scaled by Set_Gravity_Damping_Curve and cached in each joint setting in the joint list.
   procedure Set_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Gravity : Float);

   --  Returns the gravity amount of the bone chain.
   function Get_Gravity (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   --  Sets the gravity amount damping curve of the bone chain.
   procedure Set_Gravity_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   --  Returns the gravity amount damping curve of the bone chain.
   function Get_Gravity_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   --  Sets the gravity direction of the bone chain. This value is internally normalized and then multiplied by
   --  Set_Gravity.
   --  The value is cached in each joint setting in the joint list.
   procedure Set_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Gravity_Direction : Godot.Vector3);

   --  Returns the gravity direction of the bone chain.
   function Get_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   --  The number of settings.
   procedure Set_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Count : Integer);

   --  The number of settings.
   function Get_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Integer;

   --  Clears all settings.
   procedure Clear_Settings (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   --  If Enabled is true, the config can be edited individually for each joint.
   procedure Set_Individual_Config
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if the config can be edited individually for each joint.
   function Is_Config_Individual
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   --  Returns the bone name at Joint in the bone chain's joint list.
   function Get_Joint_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.GString;

   --  Returns the bone index at Joint in the bone chain's joint list.
   function Get_Joint_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Integer;

   --  Sets the rotation axis at Joint in the bone chain's joint list when Is_Config_Individual is true.
   --  The axes are based on the reference pose's space, if Axis is SkeletonModifier3D.ROTATION_AXIS_CUSTOM, you
   --  can specify any axis.
   --  In here, the reference pose is the bone pose immediately before the simulation.
   --  Note: The rotation axis and the forward vector shouldn't be colinear to avoid unintended rotation since
   --  SpringBoneSimulator3D does not factor in twisting forces.
   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   --  Returns the rotation axis at Joint in the bone chain's joint list.
   function Get_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   --  Sets the rotation axis vector for the specified joint in the bone chain.
   --  This vector is normalized by an internal process and represents the axis around which the bone chain can
   --  rotate.
   --  If the vector length is 0, it is considered synonymous with SkeletonModifier3D.ROTATION_AXIS_ALL.
   procedure Set_Joint_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3);

   --  Returns the rotation axis vector for the specified joint in the bone chain. This vector represents the
   --  axis around which the joint can rotate. It is determined based on the rotation axis set for the joint.
   --  If Get_Joint_Rotation_Axis is SkeletonModifier3D.ROTATION_AXIS_ALL, this method returns Vector3(0, 0, 0).
   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   --  Sets the joint radius at Joint in the bone chain's joint list when Is_Config_Individual is true.
   procedure Set_Joint_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Radius : Float);

   --  Returns the radius at Joint in the bone chain's joint list.
   function Get_Joint_Radius
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   --  Sets the stiffness force at Joint in the bone chain's joint list when Is_Config_Individual is true.
   procedure Set_Joint_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Joint     : Integer;
      Stiffness : Float);

   --  Returns the stiffness force at Joint in the bone chain's joint list.
   function Get_Joint_Stiffness
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   --  Sets the drag force at Joint in the bone chain's joint list when Is_Config_Individual is true.
   procedure Set_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Drag  : Float);

   --  Returns the drag force at Joint in the bone chain's joint list.
   function Get_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   --  Sets the gravity amount at Joint in the bone chain's joint list when Is_Config_Individual is true.
   procedure Set_Joint_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Joint   : Integer;
      Gravity : Float);

   --  Returns the gravity amount at Joint in the bone chain's joint list.
   function Get_Joint_Gravity
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   --  Sets the gravity direction at Joint in the bone chain's joint list when Is_Config_Individual is true.
   procedure Set_Joint_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Joint             : Integer;
      Gravity_Direction : Godot.Vector3);

   --  Returns the gravity direction at Joint in the bone chain's joint list.
   function Get_Joint_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   --  Returns the joint count of the bone chain's joint list.
   function Get_Joint_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   --  If Enabled is true, all child SpringBoneCollision3Ds are colliding and Set_Exclude_Collision_Path is
   --  enabled as an exclusion list at Index in the settings.
   --  If Enabled is false, you need to manually register all valid collisions with Set_Collision_Path.
   procedure Set_Enable_All_Child_Collisions
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   --  Returns true if all child SpringBoneCollision3Ds are contained in the collision list at Index in the
   --  settings.
   function Are_All_Child_Collisions_Enabled
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   --  Sets the node path of the SpringBoneCollision3D at Collision in the bone chain's exclude collision list
   --  when Are_All_Child_Collisions_Enabled is true.
   procedure Set_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   --  Returns the node path of the SpringBoneCollision3D at Collision in the bone chain's exclude collision list
   --  when Are_All_Child_Collisions_Enabled is true.
   function Get_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   --  Sets the number of exclude collisions in the exclude collision list at Index in the settings when
   --  Are_All_Child_Collisions_Enabled is true.
   procedure Set_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   --  Returns the exclude collision count of the bone chain's exclude collision list when
   --  Are_All_Child_Collisions_Enabled is true.
   function Get_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   --  Clears all exclude collisions from the collision list at Index in the settings when
   --  Are_All_Child_Collisions_Enabled is true.
   procedure Clear_Exclude_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   --  Sets the node path of the SpringBoneCollision3D at Collision in the bone chain's collision list when
   --  Are_All_Child_Collisions_Enabled is false.
   procedure Set_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   --  Returns the node path of the SpringBoneCollision3D at Collision in the bone chain's collision list when
   --  Are_All_Child_Collisions_Enabled is false.
   function Get_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   --  Sets the number of collisions in the collision list at Index in the settings when
   --  Are_All_Child_Collisions_Enabled is false.
   procedure Set_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   --  Returns the collision count of the bone chain's collision list when Are_All_Child_Collisions_Enabled is
   --  false.
   function Get_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   --  Clears all collisions from the collision list at Index in the settings when
   --  Are_All_Child_Collisions_Enabled is false.
   procedure Clear_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   --  The constant force that always affected bones. It is equal to the result when the parent Skeleton3D moves
   --  at this speed in the opposite direction.
   --  This is useful for effects such as wind and anti-gravity.
   procedure Set_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Force : Godot.Vector3);

   --  The constant force that always affected bones. It is equal to the result when the parent Skeleton3D moves
   --  at this speed in the opposite direction.
   --  This is useful for effects such as wind and anti-gravity.
   function Get_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Godot.Vector3;

   --  If true, the solver retrieves the bone axis from the bone pose every frame.
   --  If false, the solver retrieves the bone axis from the bone rest and caches it, which increases performance
   --  slightly, but position changes in the bone pose made before processing this SpringBoneSimulator3D are
   --  ignored.
   procedure Set_Mutable_Bone_Axes (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Enabled : Boolean);

   --  If true, the solver retrieves the bone axis from the bone pose every frame.
   --  If false, the solver retrieves the bone axis from the bone rest and caches it, which increases performance
   --  slightly, but position changes in the bone pose made before processing this SpringBoneSimulator3D are
   --  ignored.
   function Are_Bone_Axes_Mutable (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Boolean;

   --  Resets a simulating state with respect to the current bone pose.
   --  It is useful to prevent the simulation result getting violent. For example, calling this immediately after
   --  a call to AnimationPlayer.Play without a fading, or within the previous
   --  SkeletonModifier3D.modification_processed signal if its condition changes significantly.
   procedure Reset (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   --  Make Extended, an Ada type derived from SpringBoneSimulator3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpringBoneSimulator3D.SpringBoneSimulator3D with private;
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
        (Extended, Name, "SpringBoneSimulator3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SpringBoneSimulator3D;
