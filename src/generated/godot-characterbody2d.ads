--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.PhysicsBody2D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.KinematicCollision2D;
limited with Godot.Viewport;

package Godot.CharacterBody2D is

   --  A 2D physics body specialized for characters moved by script.
   --
   --  CharacterBody2D is a specialized class for physics bodies that are meant to be user-controlled. They are
   --  not affected by physics at all, but they affect other physics bodies in their path. They are mainly used
   --  to provide high-level API to move objects with wall and slope detection (Move_And_Slide method) in
   --  addition to the general collision detection provided by PhysicsBody2D.Move_And_Collide. This makes it
   --  useful for highly configurable physics bodies that must move in specific ways and collide with the world,
   --  as is often the case with user-controlled characters.
   --  For game objects that don't require complex movement or collision detection, such as moving platforms,
   --  AnimatableBody2D is simpler to configure.
   type CharacterBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   type MotionMode is
      --  Apply when notions of walls, ceiling and floor are relevant. In this mode the body motion will react
      --  to slopes (acceleration/slowdown). This mode is suitable for sided games like platformers.
     (MOTION_MODE_GROUNDED,
      --  Apply when there is no notion of floor or ceiling. All collisions will be reported as on_wall. In
      --  this mode, when you slide, the speed will always be constant. This mode is suitable for top-down
      --  games.
      MOTION_MODE_FLOATING);
   for MotionMode use
     (MOTION_MODE_GROUNDED => 0,
      MOTION_MODE_FLOATING => 1);
   for MotionMode'Size use 64;

   type PlatformOnLeave is
      --  Add the last platform velocity to the velocity when you leave a moving platform.
     (PLATFORM_ON_LEAVE_ADD_VELOCITY,
      --  Add the last platform velocity to the velocity when you leave a moving platform, but any downward
      --  motion is ignored. It's useful to keep full jump height even when the platform is moving down.
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY,
      --  Do nothing when leaving a platform.
      PLATFORM_ON_LEAVE_DO_NOTHING);
   for PlatformOnLeave use
     (PLATFORM_ON_LEAVE_ADD_VELOCITY => 0,
      PLATFORM_ON_LEAVE_ADD_UPWARD_VELOCITY => 1,
      PLATFORM_ON_LEAVE_DO_NOTHING => 2);
   for PlatformOnLeave'Size use 64;

   --  A new CharacterBody2D, like CharacterBody2D.new () in GDScript.
   function Create return CharacterBody2D'Class;

   --  Moves the body based on velocity. If the body collides with another, it will slide along the other body
   --  (by default only on floor) rather than stop immediately. If the other body is a CharacterBody2D or
   --  RigidBody2D, it will also be affected by the motion of the other body. You can use this to make moving and
   --  rotating platforms, or to make nodes push other nodes.
   --  This method should be used in Node.Physics_Process (or in a method called by Node.Physics_Process), as it
   --  uses the physics step's delta value automatically in calculations. Otherwise, the simulation will run at
   --  an incorrect speed.
   --  Modifies velocity if a slide collision occurred. To get the latest collision call
   --  Get_Last_Slide_Collision, for detailed information about collisions that occurred, use
   --  Get_Slide_Collision.
   --  When the body touches a moving platform, the platform's velocity is automatically added to the body
   --  motion. If a collision occurs due to the platform's motion, it will always be first in the slide
   --  collisions.
   --  The general behavior and available properties change according to the motion_mode.
   --  Returns true if the body collided, otherwise, returns false.
   function Move_And_Slide (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Allows to manually apply a snap to the floor regardless of the body's velocity. This function does nothing
   --  when Is_On_Floor returns true.
   procedure Apply_Floor_Snap (Self : Godot.CharacterBody2D.CharacterBody2D);

   --  Current velocity vector in pixels per second, used and modified during calls to Move_And_Slide.
   --  Note: A common mistake is setting this property to the desired velocity multiplied by delta, which
   --  produces a motion vector in pixels.
   procedure Set_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D; Velocity : Godot.Vector2);

   --  Current velocity vector in pixels per second, used and modified during calls to Move_And_Slide.
   --  Note: A common mistake is setting this property to the desired velocity multiplied by delta, which
   --  produces a motion vector in pixels.
   function Get_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Extra margin used for collision recovery when calling Move_And_Slide.
   --  If the body is at least this close to another body, it will consider them to be colliding and will be
   --  pushed away before performing the actual motion.
   --  A higher value means it's more flexible for detecting collision, which helps with consistently detecting
   --  walls and floors.
   --  A lower value forces the collision algorithm to use more exact detection, so it can be used in cases that
   --  specifically require precision, e.g at very low scale to avoid visible jittering, or for stability with a
   --  stack of character bodies.
   procedure Set_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D; Margin : Float);

   --  Extra margin used for collision recovery when calling Move_And_Slide.
   --  If the body is at least this close to another body, it will consider them to be colliding and will be
   --  pushed away before performing the actual motion.
   --  A higher value means it's more flexible for detecting collision, which helps with consistently detecting
   --  walls and floors.
   --  A lower value forces the collision algorithm to use more exact detection, so it can be used in cases that
   --  specifically require precision, e.g at very low scale to avoid visible jittering, or for stability with a
   --  stack of character bodies.
   function Get_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   --  If true, the body will not slide on slopes when calling Move_And_Slide when the body is standing still.
   --  If false, the body will slide on floor's slopes when velocity applies a downward force.
   function Is_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  If true, the body will not slide on slopes when calling Move_And_Slide when the body is standing still.
   --  If false, the body will slide on floor's slopes when velocity applies a downward force.
   procedure Set_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   --  If false (by default), the body will move faster on downward slopes and slower on upward slopes.
   --  If true, the body will always move at the same speed on the ground no matter the slope. Note that you need
   --  to use floor_snap_length to stick along a downward slope at constant speed.
   procedure Set_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   --  If false (by default), the body will move faster on downward slopes and slower on upward slopes.
   --  If true, the body will always move at the same speed on the ground no matter the slope. Note that you need
   --  to use floor_snap_length to stick along a downward slope at constant speed.
   function Is_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  If true, the body will be able to move on the floor only. This option avoids to be able to walk on walls,
   --  it will however allow to slide down along them.
   procedure Set_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   --  If true, the body will be able to move on the floor only. This option avoids to be able to walk on walls,
   --  it will however allow to slide down along them.
   function Is_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  If true, during a jump against the ceiling, the body will slide, if false it will be stopped and will fall
   --  vertically.
   procedure Set_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean);

   --  If true, during a jump against the ceiling, the body will slide, if false it will be stopped and will fall
   --  vertically.
   function Is_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Collision layers that will be included for detecting floor bodies that will act as moving platforms to be
   --  followed by the CharacterBody2D. By default, all floor bodies are detected and propagate their velocity.
   procedure Set_Platform_Floor_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   --  Collision layers that will be included for detecting floor bodies that will act as moving platforms to be
   --  followed by the CharacterBody2D. By default, all floor bodies are detected and propagate their velocity.
   function Get_Platform_Floor_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   --  Collision layers that will be included for detecting wall bodies that will act as moving platforms to be
   --  followed by the CharacterBody2D. By default, all wall bodies are ignored.
   procedure Set_Platform_Wall_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32);

   --  Collision layers that will be included for detecting wall bodies that will act as moving platforms to be
   --  followed by the CharacterBody2D. By default, all wall bodies are ignored.
   function Get_Platform_Wall_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32;

   --  Maximum number of times the body can change direction before it stops when calling Move_And_Slide. Must be
   --  greater than zero.
   function Get_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   --  Maximum number of times the body can change direction before it stops when calling Move_And_Slide. Must be
   --  greater than zero.
   procedure Set_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D; Max_Slides : Integer);

   --  Maximum angle (in radians) where a slope is still considered a floor (or a ceiling), rather than a wall,
   --  when calling Move_And_Slide. The default value equals 45 degrees.
   function Get_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   --  Maximum angle (in radians) where a slope is still considered a floor (or a ceiling), rather than a wall,
   --  when calling Move_And_Slide. The default value equals 45 degrees.
   procedure Set_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   --  Sets a snapping distance. When set to a value different from 0.0, the body is kept attached to slopes when
   --  calling Move_And_Slide. The snapping vector is determined by the given distance along the opposite
   --  direction of the up_direction.
   --  As long as the snapping vector is in contact with the ground and the body moves against up_direction, the
   --  body will remain attached to the surface. Snapping is not applied if the body moves along up_direction,
   --  meaning it contains vertical rising velocity, so it will be able to detach from the ground when jumping or
   --  when the body is pushed up by something. If you want to apply a snap without taking into account the
   --  velocity, use Apply_Floor_Snap.
   function Get_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   --  Sets a snapping distance. When set to a value different from 0.0, the body is kept attached to slopes when
   --  calling Move_And_Slide. The snapping vector is determined by the given distance along the opposite
   --  direction of the up_direction.
   --  As long as the snapping vector is in contact with the ground and the body moves against up_direction, the
   --  body will remain attached to the surface. Snapping is not applied if the body moves along up_direction,
   --  meaning it contains vertical rising velocity, so it will be able to detach from the ground when jumping or
   --  when the body is pushed up by something. If you want to apply a snap without taking into account the
   --  velocity, use Apply_Floor_Snap.
   procedure Set_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D; Floor_Snap_Length : Float);

   --  Minimum angle (in radians) where the body is allowed to slide when it encounters a wall. The default value
   --  equals 15 degrees. This property only affects movement when motion_mode is MOTION_MODE_FLOATING.
   function Get_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float;

   --  Minimum angle (in radians) where the body is allowed to slide when it encounters a wall. The default value
   --  equals 15 degrees. This property only affects movement when motion_mode is MOTION_MODE_FLOATING.
   procedure Set_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float);

   --  Vector pointing upwards, used to determine what is a wall and what is a floor (or a ceiling) when calling
   --  Move_And_Slide. Defaults to Vector2.UP. As the vector will be normalized it can't be equal to
   --  Vector2.ZERO, if you want all collisions to be reported as walls, consider using MOTION_MODE_FLOATING as
   --  motion_mode.
   function Get_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Vector pointing upwards, used to determine what is a wall and what is a floor (or a ceiling) when calling
   --  Move_And_Slide. Defaults to Vector2.UP. As the vector will be normalized it can't be equal to
   --  Vector2.ZERO, if you want all collisions to be reported as walls, consider using MOTION_MODE_FLOATING as
   --  motion_mode.
   procedure Set_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D; Up_Direction : Godot.Vector2);

   --  Sets the motion mode which defines the behavior of Move_And_Slide.
   procedure Set_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D; Mode : Godot.CharacterBody2D.MotionMode);

   --  Sets the motion mode which defines the behavior of Move_And_Slide.
   function Get_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.MotionMode;

   --  Sets the behavior to apply when you leave a moving platform. By default, to be physically accurate, when
   --  you leave the last platform velocity is applied.
   procedure Set_Platform_On_Leave
     (Self                    : Godot.CharacterBody2D.CharacterBody2D;
      On_Leave_Apply_Velocity : Godot.CharacterBody2D.PlatformOnLeave);

   --  Sets the behavior to apply when you leave a moving platform. By default, to be physically accurate, when
   --  you leave the last platform velocity is applied.
   function Get_Platform_On_Leave
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.PlatformOnLeave;

   --  Returns true if the body collided with the floor on the last call of Move_And_Slide. Otherwise, returns
   --  false. The up_direction and floor_max_angle are used to determine whether a surface is "floor" or not.
   function Is_On_Floor (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns true if the body collided only with the floor on the last call of Move_And_Slide. Otherwise,
   --  returns false. The up_direction and floor_max_angle are used to determine whether a surface is "floor" or
   --  not.
   function Is_On_Floor_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns true if the body collided with the ceiling on the last call of Move_And_Slide. Otherwise, returns
   --  false. The up_direction and floor_max_angle are used to determine whether a surface is "ceiling" or not.
   function Is_On_Ceiling (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns true if the body collided only with the ceiling on the last call of Move_And_Slide. Otherwise,
   --  returns false. The up_direction and floor_max_angle are used to determine whether a surface is "ceiling"
   --  or not.
   function Is_On_Ceiling_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns true if the body collided with a wall on the last call of Move_And_Slide. Otherwise, returns
   --  false. The up_direction and floor_max_angle are used to determine whether a surface is "wall" or not.
   function Is_On_Wall (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns true if the body collided only with a wall on the last call of Move_And_Slide. Otherwise, returns
   --  false. The up_direction and floor_max_angle are used to determine whether a surface is "wall" or not.
   function Is_On_Wall_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean;

   --  Returns the collision normal of the floor at the last collision point. Only valid after calling
   --  Move_And_Slide and when Is_On_Floor returns true.
   --  Warning: The collision normal is not always the same as the surface normal.
   function Get_Floor_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the collision normal of the wall at the last collision point. Only valid after calling
   --  Move_And_Slide and when Is_On_Wall returns true.
   --  Warning: The collision normal is not always the same as the surface normal.
   function Get_Wall_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the last motion applied to the CharacterBody2D during the last call to Move_And_Slide. The
   --  movement can be split into multiple motions when sliding occurs, and this method return the last one,
   --  which is useful to retrieve the current direction of the movement.
   function Get_Last_Motion (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the travel (position delta) that occurred during the last call to Move_And_Slide.
   function Get_Position_Delta (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the current real velocity since the last call to Move_And_Slide. For example, when you climb a
   --  slope, you will move diagonally even though the velocity is horizontal. This method returns the diagonal
   --  movement, as opposed to velocity which returns the requested velocity.
   function Get_Real_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the floor's collision angle at the last collision point according to Up_Direction, which is
   --  Vector2.UP by default. This value is always positive and only valid after calling Move_And_Slide and when
   --  Is_On_Floor returns true.
   function Get_Floor_Angle
     (Self         : Godot.CharacterBody2D.CharacterBody2D;
      Up_Direction : Godot.Vector2 := Godot.Vector2'(0.0, -1.0)) return Float;

   --  Returns the linear velocity of the platform at the last collision point. Only valid after calling
   --  Move_And_Slide.
   function Get_Platform_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2;

   --  Returns the number of times the body collided and changed direction during the last call to
   --  Move_And_Slide.
   function Get_Slide_Collision_Count (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer;

   --  Returns a KinematicCollision2D, which contains information about a collision that occurred during the last
   --  call to Move_And_Slide. Since the body can collide several times in a single call to Move_And_Slide, you
   --  must specify the index of the collision in the range 0 to (Get_Slide_Collision_Count - 1). See also
   --  Get_Last_Slide_Collision.
   --  Example: Iterate through the collisions with a for loop:
   --
   --    for i in get_slide_collision_count():
   --        var collision = get_slide_collision(i)
   --        print("Collided with: ", collision.get_collider().name)
   function Get_Slide_Collision
     (Self      : Godot.CharacterBody2D.CharacterBody2D;
      Slide_Idx : Integer) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   --  Returns a KinematicCollision2D if a collision occurred. The returned value contains information about the
   --  latest collision that occurred during the last call to Move_And_Slide. Returns null if no collision
   --  occurred. See also Get_Slide_Collision.
   function Get_Last_Slide_Collision
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   --  Make Extended, an Ada type derived from CharacterBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CharacterBody2D.CharacterBody2D with private;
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
        (Extended, Name, "CharacterBody2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.CharacterBody2D;
