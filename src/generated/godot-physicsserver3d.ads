--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectBodyState3D;
limited with Godot.PhysicsDirectSpaceState3D;
limited with Godot.PhysicsServer3DRenderingServerHandler;
limited with Godot.PhysicsTestMotionParameters3D;
limited with Godot.PhysicsTestMotionResult3D;

package Godot.PhysicsServer3D is

   type PhysicsServer3D is new Godot.Object.Object with null record;

   type JointType is
     (JOINT_TYPE_PIN,
      JOINT_TYPE_HINGE,
      JOINT_TYPE_SLIDER,
      JOINT_TYPE_CONE_TWIST,
      JOINT_TYPE_6DOF,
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
     (PIN_JOINT_BIAS,
      PIN_JOINT_DAMPING,
      PIN_JOINT_IMPULSE_CLAMP);
   for PinJointParam use
     (PIN_JOINT_BIAS => 0,
      PIN_JOINT_DAMPING => 1,
      PIN_JOINT_IMPULSE_CLAMP => 2);
   for PinJointParam'Size use 64;

   type HingeJointParam is
     (HINGE_JOINT_BIAS,
      HINGE_JOINT_LIMIT_UPPER,
      HINGE_JOINT_LIMIT_LOWER,
      HINGE_JOINT_LIMIT_BIAS,
      HINGE_JOINT_LIMIT_SOFTNESS,
      HINGE_JOINT_LIMIT_RELAXATION,
      HINGE_JOINT_MOTOR_TARGET_VELOCITY,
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
     (HINGE_JOINT_FLAG_USE_LIMIT,
      HINGE_JOINT_FLAG_ENABLE_MOTOR);
   for HingeJointFlag use
     (HINGE_JOINT_FLAG_USE_LIMIT => 0,
      HINGE_JOINT_FLAG_ENABLE_MOTOR => 1);
   for HingeJointFlag'Size use 64;

   type SliderJointParam is
     (SLIDER_JOINT_LINEAR_LIMIT_UPPER,
      SLIDER_JOINT_LINEAR_LIMIT_LOWER,
      SLIDER_JOINT_LINEAR_LIMIT_SOFTNESS,
      SLIDER_JOINT_LINEAR_LIMIT_RESTITUTION,
      SLIDER_JOINT_LINEAR_LIMIT_DAMPING,
      SLIDER_JOINT_LINEAR_MOTION_SOFTNESS,
      SLIDER_JOINT_LINEAR_MOTION_RESTITUTION,
      SLIDER_JOINT_LINEAR_MOTION_DAMPING,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_SOFTNESS,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_RESTITUTION,
      SLIDER_JOINT_LINEAR_ORTHOGONAL_DAMPING,
      SLIDER_JOINT_ANGULAR_LIMIT_UPPER,
      SLIDER_JOINT_ANGULAR_LIMIT_LOWER,
      SLIDER_JOINT_ANGULAR_LIMIT_SOFTNESS,
      SLIDER_JOINT_ANGULAR_LIMIT_RESTITUTION,
      SLIDER_JOINT_ANGULAR_LIMIT_DAMPING,
      SLIDER_JOINT_ANGULAR_MOTION_SOFTNESS,
      SLIDER_JOINT_ANGULAR_MOTION_RESTITUTION,
      SLIDER_JOINT_ANGULAR_MOTION_DAMPING,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_SOFTNESS,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_RESTITUTION,
      SLIDER_JOINT_ANGULAR_ORTHOGONAL_DAMPING,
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
     (CONE_TWIST_JOINT_SWING_SPAN,
      CONE_TWIST_JOINT_TWIST_SPAN,
      CONE_TWIST_JOINT_BIAS,
      CONE_TWIST_JOINT_SOFTNESS,
      CONE_TWIST_JOINT_RELAXATION);
   for ConeTwistJointParam use
     (CONE_TWIST_JOINT_SWING_SPAN => 0,
      CONE_TWIST_JOINT_TWIST_SPAN => 1,
      CONE_TWIST_JOINT_BIAS => 2,
      CONE_TWIST_JOINT_SOFTNESS => 3,
      CONE_TWIST_JOINT_RELAXATION => 4);
   for ConeTwistJointParam'Size use 64;

   type G6DOFJointAxisParam is
     (G6DOF_JOINT_LINEAR_LOWER_LIMIT,
      G6DOF_JOINT_LINEAR_UPPER_LIMIT,
      G6DOF_JOINT_LINEAR_LIMIT_SOFTNESS,
      G6DOF_JOINT_LINEAR_RESTITUTION,
      G6DOF_JOINT_LINEAR_DAMPING,
      G6DOF_JOINT_LINEAR_MOTOR_TARGET_VELOCITY,
      G6DOF_JOINT_LINEAR_MOTOR_FORCE_LIMIT,
      G6DOF_JOINT_LINEAR_SPRING_STIFFNESS,
      G6DOF_JOINT_LINEAR_SPRING_DAMPING,
      G6DOF_JOINT_LINEAR_SPRING_EQUILIBRIUM_POINT,
      G6DOF_JOINT_ANGULAR_LOWER_LIMIT,
      G6DOF_JOINT_ANGULAR_UPPER_LIMIT,
      G6DOF_JOINT_ANGULAR_LIMIT_SOFTNESS,
      G6DOF_JOINT_ANGULAR_DAMPING,
      G6DOF_JOINT_ANGULAR_RESTITUTION,
      G6DOF_JOINT_ANGULAR_FORCE_LIMIT,
      G6DOF_JOINT_ANGULAR_ERP,
      G6DOF_JOINT_ANGULAR_MOTOR_TARGET_VELOCITY,
      G6DOF_JOINT_ANGULAR_MOTOR_FORCE_LIMIT,
      G6DOF_JOINT_ANGULAR_SPRING_STIFFNESS,
      G6DOF_JOINT_ANGULAR_SPRING_DAMPING,
      G6DOF_JOINT_ANGULAR_SPRING_EQUILIBRIUM_POINT,
      G6DOF_JOINT_LINEAR_DRIVE_FORCE_LIMIT,
      G6DOF_JOINT_ANGULAR_DRIVE_TORQUE_LIMIT,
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
     (G6DOF_JOINT_FLAG_ENABLE_LINEAR_LIMIT,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_LIMIT,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_SPRING,
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_SPRING,
      G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR,
      G6DOF_JOINT_FLAG_ENABLE_LINEAR_MOTOR,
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
   G6DOF_JOINT_FLAG_ENABLE_MOTOR : constant G6DOFJointAxisFlag := G6DOF_JOINT_FLAG_ENABLE_ANGULAR_MOTOR;

   type ShapeType is
     (SHAPE_WORLD_BOUNDARY,
      SHAPE_SEPARATION_RAY,
      SHAPE_SPHERE,
      SHAPE_BOX,
      SHAPE_CAPSULE,
      SHAPE_CYLINDER,
      SHAPE_CONVEX_POLYGON,
      SHAPE_CONCAVE_POLYGON,
      SHAPE_HEIGHTMAP,
      SHAPE_SOFT_BODY,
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
     (AREA_PARAM_GRAVITY_OVERRIDE_MODE,
      AREA_PARAM_GRAVITY,
      AREA_PARAM_GRAVITY_VECTOR,
      AREA_PARAM_GRAVITY_IS_POINT,
      AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE,
      AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE,
      AREA_PARAM_LINEAR_DAMP,
      AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE,
      AREA_PARAM_ANGULAR_DAMP,
      AREA_PARAM_PRIORITY,
      AREA_PARAM_WIND_FORCE_MAGNITUDE,
      AREA_PARAM_WIND_SOURCE,
      AREA_PARAM_WIND_DIRECTION,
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
     (AREA_SPACE_OVERRIDE_DISABLED,
      AREA_SPACE_OVERRIDE_COMBINE,
      AREA_SPACE_OVERRIDE_COMBINE_REPLACE,
      AREA_SPACE_OVERRIDE_REPLACE,
      AREA_SPACE_OVERRIDE_REPLACE_COMBINE);
   for AreaSpaceOverrideMode use
     (AREA_SPACE_OVERRIDE_DISABLED => 0,
      AREA_SPACE_OVERRIDE_COMBINE => 1,
      AREA_SPACE_OVERRIDE_COMBINE_REPLACE => 2,
      AREA_SPACE_OVERRIDE_REPLACE => 3,
      AREA_SPACE_OVERRIDE_REPLACE_COMBINE => 4);
   for AreaSpaceOverrideMode'Size use 64;

   type BodyMode is
     (BODY_MODE_STATIC,
      BODY_MODE_KINEMATIC,
      BODY_MODE_RIGID,
      BODY_MODE_RIGID_LINEAR);
   for BodyMode use
     (BODY_MODE_STATIC => 0,
      BODY_MODE_KINEMATIC => 1,
      BODY_MODE_RIGID => 2,
      BODY_MODE_RIGID_LINEAR => 3);
   for BodyMode'Size use 64;

   type BodyParameter is
     (BODY_PARAM_BOUNCE,
      BODY_PARAM_FRICTION,
      BODY_PARAM_MASS,
      BODY_PARAM_INERTIA,
      BODY_PARAM_CENTER_OF_MASS,
      BODY_PARAM_GRAVITY_SCALE,
      BODY_PARAM_LINEAR_DAMP_MODE,
      BODY_PARAM_ANGULAR_DAMP_MODE,
      BODY_PARAM_LINEAR_DAMP,
      BODY_PARAM_ANGULAR_DAMP,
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
     (BODY_DAMP_MODE_COMBINE,
      BODY_DAMP_MODE_REPLACE);
   for BodyDampMode use
     (BODY_DAMP_MODE_COMBINE => 0,
      BODY_DAMP_MODE_REPLACE => 1);
   for BodyDampMode'Size use 64;

   type BodyState is
     (BODY_STATE_TRANSFORM,
      BODY_STATE_LINEAR_VELOCITY,
      BODY_STATE_ANGULAR_VELOCITY,
      BODY_STATE_SLEEPING,
      BODY_STATE_CAN_SLEEP);
   for BodyState use
     (BODY_STATE_TRANSFORM => 0,
      BODY_STATE_LINEAR_VELOCITY => 1,
      BODY_STATE_ANGULAR_VELOCITY => 2,
      BODY_STATE_SLEEPING => 3,
      BODY_STATE_CAN_SLEEP => 4);
   for BodyState'Size use 64;

   type AreaBodyStatus is
     (AREA_BODY_ADDED,
      AREA_BODY_REMOVED);
   for AreaBodyStatus use
     (AREA_BODY_ADDED => 0,
      AREA_BODY_REMOVED => 1);
   for AreaBodyStatus'Size use 64;

   type ProcessInfo is
     (INFO_ACTIVE_OBJECTS,
      INFO_COLLISION_PAIRS,
      INFO_ISLAND_COUNT);
   for ProcessInfo use
     (INFO_ACTIVE_OBJECTS => 0,
      INFO_COLLISION_PAIRS => 1,
      INFO_ISLAND_COUNT => 2);
   for ProcessInfo'Size use 64;

   type SpaceParameter is
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS,
      SPACE_PARAM_CONTACT_MAX_SEPARATION,
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION,
      SPACE_PARAM_CONTACT_DEFAULT_BIAS,
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD,
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD,
      SPACE_PARAM_BODY_TIME_TO_SLEEP,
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

   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Sphere_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Box_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Capsule_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Cylinder_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Heightmap_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   function Custom_Shape_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID;
      Data  : Godot.Variant);

   procedure Shape_Set_Margin
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape  : Godot.RID;
      Margin : Float);

   function Shape_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Shape : Godot.RID) return Godot.PhysicsServer3D.ShapeType;

   function Shape_Get_Data (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Godot.Variant;

   function Shape_Get_Margin (Self : Godot.PhysicsServer3D.PhysicsServer3D; Shape : Godot.RID) return Float;

   function Space_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Space  : Godot.RID;
      Active : Boolean);

   function Space_Is_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Space : Godot.RID) return Boolean;

   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter;
      Value : Float);

   function Space_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer3D.SpaceParameter) return Float;

   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D'Class;

   function Area_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Space : Godot.RID);

   function Area_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Godot.RID;

   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled  : Boolean := False);

   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);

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

   function Area_Get_Shape_Count (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID) return Integer;

   function Area_Get_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID;

   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform3D;

   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Shape_Idx : Integer);

   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Area : Godot.RID);

   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32);

   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32);

   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter;
      Value : Godot.Variant);

   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer3D.PhysicsServer3D;
      Area      : Godot.RID;
      Transform : Godot.Transform3D);

   function Area_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer3D.AreaParameter) return Godot.Variant;

   function Area_Get_Transform
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Godot.Transform3D;

   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer3D.PhysicsServer3D;
      Area : Godot.RID) return Interfaces.Unsigned_64;

   procedure Area_Set_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   procedure Area_Set_Area_Monitor_Callback
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Area        : Godot.RID;
      Monitorable : Boolean);

   procedure Area_Set_Ray_Pickable
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Area   : Godot.RID;
      Enable : Boolean);

   function Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   function Body_Get_Space (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID) return Godot.RID;

   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer3D.BodyMode);

   function Body_Get_Mode
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsServer3D.BodyMode;

   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Priority   : Float);

   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform3D := Godot.Transform3D'(((1.0, 0.0, 0.0), (0.0, 1.0, 0.0), (0.0, 0.0, 1.0)), (0.0,
        0.0, 0.0));
      Disabled   : Boolean := False);

   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);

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

   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   function Body_Get_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID;

   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform3D;

   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer);

   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID);

   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   procedure Body_Set_Enable_Continuous_Collision_Detection
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   function Body_Is_Continuous_Collision_Detection_Enabled
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean;

   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter;
      Value      : Godot.Variant);

   function Body_Get_Param
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer3D.BodyParameter) return Godot.Variant;

   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer3D.PhysicsServer3D; Body_Value : Godot.RID);

   procedure Body_Set_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState;
      Value      : Godot.Variant);

   function Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant;

   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3;
      Position   : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector3);

   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3;

   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Torque     : Godot.Vector3);

   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.Vector3;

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

   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Amount     : Integer);

   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Boolean;

   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable);

   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL);

   procedure Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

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

   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class;

   function Soft_Body_Create (Self : Godot.PhysicsServer3D.PhysicsServer3D) return Godot.RID;

   procedure Soft_Body_Update_Rendering_Server
     (Self                     : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value               : Godot.RID;
      Rendering_Server_Handler :
          Godot.PhysicsServer3DRenderingServerHandler.PhysicsServer3DRenderingServerHandler'Class);

   procedure Soft_Body_Set_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   function Soft_Body_Get_Space
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.RID;

   procedure Soft_Body_Set_Mesh
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mesh       : Godot.RID);

   function Soft_Body_Get_Bounds
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Godot.AABB;

   procedure Soft_Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   function Soft_Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Soft_Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   function Soft_Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Soft_Body_Add_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID);

   procedure Soft_Body_Remove_Collision_Exception
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Body_B     : Godot.RID);

   procedure Soft_Body_Set_State
     (Self          : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value    : Godot.RID;
      State         : Godot.PhysicsServer3D.BodyState;
      Variant_Value : Godot.Variant);

   function Soft_Body_Get_State
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer3D.BodyState) return Godot.Variant;

   procedure Soft_Body_Set_Transform
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Transform  : Godot.Transform3D);

   procedure Soft_Body_Set_Ray_Pickable
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   procedure Soft_Body_Set_Simulation_Precision
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Simulation_Precision : Integer);

   function Soft_Body_Get_Simulation_Precision
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Integer;

   procedure Soft_Body_Set_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Total_Mass : Float);

   function Soft_Body_Get_Total_Mass
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Set_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Stiffness  : Float);

   function Soft_Body_Get_Linear_Stiffness
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Set_Shrinking_Factor
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Shrinking_Factor : Float);

   function Soft_Body_Get_Shrinking_Factor
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Set_Pressure_Coefficient
     (Self                 : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value           : Godot.RID;
      Pressure_Coefficient : Float);

   function Soft_Body_Get_Pressure_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Set_Damping_Coefficient
     (Self                : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value          : Godot.RID;
      Damping_Coefficient : Float);

   function Soft_Body_Get_Damping_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Set_Drag_Coefficient
     (Self             : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value       : Godot.RID;
      Drag_Coefficient : Float);

   function Soft_Body_Get_Drag_Coefficient
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID) return Float;

   procedure Soft_Body_Move_Point
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value      : Godot.RID;
      Point_Index     : Integer;
      Global_Position : Godot.Vector3);

   function Soft_Body_Get_Point_Global_Position
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Godot.Vector3;

   procedure Soft_Body_Remove_All_Pinned_Points
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID);

   procedure Soft_Body_Pin_Point
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Pin         : Boolean);

   function Soft_Body_Is_Point_Pinned
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer) return Boolean;

   procedure Soft_Body_Apply_Point_Impulse
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Impulse     : Godot.Vector3);

   procedure Soft_Body_Apply_Point_Force
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value  : Godot.RID;
      Point_Index : Integer;
      Force       : Godot.Vector3);

   procedure Soft_Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer3D.PhysicsServer3D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector3);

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

   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam;
      Value : Float);

   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.PinJointParam) return Float;

   procedure Pin_Joint_Set_Local_A
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_A : Godot.Vector3);

   function Pin_Joint_Get_Local_A
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Vector3;

   procedure Pin_Joint_Set_Local_B
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Local_B : Godot.Vector3);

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

   procedure Hinge_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam;
      Value : Float);

   function Hinge_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.HingeJointParam) return Float;

   procedure Hinge_Joint_Set_Flag
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer3D.HingeJointFlag;
      Enabled : Boolean);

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

   procedure Slider_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.SliderJointParam;
      Value : Float);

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

   procedure Cone_Twist_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam;
      Value : Float);

   function Cone_Twist_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer3D.ConeTwistJointParam) return Float;

   function Joint_Get_Type
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.PhysicsServer3D.JointType;

   procedure Joint_Set_Solver_Priority
     (Self     : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint    : Godot.RID;
      Priority : Integer);

   function Joint_Get_Solver_Priority
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Integer;

   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint   : Godot.RID;
      Disable : Boolean);

   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Boolean;

   procedure Joint_Make_Generic_6dof
     (Self        : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint       : Godot.RID;
      Body_A      : Godot.RID;
      Local_Ref_A : Godot.Transform3D;
      Body_B      : Godot.RID;
      Local_Ref_B : Godot.Transform3D);

   procedure Generic_6dof_Joint_Set_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam;
      Value : Float);

   function Generic_6dof_Joint_Get_Param
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Param : Godot.PhysicsServer3D.G6DOFJointAxisParam) return Float;

   procedure Generic_6dof_Joint_Set_Flag
     (Self   : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint  : Godot.RID;
      Axis   : Godot.Vector3_Axis;
      Flag   : Godot.PhysicsServer3D.G6DOFJointAxisFlag;
      Enable : Boolean);

   function Generic_6dof_Joint_Get_Flag
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID;
      Axis  : Godot.Vector3_Axis;
      Flag  : Godot.PhysicsServer3D.G6DOFJointAxisFlag) return Boolean;

   procedure Generic_6dof_Joint_Set_Angular_Target_Rotation
     (Self            : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint           : Godot.RID;
      Target_Rotation : Godot.Quaternion);

   function Generic_6dof_Joint_Get_Angular_Target_Rotation
     (Self  : Godot.PhysicsServer3D.PhysicsServer3D;
      Joint : Godot.RID) return Godot.Quaternion;

   procedure Free_Rid (Self : Godot.PhysicsServer3D.PhysicsServer3D; Rid_Value : Godot.RID);

   procedure Set_Active (Self : Godot.PhysicsServer3D.PhysicsServer3D; Active : Boolean);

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
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer3D;
