--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectBodyState3D;
limited with Godot.PhysicsDirectSpaceState3D;
limited with Godot.PhysicsServer3DRenderingServerHandler;
limited with Godot.PhysicsTestMotionParameters3D;
limited with Godot.PhysicsTestMotionResult3D;

package Godot.PhysicsServer3D is

   --  A server interface for low-level 3D physics access.
   --
   --  PhysicsServer3D is the server responsible for all 3D physics. It can directly create and manipulate all
   --  physics objects:
   --  - A space is a self-contained world for a physics simulation. It contains bodies, areas, and joints. Its
   --  state can be queried for collision and intersection information, and several parameters of the simulation
   --  can be modified.
   --  - A shape is a geometric shape such as a sphere, a box, a cylinder, or a polygon. It can be used for
   --  collision detection by adding it to a body/area, possibly with an extra transformation relative to the
   --  body/area's origin. Bodies/areas can have multiple (transformed) shapes added to them, and a single shape
   --  can be added to bodies/areas multiple times with different local transformations.
   --  - A body is a physical object which can be in static, kinematic, or rigid mode. Its state (such as
   --  position and velocity) can be queried and updated. A force integration callback can be set to customize
   --  the body's physics.
   --  - An area is a region in space which can be used to detect bodies and areas entering and exiting it. A
   --  body monitoring callback can be set to report entering/exiting body shapes, and similarly an area
   --  monitoring callback can be set. Gravity and damping can be overridden within the area by setting area
   --  parameters.
   --  - A joint is a constraint, either between two bodies or on one body relative to a point. Parameters such
   --  as the joint bias and the rest length of a spring joint can be adjusted.
   --  Physics objects in PhysicsServer3D may be created and manipulated independently; they do not have to be
   --  tied to nodes in the scene tree.
   --  Note: All the 3D physics nodes use the physics server internally. Adding a physics node to the scene tree
   --  will cause a corresponding physics object to be created in the physics server. A rigid body node registers
   --  a callback that updates the node's transform with the transform of the respective body object in the
   --  physics server (every physics update). An area node registers a callback to inform the area node about
   --  overlaps with the respective area object in the physics server. The raycast node queries the direct state
   --  of the relevant space in the physics server.
   type PhysicsServer3D is new Godot.Object.Object with null record;

   type JointType is
      --  The Joint3D is a PinJoint3D.
     (JOINT_TYPE_PIN,
      --  The Joint3D is a HingeJoint3D.
      JOINT_TYPE_HINGE,
      --  The Joint3D is a SliderJoint3D.
      JOINT_TYPE_SLIDER,
      --  The Joint3D is a ConeTwistJoint3D.
      JOINT_TYPE_CONE_TWIST,
      --  The Joint3D is a Generic6DOFJoint3D.
      JOINT_TYPE_6DOF,
      --  Represents the size of the JointType enum.
      JOINT_TYPE_MAX);
   for JointType use
     (JOINT_TYPE_PIN => 0,
      JOINT_TYPE_HINGE => 1,
      JOINT_TYPE_SLIDER => 2,
      JOINT_TYPE_CONE_TWIST => 3,
      JOINT_TYPE_6DOF => 4,
      JOINT_TYPE_MAX => 5);
   for JointType'Size use 64;

   type PinJointParam is
      --  The strength with which the pinned objects try to stay in positional relation to each other. The
      --  higher, the stronger.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
     (PIN_JOINT_BIAS,
      --  The strength with which the pinned objects try to stay in velocity relation to each other. The
      --  higher, the stronger.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      PIN_JOINT_DAMPING,
      --  If above 0, this value is the maximum value for an impulse that this Joint3D puts on its ends.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      PIN_JOINT_IMPULSE_CLAMP);
   for PinJointParam use
     (PIN_JOINT_BIAS => 0,
      PIN_JOINT_DAMPING => 1,
      PIN_JOINT_IMPULSE_CLAMP => 2);
   for PinJointParam'Size use 64;

   type HingeJointParam is
      --  The speed with which the two bodies get pulled together when they move in different directions.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
     (HINGE_JOINT_BIAS,
      --  The maximum rotation across the Hinge.
      HINGE_JOINT_LIMIT_UPPER,
      --  The minimum rotation across the Hinge.
      HINGE_JOINT_LIMIT_LOWER,
      --  The speed with which the rotation across the axis perpendicular to the hinge gets corrected.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      HINGE_JOINT_LIMIT_BIAS,
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      HINGE_JOINT_LIMIT_SOFTNESS,
      --  The lower this value, the more the rotation gets slowed down.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      HINGE_JOINT_LIMIT_RELAXATION,
      --  Target speed for the motor.
      HINGE_JOINT_MOTOR_TARGET_VELOCITY,
      --  Maximum acceleration for the motor.
      HINGE_JOINT_MOTOR_MAX_IMPULSE);
   for HingeJointParam use
     (HINGE_JOINT_BIAS => 0,
      HINGE_JOINT_LIMIT_UPPER => 1,
      HINGE_JOINT_LIMIT_LOWER => 2,
      HINGE_JOINT_LIMIT_BIAS => 3,
      HINGE_JOINT_LIMIT_SOFTNESS => 4,
      HINGE_JOINT_LIMIT_RELAXATION => 5,
      HINGE_JOINT_MOTOR_TARGET_VELOCITY => 6,
      HINGE_JOINT_MOTOR_MAX_IMPULSE => 7);
   for HingeJointParam'Size use 64;

   type HingeJointFlag is
      --  If true, the Hinge has a maximum and a minimum rotation.
     (HINGE_JOINT_FLAG_USE_LIMIT,
      --  If true, a motor turns the Hinge.
      HINGE_JOINT_FLAG_ENABLE_MOTOR);
   for HingeJointFlag use
     (HINGE_JOINT_FLAG_USE_LIMIT => 0,
      HINGE_JOINT_FLAG_ENABLE_MOTOR => 1);
   for HingeJointFlag'Size use 64;

   type SliderJointParam is
      --  The maximum difference between the pivot points on their X axis before damping happens.
     (SLIDER_JOINT_LINEAR_LIMIT_UPPER,
      --  The minimum difference between the pivot points on their X axis before damping happens.
      SLIDER_JOINT_LINEAR_LIMIT_LOWER,
      --  A factor applied to the movement across the slider axis once the limits get surpassed. The lower,
      --  the slower the movement.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_LIMIT_SOFTNESS,
      --  The amount of restitution once the limits are surpassed. The lower, the more velocity-energy gets
      --  lost.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_LIMIT_RESTITUTION,
      --  The amount of damping once the slider limits are surpassed.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_LIMIT_DAMPING,
      --  A factor applied to the movement across the slider axis as long as the slider is in the limits. The
      --  lower, the slower the movement.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_MOTION_SOFTNESS,
      --  The amount of restitution inside the slider limits.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_MOTION_RESTITUTION,
      --  The amount of damping inside the slider limits.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_MOTION_DAMPING,
      --  A factor applied to the movement across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_ORTHOGONAL_SOFTNESS,
      --  The amount of restitution when movement is across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_ORTHOGONAL_RESTITUTION,
      --  The amount of damping when movement is across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_LINEAR_ORTHOGONAL_DAMPING,
      --  The upper limit of rotation in the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_LIMIT_UPPER,
      --  The lower limit of rotation in the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_LIMIT_LOWER,
      --  A factor applied to the all rotation once the limit is surpassed.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_LIMIT_SOFTNESS,
      --  The amount of restitution of the rotation when the limit is surpassed.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_LIMIT_RESTITUTION,
      --  The amount of damping of the rotation when the limit is surpassed.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_LIMIT_DAMPING,
      --  A factor that gets applied to the all rotation in the limits.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_MOTION_SOFTNESS,
      --  The amount of restitution of the rotation in the limits.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_MOTION_RESTITUTION,
      --  The amount of damping of the rotation in the limits.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_MOTION_DAMPING,
      --  A factor that gets applied to the all rotation across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_SOFTNESS,
      --  The amount of restitution of the rotation across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_RESTITUTION,
      --  The amount of damping of the rotation across axes orthogonal to the slider.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_DAMPING,
      --  Represents the size of the SliderJointParam enum.
      SLIDER_JOINT_MAX);
   for SliderJointParam use
     (SLIDER_JOINT_LINEAR_LIMIT_UPPER => 0,
      SLIDER_JOINT_LINEAR_LIMIT_LOWER => 1,
      SLIDER_JOINT_LINEAR_LIMIT_SOFTNESS => 2,
      SLIDER_JOINT_LINEAR_LIMIT_RESTITUTION => 3,
      SLIDER_JOINT_LINEAR_LIMIT_DAMPING => 4,
      SLIDER_JOINT_LINEAR_MOTION_SOFTNESS => 5,
      SLIDER_JOINT_LINEAR_MOTION_RESTITUTION => 6,
      SLIDER_JOINT_LINEAR_MOTION_DAMPING => 7,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_SOFTNESS => 8,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_RESTITUTION => 9,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_DAMPING => 10,
      SLIDER_JOINT_ANGULAR_LIMIT_UPPER => 11,
      SLIDER_JOINT_ANGULAR_LIMIT_LOWER => 12,
      SLIDER_JOINT_ANGULAR_LIMIT_SOFTNESS => 13,
      SLIDER_JOINT_ANGULAR_LIMIT_RESTITUTION => 14,
      SLIDER_JOINT_ANGULAR_LIMIT_DAMPING => 15,
      SLIDER_JOINT_ANGULAR_MOTION_SOFTNESS => 16,
      SLIDER_JOINT_ANGULAR_MOTION_RESTITUTION => 17,
      SLIDER_JOINT_ANGULAR_MOTION_DAMPING => 18,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_SOFTNESS => 19,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_RESTITUTION => 20,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_DAMPING => 21,
      SLIDER_JOINT_MAX => 22);
   for SliderJointParam'Size use 64;

   type ConeTwistJointParam is
      --  Swing is rotation from side to side, around the axis perpendicular to the twist axis.
      --  The swing span defines, how much rotation will not get corrected along the swing axis.
      --  Could be defined as looseness in the ConeTwistJoint3D. If below 0.05, this behavior is locked.
     (CONE_TWIST_JOINT_SWING_SPAN,
      --  Twist is the rotation around the twist axis, this value defined how far the joint can twist. Twist
      --  is locked if below 0.05.
      CONE_TWIST_JOINT_TWIST_SPAN,
      --  The speed with which the swing or twist will take place. The higher, the faster.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      CONE_TWIST_JOINT_BIAS,
      --  The ease with which the Joint3D twists, if it's too low, it takes more force to twist the joint.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      CONE_TWIST_JOINT_SOFTNESS,
      --  Defines, how fast the swing- and twist-speed-difference on both sides gets synced.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      CONE_TWIST_JOINT_RELAXATION);
   for ConeTwistJointParam use
     (CONE_TWIST_JOINT_SWING_SPAN => 0,
      CONE_TWIST_JOINT_TWIST_SPAN => 1,
      CONE_TWIST_JOINT_BIAS => 2,
      CONE_TWIST_JOINT_SOFTNESS => 3,
      CONE_TWIST_JOINT_RELAXATION => 4);
   for ConeTwistJointParam'Size use 64;

   type G6DOFJointAxisParam is
      --  The minimum difference between the pivot points' axes.
     (G6DOF_JOINT_LINEAR_LOWER_LIMIT,
      --  The maximum difference between the pivot points' axes.
      G6DOF_JOINT_LINEAR_UPPER_LIMIT,
      --  A factor that gets applied to the movement across the axes. The lower, the slower the movement.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_LINEAR_LIMIT_SOFTNESS,
      --  The amount of restitution on the axes movement. The lower, the more velocity-energy gets lost.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_LINEAR_RESTITUTION,
      --  The amount of damping that happens at the linear motion across the axes.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_LINEAR_DAMPING,
      --  The velocity that the joint's linear motor will attempt to reach.
      G6DOF_JOINT_LINEAR_MOTOR_TARGET_VELOCITY,
      --  The maximum force that the linear motor can apply while trying to reach the target velocity.
      G6DOF_JOINT_LINEAR_MOTOR_FORCE_LIMIT,
      G6DOF_JOINT_LINEAR_SPRING_STIFFNESS,
      G6DOF_JOINT_LINEAR_SPRING_DAMPING,
      G6DOF_JOINT_LINEAR_SPRING_EQUILIBRIUM_POINT,
      --  The minimum rotation in negative direction to break loose and rotate around the axes.
      G6DOF_JOINT_ANGULAR_LOWER_LIMIT,
      --  The minimum rotation in positive direction to break loose and rotate around the axes.
      G6DOF_JOINT_ANGULAR_UPPER_LIMIT,
      --  A factor that gets multiplied onto all rotations across the axes.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_ANGULAR_LIMIT_SOFTNESS,
      --  The amount of rotational damping across the axes. The lower, the more damping occurs.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_ANGULAR_DAMPING,
      --  The amount of rotational restitution across the axes. The lower, the more restitution occurs.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_ANGULAR_RESTITUTION,
      --  The maximum amount of force that can occur, when rotating around the axes.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_ANGULAR_FORCE_LIMIT,
      --  When correcting the crossing of limits in rotation across the axes, this error tolerance factor
      --  defines how much the correction gets slowed down. The lower, the slower.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      G6DOF_JOINT_ANGULAR_ERP,
      --  Target speed for the motor at the axes.
      G6DOF_JOINT_ANGULAR_MOTOR_TARGET_VELOCITY,
      --  Maximum acceleration for the motor at the axes.
      G6DOF_JOINT_ANGULAR_MOTOR_FORCE_LIMIT,
      G6DOF_JOINT_ANGULAR_SPRING_STIFFNESS,
      G6DOF_JOINT_ANGULAR_SPRING_DAMPING,
      G6DOF_JOINT_ANGULAR_SPRING_EQUILIBRIUM_POINT,
      --  The maximum force the joint can apply along this linear axis.
      --  Used by both the spring drive and the linear motor; supersedes G6DOF_JOINT_LINEAR_MOTOR_FORCE_LIMIT
      --  when set.
      --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
      G6DOF_JOINT_LINEAR_DRIVE_FORCE_LIMIT,
      --  The maximum torque the joint can apply around this angular axis.
      --  Used by both the spring drive and the angular motor; supersedes
      --  G6DOF_JOINT_ANGULAR_MOTOR_FORCE_LIMIT when set.
      --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
      G6DOF_JOINT_ANGULAR_DRIVE_TORQUE_LIMIT,
      --  Represents the size of the G6DOFJointAxisParam enum.
      G6DOF_JOINT_MAX);
   for G6DOFJointAxisParam use
     (G6DOF_JOINT_LINEAR_LOWER_LIMIT => 0,
      G6DOF_JOINT_LINEAR_UPPER_LIMIT => 1,
      G6DOF_JOINT_LINEAR_LIMIT_SOFTNESS => 2,
      G6DOF_JOINT_LINEAR_RESTITUTION => 3,
      G6DOF_JOINT_LINEAR_DAMPING => 4,
      G6DOF_JOINT_LINEAR_MOTOR_TARGET_VELOCITY => 5,
      G6DOF_JOINT_LINEAR_MOTOR_FORCE_LIMIT => 6,
      G6DOF_JOINT_LINEAR_SPRING_STIFFNESS => 7,
      G6DOF_JOINT_LINEAR_SPRING_DAMPING => 8,
      G6DOF_JOINT_LINEAR_SPRING_EQUILIBRIUM_POINT => 9,
      G6DOF_JOINT_ANGULAR_LOWER_LIMIT => 10,
      G6DOF_JOINT_ANGULAR_UPPER_LIMIT => 11,
      G6DOF_JOINT_ANGULAR_LIMIT_SOFTNESS => 12,
      G6DOF_JOINT_ANGULAR_DAMPING => 13,
      G6DOF_JOINT_ANGULAR_RESTITUTION => 14,
      G6DOF_JOINT_ANGULAR_FORCE_LIMIT => 15,
      G6DOF_JOINT_ANGULAR_ERP => 16,
      G6DOF_JOINT_ANGULAR_MOTOR_TARGET_VELOCITY => 17,
      G6DOF_JOINT_ANGULAR_MOTOR_FORCE_LIMIT => 18,
      G6DOF_JOINT_ANGULAR_SPRING_STIFFNESS => 19,
      G6DOF_JOINT_ANGULAR_SPRING_DAMPING => 20,
      G6DOF_JOINT_ANGULAR_SPRING_EQUILIBRIUM_POINT => 21,
      G6DOF_JOINT_LINEAR_DRIVE_FORCE_LIMIT => 22,
      G6DOF_JOINT_ANGULAR_DRIVE_TORQUE_LIMIT => 23,
      G6DOF_JOINT_MAX => 24);
   for G6DOFJointAxisParam'Size use 64;

   type G6DOFJointAxisFlag is
      --  If set, linear motion is possible within the given limits.
     (G6DOF_JOINT_FLAG_ENABLE_LINEAR_LIMIT,
      --  If set, rotational motion is possible.
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_LIMIT,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_SPRING,
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_SPRING,
      --  If set, there is a rotational or angular motor across these axes.
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR,
      --  If set, there is a linear motor on this axis that targets a specific velocity.
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_MOTOR,
      --  Represents the size of the G6DOFJointAxisFlag enum.
      G6DOF_JOINT_FLAG_MAX);
   for G6DOFJointAxisFlag use
     (G6DOF_JOINT_FLAG_ENABLE_LINEAR_LIMIT => 0,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_LIMIT => 1,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_SPRING => 2,
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_SPRING => 3,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR => 4,
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_MOTOR => 5,
      G6DOF_JOINT_FLAG_MAX => 6);
   for G6DOFJointAxisFlag'Size use 64;
   --  If set, there is a rotational or angular motor across these axes.
   G6DOF_JOINT_FLAG_ENABLE_MOTOR : constant G6DOFJointAxisFlag := G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR;

   type ShapeType is
      --  Constant for creating a world boundary shape (used by the WorldBoundaryShape3D resource).
     (SHAPE_WORLD_BOUNDARY,
      --  Constant for creating a separation ray shape (used by the SeparationRayShape3D resource).
      SHAPE_SEPARATION_RAY,
      --  Constant for creating a sphere shape (used by the SphereShape3D resource).
      SHAPE_SPHERE,
      --  Constant for creating a box shape (used by the BoxShape3D resource).
      SHAPE_BOX,
      --  Constant for creating a capsule shape (used by the CapsuleShape3D resource).
      SHAPE_CAPSULE,
      --  Constant for creating a cylinder shape (used by the CylinderShape3D resource).
      SHAPE_CYLINDER,
      --  Constant for creating a convex polygon shape (used by the ConvexPolygonShape3D resource).
      SHAPE_CONVEX_POLYGON,
      --  Constant for creating a concave polygon (trimesh) shape (used by the ConcavePolygonShape3D
      --  resource).
      SHAPE_CONCAVE_POLYGON,
      --  Constant for creating a heightmap shape (used by the HeightMapShape3D resource).
      SHAPE_HEIGHTMAP,
      --  Constant used internally for a soft body shape. Any attempt to create this kind of shape results in
      --  an error.
      SHAPE_SOFT_BODY,
      --  Constant used internally for a custom shape. Any attempt to create this kind of shape results in an
      --  error when using Godot Physics or Jolt Physics.
      SHAPE_CUSTOM);
   for ShapeType use
     (SHAPE_WORLD_BOUNDARY => 0,
      SHAPE_SEPARATION_RAY => 1,
      SHAPE_SPHERE => 2,
      SHAPE_BOX => 3,
      SHAPE_CAPSULE => 4,
      SHAPE_CYLINDER => 5,
      SHAPE_CONVEX_POLYGON => 6,
      SHAPE_CONCAVE_POLYGON => 7,
      SHAPE_HEIGHTMAP => 8,
      SHAPE_SOFT_BODY => 9,
      SHAPE_CUSTOM => 10);
   for ShapeType'Size use 64;

   type AreaParameter is
      --  Constant to set/get gravity override mode in an area. See AreaSpaceOverrideMode for possible values.
     (AREA_PARAM_GRAVITY_OVERRIDE_MODE,
      --  Constant to set/get gravity strength in an area.
      AREA_PARAM_GRAVITY,
      --  Constant to set/get gravity vector/center in an area.
      AREA_PARAM_GRAVITY_VECTOR,
      --  Constant to set/get whether the gravity vector of an area is a direction, or a center point.
      AREA_PARAM_GRAVITY_IS_POINT,
      --  Constant to set/get the distance at which the gravity strength is equal to the gravity controlled by
      --  AREA_PARAM_GRAVITY. For example, on a planet 100 meters in radius with a surface gravity of 4.0
      --  m/s2, set the gravity to 4.0 and the unit distance to 100.0. The gravity will have falloff according
      --  to the inverse square law, so in the example, at 200 meters from the center the gravity will be 1.0
      --  m/s2 (twice the distance, 1/4th the gravity), at 50 meters it will be 16.0 m/s2 (half the distance,
      --  4x the gravity), and so on.
      --  The above is true only when the unit distance is a positive number. When this is set to 0.0, the
      --  gravity will be constant regardless of distance.
      AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE,
      --  Constant to set/get linear damping override mode in an area. See AreaSpaceOverrideMode for possible
      --  values.
      AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE,
      --  Constant to set/get the linear damping factor of an area.
      AREA_PARAM_LINEAR_DAMP,
      --  Constant to set/get angular damping override mode in an area. See AreaSpaceOverrideMode for possible
      --  values.
      AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE,
      --  Constant to set/get the angular damping factor of an area.
      AREA_PARAM_ANGULAR_DAMP,
      --  Constant to set/get the priority (order of processing) of an area.
      AREA_PARAM_PRIORITY,
      --  Constant to set/get the magnitude of area-specific wind force. This wind force only applies to
      --  SoftBody3D nodes. Other physics bodies are currently not affected by wind.
      AREA_PARAM_WIND_FORCE_MAGNITUDE,
      --  Constant to set/get the 3D vector that specifies the origin from which an area-specific wind blows.
      AREA_PARAM_WIND_SOURCE,
      --  Constant to set/get the 3D vector that specifies the direction in which an area-specific wind blows.
      AREA_PARAM_WIND_DIRECTION,
      --  Constant to set/get the exponential rate at which wind force decreases with distance from its
      --  origin.
      AREA_PARAM_WIND_ATTENUATION_FACTOR);
   for AreaParameter use
     (AREA_PARAM_GRAVITY_OVERRIDE_MODE => 0,
      AREA_PARAM_GRAVITY => 1,
      AREA_PARAM_GRAVITY_VECTOR => 2,
      AREA_PARAM_GRAVITY_IS_POINT => 3,
      AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE => 4,
      AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE => 5,
      AREA_PARAM_LINEAR_DAMP => 6,
      AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE => 7,
      AREA_PARAM_ANGULAR_DAMP => 8,
      AREA_PARAM_PRIORITY => 9,
      AREA_PARAM_WIND_FORCE_MAGNITUDE => 10,
      AREA_PARAM_WIND_SOURCE => 11,
      AREA_PARAM_WIND_DIRECTION => 12,
      AREA_PARAM_WIND_ATTENUATION_FACTOR => 13);
   for AreaParameter'Size use 64;

   type AreaSpaceOverrideMode is
      --  This area does not affect gravity/damp. These are generally areas that exist only to detect
      --  collisions, and objects entering or exiting them.
     (AREA_SPACE_OVERRIDE_DISABLED,
      --  This area adds its gravity/damp values to whatever has been calculated so far. This way, many
      --  overlapping areas can combine their physics to make interesting effects.
      AREA_SPACE_OVERRIDE_COMBINE,
      --  This area adds its gravity/damp values to whatever has been calculated so far. Then stops taking
      --  into account the rest of the areas, even the default one.
      AREA_SPACE_OVERRIDE_COMBINE_REPLACE,
      --  This area replaces any gravity/damp, even the default one, and stops taking into account the rest of
      --  the areas.
      AREA_SPACE_OVERRIDE_REPLACE,
      --  This area replaces any gravity/damp calculated so far, but keeps calculating the rest of the areas,
      --  down to the default one.
      AREA_SPACE_OVERRIDE_REPLACE_COMBINE);
   for AreaSpaceOverrideMode use
     (AREA_SPACE_OVERRIDE_DISABLED => 0,
      AREA_SPACE_OVERRIDE_COMBINE => 1,
      AREA_SPACE_OVERRIDE_COMBINE_REPLACE => 2,
      AREA_SPACE_OVERRIDE_REPLACE => 3,
      AREA_SPACE_OVERRIDE_REPLACE_COMBINE => 4);
   for AreaSpaceOverrideMode'Size use 64;

   type BodyMode is
      --  Constant for static bodies. In this mode, a body can be only moved by user code and doesn't collide
      --  with other bodies along its path when moved.
     (BODY_MODE_STATIC,
      --  Constant for kinematic bodies. In this mode, a body can be only moved by user code and collides with
      --  other bodies along its path.
      BODY_MODE_KINEMATIC,
      --  Constant for rigid bodies. In this mode, a body can be pushed by other bodies and has forces
      --  applied.
      BODY_MODE_RIGID,
      --  Constant for linear rigid bodies. In this mode, a body can not rotate, and only its linear velocity
      --  is affected by external forces.
      BODY_MODE_RIGID_LINEAR);
   for BodyMode use
     (BODY_MODE_STATIC => 0,
      BODY_MODE_KINEMATIC => 1,
      BODY_MODE_RIGID => 2,
      BODY_MODE_RIGID_LINEAR => 3);
   for BodyMode'Size use 64;

   type BodyParameter is
      --  Constant to set/get a body's bounce factor.
     (BODY_PARAM_BOUNCE,
      --  Constant to set/get a body's friction.
      BODY_PARAM_FRICTION,
      --  Constant to set/get a body's mass.
      BODY_PARAM_MASS,
      --  Constant to set/get a body's inertia.
      BODY_PARAM_INERTIA,
      --  Constant to set/get a body's center of mass position in the body's local coordinate system.
      BODY_PARAM_CENTER_OF_MASS,
      --  Constant to set/get a body's gravity multiplier.
      BODY_PARAM_GRAVITY_SCALE,
      --  Constant to set/get a body's linear damping mode. See BodyDampMode for possible values.
      BODY_PARAM_LINEAR_DAMP_MODE,
      --  Constant to set/get a body's angular damping mode. See BodyDampMode for possible values.
      BODY_PARAM_ANGULAR_DAMP_MODE,
      --  Constant to set/get a body's linear damping factor.
      BODY_PARAM_LINEAR_DAMP,
      --  Constant to set/get a body's angular damping factor.
      BODY_PARAM_ANGULAR_DAMP,
      --  Represents the size of the BodyParameter enum.
      BODY_PARAM_MAX);
   for BodyParameter use
     (BODY_PARAM_BOUNCE => 0,
      BODY_PARAM_FRICTION => 1,
      BODY_PARAM_MASS => 2,
      BODY_PARAM_INERTIA => 3,
      BODY_PARAM_CENTER_OF_MASS => 4,
      BODY_PARAM_GRAVITY_SCALE => 5,
      BODY_PARAM_LINEAR_DAMP_MODE => 6,
      BODY_PARAM_ANGULAR_DAMP_MODE => 7,
      BODY_PARAM_LINEAR_DAMP => 8,
      BODY_PARAM_ANGULAR_DAMP => 9,
      BODY_PARAM_MAX => 10);
   for BodyParameter'Size use 64;

   type BodyDampMode is
      --  The body's damping value is added to any value set in areas or the default value.
     (BODY_DAMP_MODE_COMBINE,
      --  The body's damping value replaces any value set in areas or the default value.
      BODY_DAMP_MODE_REPLACE);
   for BodyDampMode use
     (BODY_DAMP_MODE_COMBINE => 0,
      BODY_DAMP_MODE_REPLACE => 1);
   for BodyDampMode'Size use 64;

   type BodyState is
      --  Constant to set/get the current transform matrix of the body.
     (BODY_STATE_TRANSFORM,
      --  Constant to set/get the current linear velocity of the body.
      BODY_STATE_LINEAR_VELOCITY,
      --  Constant to set/get the current angular velocity of the body.
      BODY_STATE_ANGULAR_VELOCITY,
      --  Constant to sleep/wake up a body, or to get whether it is sleeping.
      BODY_STATE_SLEEPING,
      --  Constant to set/get whether the body can sleep.
      BODY_STATE_CAN_SLEEP);
   for BodyState use
     (BODY_STATE_TRANSFORM => 0,
      BODY_STATE_LINEAR_VELOCITY => 1,
      BODY_STATE_ANGULAR_VELOCITY => 2,
      BODY_STATE_SLEEPING => 3,
      BODY_STATE_CAN_SLEEP => 4);
   for BodyState'Size use 64;

   type AreaBodyStatus is
      --  The value of the first parameter and area callback function receives, when an object enters one of
      --  its shapes.
     (AREA_BODY_ADDED,
      --  The value of the first parameter and area callback function receives, when an object exits one of
      --  its shapes.
      AREA_BODY_REMOVED);
   for AreaBodyStatus use
     (AREA_BODY_ADDED => 0,
      AREA_BODY_REMOVED => 1);
   for AreaBodyStatus'Size use 64;

   type ProcessInfo is
      --  Constant to get the number of objects that are not sleeping.
     (INFO_ACTIVE_OBJECTS,
      --  Constant to get the number of possible collisions.
      INFO_COLLISION_PAIRS,
      --  Constant to get the number of space regions where a collision could occur.
      INFO_ISLAND_COUNT);
   for ProcessInfo use
     (INFO_ACTIVE_OBJECTS => 0,
      INFO_COLLISION_PAIRS => 1,
      INFO_ISLAND_COUNT => 2);
   for ProcessInfo'Size use 64;

   type SpaceParameter is
      --  Constant to set/get the maximum distance a pair of bodies has to move before their collision status
      --  has to be recalculated.
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS,
      --  Constant to set/get the maximum distance a shape can be from another before they are considered
      --  separated and the contact is discarded.
      SPACE_PARAM_CONTACT_MAX_SEPARATION,
      --  Constant to set/get the maximum distance a shape can penetrate another shape before it is considered
      --  a collision.
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION,
      --  Constant to set/get the default solver bias for all physics contacts. A solver bias is a factor
      --  controlling how much two objects "rebound", after overlapping, to avoid leaving them in that state
      --  because of numerical imprecision.
      SPACE_PARAM_CONTACT_DEFAULT_BIAS,
      --  Constant to set/get the threshold linear velocity of activity. A body marked as potentially inactive
      --  for both linear and angular velocity will be put to sleep after the time given.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD,
      --  Constant to set/get the threshold angular velocity of activity. A body marked as potentially
      --  inactive for both linear and angular velocity will be put to sleep after the time given.
      --  Note: Only supported when using GodotPhysics3D. This parameter is ignored when using Jolt Physics.
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD,
      --  Constant to set/get the maximum time of activity. A body marked as potentially inactive for both
      --  linear and angular velocity will be put to sleep after this time.
      SPACE_PARAM_BODY_TIME_TO_SLEEP,
      --  Constant to set/get the number of solver iterations for contacts and constraints. The greater the
      --  number of iterations, the more accurate the collisions and constraints will be. However, a greater
      --  number of iterations requires more CPU power, which can decrease performance.
      SPACE_PARAM_SOLVER_ITERATIONS);
   for SpaceParameter use
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS => 0,
      SPACE_PARAM_CONTACT_MAX_SEPARATION => 1,
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION => 2,
      SPACE_PARAM_CONTACT_DEFAULT_BIAS => 3,
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD => 4,
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD => 5,
      SPACE_PARAM_BODY_TIME_TO_SLEEP => 6,
      SPACE_PARAM_SOLVER_ITERATIONS => 7);
   for SpaceParameter'Size use 64;

   type BodyAxis is
     (BODY_AXIS_LINEAR_X,
      BODY_AXIS_LINEAR_Y,
      BODY_AXIS_LINEAR_Z,
      BODY_AXIS_ANGULAR_X,
      BODY_AXIS_ANGULAR_Y,
      BODY_AXIS_ANGULAR_Z);
   for BodyAxis use
     (BODY_AXIS_LINEAR_X => 1,
      BODY_AXIS_LINEAR_Y => 2,
      BODY_AXIS_LINEAR_Z => 4,
      BODY_AXIS_ANGULAR_X => 8,
      BODY_AXIS_ANGULAR_Y => 16,
      BODY_AXIS_ANGULAR_Z => 32);
   for BodyAxis'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return PhysicsServer3D;

   --  Creates a 3D world boundary shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the shape's normal direction and distance properties.
   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D separation ray shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the shape's length and slide_on_slope properties.
   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D sphere shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the sphere's radius.
   function Sphere_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D box shape in the physics server, and returns the RID that identifies it. Use Shape_Set_Data
   --  to set the box's half-extents.
   function Box_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D capsule shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the capsule's height and radius.
   function Capsule_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D cylinder shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the cylinder's height and radius.
   function Cylinder_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D convex polygon shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the convex polygon's points.
   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D concave polygon shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the concave polygon's triangles.
   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a 3D heightmap shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the heightmap's data.
   function Heightmap_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Creates a custom shape in the physics server, and returns the RID that identifies it. Use Shape_Set_Data
   --  to set the shape's data.
   --  Note: Custom shapes are not supported by the built-in physics servers, so calling this method always
   --  produces an error when using Godot Physics or Jolt Physics. Custom physics servers implemented as
   --  GDExtensions may support a custom shape.
   function Custom_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Sets the shape data that configures the shape. The Data to be passed depends on the shape's type (see
   --  Shape_Get_Type):
   --  - SHAPE_WORLD_BOUNDARY: a Plane,
   --  - SHAPE_SEPARATION_RAY: a dictionary containing the key "length" with a float value and the key
   --  "slide_on_slope" with a bool value,
   --  - SHAPE_SPHERE: a float that is the radius of the sphere,
   --  - SHAPE_BOX: a Vector3 containing the half-extents of the box,
   --  - SHAPE_CAPSULE: a dictionary containing the keys "height" and "radius" with float values,
   --  - SHAPE_CYLINDER: a dictionary containing the keys "height" and "radius" with float values,
   --  - SHAPE_CONVEX_POLYGON: a PackedVector3Array of points defining a convex polygon (the shape will be the
   --  convex hull of the points),
   --  - SHAPE_CONCAVE_POLYGON: a dictionary containing the key "faces" with a PackedVector3Array value (with a
   --  length divisible by 3, so that each 3-tuple of points forms a face) and the key "backface_collision" with
   --  a bool value,
   --  - SHAPE_HEIGHTMAP: a dictionary containing the keys "width" and "depth" with int values, and the key
   --  "heights" with a value that is a packed array of floats of length width * depth (that is a
   --  PackedFloat32Array, or a PackedFloat64Array if Godot was compiled with the precision=double option), and
   --  optionally the keys "min_height" and "max_height" with float values,
   --  - SHAPE_SOFT_BODY: the input Data is ignored and this method has no effect,
   --  - SHAPE_CUSTOM: the input Data is interpreted by a custom physics server, if it supports custom shapes.
   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID;
      Data  : Godot.Variant);

   --  Sets the collision margin for the shape.
   --  Note: This is not used in Godot Physics.
   procedure Shape_Set_Margin
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape  : Godot.RID;
      Margin : Float);

   --  Returns the shape's type.
   function Shape_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID) return Godot.PhysicsServer3D.ShapeType;

   --  Returns the shape data that configures the shape, such as the half-extents of a box or the triangles of a
   --  concave (trimesh) shape. See Shape_Set_Data for the precise format of this data in each case.
   function Shape_Get_Data (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Godot.Variant;

   --  Returns the collision margin for the shape.
   --  Note: This is not used in Godot Physics, so will always return 0.
   function Shape_Get_Margin (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Float;

   --  Creates a space. A space is a collection of parameters for the physics engine that can be assigned to an
   --  area or a body. It can be assigned to an area with Area_Set_Space, or to a body with Body_Set_Space.
   function Space_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Marks a space as active. It will not have an effect, unless it is assigned to an area or body.
   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Space  : Godot.RID;
      Active : Boolean);

   --  Returns whether the space is active.
   function Space_Is_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Space : Godot.RID) return Boolean;

   --  Sets the value for a space parameter. A list of available parameters is on the SpaceParameter constants.
   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter;
      Value : Float);

   --  Returns the value of a space parameter.
   function Space_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter) return Float;

   --  Returns the state of a space, a PhysicsDirectSpaceState3D. This object can be used to make
   --  collision/intersection queries.
   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;

   --  Creates a 3D area object in the physics server, and returns the RID that identifies it. The default
   --  settings for the created area include a collision layer and mask set to 1, and monitorable set to false.
   --  Use Area_Add_Shape to add shapes to it, use Area_Set_Transform to set its transform, and use
   --  Area_Set_Space to add the area to a space. If you want the area to be detectable use Area_Set_Monitorable.
   function Area_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Assigns a space to the area.
   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Space : Godot.RID);

   --  Returns the space assigned to the area.
   function Area_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Godot.RID;

   --  Adds a shape to the area, along with a transform matrix. Shapes are usually referenced by their index, so
   --  you should track which shape has a given index.
   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled  : Boolean := False);

   --  Substitutes a given area shape by another. The old shape is selected by its index, the new one by its RID.
   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);

   --  Sets the transform matrix for an area shape.
   procedure Area_Set_Shape_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform3D);

   procedure Area_Set_Shape_Disabled
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean);

   --  Returns the number of shapes assigned to an area.
   function Area_Get_Shape_Count (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Integer;

   --  Returns the RID of the nth shape of an area.
   function Area_Get_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID;

   --  Returns the transform matrix of a shape within an area.
   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform3D;

   --  Removes a shape from an area. It does not delete the shape, so it can be reassigned later.
   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer);

   --  Removes all shapes from an area. It does not delete the shapes, so they can be reassigned later.
   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID);

   --  Assigns the area to one or many physics layers.
   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers an area belongs to.
   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets which physics layers the area will monitor.
   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers an area can contact with.
   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the value for an area parameter. A list of available parameters is on the AreaParameter constants.
   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter;
      Value : Godot.Variant);

   --  Sets the transform matrix for an area.
   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Transform : Godot.Transform3D);

   --  Returns an area parameter value. A list of available parameters is on the AreaParameter constants.
   function Area_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter) return Godot.Variant;

   --  Returns the transform matrix for an area.
   function Area_Get_Transform
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Godot.Transform3D;

   --  Assigns the area to a descendant of Object, so it can exist in the node tree.
   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   --  Gets the instance ID of the object the area is assigned to.
   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_64;

   --  Sets the area's body monitor callback. This callback will be called when any other (shape of a) body
   --  enters or exits (a shape of) the given area, and must take the following five parameters:
   --  1. an integer status: either AREA_BODY_ADDED or AREA_BODY_REMOVED depending on whether the other body
   --  shape entered or exited the area,
   --  2. an RID body_rid: the RID of the body that entered or exited the area,
   --  3. an integer instance_id: the ObjectID attached to the body,
   --  4. an integer body_shape_idx: the index of the shape of the body that entered or exited the area,
   --  5. an integer self_shape_idx: the index of the shape of the area where the body entered or exited.
   --  By counting (or keeping track of) the shapes that enter and exit, it can be determined if a body (with all
   --  its shapes) is entering for the first time or exiting for the last time.
   procedure Area_Set_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   --  Sets the area's area monitor callback. This callback will be called when any other (shape of an) area
   --  enters or exits (a shape of) the given area, and must take the following five parameters:
   --  1. an integer status: either AREA_BODY_ADDED or AREA_BODY_REMOVED depending on whether the other area's
   --  shape entered or exited the area,
   --  2. an RID area_rid: the RID of the other area that entered or exited the area,
   --  3. an integer instance_id: the ObjectID attached to the other area,
   --  4. an integer area_shape_idx: the index of the shape of the other area that entered or exited the area,
   --  5. an integer self_shape_idx: the index of the shape of the area where the other area entered or exited.
   --  By counting (or keeping track of) the shapes that enter and exit, it can be determined if an area (with
   --  all its shapes) is entering for the first time or exiting for the last time.
   procedure Area_Set_Area_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Area        : Godot.RID;
      Monitorable : Boolean);

   --  Sets object pickable with rays.
   procedure Area_Set_Ray_Pickable
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Area   : Godot.RID;
      Enable : Boolean);

   --  Creates a 3D body object in the physics server, and returns the RID that identifies it. The default
   --  settings for the created area include a collision layer and mask set to 1, and body mode set to
   --  BODY_MODE_RIGID.
   --  Use Body_Add_Shape to add shapes to it, use Body_Set_State to set its transform, and use Body_Set_Space to
   --  add the body to a space.
   function Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Assigns a space to the body (see Space_Create).
   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   --  Returns the RID of the space assigned to a body.
   function Body_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID) return Godot.RID;

   --  Sets the body mode.
   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer3D.BodyMode);

   --  Returns the body mode.
   function Body_Get_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsServer3D.BodyMode;

   --  Sets the physics layer or layers a body belongs to.
   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers a body belongs to.
   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the physics layer or layers a body can collide with.
   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers a body can collide with.
   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the body's collision priority.
   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Priority   : Float);

   --  Returns the body's collision priority.
   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Adds a shape to the body, along with a transform matrix. Shapes are usually referenced by their index, so
   --  you should track which shape has a given index.
   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled   : Boolean := False);

   --  Substitutes a given body shape by another. The old shape is selected by its index, the new one by its RID.
   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);

   --  Sets the transform matrix for a body shape.
   procedure Body_Set_Shape_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform3D);

   procedure Body_Set_Shape_Disabled
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean);

   --  Returns the number of shapes assigned to a body.
   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   --  Returns the RID of the nth shape of a body.
   function Body_Get_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID;

   --  Returns the transform matrix of a body shape.
   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform3D;

   --  Removes a shape from a body. The shape is not deleted, so it can be reused afterwards.
   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer);

   --  Removes all shapes from a body.
   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID);

   --  Assigns the body to a descendant of Object, so it can exist in the node tree.
   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   --  Gets the instance ID of the object the area is assigned to.
   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   --  If true, the continuous collision detection mode is enabled.
   --  Continuous collision detection tries to predict where a moving body will collide, instead of moving it and
   --  correcting its movement if it collided.
   procedure Body_Set_Enable_Continuous_Collision_Detection
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   --  If true, the continuous collision detection mode is enabled.
   function Body_Is_Continuous_Collision_Detection_Enabled
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean;

   --  Sets a body parameter. A list of available parameters is on the BodyParameter constants.
   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter;
      Value      : Godot.Variant);

   --  Returns the value of a body parameter. A list of available parameters is on the BodyParameter constants.
   function Body_Get_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter) return Godot.Variant;

   --  Restores the default inertia and center of mass based on shapes to cancel any custom values previously set
   --  using Body_Set_Param.
   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID);

   --  Sets a body state.
   procedure Body_Set_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState;
      Value      : Godot.Variant);

   --  Returns a body state.
   function Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant;

   --  Applies a directional impulse without affecting rotation.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  This is equivalent to using Body_Apply_Impulse at the body's center of mass.
   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

   --  Applies a positioned impulse to the body.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a rotational impulse to the body without affecting the position.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

   --  Applies a directional force without affecting rotation. A force is time dependent and meant to be applied
   --  every physics update.
   --  This is equivalent to using Body_Apply_Force at the body's center of mass.
   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   --  Applies a positioned force to the body. A force is time dependent and meant to be applied every physics
   --  update.
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Applies a rotational force without affecting position. A force is time dependent and meant to be applied
   --  every physics update.
   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   --  Adds a constant directional force without affecting rotation that keeps being applied over time until
   --  cleared with body_set_constant_force(body, Vector3(0, 0, 0)).
   --  This is equivalent to using Body_Add_Constant_Force at the body's center of mass.
   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   --  Adds a constant positioned force to the body that keeps being applied over time until cleared with
   --  body_set_constant_force(body, Vector3(0, 0, 0)).
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Adds a constant rotational force without affecting position that keeps being applied over time until
   --  cleared with body_set_constant_torque(body, Vector3(0, 0, 0)).
   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   --  Sets the body's total constant positional forces applied during each physics update.
   --  See Body_Add_Constant_Force and Body_Add_Constant_Central_Force.
   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   --  Returns the body's total constant positional forces applied during each physics update.
   --  See Body_Add_Constant_Force and Body_Add_Constant_Central_Force.
   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3;

   --  Sets the body's total constant rotational forces applied during each physics update.
   --  See Body_Add_Constant_Torque.
   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   --  Returns the body's total constant rotational forces applied during each physics update.
   --  See Body_Add_Constant_Torque.
   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3;

   --  Sets an axis velocity. The velocity in the given vector axis will be set as the given vector length. This
   --  is useful for jumping behavior.
   procedure Body_Set_Axis_Velocity
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Axis_Velocity : Godot.Vector3);

   procedure Body_Set_Axis_Lock
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis;
      Lock       : Boolean);

   function Body_Is_Axis_Locked
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis) return Boolean;

   --  Adds a body to the list of bodies exempt from collisions.
   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   --  Removes a body from the list of bodies exempt from collisions.
   --  Continuous collision detection tries to predict where a moving body will collide, instead of moving it and
   --  correcting its movement if it collided.
   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   --  Sets the maximum contacts to report. Bodies can keep a log of the contacts with other bodies. This is
   --  enabled by setting the maximum number of contacts reported to a number greater than 0.
   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Amount     : Integer);

   --  Returns the maximum contacts that can be reported. See Body_Set_Max_Contacts_Reported.
   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   --  Sets whether the body omits the standard force integration. If Enable is true, the body will not
   --  automatically use applied forces, torques, and damping to update the body's linear and angular velocity.
   --  In this case, Body_Set_Force_Integration_Callback can be used to manually update the linear and angular
   --  velocity instead.
   --  This method is called when the property RigidBody3D.custom_integrator is set.
   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   --  Returns true if the body is omitting the standard force integration. See Body_Set_Omit_Force_Integration.
   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean;

   --  Sets the body's state synchronization callback function to Callable. Use an empty Callable ([code
   --  skip-lint]Callable()[/code]) to clear the callback.
   --  The function Callable will be called every physics frame, assuming that the body was active during the
   --  previous physics tick, and can be used to fetch the latest state from the physics server.
   --  The function Callable must take the following parameters:
   --  1. state: a PhysicsDirectBodyState3D, used to retrieve the body's state.
   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable);

   --  Sets the body's custom force integration callback function to Callable. Use an empty Callable ([code
   --  skip-lint]Callable()[/code]) to clear the custom callback.
   --  The function Callable will be called every physics tick, before the standard force integration (see
   --  Body_Set_Omit_Force_Integration). It can be used for example to update the body's linear and angular
   --  velocity based on contact with other bodies.
   --  If Userdata is not null, the function Callable must take the following two parameters:
   --  1. state: a PhysicsDirectBodyState3D, used to retrieve and modify the body's state,
   --  2. [code skip-lint]userdata[/code]: a Variant; its value will be the Userdata passed into this method.
   --  If Userdata is null, then Callable must take only the state parameter.
   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL);

   --  Sets the body pickable with rays if Enable is set.
   procedure Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   --  Returns true if a collision would result from moving along a motion vector from a given point in space.
   --  PhysicsTestMotionParameters3D is passed to set motion parameters. PhysicsTestMotionResult3D can be passed
   --  to return additional information.
   function Body_Test_Motion
     (Self         : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class;
      Result_Value : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D'Class) return Boolean;

   --  Body_Test_Motion with Result_Value at its default.
   function Body_Test_Motion
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class) return Boolean;

   --  Returns the PhysicsDirectBodyState3D of the body. Returns null if the body is destroyed or removed from
   --  the physics space.
   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class;

   --  Creates a new soft body and returns its internal RID.
   function Soft_Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   --  Requests that the physics server updates the rendering server with the latest positions of the given soft
   --  body's points through the Rendering_Server_Handler interface.
   procedure Soft_Body_Update_Rendering_Server
     (Self                     : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value               : Godot.RID;
      Rendering_Server_Handler :
          Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class);

   --  Assigns a space to the given soft body (see Space_Create).
   procedure Soft_Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   --  Returns the RID of the space assigned to the given soft body.
   function Soft_Body_Get_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.RID;

   --  Sets the mesh of the given soft body.
   procedure Soft_Body_Set_Mesh
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mesh       : Godot.RID);

   --  Returns the bounds of the given soft body in global coordinates.
   function Soft_Body_Get_Bounds
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.AABB;

   --  Sets the physics layer or layers the given soft body belongs to.
   procedure Soft_Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers that the given soft body belongs to.
   function Soft_Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the physics layer or layers the given soft body can collide with.
   procedure Soft_Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers that the given soft body can collide with.
   function Soft_Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Adds the given body to the list of bodies exempt from collisions.
   procedure Soft_Body_Add_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID);

   --  Removes the given body from the list of bodies exempt from collisions.
   procedure Soft_Body_Remove_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID);

   --  Sets the given body state for the given body.
   --  Note: Godot's default physics implementation does not support BODY_STATE_LINEAR_VELOCITY,
   --  BODY_STATE_ANGULAR_VELOCITY, BODY_STATE_SLEEPING, or BODY_STATE_CAN_SLEEP.
   procedure Soft_Body_Set_State
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      State         : Godot.PhysicsServer3D.BodyState;
      Variant_Value : Godot.Variant);

   --  Returns the given soft body state.
   --  Note: Godot's default physics implementation does not support BODY_STATE_LINEAR_VELOCITY,
   --  BODY_STATE_ANGULAR_VELOCITY, BODY_STATE_SLEEPING, or BODY_STATE_CAN_SLEEP.
   function Soft_Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant;

   --  Sets the global transform of the given soft body.
   procedure Soft_Body_Set_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Transform  : Godot.Transform3D);

   --  Sets whether the given soft body will be pickable when using object picking.
   procedure Soft_Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   --  Sets the simulation precision of the given soft body. Increasing this value will improve the resulting
   --  simulation, but can affect performance. Use with care.
   procedure Soft_Body_Set_Simulation_Precision
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Simulation_Precision : Integer);

   --  Returns the simulation precision of the given soft body.
   function Soft_Body_Get_Simulation_Precision
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   --  Sets the total mass for the given soft body.
   procedure Soft_Body_Set_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Total_Mass : Float);

   --  Returns the total mass assigned to the given soft body.
   function Soft_Body_Get_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Sets the linear stiffness of the given soft body. Higher values will result in a stiffer body, while lower
   --  values will increase the body's ability to bend. The value can be between 0.0 and 1.0 (inclusive).
   procedure Soft_Body_Set_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Stiffness  : Float);

   --  Returns the linear stiffness of the given soft body.
   function Soft_Body_Get_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Sets the shrinking factor of the given soft body.
   procedure Soft_Body_Set_Shrinking_Factor
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Shrinking_Factor : Float);

   --  Returns the shrinking factor of the given soft body.
   function Soft_Body_Get_Shrinking_Factor
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Sets the pressure coefficient of the given soft body. Simulates pressure build-up from inside this body.
   --  Higher values increase the strength of this effect.
   procedure Soft_Body_Set_Pressure_Coefficient
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Pressure_Coefficient : Float);

   --  Returns the pressure coefficient of the given soft body.
   function Soft_Body_Get_Pressure_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Sets the damping coefficient of the given soft body. Higher values will slow down the body more noticeably
   --  when forces are applied.
   procedure Soft_Body_Set_Damping_Coefficient
     (Self                : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value          : Godot.RID;
      Damping_Coefficient : Float);

   --  Returns the damping coefficient of the given soft body.
   function Soft_Body_Get_Damping_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Sets the drag coefficient of the given soft body. Higher values increase this body's air resistance.
   --  Note: This value is currently unused by Godot's default physics implementation.
   procedure Soft_Body_Set_Drag_Coefficient
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Drag_Coefficient : Float);

   --  Returns the drag coefficient of the given soft body.
   function Soft_Body_Get_Drag_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   --  Moves the given soft body point to a position in global coordinates.
   procedure Soft_Body_Move_Point
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value      : Godot.RID;
      Point_Index     : Integer;
      Global_Position : Godot.Vector3);

   --  Returns the current position of the given soft body point in global coordinates.
   function Soft_Body_Get_Point_Global_Position
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Godot.Vector3;

   --  Unpins all points of the given soft body.
   procedure Soft_Body_Remove_All_Pinned_Points
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID);

   --  Pins or unpins the given soft body point based on the value of Pin.
   --  Note: Pinning a point effectively makes it kinematic, preventing it from being affected by forces, but you
   --  can still move it using Soft_Body_Move_Point.
   procedure Soft_Body_Pin_Point
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Pin         : Boolean);

   --  Returns whether the given soft body point is pinned.
   function Soft_Body_Is_Point_Pinned
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Boolean;

   --  Applies an impulse to a point.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Soft_Body_Apply_Point_Impulse
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);

   --  Applies a force to a point. A force is time dependent and meant to be applied every physics update.
   procedure Soft_Body_Apply_Point_Force
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Force       : Godot.Vector3);

   --  Distributes and applies an impulse to all points.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Soft_Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

   --  Distributes and applies a force to all points. A force is time dependent and meant to be applied every
   --  physics update.
   procedure Soft_Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   function Joint_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Joint_Clear (Self : Godot.PhysicsServer3D.PhysicsServer3D; Joint : Godot.RID);

   procedure Joint_Make_Pin
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Local_A : Godot.Vector3;
      Body_B  : Godot.RID;
      Local_B : Godot.Vector3);

   --  Sets a pin joint parameter.
   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam;
      Value : Float);

   --  Gets a pin joint parameter.
   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam) return Float;

   --  Sets position of the joint in the local space of body a of the joint.
   procedure Pin_Joint_Set_Local_A
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_A : Godot.Vector3);

   --  Returns position of the joint in the local space of body a of the joint.
   function Pin_Joint_Get_Local_A
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Vector3;

   --  Sets position of the joint in the local space of body b of the joint.
   procedure Pin_Joint_Set_Local_B
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_B : Godot.Vector3);

   --  Returns position of the joint in the local space of body b of the joint.
   function Pin_Joint_Get_Local_B
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Vector3;

   procedure Joint_Make_Hinge
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Hinge_A : Godot.Transform3D;
      Body_B  : Godot.RID;
      Hinge_B : Godot.Transform3D);

   --  Sets a hinge joint parameter.
   procedure Hinge_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam;
      Value : Float);

   --  Gets a hinge joint parameter.
   function Hinge_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam) return Float;

   --  Sets a hinge joint flag.
   procedure Hinge_Joint_Set_Flag
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer3D.HingeJointFlag;
      Enabled : Boolean);

   --  Gets a hinge joint flag.
   function Hinge_Joint_Get_Flag
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Flag  : Godot.PhysicsServer3D.HingeJointFlag) return Boolean;

   procedure Joint_Make_Slider
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);

   --  Gets a slider joint parameter.
   procedure Slider_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam;
      Value : Float);

   --  Gets a slider joint parameter.
   function Slider_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam) return Float;

   procedure Joint_Make_Cone_Twist
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);

   --  Sets a cone twist joint parameter.
   procedure Cone_Twist_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam;
      Value : Float);

   --  Gets a cone twist joint parameter.
   function Cone_Twist_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam) return Float;

   --  Returns the type of the Joint3D.
   function Joint_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.PhysicsServer3D.JointType;

   --  Sets the priority value of the Joint3D.
   --  Note: Only supported when using GodotPhysics3D. This method has no effect when using Jolt Physics, as it
   --  does not support joint solver priority.
   procedure Joint_Set_Solver_Priority
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint    : Godot.RID;
      Priority : Integer);

   --  Gets the priority value of the Joint3D.
   --  Note: Only supported when using GodotPhysics3D. This method always returns 1 when using Jolt Physics, as
   --  it does not support joint solver priority.
   function Joint_Get_Solver_Priority
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Integer;

   --  Sets whether the bodies attached to the Joint3D will collide with each other.
   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Disable : Boolean);

   --  Returns whether the bodies attached to the Joint3D will collide with each other.
   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Boolean;

   --  Make the joint a generic six degrees of freedom (6DOF) joint. Use Generic_6dof_Joint_Set_Flag and
   --  Generic_6dof_Joint_Set_Param to set the joint's flags and parameters respectively.
   procedure Joint_Make_Generic_6dof
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);

   --  Sets the value of a given generic 6DOF joint parameter.
   procedure Generic_6dof_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
      Value : Float);

   --  Returns the value of a generic 6DOF joint parameter.
   function Generic_6dof_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam) return Float;

   --  Sets the value of a given generic 6DOF joint flag.
   procedure Generic_6dof_Joint_Set_Flag
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint  : Godot.RID;
      Axis   : Godot.Vector3_Axis;
      Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
      Enable : Boolean);

   --  Returns the value of a generic 6DOF joint flag.
   function Generic_6dof_Joint_Get_Flag
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag) return Boolean;

   --  Sets the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the
   --  desired orientation of body B relative to body A.
   --  Note: Only for Jolt backend. Other 3D physics backends may ignore this value.
   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint           : Godot.RID;
      Target_Rotation : Godot.Quaternion);

   --  Returns the target angular orientation of a generic 6DOF joint as a body-space quaternion describing the
   --  desired orientation of body B relative to body A.
   --  Note: Only for Jolt backend. Other 3D physics backends return the identity quaternion.
   function Generic_6dof_Joint_Get_Angular_Target_Rotation
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Quaternion;

   --  Destroys any of the objects created by PhysicsServer3D. If the RID passed is not one of the objects that
   --  can be created by PhysicsServer3D, an error will be sent to the console.
   procedure Free_Rid (Self : Godot.PhysicsServer3D.PhysicsServer3D; Rid_Value : Godot.RID);

   --  Activates or deactivates the 3D physics engine.
   procedure Set_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Active : Boolean);

   --  Returns the value of a physics engine state specified by Process_Info.
   function Get_Process_Info
     (Self         : Godot.PhysicsServer3D.PhysicsServer3D;
      Process_Info : Godot.PhysicsServer3D.ProcessInfo) return Integer;

   --  The methods above, called on the Singleton.
   function World_Boundary_Shape_Create return Godot.RID;
   function Separation_Ray_Shape_Create return Godot.RID;
   function Sphere_Shape_Create return Godot.RID;
   function Box_Shape_Create return Godot.RID;
   function Capsule_Shape_Create return Godot.RID;
   function Cylinder_Shape_Create return Godot.RID;
   function Convex_Polygon_Shape_Create return Godot.RID;
   function Concave_Polygon_Shape_Create return Godot.RID;
   function Heightmap_Shape_Create return Godot.RID;
   function Custom_Shape_Create return Godot.RID;
   procedure Shape_Set_Data (Shape : Godot.RID; Data : Godot.Variant);
   procedure Shape_Set_Margin (Shape : Godot.RID; Margin : Float);
   function Shape_Get_Type (Shape : Godot.RID) return Godot.PhysicsServer3D.ShapeType;
   function Shape_Get_Data (Shape : Godot.RID) return Godot.Variant;
   function Shape_Get_Margin (Shape : Godot.RID) return Float;
   function Space_Create return Godot.RID;
   procedure Space_Set_Active (Space : Godot.RID; Active : Boolean);
   function Space_Is_Active (Space : Godot.RID) return Boolean;
   procedure Space_Set_Param
     (Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter;
      Value : Float);
   function Space_Get_Param (Space : Godot.RID; Param : Godot.PhysicsServer3D.SpaceParameter) return Float;
   function Space_Get_Direct_State
     (Space : Godot.RID) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;
   function Area_Create return Godot.RID;
   procedure Area_Set_Space (Area : Godot.RID; Space : Godot.RID);
   function Area_Get_Space (Area : Godot.RID) return Godot.RID;
   procedure Area_Add_Shape
     (Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled  : Boolean := False);
   procedure Area_Set_Shape
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);
   procedure Area_Set_Shape_Transform
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform3D);
   procedure Area_Set_Shape_Disabled
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean);
   function Area_Get_Shape_Count (Area : Godot.RID) return Integer;
   function Area_Get_Shape (Area : Godot.RID; Shape_Idx : Integer) return Godot.RID;
   function Area_Get_Shape_Transform (Area : Godot.RID; Shape_Idx : Integer) return Godot.Transform3D;
   procedure Area_Remove_Shape (Area : Godot.RID; Shape_Idx : Integer);
   procedure Area_Clear_Shapes (Area : Godot.RID);
   procedure Area_Set_Collision_Layer (Area : Godot.RID; Layer : Interfaces.Unsigned_32);
   function Area_Get_Collision_Layer (Area : Godot.RID) return Interfaces.Unsigned_32;
   procedure Area_Set_Collision_Mask (Area : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Area_Get_Collision_Mask (Area : Godot.RID) return Interfaces.Unsigned_32;
   procedure Area_Set_Param
     (Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter;
      Value : Godot.Variant);
   procedure Area_Set_Transform (Area : Godot.RID; Transform : Godot.Transform3D);
   function Area_Get_Param (Area : Godot.RID; Param : Godot.PhysicsServer3D.AreaParameter) return Godot.Variant;
   function Area_Get_Transform (Area : Godot.RID) return Godot.Transform3D;
   procedure Area_Attach_Object_Instance_Id (Area : Godot.RID; Id : Interfaces.Unsigned_64);
   function Area_Get_Object_Instance_Id (Area : Godot.RID) return Interfaces.Unsigned_64;
   procedure Area_Set_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable);
   procedure Area_Set_Area_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable);
   procedure Area_Set_Monitorable (Area : Godot.RID; Monitorable : Boolean);
   procedure Area_Set_Ray_Pickable (Area : Godot.RID; Enable : Boolean);
   function Body_Create return Godot.RID;
   procedure Body_Set_Space (Body_Value : Godot.RID; Space : Godot.RID);
   function Body_Get_Space (Body_Value : Godot.RID) return Godot.RID;
   procedure Body_Set_Mode (Body_Value : Godot.RID; Mode : Godot.PhysicsServer3D.BodyMode);
   function Body_Get_Mode (Body_Value : Godot.RID) return Godot.PhysicsServer3D.BodyMode;
   procedure Body_Set_Collision_Layer (Body_Value : Godot.RID; Layer : Interfaces.Unsigned_32);
   function Body_Get_Collision_Layer (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Body_Set_Collision_Mask (Body_Value : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Body_Get_Collision_Mask (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Body_Set_Collision_Priority (Body_Value : Godot.RID; Priority : Float);
   function Body_Get_Collision_Priority (Body_Value : Godot.RID) return Float;
   procedure Body_Add_Shape
     (Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled   : Boolean := False);
   procedure Body_Set_Shape
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);
   procedure Body_Set_Shape_Transform
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform3D);
   procedure Body_Set_Shape_Disabled
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean);
   function Body_Get_Shape_Count (Body_Value : Godot.RID) return Integer;
   function Body_Get_Shape (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.RID;
   function Body_Get_Shape_Transform (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.Transform3D;
   procedure Body_Remove_Shape (Body_Value : Godot.RID; Shape_Idx : Integer);
   procedure Body_Clear_Shapes (Body_Value : Godot.RID);
   procedure Body_Attach_Object_Instance_Id (Body_Value : Godot.RID; Id : Interfaces.Unsigned_64);
   function Body_Get_Object_Instance_Id (Body_Value : Godot.RID) return Interfaces.Unsigned_64;
   procedure Body_Set_Enable_Continuous_Collision_Detection (Body_Value : Godot.RID; Enable : Boolean);
   function Body_Is_Continuous_Collision_Detection_Enabled (Body_Value : Godot.RID) return Boolean;
   procedure Body_Set_Param
     (Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter;
      Value      : Godot.Variant);
   function Body_Get_Param (Body_Value : Godot.RID; Param : Godot.PhysicsServer3D.BodyParameter) return Godot.Variant;
   procedure Body_Reset_Mass_Properties (Body_Value : Godot.RID);
   procedure Body_Set_State
     (Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState;
      Value      : Godot.Variant);
   function Body_Get_State (Body_Value : Godot.RID; State : Godot.PhysicsServer3D.BodyState) return Godot.Variant;
   procedure Body_Apply_Central_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3);
   procedure Body_Apply_Impulse
     (Body_Value : Godot.RID;
      Impulse    : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));
   procedure Body_Apply_Torque_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3);
   procedure Body_Apply_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3);
   procedure Body_Apply_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));
   procedure Body_Apply_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3);
   procedure Body_Add_Constant_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3);
   procedure Body_Add_Constant_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));
   procedure Body_Add_Constant_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3);
   procedure Body_Set_Constant_Force (Body_Value : Godot.RID; Force : Godot.Vector3);
   function Body_Get_Constant_Force (Body_Value : Godot.RID) return Godot.Vector3;
   procedure Body_Set_Constant_Torque (Body_Value : Godot.RID; Torque : Godot.Vector3);
   function Body_Get_Constant_Torque (Body_Value : Godot.RID) return Godot.Vector3;
   procedure Body_Set_Axis_Velocity (Body_Value : Godot.RID; Axis_Velocity : Godot.Vector3);
   procedure Body_Set_Axis_Lock
     (Body_Value : Godot.RID;
      Axis       : Godot.PhysicsServer3D.BodyAxis;
      Lock       : Boolean);
   function Body_Is_Axis_Locked (Body_Value : Godot.RID; Axis : Godot.PhysicsServer3D.BodyAxis) return Boolean;
   procedure Body_Add_Collision_Exception (Body_Value : Godot.RID; Excepted_Body : Godot.RID);
   procedure Body_Remove_Collision_Exception (Body_Value : Godot.RID; Excepted_Body : Godot.RID);
   procedure Body_Set_Max_Contacts_Reported (Body_Value : Godot.RID; Amount : Integer);
   function Body_Get_Max_Contacts_Reported (Body_Value : Godot.RID) return Integer;
   procedure Body_Set_Omit_Force_Integration (Body_Value : Godot.RID; Enable : Boolean);
   function Body_Is_Omitting_Force_Integration (Body_Value : Godot.RID) return Boolean;
   procedure Body_Set_State_Sync_Callback (Body_Value : Godot.RID; Callable_Value : Godot.Callable);
   procedure Body_Set_Force_Integration_Callback
     (Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL);
   procedure Body_Set_Ray_Pickable (Body_Value : Godot.RID; Enable : Boolean);
   function Body_Test_Motion
     (Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class;
      Result_Value : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D'Class) return Boolean;
   function Body_Test_Motion
     (Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters3D.PhysicsTestMotionParameters3D'Class) return Boolean;
   function Body_Get_Direct_State
     (Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class;
   function Soft_Body_Create return Godot.RID;
   procedure Soft_Body_Update_Rendering_Server
     (Body_Value               : Godot.RID;
      Rendering_Server_Handler :
          Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class);
   procedure Soft_Body_Set_Space (Body_Value : Godot.RID; Space : Godot.RID);
   function Soft_Body_Get_Space (Body_Value : Godot.RID) return Godot.RID;
   procedure Soft_Body_Set_Mesh (Body_Value : Godot.RID; Mesh : Godot.RID);
   function Soft_Body_Get_Bounds (Body_Value : Godot.RID) return Godot.AABB;
   procedure Soft_Body_Set_Collision_Layer (Body_Value : Godot.RID; Layer : Interfaces.Unsigned_32);
   function Soft_Body_Get_Collision_Layer (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Soft_Body_Set_Collision_Mask (Body_Value : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Soft_Body_Get_Collision_Mask (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Soft_Body_Add_Collision_Exception (Body_Value : Godot.RID; Body_B : Godot.RID);
   procedure Soft_Body_Remove_Collision_Exception (Body_Value : Godot.RID; Body_B : Godot.RID);
   procedure Soft_Body_Set_State
     (Body_Value    : Godot.RID;
      State         : Godot.PhysicsServer3D.BodyState;
      Variant_Value : Godot.Variant);
   function Soft_Body_Get_State
     (Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant;
   procedure Soft_Body_Set_Transform (Body_Value : Godot.RID; Transform : Godot.Transform3D);
   procedure Soft_Body_Set_Ray_Pickable (Body_Value : Godot.RID; Enable : Boolean);
   procedure Soft_Body_Set_Simulation_Precision (Body_Value : Godot.RID; Simulation_Precision : Integer);
   function Soft_Body_Get_Simulation_Precision (Body_Value : Godot.RID) return Integer;
   procedure Soft_Body_Set_Total_Mass (Body_Value : Godot.RID; Total_Mass : Float);
   function Soft_Body_Get_Total_Mass (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Set_Linear_Stiffness (Body_Value : Godot.RID; Stiffness : Float);
   function Soft_Body_Get_Linear_Stiffness (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Set_Shrinking_Factor (Body_Value : Godot.RID; Shrinking_Factor : Float);
   function Soft_Body_Get_Shrinking_Factor (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Set_Pressure_Coefficient (Body_Value : Godot.RID; Pressure_Coefficient : Float);
   function Soft_Body_Get_Pressure_Coefficient (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Set_Damping_Coefficient (Body_Value : Godot.RID; Damping_Coefficient : Float);
   function Soft_Body_Get_Damping_Coefficient (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Set_Drag_Coefficient (Body_Value : Godot.RID; Drag_Coefficient : Float);
   function Soft_Body_Get_Drag_Coefficient (Body_Value : Godot.RID) return Float;
   procedure Soft_Body_Move_Point
     (Body_Value      : Godot.RID;
      Point_Index     : Integer;
      Global_Position : Godot.Vector3);
   function Soft_Body_Get_Point_Global_Position (Body_Value : Godot.RID; Point_Index : Integer) return Godot.Vector3;
   procedure Soft_Body_Remove_All_Pinned_Points (Body_Value : Godot.RID);
   procedure Soft_Body_Pin_Point
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Pin         : Boolean);
   function Soft_Body_Is_Point_Pinned (Body_Value : Godot.RID; Point_Index : Integer) return Boolean;
   procedure Soft_Body_Apply_Point_Impulse
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);
   procedure Soft_Body_Apply_Point_Force
     (Body_Value  : Godot.RID;
      Point_Index : Integer;
      Force       : Godot.Vector3);
   procedure Soft_Body_Apply_Central_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector3);
   procedure Soft_Body_Apply_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector3);
   function Joint_Create return Godot.RID;
   procedure Joint_Clear (Joint : Godot.RID);
   procedure Joint_Make_Pin
     (Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Local_A : Godot.Vector3;
      Body_B  : Godot.RID;
      Local_B : Godot.Vector3);
   procedure Pin_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam;
      Value : Float);
   function Pin_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.PinJointParam) return Float;
   procedure Pin_Joint_Set_Local_A (Joint : Godot.RID; Local_A : Godot.Vector3);
   function Pin_Joint_Get_Local_A (Joint : Godot.RID) return Godot.Vector3;
   procedure Pin_Joint_Set_Local_B (Joint : Godot.RID; Local_B : Godot.Vector3);
   function Pin_Joint_Get_Local_B (Joint : Godot.RID) return Godot.Vector3;
   procedure Joint_Make_Hinge
     (Joint   : Godot.RID;
      Body_A  : Godot.RID;
      Hinge_A : Godot.Transform3D;
      Body_B  : Godot.RID;
      Hinge_B : Godot.Transform3D);
   procedure Hinge_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam;
      Value : Float);
   function Hinge_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.HingeJointParam) return Float;
   procedure Hinge_Joint_Set_Flag
     (Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer3D.HingeJointFlag;
      Enabled : Boolean);
   function Hinge_Joint_Get_Flag (Joint : Godot.RID; Flag : Godot.PhysicsServer3D.HingeJointFlag) return Boolean;
   procedure Joint_Make_Slider
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);
   procedure Slider_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam;
      Value : Float);
   function Slider_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer3D.SliderJointParam) return Float;
   procedure Joint_Make_Cone_Twist
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);
   procedure Cone_Twist_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam;
      Value : Float);
   function Cone_Twist_Joint_Get_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam) return Float;
   function Joint_Get_Type (Joint : Godot.RID) return Godot.PhysicsServer3D.JointType;
   procedure Joint_Set_Solver_Priority (Joint : Godot.RID; Priority : Integer);
   function Joint_Get_Solver_Priority (Joint : Godot.RID) return Integer;
   procedure Joint_Disable_Collisions_Between_Bodies (Joint : Godot.RID; Disable : Boolean);
   function Joint_Is_Disabled_Collisions_Between_Bodies (Joint : Godot.RID) return Boolean;
   procedure Joint_Make_Generic_6dof
     (Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);
   procedure Generic_6dof_Joint_Set_Param
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
      Value : Float);
   function Generic_6dof_Joint_Get_Param
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam) return Float;
   procedure Generic_6dof_Joint_Set_Flag
     (Joint  : Godot.RID;
      Axis   : Godot.Vector3_Axis;
      Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
      Enable : Boolean);
   function Generic_6dof_Joint_Get_Flag
     (Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag) return Boolean;
   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation (Joint : Godot.RID; Target_Rotation : Godot.Quaternion);
   function Generic_6dof_Joint_Get_Angular_Target_Rotation (Joint : Godot.RID) return Godot.Quaternion;
   procedure Free_Rid (Rid_Value : Godot.RID);
   procedure Set_Active (Active : Boolean);
   function Get_Process_Info (Process_Info : Godot.PhysicsServer3D.ProcessInfo) return Integer;

   --  Make Extended, an Ada type derived from PhysicsServer3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsServer3D.PhysicsServer3D with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PhysicsServer3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicsServer3D;
