--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsDirectSpaceState2D;
limited with Godot.PhysicsTestMotionParameters2D;
limited with Godot.PhysicsTestMotionResult2D;

package Godot.PhysicsServer2D is

   --  A server interface for low-level 2D physics access.
   --
   --  PhysicsServer2D is the server responsible for all 2D physics. It can directly create and manipulate all
   --  physics objects:
   --  - A space is a self-contained world for a physics simulation. It contains bodies, areas, and joints. Its
   --  state can be queried for collision and intersection information, and several parameters of the simulation
   --  can be modified.
   --  - A shape is a geometric shape such as a circle, a rectangle, a capsule, or a polygon. It can be used for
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
   --  Physics objects in PhysicsServer2D may be created and manipulated independently; they do not have to be
   --  tied to nodes in the scene tree.
   --  Note: All the 2D physics nodes use the physics server internally. Adding a physics node to the scene tree
   --  will cause a corresponding physics object to be created in the physics server. A rigid body node registers
   --  a callback that updates the node's transform with the transform of the respective body object in the
   --  physics server (every physics update). An area node registers a callback to inform the area node about
   --  overlaps with the respective area object in the physics server. The raycast node queries the direct state
   --  of the relevant space in the physics server.
   type PhysicsServer2D is new Godot.Object.Object with null record;

   type SpaceParameter is
      --  Constant to set/get the maximum distance a pair of bodies has to move before their collision status
      --  has to be recalculated. The default value of this parameter is
      --  ProjectSettings.physics/2d/solver/contact_recycle_radius.
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS,
      --  Constant to set/get the maximum distance a shape can be from another before they are considered
      --  separated and the contact is discarded. The default value of this parameter is
      --  ProjectSettings.physics/2d/solver/contact_max_separation.
      SPACE_PARAM_CONTACT_MAX_SEPARATION,
      --  Constant to set/get the maximum distance a shape can penetrate another shape before it is considered
      --  a collision. The default value of this parameter is
      --  ProjectSettings.physics/2d/solver/contact_max_allowed_penetration.
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION,
      --  Constant to set/get the default solver bias for all physics contacts. A solver bias is a factor
      --  controlling how much two objects "rebound", after overlapping, to avoid leaving them in that state
      --  because of numerical imprecision. The default value of this parameter is
      --  ProjectSettings.physics/2d/solver/default_contact_bias.
      SPACE_PARAM_CONTACT_DEFAULT_BIAS,
      --  Constant to set/get the threshold linear velocity of activity. A body marked as potentially inactive
      --  for both linear and angular velocity will be put to sleep after the time given. The default value of
      --  this parameter is ProjectSettings.physics/2d/sleep_threshold_linear.
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD,
      --  Constant to set/get the threshold angular velocity of activity. A body marked as potentially
      --  inactive for both linear and angular velocity will be put to sleep after the time given. The default
      --  value of this parameter is ProjectSettings.physics/2d/sleep_threshold_angular.
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD,
      --  Constant to set/get the maximum time of activity. A body marked as potentially inactive for both
      --  linear and angular velocity will be put to sleep after this time. The default value of this
      --  parameter is ProjectSettings.physics/2d/time_before_sleep.
      SPACE_PARAM_BODY_TIME_TO_SLEEP,
      --  Constant to set/get the default solver bias for all physics constraints. A solver bias is a factor
      --  controlling how much two objects "rebound", after violating a constraint, to avoid leaving them in
      --  that state because of numerical imprecision. The default value of this parameter is
      --  ProjectSettings.physics/2d/solver/default_constraint_bias.
      SPACE_PARAM_CONSTRAINT_DEFAULT_BIAS,
      --  Constant to set/get the number of solver iterations for all contacts and constraints. The greater
      --  the number of iterations, the more accurate the collisions will be. However, a greater number of
      --  iterations requires more CPU power, which can decrease performance. The default value of this
      --  parameter is ProjectSettings.physics/2d/solver/solver_iterations.
      SPACE_PARAM_SOLVER_ITERATIONS);
   for SpaceParameter use
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS => 0,
      SPACE_PARAM_CONTACT_MAX_SEPARATION => 1,
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION => 2,
      SPACE_PARAM_CONTACT_DEFAULT_BIAS => 3,
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD => 4,
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD => 5,
      SPACE_PARAM_BODY_TIME_TO_SLEEP => 6,
      SPACE_PARAM_CONSTRAINT_DEFAULT_BIAS => 7,
      SPACE_PARAM_SOLVER_ITERATIONS => 8);
   for SpaceParameter'Size use 64;

   type ShapeType is
      --  This is the constant for creating world boundary shapes. A world boundary shape is an infinite line
      --  with an origin point, and a normal. Thus, it can be used for front/behind checks.
     (SHAPE_WORLD_BOUNDARY,
      --  This is the constant for creating separation ray shapes. A separation ray is defined by a length and
      --  separates itself from what is touching its far endpoint. Useful for character controllers.
      SHAPE_SEPARATION_RAY,
      --  This is the constant for creating segment shapes. A segment shape is a finite line from a point A to
      --  a point B. It can be checked for intersections.
      SHAPE_SEGMENT,
      --  This is the constant for creating circle shapes. A circle shape only has a radius. It can be used
      --  for intersections and inside/outside checks.
      SHAPE_CIRCLE,
      --  This is the constant for creating rectangle shapes. A rectangle shape is defined by a width and a
      --  height. It can be used for intersections and inside/outside checks.
      SHAPE_RECTANGLE,
      --  This is the constant for creating capsule shapes. A capsule shape is defined by a radius and a
      --  length. It can be used for intersections and inside/outside checks.
      SHAPE_CAPSULE,
      --  This is the constant for creating convex polygon shapes. A polygon is defined by a list of points.
      --  It can be used for intersections and inside/outside checks.
      SHAPE_CONVEX_POLYGON,
      --  This is the constant for creating concave polygon shapes. A polygon is defined by a list of points.
      --  It can be used for intersections checks, but not for inside/outside checks.
      SHAPE_CONCAVE_POLYGON,
      --  This constant is used internally by the engine. Any attempt to create this kind of shape results in
      --  an error.
      SHAPE_CUSTOM);
   for ShapeType use
     (SHAPE_WORLD_BOUNDARY => 0,
      SHAPE_SEPARATION_RAY => 1,
      SHAPE_SEGMENT => 2,
      SHAPE_CIRCLE => 3,
      SHAPE_RECTANGLE => 4,
      SHAPE_CAPSULE => 5,
      SHAPE_CONVEX_POLYGON => 6,
      SHAPE_CONCAVE_POLYGON => 7,
      SHAPE_CUSTOM => 8);
   for ShapeType'Size use 64;

   type AreaParameter is
      --  Constant to set/get gravity override mode in an area. See AreaSpaceOverrideMode for possible values.
      --  The default value of this parameter is AREA_SPACE_OVERRIDE_DISABLED.
     (AREA_PARAM_GRAVITY_OVERRIDE_MODE,
      --  Constant to set/get gravity strength in an area. The default value of this parameter is 9.80665.
      AREA_PARAM_GRAVITY,
      --  Constant to set/get gravity vector/center in an area. The default value of this parameter is
      --  Vector2(0, -1).
      AREA_PARAM_GRAVITY_VECTOR,
      --  Constant to set/get whether the gravity vector of an area is a direction, or a center point. The
      --  default value of this parameter is false.
      AREA_PARAM_GRAVITY_IS_POINT,
      --  Constant to set/get the distance at which the gravity strength is equal to the gravity controlled by
      --  AREA_PARAM_GRAVITY. For example, on a planet 100 pixels in radius with a surface gravity of 4.0
      --  px/s2, set the gravity to 4.0 and the unit distance to 100.0. The gravity will have falloff
      --  according to the inverse square law, so in the example, at 200 pixels from the center the gravity
      --  will be 1.0 px/s2 (twice the distance, 1/4th the gravity), at 50 pixels it will be 16.0 px/s2 (half
      --  the distance, 4x the gravity), and so on.
      --  The above is true only when the unit distance is a positive number. When the unit distance is set to
      --  0.0, the gravity will be constant regardless of distance. The default value of this parameter is
      --  0.0.
      AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE,
      --  Constant to set/get linear damping override mode in an area. See AreaSpaceOverrideMode for possible
      --  values. The default value of this parameter is AREA_SPACE_OVERRIDE_DISABLED.
      AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE,
      --  Constant to set/get the linear damping factor of an area. The default value of this parameter is
      --  0.1.
      AREA_PARAM_LINEAR_DAMP,
      --  Constant to set/get angular damping override mode in an area. See AreaSpaceOverrideMode for possible
      --  values. The default value of this parameter is AREA_SPACE_OVERRIDE_DISABLED.
      AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE,
      --  Constant to set/get the angular damping factor of an area. The default value of this parameter is
      --  1.0.
      AREA_PARAM_ANGULAR_DAMP,
      --  Constant to set/get the priority (order of processing) of an area. The default value of this
      --  parameter is 0.
      AREA_PARAM_PRIORITY);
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
      AREA_PARAM_PRIORITY => 9);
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
      --  Constant to set/get a body's bounce factor. The default value of this parameter is 0.0.
     (BODY_PARAM_BOUNCE,
      --  Constant to set/get a body's friction. The default value of this parameter is 1.0.
      BODY_PARAM_FRICTION,
      --  Constant to set/get a body's mass. The default value of this parameter is 1.0. If the body's mode is
      --  set to BODY_MODE_RIGID, then setting this parameter will have the following additional effects:
      --  - If the parameter BODY_PARAM_CENTER_OF_MASS has never been set explicitly, then the value of that
      --  parameter will be recalculated based on the body's shapes.
      --  - If the parameter BODY_PARAM_INERTIA is set to a value <= 0.0, then the value of that parameter
      --  will be recalculated based on the body's shapes, mass, and center of mass.
      BODY_PARAM_MASS,
      --  Constant to set/get a body's inertia. The default value of this parameter is 0.0. If the body's
      --  inertia is set to a value <= 0.0, then the inertia will be recalculated based on the body's shapes,
      --  mass, and center of mass.
      BODY_PARAM_INERTIA,
      --  Constant to set/get a body's center of mass position in the body's local coordinate system. The
      --  default value of this parameter is Vector2(0, 0). If this parameter is never set explicitly, then it
      --  is recalculated based on the body's shapes when setting the parameter BODY_PARAM_MASS or when
      --  calling Body_Set_Space.
      BODY_PARAM_CENTER_OF_MASS,
      --  Constant to set/get a body's gravity multiplier. The default value of this parameter is 1.0.
      BODY_PARAM_GRAVITY_SCALE,
      --  Constant to set/get a body's linear damping mode. See BodyDampMode for possible values. The default
      --  value of this parameter is BODY_DAMP_MODE_COMBINE.
      BODY_PARAM_LINEAR_DAMP_MODE,
      --  Constant to set/get a body's angular damping mode. See BodyDampMode for possible values. The default
      --  value of this parameter is BODY_DAMP_MODE_COMBINE.
      BODY_PARAM_ANGULAR_DAMP_MODE,
      --  Constant to set/get a body's linear damping factor. The default value of this parameter is 0.0.
      BODY_PARAM_LINEAR_DAMP,
      --  Constant to set/get a body's angular damping factor. The default value of this parameter is 0.0.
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

   type JointType is
      --  Constant to create pin joints.
     (JOINT_TYPE_PIN,
      --  Constant to create groove joints.
      JOINT_TYPE_GROOVE,
      --  Constant to create damped spring joints.
      JOINT_TYPE_DAMPED_SPRING,
      --  Represents the size of the JointType enum.
      JOINT_TYPE_MAX);
   for JointType use
     (JOINT_TYPE_PIN => 0,
      JOINT_TYPE_GROOVE => 1,
      JOINT_TYPE_DAMPED_SPRING => 2,
      JOINT_TYPE_MAX => 3);
   for JointType'Size use 64;

   type JointParam is
      --  Constant to set/get how fast the joint pulls the bodies back to satisfy the joint constraint. The
      --  lower the value, the more the two bodies can pull on the joint. The default value of this parameter
      --  is 0.0.
      --  Note: In Godot Physics, this parameter is only used for pin joints and groove joints.
     (JOINT_PARAM_BIAS,
      --  Constant to set/get the maximum speed with which the joint can apply corrections. The default value
      --  of this parameter is 3.40282e+38.
      --  Note: In Godot Physics, this parameter is only used for groove joints.
      JOINT_PARAM_MAX_BIAS,
      --  Constant to set/get the maximum force that the joint can use to act on the two bodies. The default
      --  value of this parameter is 3.40282e+38.
      --  Note: In Godot Physics, this parameter is only used for groove joints.
      JOINT_PARAM_MAX_FORCE);
   for JointParam use
     (JOINT_PARAM_BIAS => 0,
      JOINT_PARAM_MAX_BIAS => 1,
      JOINT_PARAM_MAX_FORCE => 2);
   for JointParam'Size use 64;

   type PinJointParam is
      --  Constant to set/get a how much the bond of the pin joint can flex. The default value of this
      --  parameter is 0.0.
     (PIN_JOINT_SOFTNESS,
      --  The maximum rotation around the pin.
      PIN_JOINT_LIMIT_UPPER,
      --  The minimum rotation around the pin.
      PIN_JOINT_LIMIT_LOWER,
      --  Target speed for the motor. In radians per second.
      PIN_JOINT_MOTOR_TARGET_VELOCITY);
   for PinJointParam use
     (PIN_JOINT_SOFTNESS => 0,
      PIN_JOINT_LIMIT_UPPER => 1,
      PIN_JOINT_LIMIT_LOWER => 2,
      PIN_JOINT_MOTOR_TARGET_VELOCITY => 3);
   for PinJointParam'Size use 64;

   type PinJointFlag is
      --  If true, the pin has a maximum and a minimum rotation.
     (PIN_JOINT_FLAG_ANGULAR_LIMIT_ENABLED,
      --  If true, a motor turns the pin.
      PIN_JOINT_FLAG_MOTOR_ENABLED);
   for PinJointFlag use
     (PIN_JOINT_FLAG_ANGULAR_LIMIT_ENABLED => 0,
      PIN_JOINT_FLAG_MOTOR_ENABLED => 1);
   for PinJointFlag'Size use 64;

   type DampedSpringParam is
      --  Sets the resting length of the spring joint. The joint will always try to go to back this length
      --  when pulled apart. The default value of this parameter is the distance between the joint's anchor
      --  points.
     (DAMPED_SPRING_REST_LENGTH,
      --  Sets the stiffness of the spring joint. The joint applies a force equal to the stiffness times the
      --  distance from its resting length. The default value of this parameter is 20.0.
      DAMPED_SPRING_STIFFNESS,
      --  Sets the damping ratio of the spring joint. A value of 0 indicates an undamped spring, while 1
      --  causes the system to reach equilibrium as fast as possible (critical damping). The default value of
      --  this parameter is 1.5.
      DAMPED_SPRING_DAMPING);
   for DampedSpringParam use
     (DAMPED_SPRING_REST_LENGTH => 0,
      DAMPED_SPRING_STIFFNESS => 1,
      DAMPED_SPRING_DAMPING => 2);
   for DampedSpringParam'Size use 64;

   type CCDMode is
      --  Disables continuous collision detection. This is the fastest way to detect body collisions, but it
      --  can miss small and/or fast-moving objects.
     (CCD_MODE_DISABLED,
      --  Enables continuous collision detection by raycasting. It is faster than shapecasting, but less
      --  precise.
      CCD_MODE_CAST_RAY,
      --  Enables continuous collision detection by shapecasting. It is the slowest CCD method, and the most
      --  precise.
      CCD_MODE_CAST_SHAPE);
   for CCDMode use
     (CCD_MODE_DISABLED => 0,
      CCD_MODE_CAST_RAY => 1,
      CCD_MODE_CAST_SHAPE => 2);
   for CCDMode'Size use 64;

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

   --  The engine's one instance of this class.
   function Singleton return PhysicsServer2D;

   --  Creates a 2D world boundary shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the shape's normal direction and distance properties.
   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D separation ray shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the shape's length and slide_on_slope properties.
   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D segment shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the segment's start and end points.
   function Segment_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D circle shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the circle's radius.
   function Circle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D rectangle shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the rectangle's half-extents.
   function Rectangle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D capsule shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the capsule's height and radius.
   function Capsule_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D convex polygon shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the convex polygon's points.
   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Creates a 2D concave polygon shape in the physics server, and returns the RID that identifies it. Use
   --  Shape_Set_Data to set the concave polygon's segments.
   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Sets the shape data that defines the configuration of the shape. The Data to be passed depends on the
   --  shape's type (see Shape_Get_Type):
   --  - SHAPE_WORLD_BOUNDARY: an array of length two containing a Vector2 normal direction and a float distance
   --  d,
   --  - SHAPE_SEPARATION_RAY: a dictionary containing the key length with a float value and the key
   --  slide_on_slope with a bool value,
   --  - SHAPE_SEGMENT: a Rect2 rect containing the first point of the segment in rect.position and the second
   --  point of the segment in rect.size,
   --  - SHAPE_CIRCLE: a float radius,
   --  - SHAPE_RECTANGLE: a Vector2 half_extents,
   --  - SHAPE_CAPSULE: an array of length two (or a Vector2) containing a float height and a float radius,
   --  - SHAPE_CONVEX_POLYGON: either a PackedVector2Array of points defining a convex polygon in
   --  counterclockwise order (the clockwise outward normal of each segment formed by consecutive points is
   --  calculated internally), or a PackedFloat32Array of length divisible by four so that every 4-tuple of
   --  floats contains the coordinates of a point followed by the coordinates of the clockwise outward normal
   --  vector to the segment between the current point and the next point,
   --  - SHAPE_CONCAVE_POLYGON: a PackedVector2Array of length divisible by two (each pair of points forms one
   --  segment).
   --  Warning: In the case of SHAPE_CONVEX_POLYGON, this method does not check if the points supplied actually
   --  form a convex polygon (unlike the CollisionPolygon2D.polygon property).
   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID;
      Data  : Godot.Variant);

   --  Returns the shape's type.
   function Shape_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID) return Godot.PhysicsServer2D.ShapeType;

   --  Returns the shape data that defines the configuration of the shape, such as the half-extents of a
   --  rectangle or the segments of a concave shape. See Shape_Set_Data for the precise format of this data in
   --  each case.
   function Shape_Get_Data (Self : Godot.PhysicsServer2D.PhysicsServer2D; Shape : Godot.RID) return Godot.Variant;

   --  Creates a 2D space in the physics server, and returns the RID that identifies it. A space contains bodies
   --  and areas, and controls the stepping of the physics simulation of the objects in it.
   function Space_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Activates or deactivates the space. If Active is false, then the physics server will not do anything with
   --  this space in its physics step.
   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Space  : Godot.RID;
      Active : Boolean);

   --  Returns true if the space is active.
   function Space_Is_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Space : Godot.RID) return Boolean;

   --  Sets the value of the given space parameter.
   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter;
      Value : Float);

   --  Returns the value of the given space parameter.
   function Space_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter) return Float;

   --  Returns the state of a space, a PhysicsDirectSpaceState2D. This object can be used for
   --  collision/intersection queries.
   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;

   --  Creates a 2D area object in the physics server, and returns the RID that identifies it. The default
   --  settings for the created area include a collision layer and mask set to 1, and monitorable set to false.
   --  Use Area_Add_Shape to add shapes to it, use Area_Set_Transform to set its transform, and use
   --  Area_Set_Space to add the area to a space. If you want the area to be detectable use Area_Set_Monitorable.
   function Area_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Adds the area to the given space, after removing the area from the previously assigned space (if any).
   --  Note: To remove an area from a space without immediately adding it back elsewhere, use
   --  PhysicsServer2D.area_set_space(area, RID()).
   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Space : Godot.RID);

   --  Returns the RID of the space assigned to the area. Returns an empty RID if no space is assigned.
   function Area_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Godot.RID;

   --  Adds a shape to the area, with the given local transform. The shape (together with its Transform and
   --  Disabled properties) is added to an array of shapes, and the shapes of an area are usually referenced by
   --  their index in this array.
   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled  : Boolean := False);

   --  Replaces the area's shape at the given index by another shape, while not affecting the transform and
   --  disabled properties at the same index.
   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);

   --  Sets the local transform matrix of the area's shape with the given index.
   procedure Area_Set_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform2D);

   --  Sets the disabled property of the area's shape with the given index. If Disabled is true, then the shape
   --  will not detect any other shapes entering or exiting it.
   procedure Area_Set_Shape_Disabled
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean);

   --  Returns the number of shapes added to the area.
   function Area_Get_Shape_Count (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Integer;

   --  Returns the RID of the shape with the given index in the area's array of shapes.
   function Area_Get_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID;

   --  Returns the local transform matrix of the shape with the given index in the area's array of shapes.
   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform2D;

   --  Removes the shape with the given index from the area's array of shapes. The shape itself is not deleted,
   --  so it can continue to be used elsewhere or added back later. As a result of this operation, the area's
   --  shapes which used to have indices higher than Shape_Idx will have their index decreased by one.
   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer);

   --  Removes all shapes from the area. This does not delete the shapes themselves, so they can continue to be
   --  used elsewhere or added back later.
   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID);

   --  Assigns the area to one or many physics layers, via a bitmask.
   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers the area belongs to, as a bitmask.
   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets which physics layers the area will monitor, via a bitmask.
   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers the area can contact with, as a bitmask.
   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the value of the given area parameter.
   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter;
      Value : Godot.Variant);

   --  Sets the transform matrix of the area.
   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Transform : Godot.Transform2D);

   --  Returns the value of the given area parameter.
   function Area_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter) return Godot.Variant;

   --  Returns the transform matrix of the area.
   function Area_Get_Transform
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Godot.Transform2D;

   --  Attaches the ObjectID of an Object to the area. Use Object.Get_Instance_Id to get the ObjectID of a
   --  CollisionObject2D.
   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   --  Returns the ObjectID attached to the area. Use @GlobalScope.Instance_From_Id to retrieve an Object from a
   --  nonzero ObjectID.
   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_64;

   --  Attaches the ObjectID of a canvas to the area. Use Object.Get_Instance_Id to get the ObjectID of a
   --  CanvasLayer.
   procedure Area_Attach_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   --  Returns the ObjectID of the canvas attached to the area. Use @GlobalScope.Instance_From_Id to retrieve a
   --  CanvasLayer from a nonzero ObjectID.
   function Area_Get_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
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
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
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
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   --  Sets whether the area is monitorable or not. If Monitorable is true, the area monitoring callback of other
   --  areas will be called when this area enters or exits them.
   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer2D.PhysicsServer2D;
      Area        : Godot.RID;
      Monitorable : Boolean);

   --  Creates a 2D body object in the physics server, and returns the RID that identifies it. The default
   --  settings for the created area include a collision layer and mask set to 1, and body mode set to
   --  BODY_MODE_RIGID.
   --  Use Body_Add_Shape to add shapes to it, use Body_Set_State to set its transform, and use Body_Set_Space to
   --  add the body to a space.
   function Body_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Adds the body to the given space, after removing the body from the previously assigned space (if any). If
   --  the body's mode is set to BODY_MODE_RIGID, then adding the body to a space will have the following
   --  additional effects:
   --  - If the parameter BODY_PARAM_CENTER_OF_MASS has never been set explicitly, then the value of that
   --  parameter will be recalculated based on the body's shapes.
   --  - If the parameter BODY_PARAM_INERTIA is set to a value <= 0.0, then the value of that parameter will be
   --  recalculated based on the body's shapes, mass, and center of mass.
   --  Note: To remove a body from a space without immediately adding it back elsewhere, use
   --  PhysicsServer2D.body_set_space(body, RID()).
   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   --  Returns the RID of the space assigned to the body. Returns an empty RID if no space is assigned.
   function Body_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID) return Godot.RID;

   --  Sets the body's mode.
   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.BodyMode);

   --  Returns the body's mode.
   function Body_Get_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.BodyMode;

   --  Adds a shape to the area, with the given local transform. The shape (together with its Transform and
   --  Disabled properties) is added to an array of shapes, and the shapes of a body are usually referenced by
   --  their index in this array.
   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled   : Boolean := False);

   --  Replaces the body's shape at the given index by another shape, while not affecting the transform,
   --  disabled, and one-way collision properties at the same index.
   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);

   --  Sets the local transform matrix of the body's shape with the given index.
   procedure Body_Set_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform2D);

   --  Returns the number of shapes added to the body.
   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer;

   --  Returns the RID of the shape with the given index in the body's array of shapes.
   function Body_Get_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID;

   --  Returns the local transform matrix of the shape with the given index in the area's array of shapes.
   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform2D;

   --  Removes the shape with the given index from the body's array of shapes. The shape itself is not deleted,
   --  so it can continue to be used elsewhere or added back later. As a result of this operation, the body's
   --  shapes which used to have indices higher than Shape_Idx will have their index decreased by one.
   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer);

   --  Removes all shapes from the body. This does not delete the shapes themselves, so they can continue to be
   --  used elsewhere or added back later.
   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID);

   --  Sets the disabled property of the body's shape with the given index. If Disabled is true, then the shape
   --  will be ignored in all collision detection.
   procedure Body_Set_Shape_Disabled
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean);

   --  Sets the one-way collision properties of the body's shape with the given index. If Enable is true, the
   --  one-way collision direction given by Direction in the shape's local space (that is
   --  body_get_shape_transform(body, shape_idx).basis_xform(direction).normalized() in the body's local space)
   --  will be used to ignore collisions with the shape in the opposite direction, and to ensure depenetration of
   --  kinematic bodies happens in this direction.
   procedure Body_Set_Shape_As_One_Way_Collision
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Enable     : Boolean;
      Margin     : Float;
      Direction  : Godot.Vector2 := Godot.Vector2'(0.0, 1.0));

   --  Attaches the ObjectID of an Object to the body. Use Object.Get_Instance_Id to get the ObjectID of a
   --  CollisionObject2D.
   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   --  Returns the ObjectID attached to the body. Use @GlobalScope.Instance_From_Id to retrieve an Object from a
   --  nonzero ObjectID.
   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   --  Attaches the ObjectID of a canvas to the body. Use Object.Get_Instance_Id to get the ObjectID of a
   --  CanvasLayer.
   procedure Body_Attach_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   --  Returns the ObjectID of the canvas attached to the body. Use @GlobalScope.Instance_From_Id to retrieve a
   --  CanvasLayer from a nonzero ObjectID.
   function Body_Get_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   --  Sets the continuous collision detection mode.
   --  Continuous collision detection tries to predict where a moving body would collide in between physics
   --  updates, instead of moving it and correcting its movement if it collided.
   procedure Body_Set_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.CCDMode);

   --  Returns the body's continuous collision detection mode.
   function Body_Get_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.CCDMode;

   --  Sets the physics layer or layers the body belongs to, via a bitmask.
   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers the body belongs to, as a bitmask.
   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the physics layer or layers the body can collide with, via a bitmask.
   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   --  Returns the physics layer or layers the body can collide with, as a bitmask.
   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   --  Sets the body's collision priority. This is used in the depenetration phase of Body_Test_Motion. The
   --  higher the priority is, the lower the penetration into the body will be.
   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Priority   : Float);

   --  Returns the body's collision priority. This is used in the depenetration phase of Body_Test_Motion. The
   --  higher the priority is, the lower the penetration into the body will be.
   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float;

   --  Sets the value of the given body parameter.
   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter;
      Value      : Godot.Variant);

   --  Returns the value of the given body parameter.
   function Body_Get_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter) return Godot.Variant;

   --  Restores the default inertia and center of mass of the body based on its shapes. This undoes any custom
   --  values previously set using Body_Set_Param.
   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID);

   --  Sets the value of a body's state.
   --  Note: The state change doesn't take effect immediately. The state will change on the next physics frame.
   procedure Body_Set_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState;
      Value      : Godot.Variant);

   --  Returns the value of the given state of the body.
   function Body_Get_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState) return Godot.Variant;

   --  Applies a directional impulse to the body, at the body's center of mass. The impulse does not affect
   --  rotation.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  This is equivalent to using Body_Apply_Impulse at the body's center of mass.
   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2);

   --  Applies a rotational impulse to the body. The impulse does not affect position.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Float);

   --  Applies a positioned impulse to the body. The impulse can affect rotation if Position is different from
   --  the body's center of mass.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Applies a directional force to the body, at the body's center of mass. The force does not affect rotation.
   --  A force is time dependent and meant to be applied every physics update.
   --  This is equivalent to using Body_Apply_Force at the body's center of mass.
   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   --  Applies a positioned force to the body. The force can affect rotation if Position is different from the
   --  body's center of mass. A force is time dependent and meant to be applied every physics update.
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Applies a rotational force to the body. The force does not affect position. A force is time dependent and
   --  meant to be applied every physics update.
   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   --  Adds a constant directional force to the body. The force does not affect rotation. The force remains
   --  applied over time until cleared with PhysicsServer2D.body_set_constant_force(body, Vector2(0, 0)).
   --  This is equivalent to using Body_Add_Constant_Force at the body's center of mass.
   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   --  Adds a constant positioned force to the body. The force can affect rotation if Position is different from
   --  the body's center of mass. The force remains applied over time until cleared with
   --  PhysicsServer2D.body_set_constant_force(body, Vector2(0, 0)).
   --  Position is the offset from the body origin in global coordinates.
   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Adds a constant rotational force to the body. The force does not affect position. The force remains
   --  applied over time until cleared with PhysicsServer2D.body_set_constant_torque(body, 0).
   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   --  Sets the body's total constant positional force applied during each physics update.
   --  See Body_Add_Constant_Force and Body_Add_Constant_Central_Force.
   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   --  Returns the body's total constant positional force applied during each physics update.
   --  See Body_Add_Constant_Force and Body_Add_Constant_Central_Force.
   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.Vector2;

   --  Sets the body's total constant rotational force applied during each physics update.
   --  See Body_Add_Constant_Torque.
   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   --  Returns the body's total constant rotational force applied during each physics update.
   --  See Body_Add_Constant_Torque.
   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float;

   --  Modifies the body's linear velocity so that its projection to the axis axis_velocity.normalized() is
   --  exactly axis_velocity.length(). This is useful for jumping behavior.
   procedure Body_Set_Axis_Velocity
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Axis_Velocity : Godot.Vector2);

   --  Adds Excepted_Body to the body's list of collision exceptions, so that collisions with it are ignored.
   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   --  Removes Excepted_Body from the body's list of collision exceptions, so that collisions with it are no
   --  longer ignored.
   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   --  Sets the maximum number of contacts that the body can report. If Amount is greater than zero, then the
   --  body will keep track of at most this many contacts with other bodies.
   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Amount     : Integer);

   --  Returns the maximum number of contacts that the body can report. See Body_Set_Max_Contacts_Reported.
   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer;

   --  Sets whether the body omits the standard force integration. If Enable is true, the body will not
   --  automatically use applied forces, torques, and damping to update the body's linear and angular velocity.
   --  In this case, Body_Set_Force_Integration_Callback can be used to manually update the linear and angular
   --  velocity instead.
   --  This method is called when the property RigidBody2D.custom_integrator is set.
   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   --  Returns true if the body is omitting the standard force integration. See Body_Set_Omit_Force_Integration.
   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Boolean;

   --  Sets the body's state synchronization callback function to Callable. Use an empty Callable ([code
   --  skip-lint]Callable()[/code]) to clear the callback.
   --  The function Callable will be called every physics frame, assuming that the body was active during the
   --  previous physics tick, and can be used to fetch the latest state from the physics server.
   --  The function Callable must take the following parameters:
   --  1. state: a PhysicsDirectBodyState2D, used to retrieve the body's state.
   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable);

   --  Sets the body's custom force integration callback function to Callable. Use an empty Callable ([code
   --  skip-lint]Callable()[/code]) to clear the custom callback.
   --  The function Callable will be called every physics tick, before the standard force integration (see
   --  Body_Set_Omit_Force_Integration). It can be used for example to update the body's linear and angular
   --  velocity based on contact with other bodies.
   --  If Userdata is not null, the function Callable must take the following two parameters:
   --  1. state: a PhysicsDirectBodyState2D used to retrieve and modify the body's state,
   --  2. [code skip-lint]userdata[/code]: a Variant; its value will be the Userdata passed into this method.
   --  If Userdata is null, then Callable must take only the state parameter.
   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL);

   --  Returns true if a collision would result from moving the body along a motion vector from a given point in
   --  space. See PhysicsTestMotionParameters2D for the available motion parameters. Optionally a
   --  PhysicsTestMotionResult2D object can be passed, which will be used to store the information about the
   --  resulting collision.
   function Body_Test_Motion
     (Self         : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Class;
      Result_Value : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D'Class) return Boolean;

   --  Body_Test_Motion with Result_Value at its default.
   function Body_Test_Motion
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Class) return Boolean;

   --  Returns the PhysicsDirectBodyState2D of the body. Returns null if the body is destroyed or not assigned to
   --  a space.
   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class;

   --  Creates a 2D joint in the physics server, and returns the RID that identifies it. To set the joint type,
   --  use Joint_Make_Damped_Spring, Joint_Make_Groove or Joint_Make_Pin. Use Joint_Set_Param to set generic
   --  joint parameters.
   function Joint_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   --  Destroys the joint with the given RID, creates a new uninitialized joint, and makes the RID refer to this
   --  new joint.
   procedure Joint_Clear (Self : Godot.PhysicsServer2D.PhysicsServer2D; Joint : Godot.RID);

   --  Sets the value of the given joint parameter.
   procedure Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam;
      Value : Float);

   --  Returns the value of the given joint parameter.
   function Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam) return Float;

   --  Sets whether the bodies attached to the Joint2D will collide with each other.
   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Disable : Boolean);

   --  Returns whether the bodies attached to the Joint2D will collide with each other.
   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Boolean;

   --  Makes the joint a pin joint. If Body_B is an empty RID, then Body_A is pinned to the point Anchor (given
   --  in global coordinates); otherwise, Body_A is pinned to Body_B at the point Anchor (given in global
   --  coordinates). To set the parameters which are specific to the pin joint, see Pin_Joint_Set_Param.
   procedure Joint_Make_Pin
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint  : Godot.RID;
      Anchor : Godot.Vector2;
      Body_A : Godot.RID;
      Body_B : Godot.RID := Godot.Empty);

   --  Makes the joint a groove joint.
   procedure Joint_Make_Groove
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint      : Godot.RID;
      Groove_1_A : Godot.Vector2;
      Groove_2_A : Godot.Vector2;
      Anchor_B   : Godot.Vector2;
      Body_A     : Godot.RID := Godot.Empty;
      Body_B     : Godot.RID := Godot.Empty);

   --  Makes the joint a damped spring joint, attached at the point Anchor_A (given in global coordinates) on the
   --  body Body_A and at the point Anchor_B (given in global coordinates) on the body Body_B. To set the
   --  parameters which are specific to the damped spring, see Damped_Spring_Joint_Set_Param.
   procedure Joint_Make_Damped_Spring
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint    : Godot.RID;
      Anchor_A : Godot.Vector2;
      Anchor_B : Godot.Vector2;
      Body_A   : Godot.RID;
      Body_B   : Godot.RID := Godot.Empty);

   --  Sets a pin joint flag.
   procedure Pin_Joint_Set_Flag
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer2D.PinJointFlag;
      Enabled : Boolean);

   --  Gets a pin joint flag.
   function Pin_Joint_Get_Flag
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Flag  : Godot.PhysicsServer2D.PinJointFlag) return Boolean;

   --  Sets a pin joint parameter.
   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam;
      Value : Float);

   --  Returns the value of a pin joint parameter.
   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam) return Float;

   --  Sets the value of the given damped spring joint parameter.
   procedure Damped_Spring_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam;
      Value : Float);

   --  Returns the value of the given damped spring joint parameter.
   function Damped_Spring_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam) return Float;

   --  Returns the joint's type.
   function Joint_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Godot.PhysicsServer2D.JointType;

   --  Destroys any of the objects created by PhysicsServer2D. If the RID passed is not one of the objects that
   --  can be created by PhysicsServer2D, an error will be printed to the console.
   procedure Free_Rid (Self : Godot.PhysicsServer2D.PhysicsServer2D; Rid_Value : Godot.RID);

   --  Activates or deactivates the 2D physics server. If Active is false, then the physics server will not do
   --  anything in its physics step.
   procedure Set_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Active : Boolean);

   --  Returns the value of a physics engine state specified by Process_Info.
   function Get_Process_Info
     (Self         : Godot.PhysicsServer2D.PhysicsServer2D;
      Process_Info : Godot.PhysicsServer2D.ProcessInfo) return Integer;

   --  The methods above, called on the Singleton.
   function World_Boundary_Shape_Create return Godot.RID;
   function Separation_Ray_Shape_Create return Godot.RID;
   function Segment_Shape_Create return Godot.RID;
   function Circle_Shape_Create return Godot.RID;
   function Rectangle_Shape_Create return Godot.RID;
   function Capsule_Shape_Create return Godot.RID;
   function Convex_Polygon_Shape_Create return Godot.RID;
   function Concave_Polygon_Shape_Create return Godot.RID;
   procedure Shape_Set_Data (Shape : Godot.RID; Data : Godot.Variant);
   function Shape_Get_Type (Shape : Godot.RID) return Godot.PhysicsServer2D.ShapeType;
   function Shape_Get_Data (Shape : Godot.RID) return Godot.Variant;
   function Space_Create return Godot.RID;
   procedure Space_Set_Active (Space : Godot.RID; Active : Boolean);
   function Space_Is_Active (Space : Godot.RID) return Boolean;
   procedure Space_Set_Param
     (Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter;
      Value : Float);
   function Space_Get_Param (Space : Godot.RID; Param : Godot.PhysicsServer2D.SpaceParameter) return Float;
   function Space_Get_Direct_State
     (Space : Godot.RID) return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;
   function Area_Create return Godot.RID;
   procedure Area_Set_Space (Area : Godot.RID; Space : Godot.RID);
   function Area_Get_Space (Area : Godot.RID) return Godot.RID;
   procedure Area_Add_Shape
     (Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled  : Boolean := False);
   procedure Area_Set_Shape
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);
   procedure Area_Set_Shape_Transform
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform2D);
   procedure Area_Set_Shape_Disabled
     (Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean);
   function Area_Get_Shape_Count (Area : Godot.RID) return Integer;
   function Area_Get_Shape (Area : Godot.RID; Shape_Idx : Integer) return Godot.RID;
   function Area_Get_Shape_Transform (Area : Godot.RID; Shape_Idx : Integer) return Godot.Transform2D;
   procedure Area_Remove_Shape (Area : Godot.RID; Shape_Idx : Integer);
   procedure Area_Clear_Shapes (Area : Godot.RID);
   procedure Area_Set_Collision_Layer (Area : Godot.RID; Layer : Interfaces.Unsigned_32);
   function Area_Get_Collision_Layer (Area : Godot.RID) return Interfaces.Unsigned_32;
   procedure Area_Set_Collision_Mask (Area : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Area_Get_Collision_Mask (Area : Godot.RID) return Interfaces.Unsigned_32;
   procedure Area_Set_Param
     (Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter;
      Value : Godot.Variant);
   procedure Area_Set_Transform (Area : Godot.RID; Transform : Godot.Transform2D);
   function Area_Get_Param (Area : Godot.RID; Param : Godot.PhysicsServer2D.AreaParameter) return Godot.Variant;
   function Area_Get_Transform (Area : Godot.RID) return Godot.Transform2D;
   procedure Area_Attach_Object_Instance_Id (Area : Godot.RID; Id : Interfaces.Unsigned_64);
   function Area_Get_Object_Instance_Id (Area : Godot.RID) return Interfaces.Unsigned_64;
   procedure Area_Attach_Canvas_Instance_Id (Area : Godot.RID; Id : Interfaces.Unsigned_64);
   function Area_Get_Canvas_Instance_Id (Area : Godot.RID) return Interfaces.Unsigned_64;
   procedure Area_Set_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable);
   procedure Area_Set_Area_Monitor_Callback (Area : Godot.RID; Callback : Godot.Callable);
   procedure Area_Set_Monitorable (Area : Godot.RID; Monitorable : Boolean);
   function Body_Create return Godot.RID;
   procedure Body_Set_Space (Body_Value : Godot.RID; Space : Godot.RID);
   function Body_Get_Space (Body_Value : Godot.RID) return Godot.RID;
   procedure Body_Set_Mode (Body_Value : Godot.RID; Mode : Godot.PhysicsServer2D.BodyMode);
   function Body_Get_Mode (Body_Value : Godot.RID) return Godot.PhysicsServer2D.BodyMode;
   procedure Body_Add_Shape
     (Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled   : Boolean := False);
   procedure Body_Set_Shape
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);
   procedure Body_Set_Shape_Transform
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform2D);
   function Body_Get_Shape_Count (Body_Value : Godot.RID) return Integer;
   function Body_Get_Shape (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.RID;
   function Body_Get_Shape_Transform (Body_Value : Godot.RID; Shape_Idx : Integer) return Godot.Transform2D;
   procedure Body_Remove_Shape (Body_Value : Godot.RID; Shape_Idx : Integer);
   procedure Body_Clear_Shapes (Body_Value : Godot.RID);
   procedure Body_Set_Shape_Disabled
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean);
   procedure Body_Set_Shape_As_One_Way_Collision
     (Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Enable     : Boolean;
      Margin     : Float;
      Direction  : Godot.Vector2 := Godot.Vector2'(0.0, 1.0));
   procedure Body_Attach_Object_Instance_Id (Body_Value : Godot.RID; Id : Interfaces.Unsigned_64);
   function Body_Get_Object_Instance_Id (Body_Value : Godot.RID) return Interfaces.Unsigned_64;
   procedure Body_Attach_Canvas_Instance_Id (Body_Value : Godot.RID; Id : Interfaces.Unsigned_64);
   function Body_Get_Canvas_Instance_Id (Body_Value : Godot.RID) return Interfaces.Unsigned_64;
   procedure Body_Set_Continuous_Collision_Detection_Mode
     (Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.CCDMode);
   function Body_Get_Continuous_Collision_Detection_Mode
     (Body_Value : Godot.RID) return Godot.PhysicsServer2D.CCDMode;
   procedure Body_Set_Collision_Layer (Body_Value : Godot.RID; Layer : Interfaces.Unsigned_32);
   function Body_Get_Collision_Layer (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Body_Set_Collision_Mask (Body_Value : Godot.RID; Mask : Interfaces.Unsigned_32);
   function Body_Get_Collision_Mask (Body_Value : Godot.RID) return Interfaces.Unsigned_32;
   procedure Body_Set_Collision_Priority (Body_Value : Godot.RID; Priority : Float);
   function Body_Get_Collision_Priority (Body_Value : Godot.RID) return Float;
   procedure Body_Set_Param
     (Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter;
      Value      : Godot.Variant);
   function Body_Get_Param (Body_Value : Godot.RID; Param : Godot.PhysicsServer2D.BodyParameter) return Godot.Variant;
   procedure Body_Reset_Mass_Properties (Body_Value : Godot.RID);
   procedure Body_Set_State
     (Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState;
      Value      : Godot.Variant);
   function Body_Get_State (Body_Value : Godot.RID; State : Godot.PhysicsServer2D.BodyState) return Godot.Variant;
   procedure Body_Apply_Central_Impulse (Body_Value : Godot.RID; Impulse : Godot.Vector2);
   procedure Body_Apply_Torque_Impulse (Body_Value : Godot.RID; Impulse : Float);
   procedure Body_Apply_Impulse
     (Body_Value : Godot.RID;
      Impulse    : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));
   procedure Body_Apply_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector2);
   procedure Body_Apply_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));
   procedure Body_Apply_Torque (Body_Value : Godot.RID; Torque : Float);
   procedure Body_Add_Constant_Central_Force (Body_Value : Godot.RID; Force : Godot.Vector2);
   procedure Body_Add_Constant_Force
     (Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));
   procedure Body_Add_Constant_Torque (Body_Value : Godot.RID; Torque : Float);
   procedure Body_Set_Constant_Force (Body_Value : Godot.RID; Force : Godot.Vector2);
   function Body_Get_Constant_Force (Body_Value : Godot.RID) return Godot.Vector2;
   procedure Body_Set_Constant_Torque (Body_Value : Godot.RID; Torque : Float);
   function Body_Get_Constant_Torque (Body_Value : Godot.RID) return Float;
   procedure Body_Set_Axis_Velocity (Body_Value : Godot.RID; Axis_Velocity : Godot.Vector2);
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
   function Body_Test_Motion
     (Body_Value   : Godot.RID;
      Parameters   : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Class;
      Result_Value : Godot.PhysicsTestMotionResult2D.PhysicsTestMotionResult2D'Class) return Boolean;
   function Body_Test_Motion
     (Body_Value : Godot.RID;
      Parameters : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D'Class) return Boolean;
   function Body_Get_Direct_State
     (Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class;
   function Joint_Create return Godot.RID;
   procedure Joint_Clear (Joint : Godot.RID);
   procedure Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam;
      Value : Float);
   function Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer2D.JointParam) return Float;
   procedure Joint_Disable_Collisions_Between_Bodies (Joint : Godot.RID; Disable : Boolean);
   function Joint_Is_Disabled_Collisions_Between_Bodies (Joint : Godot.RID) return Boolean;
   procedure Joint_Make_Pin
     (Joint  : Godot.RID;
      Anchor : Godot.Vector2;
      Body_A : Godot.RID;
      Body_B : Godot.RID := Godot.Empty);
   procedure Joint_Make_Groove
     (Joint      : Godot.RID;
      Groove_1_A : Godot.Vector2;
      Groove_2_A : Godot.Vector2;
      Anchor_B   : Godot.Vector2;
      Body_A     : Godot.RID := Godot.Empty;
      Body_B     : Godot.RID := Godot.Empty);
   procedure Joint_Make_Damped_Spring
     (Joint    : Godot.RID;
      Anchor_A : Godot.Vector2;
      Anchor_B : Godot.Vector2;
      Body_A   : Godot.RID;
      Body_B   : Godot.RID := Godot.Empty);
   procedure Pin_Joint_Set_Flag
     (Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer2D.PinJointFlag;
      Enabled : Boolean);
   function Pin_Joint_Get_Flag (Joint : Godot.RID; Flag : Godot.PhysicsServer2D.PinJointFlag) return Boolean;
   procedure Pin_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam;
      Value : Float);
   function Pin_Joint_Get_Param (Joint : Godot.RID; Param : Godot.PhysicsServer2D.PinJointParam) return Float;
   procedure Damped_Spring_Joint_Set_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam;
      Value : Float);
   function Damped_Spring_Joint_Get_Param
     (Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam) return Float;
   function Joint_Get_Type (Joint : Godot.RID) return Godot.PhysicsServer2D.JointType;
   procedure Free_Rid (Rid_Value : Godot.RID);
   procedure Set_Active (Active : Boolean);
   function Get_Process_Info (Process_Info : Godot.PhysicsServer2D.ProcessInfo) return Integer;

   --  Make Extended, an Ada type derived from PhysicsServer2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsServer2D.PhysicsServer2D with private;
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
        (Extended, Name, "PhysicsServer2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicsServer2D;
