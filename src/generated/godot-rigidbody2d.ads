--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsBody2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.PhysicsMaterial;
limited with Godot.Viewport;

package Godot.RigidBody2D is

   --  A 2D physics body that is moved by a physics simulation.
   --
   --  RigidBody2D implements full 2D physics. It cannot be controlled directly, instead, you must apply forces
   --  to it (gravity, impulses, etc.), and the physics simulation will calculate the resulting movement,
   --  rotation, react to collisions, and affect other physics bodies in its path.
   --  The body's behavior can be adjusted via lock_rotation, freeze, and freeze_mode. By changing various
   --  properties of the object, such as mass, you can control how the physics simulation acts on it.
   --  A rigid body will always maintain its shape and size, even when forces are applied to it. It is useful for
   --  objects that can be interacted with in an environment, such as a tree that can be knocked over or a stack
   --  of crates that can be pushed around.
   --  If you need to directly affect the body, prefer Integrate_Forces as it allows you to directly access the
   --  physics state.
   --  If you need to override the default physics behavior, you can write a custom force integration function.
   --  See custom_integrator.
   --  Note: Changing the 2D transform or linear_velocity of a RigidBody2D very often may lead to some
   --  unpredictable behaviors. This also happens when a RigidBody2D is the descendant of a constantly moving
   --  node, like another RigidBody2D, as that will cause its global transform to be set whenever its ancestor
   --  moves.
   type RigidBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   type FreezeMode is
      --  Static body freeze mode (default). The body is not affected by gravity and forces. It can be only
      --  moved by user code and doesn't collide with other bodies along its path.
     (FREEZE_MODE_STATIC,
      --  Kinematic body freeze mode. Similar to FREEZE_MODE_STATIC, but collides with other bodies along its
      --  path when moved. Useful for a frozen body that needs to be animated.
      FREEZE_MODE_KINEMATIC);
   for FreezeMode use
     (FREEZE_MODE_STATIC => 0,
      FREEZE_MODE_KINEMATIC => 1);
   for FreezeMode'Size use 64;

   type CenterOfMassMode is
      --  In this mode, the body's center of mass is calculated automatically based on its shapes. This
      --  assumes that the shapes' origins are also their center of mass.
     (CENTER_OF_MASS_MODE_AUTO,
      --  In this mode, the body's center of mass is set through center_of_mass. Defaults to the body's origin
      --  position.
      CENTER_OF_MASS_MODE_CUSTOM);
   for CenterOfMassMode use
     (CENTER_OF_MASS_MODE_AUTO => 0,
      CENTER_OF_MASS_MODE_CUSTOM => 1);
   for CenterOfMassMode'Size use 64;

   type DampMode is
      --  In this mode, the body's damping value is added to any value set in areas or the default value.
     (DAMP_MODE_COMBINE,
      --  In this mode, the body's damping value replaces any value set in areas or the default value.
      DAMP_MODE_REPLACE);
   for DampMode use
     (DAMP_MODE_COMBINE => 0,
      DAMP_MODE_REPLACE => 1);
   for DampMode'Size use 64;

   type CCDMode is
      --  Continuous collision detection disabled. This is the fastest way to detect body collisions, but can
      --  miss small, fast-moving objects.
     (CCD_MODE_DISABLED,
      --  Continuous collision detection enabled using raycasting. This is faster than shapecasting but less
      --  precise.
      CCD_MODE_CAST_RAY,
      --  Continuous collision detection enabled using shapecasting. This is the slowest CCD method and the
      --  most precise.
      CCD_MODE_CAST_SHAPE);
   for CCDMode use
     (CCD_MODE_DISABLED => 0,
      CCD_MODE_CAST_RAY => 1,
      CCD_MODE_CAST_SHAPE => 2);
   for CCDMode'Size use 64;

   --  A new RigidBody2D, like RigidBody2D.new () in GDScript.
   function Create return RigidBody2D'Class;

   --  The body's mass.
   procedure Set_Mass (Self : Godot.RigidBody2D.RigidBody2D; Mass : Float);

   --  The body's mass.
   function Get_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  The body's moment of inertia. This is like mass, but for rotation: it determines how much torque it takes
   --  to rotate the body. The moment of inertia is usually computed automatically from the mass and the shapes,
   --  but this property allows you to set a custom value.
   --  If set to 0, inertia is automatically computed (default value).
   --  Note: This value does not change when inertia is automatically computed. Use PhysicsServer2D to get the
   --  computed inertia.
   --
   --    @onready var ball = $Ball
   --
   --    func get_ball_inertia():
   --        return 1.0 / PhysicsServer2D.body_get_direct_state(ball.get_rid()).inverse_inertia
   function Get_Inertia (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  The body's moment of inertia. This is like mass, but for rotation: it determines how much torque it takes
   --  to rotate the body. The moment of inertia is usually computed automatically from the mass and the shapes,
   --  but this property allows you to set a custom value.
   --  If set to 0, inertia is automatically computed (default value).
   --  Note: This value does not change when inertia is automatically computed. Use PhysicsServer2D to get the
   --  computed inertia.
   --
   --    @onready var ball = $Ball
   --
   --    func get_ball_inertia():
   --        return 1.0 / PhysicsServer2D.body_get_direct_state(ball.get_rid()).inverse_inertia
   procedure Set_Inertia (Self : Godot.RigidBody2D.RigidBody2D; Inertia : Float);

   --  Defines the way the body's center of mass is set.
   procedure Set_Center_Of_Mass_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CenterOfMassMode);

   --  Defines the way the body's center of mass is set.
   function Get_Center_Of_Mass_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CenterOfMassMode;

   --  The body's custom center of mass, relative to the body's origin position, when center_of_mass_mode is set
   --  to CENTER_OF_MASS_MODE_CUSTOM. This is the balanced point of the body, where applied forces only cause
   --  linear acceleration. Applying forces outside of the center of mass causes angular acceleration.
   --  When center_of_mass_mode is set to CENTER_OF_MASS_MODE_AUTO (default value), the center of mass is
   --  automatically determined, but this does not update the value of center_of_mass.
   procedure Set_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D; Center_Of_Mass : Godot.Vector2);

   --  The body's custom center of mass, relative to the body's origin position, when center_of_mass_mode is set
   --  to CENTER_OF_MASS_MODE_CUSTOM. This is the balanced point of the body, where applied forces only cause
   --  linear acceleration. Applying forces outside of the center of mass causes angular acceleration.
   --  When center_of_mass_mode is set to CENTER_OF_MASS_MODE_AUTO (default value), the center of mass is
   --  automatically determined, but this does not update the value of center_of_mass.
   function Get_Center_Of_Mass (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   --  The physics material override for the body.
   --  If a material is assigned to this property, it will be used instead of any other physics material, such as
   --  an inherited one.
   procedure Set_Physics_Material_Override
     (Self                      : Godot.RigidBody2D.RigidBody2D;
      Physics_Material_Override : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   --  The physics material override for the body.
   --  If a material is assigned to this property, it will be used instead of any other physics material, such as
   --  an inherited one.
   function Get_Physics_Material_Override
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   --  Multiplies the gravity applied to the body. The body's gravity is calculated from the
   --  ProjectSettings.physics/2d/default_gravity project setting and/or any additional gravity vector applied by
   --  Area2Ds.
   procedure Set_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D; Gravity_Scale : Float);

   --  Multiplies the gravity applied to the body. The body's gravity is calculated from the
   --  ProjectSettings.physics/2d/default_gravity project setting and/or any additional gravity vector applied by
   --  Area2Ds.
   function Get_Gravity_Scale (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  Defines how linear_damp is applied.
   procedure Set_Linear_Damp_Mode
     (Self             : Godot.RigidBody2D.RigidBody2D;
      Linear_Damp_Mode : Godot.RigidBody2D.DampMode);

   --  Defines how linear_damp is applied.
   function Get_Linear_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode;

   --  Defines how angular_damp is applied.
   procedure Set_Angular_Damp_Mode
     (Self              : Godot.RigidBody2D.RigidBody2D;
      Angular_Damp_Mode : Godot.RigidBody2D.DampMode);

   --  Defines how angular_damp is applied.
   function Get_Angular_Damp_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.DampMode;

   --  Damps the body's movement. By default, the body will use the
   --  ProjectSettings.physics/2d/default_linear_damp setting or any value override set by an Area2D the body is
   --  in. Depending on linear_damp_mode, you can set linear_damp to be added to or to replace the body's damping
   --  value.
   --  See ProjectSettings.physics/2d/default_linear_damp for more details about damping.
   procedure Set_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D; Linear_Damp : Float);

   --  Damps the body's movement. By default, the body will use the
   --  ProjectSettings.physics/2d/default_linear_damp setting or any value override set by an Area2D the body is
   --  in. Depending on linear_damp_mode, you can set linear_damp to be added to or to replace the body's damping
   --  value.
   --  See ProjectSettings.physics/2d/default_linear_damp for more details about damping.
   function Get_Linear_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  Damps the body's rotation. By default, the body will use the
   --  ProjectSettings.physics/2d/default_angular_damp setting or any value override set by an Area2D the body is
   --  in. Depending on angular_damp_mode, you can set angular_damp to be added to or to replace the body's
   --  damping value.
   --  See ProjectSettings.physics/2d/default_angular_damp for more details about damping.
   procedure Set_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D; Angular_Damp : Float);

   --  Damps the body's rotation. By default, the body will use the
   --  ProjectSettings.physics/2d/default_angular_damp setting or any value override set by an Area2D the body is
   --  in. Depending on angular_damp_mode, you can set angular_damp to be added to or to replace the body's
   --  damping value.
   --  See ProjectSettings.physics/2d/default_angular_damp for more details about damping.
   function Get_Angular_Damp (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  The body's linear velocity in pixels per second. Can be used sporadically, but don't set this every frame,
   --  because physics may run in another thread and runs at a different granularity. Use Integrate_Forces as
   --  your process loop for precise control of the body state.
   procedure Set_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Linear_Velocity : Godot.Vector2);

   --  The body's linear velocity in pixels per second. Can be used sporadically, but don't set this every frame,
   --  because physics may run in another thread and runs at a different granularity. Use Integrate_Forces as
   --  your process loop for precise control of the body state.
   function Get_Linear_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   --  The body's rotational velocity in radians per second.
   procedure Set_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Angular_Velocity : Float);

   --  The body's rotational velocity in radians per second.
   function Get_Angular_Velocity (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  The maximum number of contacts that will be recorded. Requires a value greater than 0 and contact_monitor
   --  to be set to true to start to register contacts. Use Get_Contact_Count to retrieve the count or
   --  Get_Colliding_Bodies to retrieve bodies that have been collided with.
   --  Note: The number of contacts is different from the number of collisions. Collisions between parallel edges
   --  will result in two contacts (one at each end), and collisions between parallel faces will result in four
   --  contacts (one at each corner).
   procedure Set_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D; Amount : Integer);

   --  The maximum number of contacts that will be recorded. Requires a value greater than 0 and contact_monitor
   --  to be set to true to start to register contacts. Use Get_Contact_Count to retrieve the count or
   --  Get_Colliding_Bodies to retrieve bodies that have been collided with.
   --  Note: The number of contacts is different from the number of collisions. Collisions between parallel edges
   --  will result in two contacts (one at each end), and collisions between parallel faces will result in four
   --  contacts (one at each corner).
   function Get_Max_Contacts_Reported (Self : Godot.RigidBody2D.RigidBody2D) return Integer;

   --  Returns the number of contacts this body has with other bodies. By default, this returns 0 unless bodies
   --  are configured to monitor contacts (see contact_monitor).
   --  Note: To retrieve the colliding bodies, use Get_Colliding_Bodies.
   function Get_Contact_Count (Self : Godot.RigidBody2D.RigidBody2D) return Integer;

   --  If true, the standard force integration (like gravity or damping) will be disabled for this body. Other
   --  than collision response, the body will only move as determined by the Integrate_Forces method, if that
   --  virtual method is overridden.
   --  Setting this property will call the method PhysicsServer2D.Body_Set_Omit_Force_Integration internally.
   procedure Set_Use_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D; Enable : Boolean);

   --  If true, the standard force integration (like gravity or damping) will be disabled for this body. Other
   --  than collision response, the body will only move as determined by the Integrate_Forces method, if that
   --  virtual method is overridden.
   --  Setting this property will call the method PhysicsServer2D.Body_Set_Omit_Force_Integration internally.
   function Is_Using_Custom_Integrator (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  If true, the RigidBody2D will emit signals when it collides with another body.
   --  Note: By default the maximum contacts reported is set to 0, meaning nothing will be recorded, see
   --  max_contacts_reported.
   procedure Set_Contact_Monitor (Self : Godot.RigidBody2D.RigidBody2D; Enabled : Boolean);

   --  If true, the RigidBody2D will emit signals when it collides with another body.
   --  Note: By default the maximum contacts reported is set to 0, meaning nothing will be recorded, see
   --  max_contacts_reported.
   function Is_Contact_Monitor_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  Continuous collision detection mode.
   --  Continuous collision detection tries to predict where a moving body will collide instead of moving it and
   --  correcting its movement after collision. Continuous collision detection is slower, but more precise and
   --  misses fewer collisions with small, fast-moving objects. Raycasting and shapecasting methods are
   --  available.
   procedure Set_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D;
      Mode : Godot.RigidBody2D.CCDMode);

   --  Continuous collision detection mode.
   --  Continuous collision detection tries to predict where a moving body will collide instead of moving it and
   --  correcting its movement after collision. Continuous collision detection is slower, but more precise and
   --  misses fewer collisions with small, fast-moving objects. Raycasting and shapecasting methods are
   --  available.
   function Get_Continuous_Collision_Detection_Mode
     (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.CCDMode;

   --  Returns the body's velocity at the given relative position.
   --  Local_Position is the offset from the body origin in global coordinates.
   --  See also Get_Velocity_At_Position.
   function Get_Velocity_At_Local_Position
     (Self           : Godot.RigidBody2D.RigidBody2D;
      Local_Position : Godot.Vector2) return Godot.Vector2;

   --  Returns the body's velocity at the given global position.
   --  This is equivalent to get_velocity_at_local_position(global_point - global_position).
   --  See also Get_Velocity_At_Local_Position.
   function Get_Velocity_At_Position
     (Self         : Godot.RigidBody2D.RigidBody2D;
      Global_Point : Godot.Vector2) return Godot.Vector2;

   --  Sets the body's velocity on the given axis. The velocity in the given vector axis will be set as the given
   --  vector length. This is useful for jumping behavior.
   procedure Set_Axis_Velocity (Self : Godot.RigidBody2D.RigidBody2D; Axis_Velocity : Godot.Vector2);

   --  Applies a directional impulse without affecting rotation.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  This is equivalent to using Apply_Impulse at the body's center of mass.
   procedure Apply_Central_Impulse
     (Self    : Godot.RigidBody2D.RigidBody2D;
      Impulse : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Applies a positioned impulse to the body.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Position is the offset from the body origin in global coordinates.
   procedure Apply_Impulse
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Impulse  : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Applies a rotational impulse to the body without affecting the position.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the "_force"
   --  functions otherwise).
   --  Note: inertia is required for this to work. To have inertia, an active CollisionShape2D must be a child of
   --  the node, or you can manually set inertia.
   procedure Apply_Torque_Impulse (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   --  Applies a directional force without affecting rotation. A force is time dependent and meant to be applied
   --  every physics update.
   --  This is equivalent to using Apply_Force at the body's center of mass.
   procedure Apply_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   --  Applies a positioned force to the body. A force is time dependent and meant to be applied every physics
   --  update.
   --  Position is the offset from the body origin in global coordinates.
   procedure Apply_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Applies a rotational force without affecting position. A force is time dependent and meant to be applied
   --  every physics update.
   --  Note: inertia is required for this to work. To have inertia, an active CollisionShape2D must be a child of
   --  the node, or you can manually set inertia.
   procedure Apply_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   --  Adds a constant directional force without affecting rotation that keeps being applied over time until
   --  cleared with constant_force = Vector2(0, 0).
   --  This is equivalent to using Add_Constant_Force at the body's center of mass.
   procedure Add_Constant_Central_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   --  Adds a constant positioned force to the body that keeps being applied over time until cleared with
   --  constant_force = Vector2(0, 0).
   --  Position is the offset from the body origin in global coordinates.
   procedure Add_Constant_Force
     (Self     : Godot.RigidBody2D.RigidBody2D;
      Force    : Godot.Vector2;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Adds a constant rotational force without affecting position that keeps being applied over time until
   --  cleared with constant_torque = 0.
   procedure Add_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   --  The body's total constant positional forces applied during each physics update.
   --  See Add_Constant_Force and Add_Constant_Central_Force.
   procedure Set_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D; Force : Godot.Vector2);

   --  The body's total constant positional forces applied during each physics update.
   --  See Add_Constant_Force and Add_Constant_Central_Force.
   function Get_Constant_Force (Self : Godot.RigidBody2D.RigidBody2D) return Godot.Vector2;

   --  The body's total constant rotational forces applied during each physics update.
   --  See Add_Constant_Torque.
   procedure Set_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D; Torque : Float);

   --  The body's total constant rotational forces applied during each physics update.
   --  See Add_Constant_Torque.
   function Get_Constant_Torque (Self : Godot.RigidBody2D.RigidBody2D) return Float;

   --  If true, the body will not move and will not calculate forces until woken up by another body through, for
   --  example, a collision, or by using the Apply_Impulse or Apply_Force methods.
   procedure Set_Sleeping (Self : Godot.RigidBody2D.RigidBody2D; Sleeping : Boolean);

   --  If true, the body will not move and will not calculate forces until woken up by another body through, for
   --  example, a collision, or by using the Apply_Impulse or Apply_Force methods.
   function Is_Sleeping (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  If true, the body can enter sleep mode when there is no movement. See sleeping.
   procedure Set_Can_Sleep (Self : Godot.RigidBody2D.RigidBody2D; Able_To_Sleep : Boolean);

   --  If true, the body can enter sleep mode when there is no movement. See sleeping.
   function Is_Able_To_Sleep (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  If true, the body cannot rotate. Gravity and forces only apply linear movement.
   procedure Set_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Lock_Rotation : Boolean);

   --  If true, the body cannot rotate. Gravity and forces only apply linear movement.
   function Is_Lock_Rotation_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  If true, the body is frozen. Gravity and forces are not applied anymore.
   --  See freeze_mode to set the body's behavior when frozen.
   --  Note: For a body that is always frozen, use StaticBody2D or AnimatableBody2D instead.
   procedure Set_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Boolean);

   --  If true, the body is frozen. Gravity and forces are not applied anymore.
   --  See freeze_mode to set the body's behavior when frozen.
   --  Note: For a body that is always frozen, use StaticBody2D or AnimatableBody2D instead.
   function Is_Freeze_Enabled (Self : Godot.RigidBody2D.RigidBody2D) return Boolean;

   --  The body's freeze mode. Determines the body's behavior when freeze is true.
   --  Note: For a body that is always frozen, use StaticBody2D or AnimatableBody2D instead.
   procedure Set_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D; Freeze_Mode : Godot.RigidBody2D.FreezeMode);

   --  The body's freeze mode. Determines the body's behavior when freeze is true.
   --  Note: For a body that is always frozen, use StaticBody2D or AnimatableBody2D instead.
   function Get_Freeze_Mode (Self : Godot.RigidBody2D.RigidBody2D) return Godot.RigidBody2D.FreezeMode;

   --  Returns a list of the bodies colliding with this one. Requires contact_monitor to be set to true and
   --  max_contacts_reported to be set high enough to detect all the collisions.
   --  Note: The result of this test is not immediate after moving objects. For performance, list of collisions
   --  is updated once per frame and before the physics step. Consider using signals instead.
   --  Godot types: the result is Array[Node2D].
   function Get_Colliding_Bodies (Self : Godot.RigidBody2D.RigidBody2D) return Godot.GArray;

   --  Make Extended, an Ada type derived from RigidBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RigidBody2D.RigidBody2D with private;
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
      --  Called during physics processing, allowing you to read and safely modify the simulation state for
      --  the object. By default, it is called before the standard force integration, but the
      --  custom_integrator property allows you to disable the standard force integration and do fully custom
      --  force integration for a body.
      Integrate_Forces :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class) := null;
      --  Detects unhandled mouse and touch InputEvents through Event when they happen while hovering over the
      --  object. Gesture events are not detected. Viewport is the Viewport that the event originated in (for
      --  viewports other than the main one to be detected, Viewport.physics_object_picking needs to be set to
      --  true). Shape_Idx is the index of the detected shape from PhysicsServer2D. (Godot's _input_event; in
      --  full: Godot.CollisionObject2D.Extension)
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      --  Called when the mouse pointer enters any of this object's shapes. Requires input_pickable to be true
      --  and at least one collision_layer bit to be set. Note that moving between different shapes within a
      --  single CollisionObject2D won't cause this function to be called. (Godot's _mouse_enter; in full:
      --  Godot.CollisionObject2D.Extension)
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the mouse pointer exits all this object's shapes. Requires input_pickable to be true and
      --  at least one collision_layer bit to be set. Note that moving between different shapes within a
      --  single CollisionObject2D won't cause this function to be called. (Godot's _mouse_exit; in full:
      --  Godot.CollisionObject2D.Extension)
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the mouse pointer enters any of this object's shapes or moves from one shape to another.
      --  Shape_Idx is the child index of the newly entered Shape2D. Requires input_pickable to be true and at
      --  least one collision_layer bit to be called. (Godot's _mouse_shape_enter; in full:
      --  Godot.CollisionObject2D.Extension)
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      --  Called when the mouse pointer exits any of this object's shapes. Shape_Idx is the child index of the
      --  exited Shape2D. Requires input_pickable to be true and at least one collision_layer bit to be
      --  called. (Godot's _mouse_shape_exit; in full: Godot.CollisionObject2D.Extension)
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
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
        (Extended, Name, "RigidBody2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RigidBody2D;
