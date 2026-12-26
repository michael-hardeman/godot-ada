--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsDirectSpaceState2D;
limited with Godot.PhysicsTestMotionParameters2D;
limited with Godot.PhysicsTestMotionResult2D;

package Godot.PhysicsServer2D is

   type PhysicsServer2D is new Godot.Object.Object with null record;

   type SpaceParameter is
     (SPACE_PARAM_CONTACT_RECYCLE_RADIUS,
      SPACE_PARAM_CONTACT_MAX_SEPARATION,
      SPACE_PARAM_CONTACT_MAX_ALLOWED_PENETRATION,
      SPACE_PARAM_CONTACT_DEFAULT_BIAS,
      SPACE_PARAM_BODY_LINEAR_VELOCITY_SLEEP_THRESHOLD,
      SPACE_PARAM_BODY_ANGULAR_VELOCITY_SLEEP_THRESHOLD,
      SPACE_PARAM_BODY_TIME_TO_SLEEP,
      SPACE_PARAM_CONSTRAINT_DEFAULT_BIAS,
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
     (SHAPE_WORLD_BOUNDARY,
      SHAPE_SEPARATION_RAY,
      SHAPE_SEGMENT,
      SHAPE_CIRCLE,
      SHAPE_RECTANGLE,
      SHAPE_CAPSULE,
      SHAPE_CONVEX_POLYGON,
      SHAPE_CONCAVE_POLYGON,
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
     (AREA_PARAM_GRAVITY_OVERRIDE_MODE,
      AREA_PARAM_GRAVITY,
      AREA_PARAM_GRAVITY_VECTOR,
      AREA_PARAM_GRAVITY_IS_POINT,
      AREA_PARAM_GRAVITY_POINT_UNIT_DISTANCE,
      AREA_PARAM_LINEAR_DAMP_OVERRIDE_MODE,
      AREA_PARAM_LINEAR_DAMP,
      AREA_PARAM_ANGULAR_DAMP_OVERRIDE_MODE,
      AREA_PARAM_ANGULAR_DAMP,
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

   type JointType is
     (JOINT_TYPE_PIN,
      JOINT_TYPE_GROOVE,
      JOINT_TYPE_DAMPED_SPRING,
      JOINT_TYPE_MAX);
   for JointType use
     (JOINT_TYPE_PIN => 0,
      JOINT_TYPE_GROOVE => 1,
      JOINT_TYPE_DAMPED_SPRING => 2,
      JOINT_TYPE_MAX => 3);
   for JointType'Size use 64;

   type JointParam is
     (JOINT_PARAM_BIAS,
      JOINT_PARAM_MAX_BIAS,
      JOINT_PARAM_MAX_FORCE);
   for JointParam use
     (JOINT_PARAM_BIAS => 0,
      JOINT_PARAM_MAX_BIAS => 1,
      JOINT_PARAM_MAX_FORCE => 2);
   for JointParam'Size use 64;

   type PinJointParam is
     (PIN_JOINT_SOFTNESS,
      PIN_JOINT_LIMIT_UPPER,
      PIN_JOINT_LIMIT_LOWER,
      PIN_JOINT_MOTOR_TARGET_VELOCITY);
   for PinJointParam use
     (PIN_JOINT_SOFTNESS => 0,
      PIN_JOINT_LIMIT_UPPER => 1,
      PIN_JOINT_LIMIT_LOWER => 2,
      PIN_JOINT_MOTOR_TARGET_VELOCITY => 3);
   for PinJointParam'Size use 64;

   type PinJointFlag is
     (PIN_JOINT_FLAG_ANGULAR_LIMIT_ENABLED,
      PIN_JOINT_FLAG_MOTOR_ENABLED);
   for PinJointFlag use
     (PIN_JOINT_FLAG_ANGULAR_LIMIT_ENABLED => 0,
      PIN_JOINT_FLAG_MOTOR_ENABLED => 1);
   for PinJointFlag'Size use 64;

   type DampedSpringParam is
     (DAMPED_SPRING_REST_LENGTH,
      DAMPED_SPRING_STIFFNESS,
      DAMPED_SPRING_DAMPING);
   for DampedSpringParam use
     (DAMPED_SPRING_REST_LENGTH => 0,
      DAMPED_SPRING_STIFFNESS => 1,
      DAMPED_SPRING_DAMPING => 2);
   for DampedSpringParam'Size use 64;

   type CCDMode is
     (CCD_MODE_DISABLED,
      CCD_MODE_CAST_RAY,
      CCD_MODE_CAST_SHAPE);
   for CCDMode use
     (CCD_MODE_DISABLED => 0,
      CCD_MODE_CAST_RAY => 1,
      CCD_MODE_CAST_SHAPE => 2);
   for CCDMode'Size use 64;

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

   --  The engine's one instance of this class.
   function Singleton return PhysicsServer2D;

   function World_Boundary_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Separation_Ray_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Segment_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Circle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Rectangle_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Capsule_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Convex_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   function Concave_Polygon_Shape_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   procedure Shape_Set_Data
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID;
      Data  : Godot.Variant);

   function Shape_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Shape : Godot.RID) return Godot.PhysicsServer2D.ShapeType;

   function Shape_Get_Data (Self : Godot.PhysicsServer2D.PhysicsServer2D; Shape : Godot.RID) return Godot.Variant;

   function Space_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   procedure Space_Set_Active
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Space  : Godot.RID;
      Active : Boolean);

   function Space_Is_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Space : Godot.RID) return Boolean;

   procedure Space_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter;
      Value : Float);

   function Space_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID;
      Param : Godot.PhysicsServer2D.SpaceParameter) return Float;

   function Space_Get_Direct_State
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Space : Godot.RID) return Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Class;

   function Area_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   procedure Area_Set_Space
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Space : Godot.RID);

   function Area_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Godot.RID;

   procedure Area_Add_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape     : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled  : Boolean := False);

   procedure Area_Set_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Shape     : Godot.RID);

   procedure Area_Set_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Transform : Godot.Transform2D);

   procedure Area_Set_Shape_Disabled
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer;
      Disabled  : Boolean);

   function Area_Get_Shape_Count (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID) return Integer;

   function Area_Get_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.RID;

   function Area_Get_Shape_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer) return Godot.Transform2D;

   procedure Area_Remove_Shape
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Shape_Idx : Integer);

   procedure Area_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Area : Godot.RID);

   procedure Area_Set_Collision_Layer
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Layer : Interfaces.Unsigned_32);

   function Area_Get_Collision_Layer
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   procedure Area_Set_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Mask : Interfaces.Unsigned_32);

   function Area_Get_Collision_Mask
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_32;

   procedure Area_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter;
      Value : Godot.Variant);

   procedure Area_Set_Transform
     (Self      : Godot.PhysicsServer2D.PhysicsServer2D;
      Area      : Godot.RID;
      Transform : Godot.Transform2D);

   function Area_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Area  : Godot.RID;
      Param : Godot.PhysicsServer2D.AreaParameter) return Godot.Variant;

   function Area_Get_Transform
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Godot.Transform2D;

   procedure Area_Attach_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   function Area_Get_Object_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_64;

   procedure Area_Attach_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID;
      Id   : Interfaces.Unsigned_64);

   function Area_Get_Canvas_Instance_Id
     (Self : Godot.PhysicsServer2D.PhysicsServer2D;
      Area : Godot.RID) return Interfaces.Unsigned_64;

   procedure Area_Set_Monitor_Callback
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   procedure Area_Set_Area_Monitor_Callback
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Area     : Godot.RID;
      Callback : Godot.Callable);

   procedure Area_Set_Monitorable
     (Self        : Godot.PhysicsServer2D.PhysicsServer2D;
      Area        : Godot.RID;
      Monitorable : Boolean);

   function Body_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   procedure Body_Set_Space
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Space      : Godot.RID);

   function Body_Get_Space (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID) return Godot.RID;

   procedure Body_Set_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.BodyMode);

   function Body_Get_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.BodyMode;

   procedure Body_Add_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape      : Godot.RID;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Disabled   : Boolean := False);

   procedure Body_Set_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Shape      : Godot.RID);

   procedure Body_Set_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Transform  : Godot.Transform2D);

   function Body_Get_Shape_Count
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer;

   function Body_Get_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.RID;

   function Body_Get_Shape_Transform
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer) return Godot.Transform2D;

   procedure Body_Remove_Shape
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer);

   procedure Body_Clear_Shapes (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID);

   procedure Body_Set_Shape_Disabled
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Disabled   : Boolean);

   procedure Body_Set_Shape_As_One_Way_Collision
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Shape_Idx  : Integer;
      Enable     : Boolean;
      Margin     : Float;
      Direction  : Godot.Vector2 := Godot.Vector2'(0.0, 1.0));

   procedure Body_Attach_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   function Body_Get_Object_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   procedure Body_Attach_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Id         : Interfaces.Unsigned_64);

   function Body_Get_Canvas_Instance_Id
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_64;

   procedure Body_Set_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mode       : Godot.PhysicsServer2D.CCDMode);

   function Body_Get_Continuous_Collision_Detection_Mode
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsServer2D.CCDMode;

   procedure Body_Set_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Layer      : Interfaces.Unsigned_32);

   function Body_Get_Collision_Layer
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Body_Set_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Mask       : Interfaces.Unsigned_32);

   function Body_Get_Collision_Mask
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Interfaces.Unsigned_32;

   procedure Body_Set_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Priority   : Float);

   function Body_Get_Collision_Priority
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float;

   procedure Body_Set_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter;
      Value      : Godot.Variant);

   function Body_Get_Param
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Param      : Godot.PhysicsServer2D.BodyParameter) return Godot.Variant;

   procedure Body_Reset_Mass_Properties (Self : Godot.PhysicsServer2D.PhysicsServer2D; Body_Value : Godot.RID);

   procedure Body_Set_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState;
      Value      : Godot.Variant);

   function Body_Get_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      State      : Godot.PhysicsServer2D.BodyState) return Godot.Variant;

   procedure Body_Apply_Central_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2);

   procedure Body_Apply_Torque_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Float);

   procedure Body_Apply_Impulse
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Impulse    : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Body_Apply_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   procedure Body_Apply_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Body_Apply_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   procedure Body_Add_Constant_Central_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   procedure Body_Add_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2;
      Position   : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Body_Add_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   procedure Body_Set_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Force      : Godot.Vector2);

   function Body_Get_Constant_Force
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.Vector2;

   procedure Body_Set_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Torque     : Float);

   function Body_Get_Constant_Torque
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Float;

   procedure Body_Set_Axis_Velocity
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Axis_Velocity : Godot.Vector2);

   procedure Body_Add_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   procedure Body_Remove_Collision_Exception
     (Self          : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value    : Godot.RID;
      Excepted_Body : Godot.RID);

   procedure Body_Set_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Amount     : Integer);

   function Body_Get_Max_Contacts_Reported
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Integer;

   procedure Body_Set_Omit_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID;
      Enable     : Boolean);

   function Body_Is_Omitting_Force_Integration
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Boolean;

   procedure Body_Set_State_Sync_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable);

   procedure Body_Set_Force_Integration_Callback
     (Self           : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value     : Godot.RID;
      Callable_Value : Godot.Callable;
      Userdata       : Godot.Variant := Godot.NIL);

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

   function Body_Get_Direct_State
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Body_Value : Godot.RID) return Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class;

   function Joint_Create (Self : Godot.PhysicsServer2D.PhysicsServer2D) return Godot.RID;

   procedure Joint_Clear (Self : Godot.PhysicsServer2D.PhysicsServer2D; Joint : Godot.RID);

   procedure Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam;
      Value : Float);

   function Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.JointParam) return Float;

   procedure Joint_Disable_Collisions_Between_Bodies
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Disable : Boolean);

   function Joint_Is_Disabled_Collisions_Between_Bodies
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Boolean;

   procedure Joint_Make_Pin
     (Self   : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint  : Godot.RID;
      Anchor : Godot.Vector2;
      Body_A : Godot.RID;
      Body_B : Godot.RID := Godot.Empty);

   procedure Joint_Make_Groove
     (Self       : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint      : Godot.RID;
      Groove_1_A : Godot.Vector2;
      Groove_2_A : Godot.Vector2;
      Anchor_B   : Godot.Vector2;
      Body_A     : Godot.RID := Godot.Empty;
      Body_B     : Godot.RID := Godot.Empty);

   procedure Joint_Make_Damped_Spring
     (Self     : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint    : Godot.RID;
      Anchor_A : Godot.Vector2;
      Anchor_B : Godot.Vector2;
      Body_A   : Godot.RID;
      Body_B   : Godot.RID := Godot.Empty);

   procedure Pin_Joint_Set_Flag
     (Self    : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint   : Godot.RID;
      Flag    : Godot.PhysicsServer2D.PinJointFlag;
      Enabled : Boolean);

   function Pin_Joint_Get_Flag
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Flag  : Godot.PhysicsServer2D.PinJointFlag) return Boolean;

   procedure Pin_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam;
      Value : Float);

   function Pin_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.PinJointParam) return Float;

   procedure Damped_Spring_Joint_Set_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam;
      Value : Float);

   function Damped_Spring_Joint_Get_Param
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID;
      Param : Godot.PhysicsServer2D.DampedSpringParam) return Float;

   function Joint_Get_Type
     (Self  : Godot.PhysicsServer2D.PhysicsServer2D;
      Joint : Godot.RID) return Godot.PhysicsServer2D.JointType;

   procedure Free_Rid (Self : Godot.PhysicsServer2D.PhysicsServer2D; Rid_Value : Godot.RID);

   procedure Set_Active (Self : Godot.PhysicsServer2D.PhysicsServer2D; Active : Boolean);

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
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "PhysicsServer2D", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsServer2D;
