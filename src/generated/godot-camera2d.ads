--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;

package Godot.Camera2D is

   --  Camera node for 2D scenes.
   --
   --  Camera node for 2D scenes. It forces the screen (current layer) to scroll following this node. This makes
   --  it easier (and faster) to program scrollable scenes than manually changing the position of
   --  CanvasItem-based nodes.
   --  Cameras register themselves in the nearest Viewport node (when ascending the tree). Only one camera can be
   --  active per viewport. If no viewport is available ascending the tree, the camera will register in the
   --  global viewport.
   --  This node is intended to be a simple helper to get things going quickly, but more functionality may be
   --  desired to change how the camera works. To make your own custom camera node, inherit it from Node2D and
   --  change the transform of the canvas by setting Viewport.canvas_transform in Viewport (you can obtain the
   --  current Viewport by using Node.Get_Viewport).
   --  Note that the Camera2D node's Node2D.global_position doesn't represent the actual position of the screen,
   --  which may differ due to applied smoothing or limits. You can use Get_Screen_Center_Position to get the
   --  real position. Same for the node's Node2D.global_rotation which may be different due to applied rotation
   --  smoothing. You can use Get_Screen_Rotation to get the current rotation of the screen.
   type Camera2D is new Godot.Node2D.Node2D with null record;

   type AnchorMode is
      --  The camera's position is fixed so that the top-left corner is always at the origin.
     (ANCHOR_MODE_FIXED_TOP_LEFT,
      --  The camera's position takes into account vertical/horizontal offsets and the screen size.
      ANCHOR_MODE_DRAG_CENTER);
   for AnchorMode use
     (ANCHOR_MODE_FIXED_TOP_LEFT => 0,
      ANCHOR_MODE_DRAG_CENTER => 1);
   for AnchorMode'Size use 64;

   type Camera2DProcessCallback is
      --  The camera updates during physics frames (see Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS).
     (CAMERA2D_PROCESS_PHYSICS,
      --  The camera updates during process frames (see Node.NOTIFICATION_INTERNAL_PROCESS).
      CAMERA2D_PROCESS_IDLE);
   for Camera2DProcessCallback use
     (CAMERA2D_PROCESS_PHYSICS => 0,
      CAMERA2D_PROCESS_IDLE => 1);
   for Camera2DProcessCallback'Size use 64;

   --  A new Camera2D, like Camera2D.new () in GDScript.
   function Create return Camera2D'Class;

   --  The camera's relative offset. Useful for looking around or camera shake animations. The offsetted camera
   --  can go past the limits defined in limit_top, limit_bottom, limit_left and limit_right.
   procedure Set_Offset (Self : Godot.Camera2D.Camera2D; Offset : Godot.Vector2);

   --  The camera's relative offset. Useful for looking around or camera shake animations. The offsetted camera
   --  can go past the limits defined in limit_top, limit_bottom, limit_left and limit_right.
   function Get_Offset (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   --  The Camera2D's anchor point.
   procedure Set_Anchor_Mode (Self : Godot.Camera2D.Camera2D; Anchor_Mode : Godot.Camera2D.AnchorMode);

   --  The Camera2D's anchor point.
   function Get_Anchor_Mode (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.AnchorMode;

   --  If true, the camera's rendered view is not affected by its Node2D.rotation and Node2D.global_rotation.
   procedure Set_Ignore_Rotation (Self : Godot.Camera2D.Camera2D; Ignore : Boolean);

   --  If true, the camera's rendered view is not affected by its Node2D.rotation and Node2D.global_rotation.
   function Is_Ignoring_Rotation (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  The camera's process callback.
   procedure Set_Process_Callback (Self : Godot.Camera2D.Camera2D; Mode : Godot.Camera2D.Camera2DProcessCallback);

   --  The camera's process callback.
   function Get_Process_Callback (Self : Godot.Camera2D.Camera2D) return Godot.Camera2D.Camera2DProcessCallback;

   --  Controls whether the camera can be active or not. If true, the Camera2D will become the main camera when
   --  it enters the scene tree and there is no active camera currently (see Viewport.Get_Camera_2d).
   --  When the camera is currently active and enabled is set to false, the next enabled Camera2D in the scene
   --  tree will become active.
   procedure Set_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   --  Controls whether the camera can be active or not. If true, the Camera2D will become the main camera when
   --  it enters the scene tree and there is no active camera currently (see Viewport.Get_Camera_2d).
   --  When the camera is currently active and enabled is set to false, the next enabled Camera2D in the scene
   --  tree will become active.
   function Is_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  Forces this Camera2D to become the current active one. enabled must be true.
   procedure Make_Current (Self : Godot.Camera2D.Camera2D);

   --  Returns true if this Camera2D is the active camera (see Viewport.Get_Camera_2d).
   function Is_Current (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, the limits will be enabled. Disabling this will allow the camera to focus anywhere, when the four
   --  limit_* properties will not work.
   procedure Set_Limit_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Enabled : Boolean);

   --  If true, the limits will be enabled. Disabling this will allow the camera to focus anywhere, when the four
   --  limit_* properties will not work.
   function Is_Limit_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  Sets the camera limit for the specified Side. See also limit_bottom, limit_top, limit_left, and
   --  limit_right.
   procedure Set_Limit
     (Self   : Godot.Camera2D.Camera2D;
      Margin : Godot.Global_Scope.Side;
      Limit  : Integer);

   --  Returns the camera limit for the specified Side. See also limit_bottom, limit_top, limit_left, and
   --  limit_right.
   function Get_Limit (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Integer;

   --  If true, the camera smoothly stops when reaches its limits.
   --  This property has no effect if position_smoothing_enabled is false.
   --  Note: To immediately update the camera's position to be within limits without smoothing, even with this
   --  setting enabled, invoke Reset_Smoothing.
   procedure Set_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Smoothing_Enabled : Boolean);

   --  If true, the camera smoothly stops when reaches its limits.
   --  This property has no effect if position_smoothing_enabled is false.
   --  Note: To immediately update the camera's position to be within limits without smoothing, even with this
   --  setting enabled, invoke Reset_Smoothing.
   function Is_Limit_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, the camera only moves when reaching the vertical (top and bottom) drag margins. If false, the
   --  camera moves vertically regardless of the drag margins.
   procedure Set_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   --  If true, the camera only moves when reaching the vertical (top and bottom) drag margins. If false, the
   --  camera moves vertically regardless of the drag margins.
   function Is_Drag_Vertical_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, the camera only moves when reaching the horizontal (left and right) drag margins. If false, the
   --  camera moves horizontally regardless of margins.
   procedure Set_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   --  If true, the camera only moves when reaching the horizontal (left and right) drag margins. If false, the
   --  camera moves horizontally regardless of margins.
   function Is_Drag_Horizontal_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  The relative vertical drag offset of the camera between the bottom (-1) and top (1) drag margins.
   --  Note: Used to set the initial vertical drag offset; determine the current offset; or force the current
   --  offset. It's not automatically updated when drag_vertical_enabled is true or the drag margins are changed.
   procedure Set_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float);

   --  The relative vertical drag offset of the camera between the bottom (-1) and top (1) drag margins.
   --  Note: Used to set the initial vertical drag offset; determine the current offset; or force the current
   --  offset. It's not automatically updated when drag_vertical_enabled is true or the drag margins are changed.
   function Get_Drag_Vertical_Offset (Self : Godot.Camera2D.Camera2D) return Float;

   --  The relative horizontal drag offset of the camera between the right (-1) and left (1) drag margins.
   --  Note: Used to set the initial horizontal drag offset; determine the current offset; or force the current
   --  offset. It's not automatically updated when drag_horizontal_enabled is true or the drag margins are
   --  changed.
   procedure Set_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D; Offset : Float);

   --  The relative horizontal drag offset of the camera between the right (-1) and left (1) drag margins.
   --  Note: Used to set the initial horizontal drag offset; determine the current offset; or force the current
   --  offset. It's not automatically updated when drag_horizontal_enabled is true or the drag margins are
   --  changed.
   function Get_Drag_Horizontal_Offset (Self : Godot.Camera2D.Camera2D) return Float;

   --  Sets the specified Side's margin. See also drag_bottom_margin, drag_top_margin, drag_left_margin, and
   --  drag_right_margin.
   procedure Set_Drag_Margin
     (Self        : Godot.Camera2D.Camera2D;
      Margin      : Godot.Global_Scope.Side;
      Drag_Margin : Float);

   --  Returns the specified Side's margin. See also drag_bottom_margin, drag_top_margin, drag_left_margin, and
   --  drag_right_margin.
   function Get_Drag_Margin (Self : Godot.Camera2D.Camera2D; Margin : Godot.Global_Scope.Side) return Float;

   --  Returns this camera's target position, in global coordinates.
   --  Note: The returned value is not the same as Node2D.global_position, as it is affected by the drag
   --  properties. It is also not the same as the current position if position_smoothing_enabled is true (see
   --  Get_Screen_Center_Position).
   function Get_Target_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   --  Returns the center of the screen from this camera's point of view, in global coordinates.
   --  Note: The exact targeted position of the camera may be different. See Get_Target_Position.
   function Get_Screen_Center_Position (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   --  Returns the current screen rotation from this camera's point of view.
   --  Note: The screen rotation can be different from Node2D.global_rotation if the camera is rotating smoothly
   --  due to rotation_smoothing_enabled.
   function Get_Screen_Rotation (Self : Godot.Camera2D.Camera2D) return Float;

   --  The camera's zoom. Higher values are more zoomed in. For example, a zoom of Vector2(2.0, 2.0) will be
   --  twice as zoomed in on each axis (the view covers an area four times smaller). In contrast, a zoom of
   --  Vector2(0.5, 0.5) will be twice as zoomed out on each axis (the view covers an area four times larger).
   --  The X and Y components should generally always be set to the same value, unless you wish to stretch the
   --  camera view.
   --  Note: FontFile.oversampling does not take Camera2D zoom into account. This means that zooming in/out will
   --  cause bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated unless the font
   --  is part of a CanvasLayer that makes it ignore camera zoom. To ensure text remains crisp regardless of
   --  zoom, you can enable MSDF font rendering by enabling
   --  ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field (applies to the default project
   --  font only), or enabling Multichannel Signed Distance Field in the import options of a DynamicFont for
   --  custom fonts. On system fonts, SystemFont.multichannel_signed_distance_field can be enabled in the
   --  inspector.
   procedure Set_Zoom (Self : Godot.Camera2D.Camera2D; Zoom : Godot.Vector2);

   --  The camera's zoom. Higher values are more zoomed in. For example, a zoom of Vector2(2.0, 2.0) will be
   --  twice as zoomed in on each axis (the view covers an area four times smaller). In contrast, a zoom of
   --  Vector2(0.5, 0.5) will be twice as zoomed out on each axis (the view covers an area four times larger).
   --  The X and Y components should generally always be set to the same value, unless you wish to stretch the
   --  camera view.
   --  Note: FontFile.oversampling does not take Camera2D zoom into account. This means that zooming in/out will
   --  cause bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated unless the font
   --  is part of a CanvasLayer that makes it ignore camera zoom. To ensure text remains crisp regardless of
   --  zoom, you can enable MSDF font rendering by enabling
   --  ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field (applies to the default project
   --  font only), or enabling Multichannel Signed Distance Field in the import options of a DynamicFont for
   --  custom fonts. On system fonts, SystemFont.multichannel_signed_distance_field can be enabled in the
   --  inspector.
   function Get_Zoom (Self : Godot.Camera2D.Camera2D) return Godot.Vector2;

   --  The custom Viewport node attached to the Camera2D. If null or not a Viewport, uses the default viewport
   --  instead.
   procedure Set_Custom_Viewport (Self : Godot.Camera2D.Camera2D; Viewport : Godot.Node.Node'Class);

   --  The custom Viewport node attached to the Camera2D. If null or not a Viewport, uses the default viewport
   --  instead.
   function Get_Custom_Viewport (Self : Godot.Camera2D.Camera2D) return Godot.Node.Node'Class;

   --  Speed in pixels per second of the camera's smoothing effect when position_smoothing_enabled is true.
   procedure Set_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Position_Smoothing_Speed : Float);

   --  Speed in pixels per second of the camera's smoothing effect when position_smoothing_enabled is true.
   function Get_Position_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float;

   --  If true, the camera's view smoothly moves towards its target position at position_smoothing_speed.
   procedure Set_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   --  If true, the camera's view smoothly moves towards its target position at position_smoothing_speed.
   function Is_Position_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, the camera's view smoothly rotates, via asymptotic smoothing, to align with its target rotation
   --  at rotation_smoothing_speed.
   --  Note: This property has no effect if ignore_rotation is true.
   procedure Set_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D; Enabled : Boolean);

   --  If true, the camera's view smoothly rotates, via asymptotic smoothing, to align with its target rotation
   --  at rotation_smoothing_speed.
   --  Note: This property has no effect if ignore_rotation is true.
   function Is_Rotation_Smoothing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  The angular, asymptotic speed of the camera's rotation smoothing effect when rotation_smoothing_enabled is
   --  true.
   procedure Set_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D; Speed : Float);

   --  The angular, asymptotic speed of the camera's rotation smoothing effect when rotation_smoothing_enabled is
   --  true.
   function Get_Rotation_Smoothing_Speed (Self : Godot.Camera2D.Camera2D) return Float;

   --  Forces the camera to update scroll immediately.
   procedure Force_Update_Scroll (Self : Godot.Camera2D.Camera2D);

   --  Sets the camera's position immediately to its current smoothing destination.
   --  This method has no effect if position_smoothing_enabled is false.
   procedure Reset_Smoothing (Self : Godot.Camera2D.Camera2D);

   --  Aligns the camera to the tracked node.
   --  Note: Calling Force_Update_Scroll after this method is not required.
   procedure Align (Self : Godot.Camera2D.Camera2D);

   --  If true, draws the camera's screen rectangle in the editor.
   procedure Set_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Screen_Drawing_Enabled : Boolean);

   --  If true, draws the camera's screen rectangle in the editor.
   function Is_Screen_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, draws the camera's limits rectangle in the editor.
   procedure Set_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Limit_Drawing_Enabled : Boolean);

   --  If true, draws the camera's limits rectangle in the editor.
   function Is_Limit_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  If true, draws the camera's drag margin rectangle in the editor.
   procedure Set_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D; Margin_Drawing_Enabled : Boolean);

   --  If true, draws the camera's drag margin rectangle in the editor.
   function Is_Margin_Drawing_Enabled (Self : Godot.Camera2D.Camera2D) return Boolean;

   --  Make Extended, an Ada type derived from Camera2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Camera2D.Camera2D with private;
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
        (Extended, Name, "Camera2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Camera2D;
