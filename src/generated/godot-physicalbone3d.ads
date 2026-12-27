--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsBody3D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState3D;

package Godot.PhysicalBone3D is

   --  A physics body used to make bones in a Skeleton3D react to physics.
   --
   --  The PhysicalBone3D node is a physics body that can be used to make bones in a Skeleton3D react to physics.
   --  Note: In order to detect physical bones with raycasts, the SkeletonModifier3D.active property of the
   --  parent PhysicalBoneSimulator3D must be true and the Skeleton3D's bone must be assigned to PhysicalBone3D
   --  correctly; it means that Get_Bone_Id should return a valid id (>= 0).
   type PhysicalBone3D is new Godot.PhysicsBody3D.PhysicsBody3D with null record;

   type DampMode is
      --  In this mode, the body's damping value is added to any value set in areas or the default value.
     (DAMP_MODE_COMBINE,
      --  In this mode, the body's damping value replaces any value set in areas or the default value.
      DAMP_MODE_REPLACE);
   for DampMode use
     (DAMP_MODE_COMBINE => 0,
      DAMP_MODE_REPLACE => 1);
   for DampMode'Size use 64;

   type JointType is
      --  No joint is applied to the PhysicsBone3D.
     (JOINT_TYPE_NONE,
      --  A pin joint is applied to the PhysicsBone3D.
      JOINT_TYPE_PIN,
      --  A cone joint is applied to the PhysicsBone3D.
      JOINT_TYPE_CONE,
      --  A hinge joint is applied to the PhysicsBone3D.
      JOINT_TYPE_HINGE,
      --  A slider joint is applied to the PhysicsBone3D.
      JOINT_TYPE_SLIDER,
      --  A 6 degrees of freedom joint is applied to the PhysicsBone3D.
      JOINT_TYPE_6DOF);
   for JointType use
     (JOINT_TYPE_NONE => 0,
      JOINT_TYPE_PIN => 1,
      JOINT_TYPE_CONE => 2,
      JOINT_TYPE_HINGE => 3,
      JOINT_TYPE_SLIDER => 4,
      JOINT_TYPE_6DOF => 5);
   for JointType'Size use 64;

   --  A new PhysicalBone3D, like PhysicalBone3D.new () in GDScript.
   function Create return PhysicalBone3D'Class;

   --  Applies a directional impulse without affecting rotation.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the
   --  "_integrate_forces" functions otherwise).
   --  This is equivalent to using Apply_Impulse at the body's center of mass.
   procedure Apply_Central_Impulse (Self : Godot.PhysicalBone3D.PhysicalBone3D; Impulse : Godot.Vector3);

   --  Applies a positioned impulse to the PhysicsBone3D.
   --  An impulse is time-independent! Applying an impulse every frame would result in a framerate-dependent
   --  force. For this reason, it should only be used when simulating one-time impacts (use the
   --  "_integrate_forces" functions otherwise).
   --  Position is the offset from the PhysicsBone3D origin in global coordinates.
   procedure Apply_Impulse
     (Self     : Godot.PhysicalBone3D.PhysicalBone3D;
      Impulse  : Godot.Vector3;
      Position : Godot.Vector3 := Godot.Vector3'(0.0, 0.0, 0.0));

   --  Sets the joint type.
   procedure Set_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D; Joint_Type : Godot.PhysicalBone3D.JointType);

   --  Sets the joint type.
   function Get_Joint_Type (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.JointType;

   --  Returns the joint's internal RID from the PhysicsServer3D.
   function Get_Joint_Rid (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.RID;

   --  Sets the joint's transform.
   procedure Set_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D);

   --  Sets the joint's transform.
   function Get_Joint_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D;

   --  Sets the joint's rotation in radians.
   procedure Set_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D; Euler : Godot.Vector3);

   --  Sets the joint's rotation in radians.
   function Get_Joint_Rotation (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   --  Sets the body's transform.
   procedure Set_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D; Offset : Godot.Transform3D);

   --  Sets the body's transform.
   function Get_Body_Offset (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Transform3D;

   --  Returns true if the PhysicsBone3D is allowed to simulate physics.
   function Get_Simulate_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   --  Returns true if the PhysicsBone3D is currently simulating physics.
   function Is_Simulating_Physics (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   --  Returns the unique identifier of the PhysicsBone3D.
   function Get_Bone_Id (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Integer;

   --  The body's mass.
   procedure Set_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D; Mass : Float);

   --  The body's mass.
   function Get_Mass (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  The body's friction, from 0 (frictionless) to 1 (max friction).
   procedure Set_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D; Friction : Float);

   --  The body's friction, from 0 (frictionless) to 1 (max friction).
   function Get_Friction (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  The body's bounciness. Values range from 0 (no bounce) to 1 (full bounciness).
   --  Note: Even with bounce set to 1.0, some energy will be lost over time due to linear and angular damping.
   --  To have a PhysicalBone3D that preserves all its energy over time, set bounce to 1.0, linear_damp_mode to
   --  DAMP_MODE_REPLACE, linear_damp to 0.0, angular_damp_mode to DAMP_MODE_REPLACE, and angular_damp to 0.0.
   procedure Set_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D; Bounce : Float);

   --  The body's bounciness. Values range from 0 (no bounce) to 1 (full bounciness).
   --  Note: Even with bounce set to 1.0, some energy will be lost over time due to linear and angular damping.
   --  To have a PhysicalBone3D that preserves all its energy over time, set bounce to 1.0, linear_damp_mode to
   --  DAMP_MODE_REPLACE, linear_damp to 0.0, angular_damp_mode to DAMP_MODE_REPLACE, and angular_damp to 0.0.
   function Get_Bounce (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  This is multiplied by ProjectSettings.physics/3d/default_gravity to produce this body's gravity. For
   --  example, a value of 1.0 will apply normal gravity, 2.0 will apply double the gravity, and 0.5 will apply
   --  half the gravity to this body.
   procedure Set_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D; Gravity_Scale : Float);

   --  This is multiplied by ProjectSettings.physics/3d/default_gravity to produce this body's gravity. For
   --  example, a value of 1.0 will apply normal gravity, 2.0 will apply double the gravity, and 0.5 will apply
   --  half the gravity to this body.
   function Get_Gravity_Scale (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  Defines how linear_damp is applied.
   procedure Set_Linear_Damp_Mode
     (Self             : Godot.PhysicalBone3D.PhysicalBone3D;
      Linear_Damp_Mode : Godot.PhysicalBone3D.DampMode);

   --  Defines how linear_damp is applied.
   function Get_Linear_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode;

   --  Defines how angular_damp is applied.
   procedure Set_Angular_Damp_Mode
     (Self              : Godot.PhysicalBone3D.PhysicalBone3D;
      Angular_Damp_Mode : Godot.PhysicalBone3D.DampMode);

   --  Defines how angular_damp is applied.
   function Get_Angular_Damp_Mode (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.PhysicalBone3D.DampMode;

   --  Damps the body's movement. By default, the body will use ProjectSettings.physics/3d/default_linear_damp or
   --  any value override set by an Area3D the body is in. Depending on linear_damp_mode, linear_damp may be
   --  added to or replace the body's damping value.
   --  See ProjectSettings.physics/3d/default_linear_damp for more details about damping.
   procedure Set_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Damp : Float);

   --  Damps the body's movement. By default, the body will use ProjectSettings.physics/3d/default_linear_damp or
   --  any value override set by an Area3D the body is in. Depending on linear_damp_mode, linear_damp may be
   --  added to or replace the body's damping value.
   --  See ProjectSettings.physics/3d/default_linear_damp for more details about damping.
   function Get_Linear_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  Damps the body's rotation. By default, the body will use the
   --  ProjectSettings.physics/3d/default_angular_damp project setting or any value override set by an Area3D the
   --  body is in. Depending on angular_damp_mode, you can set angular_damp to be added to or to replace the
   --  body's damping value.
   --  See ProjectSettings.physics/3d/default_angular_damp for more details about damping.
   procedure Set_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Damp : Float);

   --  Damps the body's rotation. By default, the body will use the
   --  ProjectSettings.physics/3d/default_angular_damp project setting or any value override set by an Area3D the
   --  body is in. Depending on angular_damp_mode, you can set angular_damp to be added to or to replace the
   --  body's damping value.
   --  See ProjectSettings.physics/3d/default_angular_damp for more details about damping.
   function Get_Angular_Damp (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Float;

   --  The body's linear velocity in units per second. Can be used sporadically, but don't set this every frame,
   --  because physics may run in another thread and runs at a different granularity. Use Integrate_Forces as
   --  your process loop for precise control of the body state.
   procedure Set_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Linear_Velocity : Godot.Vector3);

   --  The body's linear velocity in units per second. Can be used sporadically, but don't set this every frame,
   --  because physics may run in another thread and runs at a different granularity. Use Integrate_Forces as
   --  your process loop for precise control of the body state.
   function Get_Linear_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   --  The PhysicalBone3D's rotational velocity in radians per second.
   procedure Set_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D; Angular_Velocity : Godot.Vector3);

   --  The PhysicalBone3D's rotational velocity in radians per second.
   function Get_Angular_Velocity (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Godot.Vector3;

   --  If true, the standard force integration (like gravity or damping) will be disabled for this body. Other
   --  than collision response, the body will only move as determined by the Integrate_Forces method, if that
   --  virtual method is overridden.
   --  Setting this property will call the method PhysicsServer3D.Body_Set_Omit_Force_Integration internally.
   procedure Set_Use_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D; Enable : Boolean);

   --  If true, the standard force integration (like gravity or damping) will be disabled for this body. Other
   --  than collision response, the body will only move as determined by the Integrate_Forces method, if that
   --  virtual method is overridden.
   --  Setting this property will call the method PhysicsServer3D.Body_Set_Omit_Force_Integration internally.
   function Is_Using_Custom_Integrator (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   --  If true, the body is deactivated when there is no movement, so it will not take part in the simulation
   --  until it is awakened by an external force.
   procedure Set_Can_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D; Able_To_Sleep : Boolean);

   --  If true, the body is deactivated when there is no movement, so it will not take part in the simulation
   --  until it is awakened by an external force.
   function Is_Able_To_Sleep (Self : Godot.PhysicalBone3D.PhysicalBone3D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicalBone3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalBone3D.PhysicalBone3D with private;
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
           State : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class) := null;
      --  Detects unhandled mouse and touch InputEvents through Event when they happen while hovering over the
      --  object. Gesture events are not detected. Camera is the Camera3D that the event originated in (for
      --  cameras inside viewports other than the main one to be detected, the parent
      --  Viewport.physics_object_picking needs to be set to true). Event_Position is the position hit by a
      --  raycast from the camera to the mouse, in global space. Normal is the normal vector of the surface at
      --  that point in world space. Shape_Idx is the index of the detected shape from PhysicsServer3D.
      --  (Godot's _input_event; in full: Godot.CollisionObject3D.Extension)
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      --  Called when the mouse pointer enters any of this object's shapes. Requires input_ray_pickable to be
      --  true and at least one collision_layer bit to be set. Note that moving between different shapes
      --  within a single CollisionObject3D won't cause this function to be called. (Godot's _mouse_enter; in
      --  full: Godot.CollisionObject3D.Extension)
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the mouse pointer exits all this object's shapes. Requires input_ray_pickable to be true
      --  and at least one collision_layer bit to be set. Note that moving between different shapes within a
      --  single CollisionObject3D won't cause this function to be called. (Godot's _mouse_exit; in full:
      --  Godot.CollisionObject3D.Extension)
      Mouse_Exit :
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
        (Extended, Name, "PhysicalBone3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PhysicalBone3D;
