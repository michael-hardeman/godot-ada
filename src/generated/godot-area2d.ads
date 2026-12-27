--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.CollisionObject2D;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Viewport;

package Godot.Area2D is

   --  A region of 2D space that detects other CollisionObject2Ds entering or exiting it.
   --
   --  Area2D is a region of 2D space defined by one or multiple CollisionShape2D or CollisionPolygon2D child
   --  nodes. It detects when other CollisionObject2Ds enter or exit it, and it also keeps track of which
   --  collision objects haven't exited it yet (i.e. which one are overlapping it).
   --  This node can also locally alter or override physics parameters (gravity, damping) and route audio to
   --  custom audio buses.
   --  Note: Areas and bodies created with PhysicsServer2D might not interact as expected with Area2Ds, and might
   --  not emit signals or track objects correctly.
   type Area2D is new Godot.CollisionObject2D.CollisionObject2D with null record;

   type SpaceOverride is
      --  This area does not affect gravity/damping.
     (SPACE_OVERRIDE_DISABLED,
      --  This area adds its gravity/damping values to whatever has been calculated so far (in priority
      --  order).
      SPACE_OVERRIDE_COMBINE,
      --  This area adds its gravity/damping values to whatever has been calculated so far (in priority
      --  order), ignoring any lower priority areas.
      SPACE_OVERRIDE_COMBINE_REPLACE,
      --  This area replaces any gravity/damping, even the defaults, ignoring any lower priority areas.
      SPACE_OVERRIDE_REPLACE,
      --  This area replaces any gravity/damping calculated so far (in priority order), but keeps calculating
      --  the rest of the areas.
      SPACE_OVERRIDE_REPLACE_COMBINE);
   for SpaceOverride use
     (SPACE_OVERRIDE_DISABLED => 0,
      SPACE_OVERRIDE_COMBINE => 1,
      SPACE_OVERRIDE_COMBINE_REPLACE => 2,
      SPACE_OVERRIDE_REPLACE => 3,
      SPACE_OVERRIDE_REPLACE_COMBINE => 4);
   for SpaceOverride'Size use 64;

   --  A new Area2D, like Area2D.new () in GDScript.
   function Create return Area2D'Class;

   --  Override mode for gravity calculations within this area.
   procedure Set_Gravity_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   --  Override mode for gravity calculations within this area.
   function Get_Gravity_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   --  If true, gravity is calculated from a point (set via gravity_point_center). See also
   --  gravity_space_override.
   procedure Set_Gravity_Is_Point (Self : Godot.Area2D.Area2D; Enable : Boolean);

   --  If true, gravity is calculated from a point (set via gravity_point_center). See also
   --  gravity_space_override.
   function Is_Gravity_A_Point (Self : Godot.Area2D.Area2D) return Boolean;

   --  The distance at which the gravity strength is equal to gravity. For example, on a planet 100 pixels in
   --  radius with a surface gravity of 4.0 px/s2, set the gravity to 4.0 and the unit distance to 100.0. The
   --  gravity will have falloff according to the inverse square law, so in the example, at 200 pixels from the
   --  center the gravity will be 1.0 px/s2 (twice the distance, 1/4th the gravity), at 50 pixels it will be 16.0
   --  px/s2 (half the distance, 4x the gravity), and so on.
   --  The above is true only when the unit distance is a positive number. When this is set to 0.0, the gravity
   --  will be constant regardless of distance.
   procedure Set_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D; Distance_Scale : Float);

   --  The distance at which the gravity strength is equal to gravity. For example, on a planet 100 pixels in
   --  radius with a surface gravity of 4.0 px/s2, set the gravity to 4.0 and the unit distance to 100.0. The
   --  gravity will have falloff according to the inverse square law, so in the example, at 200 pixels from the
   --  center the gravity will be 1.0 px/s2 (twice the distance, 1/4th the gravity), at 50 pixels it will be 16.0
   --  px/s2 (half the distance, 4x the gravity), and so on.
   --  The above is true only when the unit distance is a positive number. When this is set to 0.0, the gravity
   --  will be constant regardless of distance.
   function Get_Gravity_Point_Unit_Distance (Self : Godot.Area2D.Area2D) return Float;

   --  If gravity is a point (see gravity_point), this will be the point of attraction.
   procedure Set_Gravity_Point_Center (Self : Godot.Area2D.Area2D; Center : Godot.Vector2);

   --  If gravity is a point (see gravity_point), this will be the point of attraction.
   function Get_Gravity_Point_Center (Self : Godot.Area2D.Area2D) return Godot.Vector2;

   --  The area's gravity vector (not normalized).
   procedure Set_Gravity_Direction (Self : Godot.Area2D.Area2D; Direction : Godot.Vector2);

   --  The area's gravity vector (not normalized).
   function Get_Gravity_Direction (Self : Godot.Area2D.Area2D) return Godot.Vector2;

   --  The area's gravity intensity (in pixels per second squared). This value multiplies the gravity direction.
   --  This is useful to alter the force of gravity without altering its direction.
   procedure Set_Gravity (Self : Godot.Area2D.Area2D; Gravity : Float);

   --  The area's gravity intensity (in pixels per second squared). This value multiplies the gravity direction.
   --  This is useful to alter the force of gravity without altering its direction.
   function Get_Gravity (Self : Godot.Area2D.Area2D) return Float;

   --  Override mode for linear damping calculations within this area.
   procedure Set_Linear_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   --  Override mode for linear damping calculations within this area.
   function Get_Linear_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   --  Override mode for angular damping calculations within this area.
   procedure Set_Angular_Damp_Space_Override_Mode
     (Self                : Godot.Area2D.Area2D;
      Space_Override_Mode : Godot.Area2D.SpaceOverride);

   --  Override mode for angular damping calculations within this area.
   function Get_Angular_Damp_Space_Override_Mode (Self : Godot.Area2D.Area2D) return Godot.Area2D.SpaceOverride;

   --  The rate at which objects stop moving in this area. Represents the linear velocity lost per second.
   --  See ProjectSettings.physics/2d/default_linear_damp for more details about damping.
   procedure Set_Linear_Damp (Self : Godot.Area2D.Area2D; Linear_Damp : Float);

   --  The rate at which objects stop moving in this area. Represents the linear velocity lost per second.
   --  See ProjectSettings.physics/2d/default_linear_damp for more details about damping.
   function Get_Linear_Damp (Self : Godot.Area2D.Area2D) return Float;

   --  The rate at which objects stop spinning in this area. Represents the angular velocity lost per second.
   --  See ProjectSettings.physics/2d/default_angular_damp for more details about damping.
   procedure Set_Angular_Damp (Self : Godot.Area2D.Area2D; Angular_Damp : Float);

   --  The rate at which objects stop spinning in this area. Represents the angular velocity lost per second.
   --  See ProjectSettings.physics/2d/default_angular_damp for more details about damping.
   function Get_Angular_Damp (Self : Godot.Area2D.Area2D) return Float;

   --  The area's priority. Higher priority areas are processed first. The World2D's physics is always processed
   --  last, after all areas.
   procedure Set_Priority (Self : Godot.Area2D.Area2D; Priority : Integer);

   --  The area's priority. Higher priority areas are processed first. The World2D's physics is always processed
   --  last, after all areas.
   function Get_Priority (Self : Godot.Area2D.Area2D) return Integer;

   --  If true, the area detects bodies or areas entering and exiting it.
   procedure Set_Monitoring (Self : Godot.Area2D.Area2D; Enable : Boolean);

   --  If true, the area detects bodies or areas entering and exiting it.
   function Is_Monitoring (Self : Godot.Area2D.Area2D) return Boolean;

   --  If true, other monitoring areas can detect this area.
   procedure Set_Monitorable (Self : Godot.Area2D.Area2D; Enable : Boolean);

   --  If true, other monitoring areas can detect this area.
   function Is_Monitorable (Self : Godot.Area2D.Area2D) return Boolean;

   --  Returns a list of intersecting PhysicsBody2Ds and TileMaps. The overlapping body's
   --  CollisionObject2D.collision_layer must be part of this area's CollisionObject2D.collision_mask in order to
   --  be detected.
   --  For performance reasons (collisions are all processed at the same time) this list is modified once during
   --  the physics step, not immediately after objects are moved. Consider using signals instead.
   --  Godot types: the result is Array[Node2D].
   function Get_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Godot.GArray;

   --  Returns a list of intersecting Area2Ds. The overlapping area's CollisionObject2D.collision_layer must be
   --  part of this area's CollisionObject2D.collision_mask in order to be detected.
   --  For performance reasons (collisions are all processed at the same time) this list is modified once during
   --  the physics step, not immediately after objects are moved. Consider using signals instead.
   --  Godot types: the result is Array[Area2D].
   function Get_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Godot.GArray;

   --  Returns true if intersecting any PhysicsBody2Ds or TileMaps, otherwise returns false. The overlapping
   --  body's CollisionObject2D.collision_layer must be part of this area's CollisionObject2D.collision_mask in
   --  order to be detected.
   --  For performance reasons (collisions are all processed at the same time) the list of overlapping bodies is
   --  modified once during the physics step, not immediately after objects are moved. Consider using signals
   --  instead.
   function Has_Overlapping_Bodies (Self : Godot.Area2D.Area2D) return Boolean;

   --  Returns true if intersecting any Area2Ds, otherwise returns false. The overlapping area's
   --  CollisionObject2D.collision_layer must be part of this area's CollisionObject2D.collision_mask in order to
   --  be detected.
   --  For performance reasons (collisions are all processed at the same time) the list of overlapping areas is
   --  modified once during the physics step, not immediately after objects are moved. Consider using signals
   --  instead.
   function Has_Overlapping_Areas (Self : Godot.Area2D.Area2D) return Boolean;

   --  Returns true if the given physics body intersects or overlaps this Area2D, false otherwise.
   --  Note: The result of this test is not immediate after moving objects. For performance, list of overlaps is
   --  updated once per frame and before the physics step. Consider using signals instead.
   --  The Body_Value argument can either be a PhysicsBody2D or a TileMap instance. While TileMaps are not
   --  physics bodies themselves, they register their tiles with collision shapes as a virtual physics body.
   function Overlaps_Body (Self : Godot.Area2D.Area2D; Body_Value : Godot.Node.Node'Class) return Boolean;

   --  Returns true if the given Area2D intersects or overlaps this Area2D, false otherwise.
   --  Note: The result of this test is not immediate after moving objects. For performance, the list of overlaps
   --  is updated once per frame and before the physics step. Consider using signals instead.
   function Overlaps_Area (Self : Godot.Area2D.Area2D; Area : Godot.Node.Node'Class) return Boolean;

   --  The name of the area's audio bus.
   procedure Set_Audio_Bus_Name (Self : Godot.Area2D.Area2D; Name : Godot.StringName);

   --  The name of the area's audio bus.
   function Get_Audio_Bus_Name (Self : Godot.Area2D.Area2D) return Godot.StringName;

   --  If true, the area's audio bus overrides the default audio bus.
   procedure Set_Audio_Bus_Override (Self : Godot.Area2D.Area2D; Enable : Boolean);

   --  If true, the area's audio bus overrides the default audio bus.
   function Is_Overriding_Audio_Bus (Self : Godot.Area2D.Area2D) return Boolean;

   --  Make Extended, an Ada type derived from Area2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Area2D.Area2D with private;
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
        (Extended, Name, "Area2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Area2D;
