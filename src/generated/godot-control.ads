--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.CanvasItem;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.AccessibilityServer;
limited with Godot.AudioStream;
limited with Godot.Font;
limited with Godot.InputEvent;
limited with Godot.StyleBox;
limited with Godot.Texture2D;
limited with Godot.Theme;

package Godot.Control is

   --  Base class for all GUI controls. Adapts its position and size based on its parent control.
   --
   --  Base class for all UI-related nodes. Control features a bounding rectangle that defines its extents, an
   --  anchor position relative to its parent control or the current viewport, and offsets relative to the
   --  anchor. The offsets update automatically when the node, any of its parents, or the screen size change.
   --  For more information on Godot's UI system, anchors, offsets, and containers, see the related tutorials in
   --  the manual. To build flexible UIs, you'll need a mix of UI elements that inherit from Control and
   --  Container nodes.
   --  Note: Since both Node2D and Control inherit from CanvasItem, they share several concepts from the class
   --  such as the CanvasItem.z_index and CanvasItem.visible properties.
   --  User Interface nodes and input
   --  Godot propagates input events via viewports. Each Viewport is responsible for propagating InputEvents to
   --  their child nodes. As the SceneTree.root is a Window, this already happens automatically for all UI
   --  elements in your game.
   --  Input events are propagated through the SceneTree from the root node to all child nodes by calling
   --  Node.Input. For UI elements specifically, it makes more sense to override the virtual method Gui_Input,
   --  which filters out unrelated input events, such as by checking z-order, mouse_filter, focus, or if the
   --  event was inside of the control's bounding box.
   --  Call Accept_Event so no other node receives the event. Once you accept an input, it becomes handled so
   --  Node.Unhandled_Input will not process it.
   --  Only one Control node can be in focus. Only the node in focus will receive events. To get the focus, call
   --  Grab_Focus. Control nodes lose focus when another node grabs it, or if you hide the node in focus. Focus
   --  will not be represented visually if gained via mouse/touch input, only appearing with keyboard/gamepad
   --  input (for accessibility), or via Grab_Focus.
   --  Set mouse_filter to MOUSE_FILTER_IGNORE to tell a Control node to ignore mouse or touch events. You'll
   --  need it if you place an icon on top of a button.
   --  Theme resources change the control's appearance. The theme of a Control node affects all of its direct and
   --  indirect children (as long as a chain of controls is uninterrupted). To override some of the theme items,
   --  call one of the add_theme_*_override methods, like Add_Theme_Font_Override. You can also override theme
   --  items in the Inspector.
   --  Note: Theme items are not Object properties. This means you can't access their values using Object.Get and
   --  Object.Set. Instead, use the get_theme_* and add_theme_*_override methods provided by this class.
   type Control is new Godot.CanvasItem.CanvasItem with null record;

   --  Sent when the node changes size. Use size to get the new size.
   NOTIFICATION_RESIZED : constant := 40;
   --  Sent when the mouse cursor enters the control's (or any child control's) visible area, that is not
   --  occluded behind other Controls or Windows, provided its mouse_filter lets the event reach it and
   --  regardless if it's currently focused or not.
   --  Note: CanvasItem.z_index doesn't affect which Control receives the notification.
   --  See also NOTIFICATION_MOUSE_ENTER_SELF.
   NOTIFICATION_MOUSE_ENTER : constant := 41;
   --  Sent when the mouse cursor leaves the control's (and all child control's) visible area, that is not
   --  occluded behind other Controls or Windows, provided its mouse_filter lets the event reach it and
   --  regardless if it's currently focused or not.
   --  Note: CanvasItem.z_index doesn't affect which Control receives the notification.
   --  See also NOTIFICATION_MOUSE_EXIT_SELF.
   NOTIFICATION_MOUSE_EXIT : constant := 42;
   --  Sent when the mouse cursor enters the control's visible area, that is not occluded behind other Controls
   --  or Windows, provided its mouse_filter lets the event reach it and regardless if it's currently focused or
   --  not.
   --  Note: CanvasItem.z_index doesn't affect which Control receives the notification.
   --  See also NOTIFICATION_MOUSE_ENTER.
   NOTIFICATION_MOUSE_ENTER_SELF : constant := 60;
   --  Sent when the mouse cursor leaves the control's visible area, that is not occluded behind other Controls
   --  or Windows, provided its mouse_filter lets the event reach it and regardless if it's currently focused or
   --  not.
   --  Note: CanvasItem.z_index doesn't affect which Control receives the notification.
   --  See also NOTIFICATION_MOUSE_EXIT.
   NOTIFICATION_MOUSE_EXIT_SELF : constant := 61;
   --  Sent when the node grabs focus.
   NOTIFICATION_FOCUS_ENTER : constant := 43;
   --  Sent when the node loses focus.
   --  This notification is sent in reversed order.
   NOTIFICATION_FOCUS_EXIT : constant := 44;
   --  Sent when the node needs to refresh its theme items. This happens in one of the following cases:
   --  - The theme property is changed on this node or any of its ancestors.
   --  - The theme_type_variation property is changed on this node.
   --  - One of the node's theme property overrides is changed.
   --  - The node enters the scene tree.
   --  Note: As an optimization, this notification won't be sent from changes that occur while this node is
   --  outside of the scene tree. Instead, all of the theme item updates can be applied at once when the node
   --  enters the scene tree.
   --  Note: This notification is received alongside Node.NOTIFICATION_ENTER_TREE, so if you are instantiating a
   --  scene, the child nodes will not be initialized yet. You can use it to setup theming for this node, child
   --  nodes created from script, or if you want to access child nodes added in the editor, make sure the node is
   --  ready using Node.Is_Node_Ready.
   --
   --    func _notification(what):
   --        if what == NOTIFICATION_THEME_CHANGED:
   --            if not is_node_ready():
   --                await ready # Wait until ready signal.
   --            $Label.add_theme_color_override("font_color", Color.YELLOW)
   NOTIFICATION_THEME_CHANGED : constant := 45;
   --  Sent when this node is inside a ScrollContainer which has begun being scrolled when dragging the
   --  scrollable area with a touch event. This notification is not sent when scrolling by dragging the
   --  scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
   --  Note: This signal is only emitted on Android or iOS, or on desktop/web platforms when
   --  ProjectSettings.input_devices/pointing/emulate_touch_from_mouse is enabled.
   NOTIFICATION_SCROLL_BEGIN : constant := 47;
   --  Sent when this node is inside a ScrollContainer which has stopped being scrolled when dragging the
   --  scrollable area with a touch event. This notification is not sent when scrolling by dragging the
   --  scrollbar, scrolling with the mouse wheel or scrolling with keyboard/gamepad events.
   --  Note: This signal is only emitted on Android or iOS, or on desktop/web platforms when
   --  ProjectSettings.input_devices/pointing/emulate_touch_from_mouse is enabled.
   NOTIFICATION_SCROLL_END : constant := 48;
   --  Sent when the control layout direction is changed from LTR or RTL or vice versa. This notification is
   --  propagated to child Control nodes as result of a change to layout_direction.
   NOTIFICATION_LAYOUT_DIRECTION_CHANGED : constant := 49;

   type FocusMode is
      --  The node cannot grab focus. Use with focus_mode.
     (FOCUS_NONE,
      --  The node can only grab focus on mouse clicks. Use with focus_mode.
      FOCUS_CLICK,
      --  The node can grab focus on mouse click, using the arrows and the Tab keys on the keyboard, or using
      --  the D-pad buttons on a gamepad. Use with focus_mode.
      FOCUS_ALL,
      --  The node can grab focus only when screen reader is active. Use with focus_mode.
      FOCUS_ACCESSIBILITY);
   for FocusMode use
     (FOCUS_NONE => 0,
      FOCUS_CLICK => 1,
      FOCUS_ALL => 2,
      FOCUS_ACCESSIBILITY => 3);
   for FocusMode'Size use 64;

   type FocusBehaviorRecursive is
      --  Inherits the focus_behavior_recursive from the parent control. If there is no parent control, this
      --  is the same as FOCUS_BEHAVIOR_ENABLED.
     (FOCUS_BEHAVIOR_INHERITED,
      --  Prevents the control from getting focused. Get_Focus_Mode_With_Override will return FOCUS_NONE.
      FOCUS_BEHAVIOR_DISABLED,
      --  Allows the control to be focused, depending on the focus_mode. This can be used to ignore the
      --  parent's focus_behavior_recursive. Get_Focus_Mode_With_Override will return the focus_mode.
      FOCUS_BEHAVIOR_ENABLED);
   for FocusBehaviorRecursive use
     (FOCUS_BEHAVIOR_INHERITED => 0,
      FOCUS_BEHAVIOR_DISABLED => 1,
      FOCUS_BEHAVIOR_ENABLED => 2);
   for FocusBehaviorRecursive'Size use 64;

   type MouseBehaviorRecursive is
      --  Inherits the mouse_behavior_recursive from the parent control. If there is no parent control, this
      --  is the same as MOUSE_BEHAVIOR_ENABLED.
     (MOUSE_BEHAVIOR_INHERITED,
      --  Prevents the control from receiving mouse input. Get_Mouse_Filter_With_Override will return
      --  MOUSE_FILTER_IGNORE.
      MOUSE_BEHAVIOR_DISABLED,
      --  Allows the control to receive mouse input, depending on the mouse_filter. This can be used to ignore
      --  the parent's mouse_behavior_recursive. Get_Mouse_Filter_With_Override will return the mouse_filter.
      MOUSE_BEHAVIOR_ENABLED);
   for MouseBehaviorRecursive use
     (MOUSE_BEHAVIOR_INHERITED => 0,
      MOUSE_BEHAVIOR_DISABLED => 1,
      MOUSE_BEHAVIOR_ENABLED => 2);
   for MouseBehaviorRecursive'Size use 64;

   type CursorShape is
      --  Show the system's arrow mouse cursor when the user hovers the node. Use with
      --  mouse_default_cursor_shape.
     (CURSOR_ARROW,
      --  Show the system's I-beam mouse cursor when the user hovers the node. The I-beam pointer has a shape
      --  similar to "I". It tells the user they can highlight or insert text.
      CURSOR_IBEAM,
      --  Show the system's pointing hand mouse cursor when the user hovers the node.
      CURSOR_POINTING_HAND,
      --  Show the system's cross mouse cursor when the user hovers the node.
      CURSOR_CROSS,
      --  Show the system's wait mouse cursor when the user hovers the node. Often an hourglass.
      CURSOR_WAIT,
      --  Show the system's busy mouse cursor when the user hovers the node. Often an arrow with a small
      --  hourglass.
      CURSOR_BUSY,
      --  Show the system's drag mouse cursor, often a closed fist or a cross symbol, when the user hovers the
      --  node. It tells the user they're currently dragging an item, like a node in the Scene dock.
      CURSOR_DRAG,
      --  Show the system's drop mouse cursor when the user hovers the node. It can be an open hand. It tells
      --  the user they can drop an item they're currently grabbing, like a node in the Scene dock.
      CURSOR_CAN_DROP,
      --  Show the system's forbidden mouse cursor when the user hovers the node. Often a crossed circle.
      CURSOR_FORBIDDEN,
      --  Show the system's vertical resize mouse cursor when the user hovers the node. A double-headed
      --  vertical arrow. It tells the user they can resize the window or the panel vertically.
      CURSOR_VSIZE,
      --  Show the system's horizontal resize mouse cursor when the user hovers the node. A double-headed
      --  horizontal arrow. It tells the user they can resize the window or the panel horizontally.
      CURSOR_HSIZE,
      --  Show the system's window resize mouse cursor when the user hovers the node. The cursor is a
      --  double-headed arrow that goes from the bottom left to the top right. It tells the user they can
      --  resize the window or the panel both horizontally and vertically.
      CURSOR_BDIAGSIZE,
      --  Show the system's window resize mouse cursor when the user hovers the node. The cursor is a
      --  double-headed arrow that goes from the top left to the bottom right, the opposite of
      --  CURSOR_BDIAGSIZE. It tells the user they can resize the window or the panel both horizontally and
      --  vertically.
      CURSOR_FDIAGSIZE,
      --  Show the system's move mouse cursor when the user hovers the node. It shows 2 double-headed arrows
      --  at a 90 degree angle. It tells the user they can move a UI element freely.
      CURSOR_MOVE,
      --  Show the system's vertical split mouse cursor when the user hovers the node. On Windows, it's the
      --  same as CURSOR_VSIZE.
      CURSOR_VSPLIT,
      --  Show the system's horizontal split mouse cursor when the user hovers the node. On Windows, it's the
      --  same as CURSOR_HSIZE.
      CURSOR_HSPLIT,
      --  Show the system's help mouse cursor when the user hovers the node, a question mark.
      CURSOR_HELP);
   for CursorShape use
     (CURSOR_ARROW => 0,
      CURSOR_IBEAM => 1,
      CURSOR_POINTING_HAND => 2,
      CURSOR_CROSS => 3,
      CURSOR_WAIT => 4,
      CURSOR_BUSY => 5,
      CURSOR_DRAG => 6,
      CURSOR_CAN_DROP => 7,
      CURSOR_FORBIDDEN => 8,
      CURSOR_VSIZE => 9,
      CURSOR_HSIZE => 10,
      CURSOR_BDIAGSIZE => 11,
      CURSOR_FDIAGSIZE => 12,
      CURSOR_MOVE => 13,
      CURSOR_VSPLIT => 14,
      CURSOR_HSPLIT => 15,
      CURSOR_HELP => 16);
   for CursorShape'Size use 64;

   type LayoutPreset is
      --  Snap all 4 anchors to the top-left of the parent control's bounds. Use with Set_Anchors_Preset.
     (PRESET_TOP_LEFT,
      --  Snap all 4 anchors to the top-right of the parent control's bounds. Use with Set_Anchors_Preset.
      PRESET_TOP_RIGHT,
      --  Snap all 4 anchors to the bottom-left of the parent control's bounds. Use with Set_Anchors_Preset.
      PRESET_BOTTOM_LEFT,
      --  Snap all 4 anchors to the bottom-right of the parent control's bounds. Use with Set_Anchors_Preset.
      PRESET_BOTTOM_RIGHT,
      --  Snap all 4 anchors to the center of the left edge of the parent control's bounds. Use with
      --  Set_Anchors_Preset.
      PRESET_CENTER_LEFT,
      --  Snap all 4 anchors to the center of the top edge of the parent control's bounds. Use with
      --  Set_Anchors_Preset.
      PRESET_CENTER_TOP,
      --  Snap all 4 anchors to the center of the right edge of the parent control's bounds. Use with
      --  Set_Anchors_Preset.
      PRESET_CENTER_RIGHT,
      --  Snap all 4 anchors to the center of the bottom edge of the parent control's bounds. Use with
      --  Set_Anchors_Preset.
      PRESET_CENTER_BOTTOM,
      --  Snap all 4 anchors to the center of the parent control's bounds. Use with Set_Anchors_Preset.
      PRESET_CENTER,
      --  Snap all 4 anchors to the left edge of the parent control. The left offset becomes relative to the
      --  left edge and the top offset relative to the top left corner of the node's parent. Use with
      --  Set_Anchors_Preset.
      PRESET_LEFT_WIDE,
      --  Snap all 4 anchors to the top edge of the parent control. The left offset becomes relative to the
      --  top left corner, the top offset relative to the top edge, and the right offset relative to the top
      --  right corner of the node's parent. Use with Set_Anchors_Preset.
      PRESET_TOP_WIDE,
      --  Snap all 4 anchors to the right edge of the parent control. The right offset becomes relative to the
      --  right edge and the top offset relative to the top right corner of the node's parent. Use with
      --  Set_Anchors_Preset.
      PRESET_RIGHT_WIDE,
      --  Snap all 4 anchors to the bottom edge of the parent control. The left offset becomes relative to the
      --  bottom left corner, the bottom offset relative to the bottom edge, and the right offset relative to
      --  the bottom right corner of the node's parent. Use with Set_Anchors_Preset.
      PRESET_BOTTOM_WIDE,
      --  Snap all 4 anchors to a vertical line that cuts the parent control in half. Use with
      --  Set_Anchors_Preset.
      PRESET_VCENTER_WIDE,
      --  Snap all 4 anchors to a horizontal line that cuts the parent control in half. Use with
      --  Set_Anchors_Preset.
      PRESET_HCENTER_WIDE,
      --  Snap all 4 anchors to the respective corners of the parent control. Set all 4 offsets to 0 after you
      --  applied this preset and the Control will fit its parent control. Use with Set_Anchors_Preset.
      PRESET_FULL_RECT);
   for LayoutPreset use
     (PRESET_TOP_LEFT => 0,
      PRESET_TOP_RIGHT => 1,
      PRESET_BOTTOM_LEFT => 2,
      PRESET_BOTTOM_RIGHT => 3,
      PRESET_CENTER_LEFT => 4,
      PRESET_CENTER_TOP => 5,
      PRESET_CENTER_RIGHT => 6,
      PRESET_CENTER_BOTTOM => 7,
      PRESET_CENTER => 8,
      PRESET_LEFT_WIDE => 9,
      PRESET_TOP_WIDE => 10,
      PRESET_RIGHT_WIDE => 11,
      PRESET_BOTTOM_WIDE => 12,
      PRESET_VCENTER_WIDE => 13,
      PRESET_HCENTER_WIDE => 14,
      PRESET_FULL_RECT => 15);
   for LayoutPreset'Size use 64;

   type LayoutPresetMode is
      --  The control will be resized to its minimum size.
     (PRESET_MODE_MINSIZE,
      --  The control's width will not change.
      PRESET_MODE_KEEP_WIDTH,
      --  The control's height will not change.
      PRESET_MODE_KEEP_HEIGHT,
      --  The control's size will not change.
      PRESET_MODE_KEEP_SIZE);
   for LayoutPresetMode use
     (PRESET_MODE_MINSIZE => 0,
      PRESET_MODE_KEEP_WIDTH => 1,
      PRESET_MODE_KEEP_HEIGHT => 2,
      PRESET_MODE_KEEP_SIZE => 3);
   for LayoutPresetMode'Size use 64;

   type SizeFlags is new Interfaces.Unsigned_64;
   --  Tells the parent Container to align the node with its start, either the top or the left edge. It is
   --  mutually exclusive with SIZE_FILL and other shrink size flags, but can be used with SIZE_EXPAND in some
   --  containers. Use with size_flags_horizontal and size_flags_vertical.
   --  Note: Setting this flag is equal to not having any size flags.
   SIZE_SHRINK_BEGIN  : constant SizeFlags := 0;
   --  Tells the parent Container to expand the bounds of this node to fill all the available space without
   --  pushing any other node. It is mutually exclusive with shrink size flags. Use with size_flags_horizontal
   --  and size_flags_vertical.
   SIZE_FILL          : constant SizeFlags := 1;
   --  Tells the parent Container to let this node take all the available space on the axis you flag. If multiple
   --  neighboring nodes are set to expand, they'll share the space based on their stretch ratio. See
   --  size_flags_stretch_ratio. Use with size_flags_horizontal and size_flags_vertical.
   SIZE_EXPAND        : constant SizeFlags := 2;
   --  Sets the node's size flags to both fill and expand. See SIZE_FILL and SIZE_EXPAND for more information.
   SIZE_EXPAND_FILL   : constant SizeFlags := 3;
   --  Tells the parent Container to center the node in the available space. It is mutually exclusive with
   --  SIZE_FILL and other shrink size flags, but can be used with SIZE_EXPAND in some containers. Use with
   --  size_flags_horizontal and size_flags_vertical.
   SIZE_SHRINK_CENTER : constant SizeFlags := 4;
   --  Tells the parent Container to align the node with its end, either the bottom or the right edge. It is
   --  mutually exclusive with SIZE_FILL and other shrink size flags, but can be used with SIZE_EXPAND in some
   --  containers. Use with size_flags_horizontal and size_flags_vertical.
   SIZE_SHRINK_END    : constant SizeFlags := 8;
   --  Tells the parent Container to use the node's custom_maximum_size when doing minimum size calculations. Use
   --  with size_flags_horizontal and size_flags_vertical.
   --  Note: Setting this flag does not necessarily mean the node will be resized to its maximum size, as the
   --  parent container may not have enough space to do so.
   --  Note: If this node is a child of a Container that enables the size_flags_stretch_ratio property on its
   --  children for layout, nodes with this flag set will be given priority in stretching. If multiple nodes have
   --  this flag set, their relative stretch ratios will still be respected.
   SIZE_MAXIMIZE      : constant SizeFlags := 16;

   type MouseFilter is
      --  The control will receive mouse movement input events and mouse button input events if clicked on
      --  through Gui_Input. The control will also receive the mouse_entered and mouse_exited signals. These
      --  events are automatically marked as handled, and they will not propagate further to other controls.
      --  This also results in blocking signals in other controls.
     (MOUSE_FILTER_STOP,
      --  The control will receive mouse movement input events and mouse button input events if clicked on
      --  through Gui_Input. The control will also receive the mouse_entered and mouse_exited signals.
      --  If this control does not handle the event, the event will propagate up to its parent control if it
      --  has one. The event is bubbled up the node hierarchy until it reaches a non-CanvasItem, a control
      --  with MOUSE_FILTER_STOP, or a CanvasItem with CanvasItem.top_level enabled. This will allow signals
      --  to fire in all controls it reaches. If no control handled it, the event will be passed to
      --  Node.Shortcut_Input for further processing.
      MOUSE_FILTER_PASS,
      --  The control will not receive any mouse movement input events nor mouse button input events through
      --  Gui_Input. The control will also not receive the mouse_entered nor mouse_exited signals. This will
      --  not block other controls from receiving these events or firing the signals. Ignored events will not
      --  be handled automatically. If a child has MOUSE_FILTER_PASS and an event was passed to this control,
      --  the event will further propagate up to the control's parent.
      --  Note: If the control has received mouse_entered but not mouse_exited, changing the mouse_filter to
      --  MOUSE_FILTER_IGNORE will cause mouse_exited to be emitted.
      MOUSE_FILTER_IGNORE);
   for MouseFilter use
     (MOUSE_FILTER_STOP => 0,
      MOUSE_FILTER_PASS => 1,
      MOUSE_FILTER_IGNORE => 2);
   for MouseFilter'Size use 64;

   type GrowDirection is
      --  The control will grow/shrink to the left or top if its size is changed to be larger/smaller than its
      --  current size on the respective axis.
     (GROW_DIRECTION_BEGIN,
      --  The control will grow/shrink to the right or bottom if its size is changed to be larger/smaller than
      --  its current size on the respective axis.
      GROW_DIRECTION_END,
      --  The control will grow/shrink in both directions equally if its size is changed to be larger/smaller
      --  than its current size.
      GROW_DIRECTION_BOTH);
   for GrowDirection use
     (GROW_DIRECTION_BEGIN => 0,
      GROW_DIRECTION_END => 1,
      GROW_DIRECTION_BOTH => 2);
   for GrowDirection'Size use 64;

   type Anchor is
      --  Snaps one of the 4 anchor's sides to the origin of the node's Rect, in the top left. Use it with one
      --  of the anchor_* member variables, like anchor_left. To change all 4 anchors at once, use
      --  Set_Anchors_Preset.
     (ANCHOR_BEGIN,
      --  Snaps one of the 4 anchor's sides to the end of the node's Rect, in the bottom right. Use it with
      --  one of the anchor_* member variables, like anchor_left. To change all 4 anchors at once, use
      --  Set_Anchors_Preset.
      ANCHOR_END);
   for Anchor use
     (ANCHOR_BEGIN => 0,
      ANCHOR_END => 1);
   for Anchor'Size use 64;

   type LayoutDirection is
      --  Automatic layout direction, determined from the parent control layout direction.
     (LAYOUT_DIRECTION_INHERITED,
      --  Automatic layout direction, determined from the current locale. Right-to-left layout direction is
      --  automatically used for languages that require it such as Arabic and Hebrew, but only if a valid
      --  translation file is loaded for the given language (unless said language is configured as a fallback
      --  in ProjectSettings.internationalization/locale/fallback). For all other languages (or if no valid
      --  translation file is found by Godot), left-to-right layout direction is used. If using
      --  TextServerFallback (ProjectSettings.internationalization/rendering/text_driver), left-to-right
      --  layout direction is always used regardless of the language. Right-to-left layout direction can also
      --  be forced using ProjectSettings.internationalization/rendering/force_right_to_left_layout_direction.
      LAYOUT_DIRECTION_APPLICATION_LOCALE,
      --  Left-to-right layout direction.
      LAYOUT_DIRECTION_LTR,
      --  Right-to-left layout direction.
      LAYOUT_DIRECTION_RTL,
      --  Automatic layout direction, determined from the system locale. Right-to-left layout direction is
      --  automatically used for languages that require it such as Arabic and Hebrew, but only if a valid
      --  translation file is loaded for the given language. For all other languages (or if no valid
      --  translation file is found by Godot), left-to-right layout direction is used. If using
      --  TextServerFallback (ProjectSettings.internationalization/rendering/text_driver), left-to-right
      --  layout direction is always used regardless of the language.
      LAYOUT_DIRECTION_SYSTEM_LOCALE,
      --  Represents the size of the LayoutDirection enum.
      LAYOUT_DIRECTION_MAX);
   for LayoutDirection use
     (LAYOUT_DIRECTION_INHERITED => 0,
      LAYOUT_DIRECTION_APPLICATION_LOCALE => 1,
      LAYOUT_DIRECTION_LTR => 2,
      LAYOUT_DIRECTION_RTL => 3,
      LAYOUT_DIRECTION_SYSTEM_LOCALE => 4,
      LAYOUT_DIRECTION_MAX => 5);
   for LayoutDirection'Size use 64;
   LAYOUT_DIRECTION_LOCALE : constant LayoutDirection := LAYOUT_DIRECTION_APPLICATION_LOCALE;

   type TextDirection is
      --  Automatic text writing direction, determined from the current locale and text content.
     (TEXT_DIRECTION_AUTO,
      --  Left-to-right text writing direction.
      TEXT_DIRECTION_LTR,
      --  Right-to-left text writing direction.
      TEXT_DIRECTION_RTL,
      --  Text writing direction is the same as layout direction.
      TEXT_DIRECTION_INHERITED);
   for TextDirection use
     (TEXT_DIRECTION_AUTO => 0,
      TEXT_DIRECTION_LTR => 1,
      TEXT_DIRECTION_RTL => 2,
      TEXT_DIRECTION_INHERITED => 3);
   for TextDirection'Size use 64;

   --  A new Control, like Control.new () in GDScript.
   function Create return Control'Class;

   --  Marks an input event as handled. Once you accept an input event, it stops propagating, even to nodes
   --  listening to Node.Unhandled_Input or Node.Unhandled_Key_Input.
   --  Note: This does not affect the methods in Input, only the way events are propagated.
   procedure Accept_Event (Self : Godot.Control.Control);

   --  Returns the maximum size for this control. See custom_maximum_size.
   function Get_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the combined maximum size from custom_maximum_size and Get_Maximum_Size, as well as the
   --  custom_maximum_size of this node's parent if it is a Control node with propagate_maximum_size set to true.
   function Get_Combined_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the minimum size for this control. See custom_minimum_size.
   function Get_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the combined minimum size from custom_minimum_size and Get_Minimum_Size.
   function Get_Combined_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  If true, this Control's children will use the value returned by Get_Combined_Maximum_Size in their own
   --  size calculations.
   procedure Set_Propagate_Maximum_Size (Self : Godot.Control.Control; Enable : Boolean);

   --  If true, this Control's children will use the value returned by Get_Combined_Maximum_Size in their own
   --  size calculations.
   function Is_Propagating_Maximum_Size (Self : Godot.Control.Control) return Boolean;

   --  Returns the bound value of Get_Combined_Minimum_Size by Get_Combined_Maximum_Size.
   --  This value is the true minimum size of the container, as the maximum size has priority over the minimum
   --  size.
   --  For example, if the combined minimum size is (100, 100) and the combined maximum size is (50, 150), the
   --  bound minimum size will be (50, 100).
   function Get_Bound_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  Sets the anchors to a Preset from Control.LayoutPreset enum. This is the code equivalent to using the
   --  Layout menu in the 2D editor.
   --  If Keep_Offsets is true, control's position will also be updated.
   procedure Set_Anchors_Preset
     (Self         : Godot.Control.Control;
      Preset       : Godot.Control.LayoutPreset;
      Keep_Offsets : Boolean := False);

   --  Sets the offsets to a Preset from Control.LayoutPreset enum. This is the code equivalent to using the
   --  Layout menu in the 2D editor.
   --  Use parameter Resize_Mode with constants from Control.LayoutPresetMode to better determine the resulting
   --  size of the Control. Constant size will be ignored if used with presets that change size, e.g.
   --  PRESET_LEFT_WIDE.
   --  Use parameter Margin to determine the gap between the Control and the edges.
   procedure Set_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0);

   --  Sets both anchor preset and offset preset. See Set_Anchors_Preset and Set_Offsets_Preset.
   procedure Set_Anchors_And_Offsets_Preset
     (Self        : Godot.Control.Control;
      Preset      : Godot.Control.LayoutPreset;
      Resize_Mode : Godot.Control.LayoutPresetMode := Godot.Control.PRESET_MODE_MINSIZE;
      Margin      : Integer := 0);

   --  Sets the anchor for the specified Side to Anchor. A setter method for anchor_bottom, anchor_left,
   --  anchor_right and anchor_top.
   --  If Keep_Offset is true, offsets aren't updated after this operation.
   --  If Push_Opposite_Anchor is true and the opposite anchor overlaps this anchor, the opposite one will have
   --  its value overridden. For example, when setting left anchor to 1 and the right anchor has value of 0.5,
   --  the right anchor will also get value of 1. If Push_Opposite_Anchor was false, the left anchor would get
   --  value 0.5.
   procedure Set_Anchor
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Keep_Offset          : Boolean := False;
      Push_Opposite_Anchor : Boolean := True);

   --  Returns the anchor for the specified Side. A getter method for anchor_bottom, anchor_left, anchor_right
   --  and anchor_top.
   function Get_Anchor (Self : Godot.Control.Control; Side_Value : Godot.Global_Scope.Side) return Float;

   --  Sets the offset for the specified Side to Offset. A setter method for offset_bottom, offset_left,
   --  offset_right and offset_top.
   procedure Set_Offset
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Offset     : Float);

   --  Returns the offset for the specified Side. A getter method for offset_bottom, offset_left, offset_right
   --  and offset_top.
   function Get_Offset (Self : Godot.Control.Control; Offset : Godot.Global_Scope.Side) return Float;

   --  Works the same as Set_Anchor, but instead of keep_offset argument and automatic update of offset, it
   --  allows to set the offset yourself (see Set_Offset).
   procedure Set_Anchor_And_Offset
     (Self                 : Godot.Control.Control;
      Side_Value           : Godot.Global_Scope.Side;
      Anchor               : Float;
      Offset               : Float;
      Push_Opposite_Anchor : Boolean := False);

   --  Sets offset_left and offset_top at the same time. Equivalent of changing position.
   procedure Set_Begin (Self : Godot.Control.Control; Position : Godot.Vector2);

   --  Sets offset_right and offset_bottom at the same time.
   procedure Set_End (Self : Godot.Control.Control; Position : Godot.Vector2);

   --  Sets the position to given Position.
   --  If Keep_Offsets is true, control's anchors will be updated instead of offsets.
   procedure Set_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   --  Sets the size (see size).
   --  If Keep_Offsets is true, control's anchors will be updated instead of offsets.
   procedure Set_Size
     (Self         : Godot.Control.Control;
      Size         : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   --  Resets the size to Get_Combined_Minimum_Size. This is equivalent to calling set_size(Vector2()) (or any
   --  size below the minimum).
   procedure Reset_Size (Self : Godot.Control.Control);

   --  The maximum size of the node's bounding rectangle. If set to a value greater than or equal to (0, 0), the
   --  node's bounding rectangle will never exceed this size. A value below (0, 0) means there is no maximum
   --  size. This value has priority over custom_minimum_size if the two conflict.
   --  Note: The final effective maximum size may be subject to the parent's maximum size (via
   --  propagate_maximum_size), so it is recommended to use Get_Combined_Maximum_Size instead of
   --  Get_Maximum_Size. Likewise, use Get_Bound_Minimum_Size instead of Get_Combined_Minimum_Size to account for
   --  the maximum size.
   --  Note: Not all Control subtypes handle this gracefully, and their contents may extend beyond the bounding
   --  rectangle. Set clip_contents to true to prevent child controls from rendering outside of this size,
   --  especially when this node is a Container.
   procedure Set_Custom_Maximum_Size (Self : Godot.Control.Control; Size : Godot.Vector2);

   --  The minimum size of the node's bounding rectangle. If you set it to a value greater than (0, 0), the
   --  node's bounding rectangle will always have at least this size. Note that Control nodes have their internal
   --  minimum size returned by Get_Minimum_Size. It depends on the control's contents, like text, textures, or
   --  style boxes. The actual minimum size is the maximum value of this property and the internal minimum size
   --  (see Get_Combined_Minimum_Size).
   --  Note: custom_maximum_size has priority over this property. For example, if you set custom_minimum_size to
   --  (200, 200) and custom_maximum_size to (100, 100), the resulting size will be (100, 100).
   procedure Set_Custom_Minimum_Size (Self : Godot.Control.Control; Size : Godot.Vector2);

   --  Sets the global_position to given Position.
   --  If Keep_Offsets is true, control's anchors will be updated instead of offsets.
   procedure Set_Global_Position
     (Self         : Godot.Control.Control;
      Position     : Godot.Vector2;
      Keep_Offsets : Boolean := False);

   --  The node's rotation around its pivot, in radians. See pivot_offset to change the pivot's position.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  rotation_degrees.
   procedure Set_Rotation (Self : Godot.Control.Control; Radians : Float);

   --  Helper property to access rotation in degrees instead of radians.
   procedure Set_Rotation_Degrees (Self : Godot.Control.Control; Degrees : Float);

   --  The node's scale, relative to its size. Change this property to scale the node around its pivot_offset.
   --  The Control's tooltip will also scale according to this value.
   --  Note: This property is mainly intended to be used for animation purposes. To support multiple resolutions
   --  in your project, use an appropriate viewport stretch mode as described in the documentation
   --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) instead of scaling Controls individually.
   --  Note: FontFile.oversampling does not take Control scale into account. This means that scaling up/down will
   --  cause bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated. To ensure text
   --  remains crisp regardless of scale, you can enable MSDF font rendering by enabling
   --  ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field (applies to the default project
   --  font only), or enabling Multichannel Signed Distance Field in the import options of a DynamicFont for
   --  custom fonts. On system fonts, SystemFont.multichannel_signed_distance_field can be enabled in the
   --  inspector.
   --  Note: If the Control node is a child of a Container node, the scale will be reset to Vector2(1, 1) when
   --  the scene is instantiated. To set the Control's scale when it's instantiated, wait for one frame using
   --  await get_tree().process_frame then set its scale property.
   procedure Set_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2);

   --  By default, the node's pivot is its top-left corner. When you change its rotation or scale, it will rotate
   --  or scale around this pivot.
   --  The actual offset is the combined value of this property and pivot_offset_ratio.
   procedure Set_Pivot_Offset (Self : Godot.Control.Control; Pivot_Offset : Godot.Vector2);

   --  Same as pivot_offset, but expressed as uniform vector, where Vector2(0, 0) is the top-left corner of this
   --  control, and Vector2(1, 1) is its bottom-right corner. Set this property to Vector2(0.5, 0.5) to pivot
   --  around this control's center.
   --  The actual offset is the combined value of this property and pivot_offset.
   procedure Set_Pivot_Offset_Ratio (Self : Godot.Control.Control; Ratio : Godot.Vector2);

   --  Returns offset_left and offset_top. See also position.
   function Get_Begin (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns offset_right and offset_bottom.
   function Get_End (Self : Godot.Control.Control) return Godot.Vector2;

   --  The node's position, relative to its containing node. It corresponds to the rectangle's top-left corner.
   --  The property is not affected by pivot_offset.
   function Get_Position (Self : Godot.Control.Control) return Godot.Vector2;

   --  The size of the node's bounding rectangle, in the node's coordinate system. Container nodes update this
   --  property automatically.
   function Get_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  The node's rotation around its pivot, in radians. See pivot_offset to change the pivot's position.
   --  Note: This property is edited in the inspector in degrees. If you want to use degrees in a script, use
   --  rotation_degrees.
   function Get_Rotation (Self : Godot.Control.Control) return Float;

   --  Helper property to access rotation in degrees instead of radians.
   function Get_Rotation_Degrees (Self : Godot.Control.Control) return Float;

   --  The node's scale, relative to its size. Change this property to scale the node around its pivot_offset.
   --  The Control's tooltip will also scale according to this value.
   --  Note: This property is mainly intended to be used for animation purposes. To support multiple resolutions
   --  in your project, use an appropriate viewport stretch mode as described in the documentation
   --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) instead of scaling Controls individually.
   --  Note: FontFile.oversampling does not take Control scale into account. This means that scaling up/down will
   --  cause bitmap fonts and rasterized (non-MSDF) dynamic fonts to appear blurry or pixelated. To ensure text
   --  remains crisp regardless of scale, you can enable MSDF font rendering by enabling
   --  ProjectSettings.gui/theme/default_font_multichannel_signed_distance_field (applies to the default project
   --  font only), or enabling Multichannel Signed Distance Field in the import options of a DynamicFont for
   --  custom fonts. On system fonts, SystemFont.multichannel_signed_distance_field can be enabled in the
   --  inspector.
   --  Note: If the Control node is a child of a Container node, the scale will be reset to Vector2(1, 1) when
   --  the scene is instantiated. To set the Control's scale when it's instantiated, wait for one frame using
   --  await get_tree().process_frame then set its scale property.
   function Get_Scale (Self : Godot.Control.Control) return Godot.Vector2;

   --  By default, the node's pivot is its top-left corner. When you change its rotation or scale, it will rotate
   --  or scale around this pivot.
   --  The actual offset is the combined value of this property and pivot_offset_ratio.
   function Get_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2;

   --  Same as pivot_offset, but expressed as uniform vector, where Vector2(0, 0) is the top-left corner of this
   --  control, and Vector2(1, 1) is its bottom-right corner. Set this property to Vector2(0.5, 0.5) to pivot
   --  around this control's center.
   --  The actual offset is the combined value of this property and pivot_offset.
   function Get_Pivot_Offset_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the combined value of pivot_offset and pivot_offset_ratio, in pixels. The ratio is multiplied by
   --  the control's size.
   function Get_Combined_Pivot_Offset (Self : Godot.Control.Control) return Godot.Vector2;

   --  The maximum size of the node's bounding rectangle. If set to a value greater than or equal to (0, 0), the
   --  node's bounding rectangle will never exceed this size. A value below (0, 0) means there is no maximum
   --  size. This value has priority over custom_minimum_size if the two conflict.
   --  Note: The final effective maximum size may be subject to the parent's maximum size (via
   --  propagate_maximum_size), so it is recommended to use Get_Combined_Maximum_Size instead of
   --  Get_Maximum_Size. Likewise, use Get_Bound_Minimum_Size instead of Get_Combined_Minimum_Size to account for
   --  the maximum size.
   --  Note: Not all Control subtypes handle this gracefully, and their contents may extend beyond the bounding
   --  rectangle. Set clip_contents to true to prevent child controls from rendering outside of this size,
   --  especially when this node is a Container.
   function Get_Custom_Maximum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  The minimum size of the node's bounding rectangle. If you set it to a value greater than (0, 0), the
   --  node's bounding rectangle will always have at least this size. Note that Control nodes have their internal
   --  minimum size returned by Get_Minimum_Size. It depends on the control's contents, like text, textures, or
   --  style boxes. The actual minimum size is the maximum value of this property and the internal minimum size
   --  (see Get_Combined_Minimum_Size).
   --  Note: custom_maximum_size has priority over this property. For example, if you set custom_minimum_size to
   --  (200, 200) and custom_maximum_size to (100, 100), the resulting size will be (100, 100).
   function Get_Custom_Minimum_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the width/height occupied in the parent control.
   function Get_Parent_Area_Size (Self : Godot.Control.Control) return Godot.Vector2;

   --  The node's global position, relative to the world (usually to the CanvasLayer).
   function Get_Global_Position (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the position of this Control in global screen coordinates (i.e. taking window position into
   --  account). Mostly useful for editor plugins.
   --  Equivalent to get_screen_transform().origin (see CanvasItem.Get_Screen_Transform).
   --  Example: Show a popup at the mouse position:
   --
   --    popup_menu.position = get_screen_position() + get_screen_transform().basis_xform(get_local_mouse_position())
   --
   --    # The above code is equivalent to:
   --    popup_menu.position = get_screen_transform() * get_local_mouse_position()
   --
   --    popup_menu.reset_size()
   --    popup_menu.popup()
   function Get_Screen_Position (Self : Godot.Control.Control) return Godot.Vector2;

   --  Returns the position and size of the control in the coordinate system of the containing node. See
   --  position, scale and size.
   --  Note: If rotation is not the default rotation, the resulting size is not meaningful.
   --  Note: Setting Viewport.gui_snap_controls_to_pixels to true can lead to rounding inaccuracies between the
   --  displayed control and the returned Rect2.
   function Get_Rect (Self : Godot.Control.Control) return Godot.Rect2;

   --  Returns the position and size of the control relative to the containing canvas. See global_position and
   --  size.
   --  Note: If the node itself or any parent CanvasItem between the node and the canvas have a non default
   --  rotation or skew, the resulting size is likely not meaningful.
   --  Note: Setting Viewport.gui_snap_controls_to_pixels to true can lead to rounding inaccuracies between the
   --  displayed control and the returned Rect2.
   function Get_Global_Rect (Self : Godot.Control.Control) return Godot.Rect2;

   --  Determines which controls can be focused. Only one control can be focused at a time, and the focused
   --  control will receive keyboard, gamepad, and mouse events in Gui_Input. Use Get_Focus_Mode_With_Override to
   --  determine if a control can grab focus, since focus_behavior_recursive also affects it. See also
   --  Grab_Focus.
   procedure Set_Focus_Mode (Self : Godot.Control.Control; Mode : Godot.Control.FocusMode);

   --  Determines which controls can be focused. Only one control can be focused at a time, and the focused
   --  control will receive keyboard, gamepad, and mouse events in Gui_Input. Use Get_Focus_Mode_With_Override to
   --  determine if a control can grab focus, since focus_behavior_recursive also affects it. See also
   --  Grab_Focus.
   function Get_Focus_Mode (Self : Godot.Control.Control) return Godot.Control.FocusMode;

   --  Returns the focus_mode, but takes the focus_behavior_recursive into account. If focus_behavior_recursive
   --  is set to FOCUS_BEHAVIOR_DISABLED, or it is set to FOCUS_BEHAVIOR_INHERITED and its ancestor is set to
   --  FOCUS_BEHAVIOR_DISABLED, then this returns FOCUS_NONE.
   function Get_Focus_Mode_With_Override (Self : Godot.Control.Control) return Godot.Control.FocusMode;

   --  Determines which controls can be focused together with focus_mode. See Get_Focus_Mode_With_Override. Since
   --  the default behavior is FOCUS_BEHAVIOR_INHERITED, this can be used to prevent all children controls from
   --  getting focused.
   procedure Set_Focus_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Focus_Behavior_Recursive : Godot.Control.FocusBehaviorRecursive);

   --  Determines which controls can be focused together with focus_mode. See Get_Focus_Mode_With_Override. Since
   --  the default behavior is FOCUS_BEHAVIOR_INHERITED, this can be used to prevent all children controls from
   --  getting focused.
   function Get_Focus_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.FocusBehaviorRecursive;

   --  Returns true if this is the current focused control. See focus_mode.
   --  If Ignore_Hidden_Focus is true, controls that have their focus hidden will always return false. Hidden
   --  focus happens automatically when controls gain focus via mouse input, or manually using Grab_Focus with
   --  hide_focus set to true.
   function Has_Focus (Self : Godot.Control.Control; Ignore_Hidden_Focus : Boolean := False) return Boolean;

   --  Steal the focus from another control and become the focused control (see focus_mode).
   --  If Hide_Focus is true, the control will not visually show its focused state. Has no effect for LineEdit
   --  and TextEdit when ProjectSettings.gui/common/show_focus_state_on_pointer_event is set to Text Input
   --  Controls, or for any control when it is set to Always.
   --  Note: Using this method together with Callable.Call_Deferred makes it more reliable, especially when
   --  called inside Node.Ready.
   procedure Grab_Focus (Self : Godot.Control.Control; Hide_Focus : Boolean := False);

   --  Give up the focus. No other control will be able to receive input.
   procedure Release_Focus (Self : Godot.Control.Control);

   --  Finds the previous (above in the tree) Control that can receive the focus.
   function Find_Prev_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   --  Finds the next (below in the tree) Control that can receive the focus.
   function Find_Next_Valid_Focus (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   --  Finds the next Control that can receive the focus on the specified Side.
   --  Note: This is different from Get_Focus_Neighbor, which returns the path of a specified focus neighbor.
   function Find_Valid_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.Control.Control'Class;

   --  Plays the sound from the Stream resource non-positionally in the bus specified by the
   --  ProjectSettings.audio/buses/gui_theme_bus project setting. Typically, the Stream resource is obtained
   --  using Get_Theme_Sound.
   --  Note: This method should only be used to play UI-related sounds. It should not be used to play general
   --  game sounds, as it offers very limited control. Use the AudioStreamPlayer, AudioStreamPlayer2D, and
   --  AudioStreamPlayer3D nodes for general game audio instead.
   procedure Play_Theme_Sound (Self : Godot.Control.Control; Stream : Godot.AudioStream.AudioStream'Class);

   --  Tells the parent Container nodes how they should resize and place the node on the X axis. Use a
   --  combination of the SizeFlags constants to change the flags. See the constants to learn what each does.
   procedure Set_H_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags);

   --  Tells the parent Container nodes how they should resize and place the node on the X axis. Use a
   --  combination of the SizeFlags constants to change the flags. See the constants to learn what each does.
   function Get_H_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags;

   --  If the node and at least one of its neighbors uses the SIZE_EXPAND size flag, the parent Container will
   --  let it take more or less space depending on this property. If this node has a stretch ratio of 2 and its
   --  neighbor a ratio of 1, this node will take two thirds of the available space.
   procedure Set_Stretch_Ratio (Self : Godot.Control.Control; Ratio : Float);

   --  If the node and at least one of its neighbors uses the SIZE_EXPAND size flag, the parent Container will
   --  let it take more or less space depending on this property. If this node has a stretch ratio of 2 and its
   --  neighbor a ratio of 1, this node will take two thirds of the available space.
   function Get_Stretch_Ratio (Self : Godot.Control.Control) return Float;

   --  Tells the parent Container nodes how they should resize and place the node on the Y axis. Use a
   --  combination of the SizeFlags constants to change the flags. See the constants to learn what each does.
   procedure Set_V_Size_Flags (Self : Godot.Control.Control; Flags : Godot.Control.SizeFlags);

   --  Tells the parent Container nodes how they should resize and place the node on the Y axis. Use a
   --  combination of the SizeFlags constants to change the flags. See the constants to learn what each does.
   function Get_V_Size_Flags (Self : Godot.Control.Control) return Godot.Control.SizeFlags;

   --  If true, applies all offset transform properties. Otherwise, no offset transform is applied and the
   --  properties have no effect.
   procedure Set_Offset_Transform_Enabled (Self : Godot.Control.Control; Enabled : Boolean);

   --  If true, applies all offset transform properties. Otherwise, no offset transform is applied and the
   --  properties have no effect.
   function Is_Offset_Transform_Enabled (Self : Godot.Control.Control) return Boolean;

   --  Position offset in absolute units. The final offset is the combined value of this property and
   --  offset_transform_position_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Position (Self : Godot.Control.Control; Offset : Godot.Vector2);

   --  Position offset in absolute units. The final offset is the combined value of this property and
   --  offset_transform_position_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Position (Self : Godot.Control.Control) return Godot.Vector2;

   --  Same as offset_transform_position but expressed in units relative to the Control size where Vector2(0, 0)
   --  is the top-left corner of this control, and Vector2(1, 1) is its bottom-right corner.
   --  The final offset is the combined value of this property and offset_transform_position.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Position_Ratio (Self : Godot.Control.Control; Offset : Godot.Vector2);

   --  Same as offset_transform_position but expressed in units relative to the Control size where Vector2(0, 0)
   --  is the top-left corner of this control, and Vector2(1, 1) is its bottom-right corner.
   --  The final offset is the combined value of this property and offset_transform_position.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Position_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   --  Scale offset. The scale pivot is defined by offset_transform_pivot and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Scale (Self : Godot.Control.Control; Scale : Godot.Vector2);

   --  Scale offset. The scale pivot is defined by offset_transform_pivot and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Scale (Self : Godot.Control.Control) return Godot.Vector2;

   --  Rotation offset. The rotation pivot is defined by offset_transform_pivot and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Rotation (Self : Godot.Control.Control; Rotation : Float);

   --  Rotation offset. The rotation pivot is defined by offset_transform_pivot and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Rotation (Self : Godot.Control.Control) return Float;

   --  Pivot used by offset_transform_rotation and offset_transform_scale in absolute units.
   --  The final pivot position is the combined value of this property and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Pivot (Self : Godot.Control.Control; Pivot : Godot.Vector2);

   --  Pivot used by offset_transform_rotation and offset_transform_scale in absolute units.
   --  The final pivot position is the combined value of this property and offset_transform_pivot_ratio.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Pivot (Self : Godot.Control.Control) return Godot.Vector2;

   --  Same as offset_transform_pivot but expressed in units relative to the Control size where Vector2(0, 0) is
   --  the top-left corner of this control, and Vector2(1, 1) is its bottom-right corner.
   --  The final pivot position is the combined value of this property and offset_transform_pivot.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control; Pivot : Godot.Vector2);

   --  Same as offset_transform_pivot but expressed in units relative to the Control size where Vector2(0, 0) is
   --  the top-left corner of this control, and Vector2(1, 1) is its bottom-right corner.
   --  The final pivot position is the combined value of this property and offset_transform_pivot.
   --  Has no effect unless offset_transform_enabled is true.
   function Get_Offset_Transform_Pivot_Ratio (Self : Godot.Control.Control) return Godot.Vector2;

   --  If true, the offset transforms is only applied visually and does not affect input. In other words, this
   --  Control will still receive input events at its original location before the offset transform is applied.
   --  If false, the entire transform of this Control is affected and input events will register where the
   --  Control is visually.
   --  Has no effect unless offset_transform_enabled is true.
   procedure Set_Offset_Transform_Visual_Only (Self : Godot.Control.Control; Enabled : Boolean);

   --  If true, the offset transforms is only applied visually and does not affect input. In other words, this
   --  Control will still receive input events at its original location before the offset transform is applied.
   --  If false, the entire transform of this Control is affected and input events will register where the
   --  Control is visually.
   --  Has no effect unless offset_transform_enabled is true.
   function Is_Offset_Transform_Visual_Only (Self : Godot.Control.Control) return Boolean;

   --  The Theme resource this node and all its Control and Window children use. If a child node has its own
   --  Theme resource set, theme items are merged with child's definitions having higher priority.
   --  Note: Window styles will have no effect unless the window is embedded.
   procedure Set_Theme (Self : Godot.Control.Control; Theme_Value : Godot.Theme.Theme'Class);

   --  The Theme resource this node and all its Control and Window children use. If a child node has its own
   --  Theme resource set, theme items are merged with child's definitions having higher priority.
   --  Note: Window styles will have no effect unless the window is embedded.
   function Get_Theme (Self : Godot.Control.Control) return Godot.Theme.Theme'Class;

   --  The name of a theme type variation used by this Control to look up its own theme items. When empty, the
   --  class name of the node is used (e.g. [code skip-lint]Button[/code] for the Button control), as well as the
   --  class names of all parent classes (in order of inheritance).
   --  When set, this property gives the highest priority to the type of the specified name. This type can in
   --  turn extend another type, forming a dependency chain. See Theme.Set_Type_Variation. If the theme item
   --  cannot be found using this type or its base types, lookup falls back on the class names.
   --  Note: To look up Control's own items use various get_theme_* methods without specifying theme_type.
   --  Note: Theme items are looked for in the tree order, from branch to root, where each Control node is
   --  checked for its theme property. The earliest match against any type/class name is returned. The
   --  project-level Theme and the default Theme are checked last.
   procedure Set_Theme_Type_Variation (Self : Godot.Control.Control; Theme_Type : Godot.StringName);

   --  The name of a theme type variation used by this Control to look up its own theme items. When empty, the
   --  class name of the node is used (e.g. [code skip-lint]Button[/code] for the Button control), as well as the
   --  class names of all parent classes (in order of inheritance).
   --  When set, this property gives the highest priority to the type of the specified name. This type can in
   --  turn extend another type, forming a dependency chain. See Theme.Set_Type_Variation. If the theme item
   --  cannot be found using this type or its base types, lookup falls back on the class names.
   --  Note: To look up Control's own items use various get_theme_* methods without specifying theme_type.
   --  Note: Theme items are looked for in the tree order, from branch to root, where each Control node is
   --  checked for its theme property. The earliest match against any type/class name is returned. The
   --  project-level Theme and the default Theme are checked last.
   function Get_Theme_Type_Variation (Self : Godot.Control.Control) return Godot.StringName;

   --  Prevents *_theme_*_override methods from emitting NOTIFICATION_THEME_CHANGED until End_Bulk_Theme_Override
   --  is called.
   procedure Begin_Bulk_Theme_Override (Self : Godot.Control.Control);

   --  Ends a bulk theme override update. See Begin_Bulk_Theme_Override.
   procedure End_Bulk_Theme_Override (Self : Godot.Control.Control);

   --  Creates a local override for a theme icon with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Icon_Override.
   --  See also Get_Theme_Icon.
   procedure Add_Theme_Icon_Override
     (Self    : Godot.Control.Control;
      Name    : Godot.StringName;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Creates a local override for a theme StyleBox with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Stylebox_Override.
   --  See also Get_Theme_Stylebox.
   --  Example: Modify a property in a StyleBox by duplicating it:
   --
   --    # The snippet below assumes the child node "MyButton" has a StyleBoxFlat assigned.
   --    # Resources are shared across instances, so we need to duplicate it
   --    # to avoid modifying the appearance of all other buttons.
   --    var new_stylebox_normal = $MyButton.get_theme_stylebox("normal").duplicate()
   --    new_stylebox_normal.border_width_top = 3
   --    new_stylebox_normal.border_color = Color(0, 1, 0.5)
   --    $MyButton.add_theme_stylebox_override("normal", new_stylebox_normal)
   --    # Remove the stylebox override.
   --    $MyButton.remove_theme_stylebox_override("normal")
   procedure Add_Theme_Stylebox_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   --  Creates a local override for a theme Font with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Font_Override.
   --  See also Get_Theme_Font.
   procedure Add_Theme_Font_Override
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Font_Value : Godot.Font.Font'Class);

   --  Creates a local override for a theme font size with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Font_Size_Override.
   --  See also Get_Theme_Font_Size.
   procedure Add_Theme_Font_Size_Override
     (Self      : Godot.Control.Control;
      Name      : Godot.StringName;
      Font_Size : Integer);

   --  Creates a local override for a theme Color with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Color_Override.
   --  See also Get_Theme_Color.
   --  Example: Override a Label's color and reset it later:
   --
   --    # Given the child Label node "MyLabel", override its font color with a custom value.
   --    $MyLabel.add_theme_color_override("font_color", Color(1, 0.5, 0))
   --    # Reset the font color of the child label.
   --    $MyLabel.remove_theme_color_override("font_color")
   --    # Alternatively it can be overridden with the default value from the Label type.
   --    $MyLabel.add_theme_color_override("font_color", get_theme_color("font_color", "Label"))
   procedure Add_Theme_Color_Override
     (Self        : Godot.Control.Control;
      Name        : Godot.StringName;
      Color_Value : Godot.Color);

   --  Creates a local override for a theme constant with the specified Name. Local overrides always take
   --  precedence when fetching theme items for the control. An override can be removed with
   --  Remove_Theme_Constant_Override.
   --  See also Get_Theme_Constant.
   procedure Add_Theme_Constant_Override
     (Self           : Godot.Control.Control;
      Name           : Godot.StringName;
      Constant_Value : Integer);

   --  Creates a local override for a theme sound with the specified Name. Local overrides always take precedence
   --  when fetching theme items for the control. An override can be removed with Remove_Theme_Sound_Override.
   --  See also Get_Theme_Sound.
   procedure Add_Theme_Sound_Override
     (Self  : Godot.Control.Control;
      Name  : Godot.StringName;
      Audio : Godot.AudioStream.AudioStream'Class);

   --  Removes a local override for a theme icon with the specified Name previously added by
   --  Add_Theme_Icon_Override or via the Inspector dock.
   procedure Remove_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme StyleBox with the specified Name previously added by
   --  Add_Theme_Stylebox_Override or via the Inspector dock.
   procedure Remove_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme Font with the specified Name previously added by
   --  Add_Theme_Font_Override or via the Inspector dock.
   procedure Remove_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme font size with the specified Name previously added by
   --  Add_Theme_Font_Size_Override or via the Inspector dock.
   procedure Remove_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme Color with the specified Name previously added by
   --  Add_Theme_Color_Override or via the Inspector dock.
   procedure Remove_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme constant with the specified Name previously added by
   --  Add_Theme_Constant_Override or via the Inspector dock.
   procedure Remove_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Removes a local override for a theme sound with the specified Name previously added by
   --  Add_Theme_Sound_Override or via the Inspector dock.
   procedure Remove_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName);

   --  Returns an icon from the first matching Theme in the tree if that Theme has an icon item with the
   --  specified Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Texture2D.Texture2D'Class;

   --  Returns a StyleBox from the first matching Theme in the tree if that Theme has a stylebox item with the
   --  specified Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.StyleBox.StyleBox'Class;

   --  Returns a Font from the first matching Theme in the tree if that Theme has a font item with the specified
   --  Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Font.Font'Class;

   --  Returns a font size from the first matching Theme in the tree if that Theme has a font size item with the
   --  specified Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   --  Returns a Color from the first matching Theme in the tree if that Theme has a color item with the
   --  specified Name and Theme_Type. If Theme_Type is omitted the class name of the current control is used as
   --  the type, or theme_type_variation if it is defined. If the type is a class name its parent classes are
   --  also checked, in order of inheritance. If the type is a variation its base types are checked, in order of
   --  dependency, then the control's class name and its parent classes are checked.
   --  For the current control its local overrides are considered first (see Add_Theme_Color_Override), then its
   --  assigned theme. After the current control, each parent control and its assigned theme are considered;
   --  controls without a theme assigned are skipped. If no matching Theme is found in the tree, the custom
   --  project Theme (see ProjectSettings.gui/theme/custom) and the default Theme are used (see ThemeDB).
   --
   --    func _ready():
   --        # Get the font color defined for the current Control's class, if it exists.
   --        modulate = get_theme_color("font_color")
   --        # Get the font color defined for the Button class.
   --        modulate = get_theme_color("font_color", "Button")
   function Get_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.Color;

   --  Returns a constant from the first matching Theme in the tree if that Theme has a constant item with the
   --  specified Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Integer;

   --  Returns a sound from the first matching Theme in the tree if that Theme has a sound item with the
   --  specified Name and Theme_Type.
   --  See Get_Theme_Color for details.
   function Get_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Godot.AudioStream.AudioStream'Class;

   --  Returns true if there is a local override for a theme icon with the specified Name in this Control node.
   --  See Add_Theme_Icon_Override.
   function Has_Theme_Icon_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme StyleBox with the specified Name in this Control
   --  node.
   --  See Add_Theme_Stylebox_Override.
   function Has_Theme_Stylebox_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme Font with the specified Name in this Control node.
   --  See Add_Theme_Font_Override.
   function Has_Theme_Font_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme font size with the specified Name in this Control
   --  node.
   --  See Add_Theme_Font_Size_Override.
   function Has_Theme_Font_Size_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme Color with the specified Name in this Control node.
   --  See Add_Theme_Color_Override.
   function Has_Theme_Color_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme constant with the specified Name in this Control
   --  node.
   --  See Add_Theme_Constant_Override.
   function Has_Theme_Constant_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a local override for a theme sound with the specified Name in this Control node.
   --  See Add_Theme_Sound_Override.
   function Has_Theme_Sound_Override (Self : Godot.Control.Control; Name : Godot.StringName) return Boolean;

   --  Returns true if there is a matching Theme in the tree that has an icon item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Icon
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a stylebox item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Stylebox
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a font item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Font
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a font size item with the specified Name
   --  and Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Font_Size
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a color item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Color
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a constant item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Constant
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns true if there is a matching Theme in the tree that has a sound item with the specified Name and
   --  Theme_Type.
   --  See Get_Theme_Color for details.
   function Has_Theme_Sound
     (Self       : Godot.Control.Control;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName := "") return Boolean;

   --  Returns the default base scale value from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_base_scale value.
   --  See Get_Theme_Color for details.
   function Get_Theme_Default_Base_Scale (Self : Godot.Control.Control) return Float;

   --  Returns the default font from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_font value.
   --  See Get_Theme_Color for details.
   function Get_Theme_Default_Font (Self : Godot.Control.Control) return Godot.Font.Font'Class;

   --  Returns the default font size value from the first matching Theme in the tree if that Theme has a valid
   --  Theme.default_font_size value.
   --  See Get_Theme_Color for details.
   function Get_Theme_Default_Font_Size (Self : Godot.Control.Control) return Integer;

   --  Returns the parent control node.
   function Get_Parent_Control (Self : Godot.Control.Control) return Godot.Control.Control'Class;

   --  Controls the direction on the horizontal axis in which the control should grow or shrink if its horizontal
   --  size is changed.
   procedure Set_H_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection);

   --  Controls the direction on the horizontal axis in which the control should grow or shrink if its horizontal
   --  size is changed.
   function Get_H_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection;

   --  Controls the direction on the vertical axis in which the control should grow or shrink if its vertical
   --  size is changed.
   procedure Set_V_Grow_Direction (Self : Godot.Control.Control; Direction : Godot.Control.GrowDirection);

   --  Controls the direction on the vertical axis in which the control should grow or shrink if its vertical
   --  size is changed.
   function Get_V_Grow_Direction (Self : Godot.Control.Control) return Godot.Control.GrowDirection;

   --  Defines if tooltip text should automatically change to its translated version depending on the current
   --  locale. Uses the same auto translate mode as this control when set to Node.AUTO_TRANSLATE_MODE_INHERIT.
   --  Note: Tooltips customized using Make_Custom_Tooltip do not use this auto translate mode automatically.
   procedure Set_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control; Mode : Godot.Node.AutoTranslateMode);

   --  Defines if tooltip text should automatically change to its translated version depending on the current
   --  locale. Uses the same auto translate mode as this control when set to Node.AUTO_TRANSLATE_MODE_INHERIT.
   --  Note: Tooltips customized using Make_Custom_Tooltip do not use this auto translate mode automatically.
   function Get_Tooltip_Auto_Translate_Mode (Self : Godot.Control.Control) return Godot.Node.AutoTranslateMode;

   --  The default tooltip text. The tooltip appears when the user's mouse cursor stays idle over this control
   --  for a few moments, provided that the mouse_filter property is not MOUSE_FILTER_IGNORE. The time required
   --  for the tooltip to appear can be changed with the ProjectSettings.gui/timers/tooltip_delay_sec setting.
   --  This string is the default return value of Get_Tooltip. Override Get_Tooltip to generate tooltip text
   --  dynamically. Override Make_Custom_Tooltip to customize the tooltip interface and behavior.
   --  The tooltip popup will use either a default implementation, or a custom one that you can provide by
   --  overriding Make_Custom_Tooltip. The default tooltip includes a PopupPanel and Label whose theme properties
   --  can be customized using Theme methods with the "TooltipPanel" and "TooltipLabel" respectively. For
   --  example:
   --
   --    var style_box = StyleBoxFlat.new()
   --    style_box.set_bg_color(Color(1, 1, 0))
   --    style_box.set_border_width_all(2)
   --    # We assume here that the `theme` property has been assigned a custom Theme beforehand.
   --    theme.set_stylebox("panel", "TooltipPanel", style_box)
   --    theme.set_color("font_color", "TooltipLabel", Color(0, 1, 1))
   procedure Set_Tooltip_Text (Self : Godot.Control.Control; Hint : Godot.GString);

   --  The default tooltip text. The tooltip appears when the user's mouse cursor stays idle over this control
   --  for a few moments, provided that the mouse_filter property is not MOUSE_FILTER_IGNORE. The time required
   --  for the tooltip to appear can be changed with the ProjectSettings.gui/timers/tooltip_delay_sec setting.
   --  This string is the default return value of Get_Tooltip. Override Get_Tooltip to generate tooltip text
   --  dynamically. Override Make_Custom_Tooltip to customize the tooltip interface and behavior.
   --  The tooltip popup will use either a default implementation, or a custom one that you can provide by
   --  overriding Make_Custom_Tooltip. The default tooltip includes a PopupPanel and Label whose theme properties
   --  can be customized using Theme methods with the "TooltipPanel" and "TooltipLabel" respectively. For
   --  example:
   --
   --    var style_box = StyleBoxFlat.new()
   --    style_box.set_bg_color(Color(1, 1, 0))
   --    style_box.set_border_width_all(2)
   --    # We assume here that the `theme` property has been assigned a custom Theme beforehand.
   --    theme.set_stylebox("panel", "TooltipPanel", style_box)
   --    theme.set_color("font_color", "TooltipLabel", Color(0, 1, 1))
   function Get_Tooltip_Text (Self : Godot.Control.Control) return Godot.GString;

   --  Returns the tooltip text for the position At_Position in the control's local coordinates, which will
   --  typically appear when the cursor is resting over this control. By default, it returns tooltip_text.
   --  You can override Get_Tooltip to implement custom behavior for this method.
   --  Note: If this method returns an empty String and Make_Custom_Tooltip is not overridden, no tooltip is
   --  displayed.
   function Get_Tooltip
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.GString;

   --  The translation context used when translating this control's displayed text, if it has any. Also used when
   --  generating translation templates.
   procedure Set_Translation_Context (Self : Godot.Control.Control; Context : Godot.StringName);

   --  The translation context used when translating this control's displayed text, if it has any. Also used when
   --  generating translation templates.
   function Get_Translation_Context (Self : Godot.Control.Control) return Godot.StringName;

   --  The default cursor shape for this control. Useful for Godot plugins and applications or games that use the
   --  system's mouse cursors.
   --  Note: On Linux, shapes may vary depending on the cursor theme of the system.
   procedure Set_Default_Cursor_Shape (Self : Godot.Control.Control; Shape : Godot.Control.CursorShape);

   --  The default cursor shape for this control. Useful for Godot plugins and applications or games that use the
   --  system's mouse cursors.
   --  Note: On Linux, shapes may vary depending on the cursor theme of the system.
   function Get_Default_Cursor_Shape (Self : Godot.Control.Control) return Godot.Control.CursorShape;

   --  Returns the mouse cursor shape for this control when hovered over At_Position in local coordinates. For
   --  most controls, this is the same as mouse_default_cursor_shape, but some built-in controls implement more
   --  complex logic.
   --  You can override Get_Cursor_Shape to implement custom behavior for this method.
   function Get_Cursor_Shape
     (Self        : Godot.Control.Control;
      At_Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.Control.CursorShape;

   --  Sets the focus neighbor for the specified Side to the Control at Neighbor node path. A setter method for
   --  focus_neighbor_bottom, focus_neighbor_left, focus_neighbor_right and focus_neighbor_top.
   procedure Set_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side;
      Neighbor   : Godot.NodePath);

   --  Returns the focus neighbor for the specified Side. A getter method for focus_neighbor_bottom,
   --  focus_neighbor_left, focus_neighbor_right and focus_neighbor_top.
   --  Note: To find the next Control on the specific Side, even if a neighbor is not assigned, use
   --  Find_Valid_Focus_Neighbor.
   function Get_Focus_Neighbor
     (Self       : Godot.Control.Control;
      Side_Value : Godot.Global_Scope.Side) return Godot.NodePath;

   --  Tells Godot which node it should give focus to if the user presses Tab on a keyboard by default. You can
   --  change the key by editing the ProjectSettings.input/ui_focus_next input action.
   --  If this property is not set, Godot will select a "best guess" based on surrounding nodes in the scene
   --  tree.
   procedure Set_Focus_Next (Self : Godot.Control.Control; Next : Godot.NodePath);

   --  Tells Godot which node it should give focus to if the user presses Tab on a keyboard by default. You can
   --  change the key by editing the ProjectSettings.input/ui_focus_next input action.
   --  If this property is not set, Godot will select a "best guess" based on surrounding nodes in the scene
   --  tree.
   function Get_Focus_Next (Self : Godot.Control.Control) return Godot.NodePath;

   --  Tells Godot which node it should give focus to if the user presses Shift + Tab on a keyboard by default.
   --  You can change the key by editing the ProjectSettings.input/ui_focus_prev input action.
   --  If this property is not set, Godot will select a "best guess" based on surrounding nodes in the scene
   --  tree.
   procedure Set_Focus_Previous (Self : Godot.Control.Control; Previous : Godot.NodePath);

   --  Tells Godot which node it should give focus to if the user presses Shift + Tab on a keyboard by default.
   --  You can change the key by editing the ProjectSettings.input/ui_focus_prev input action.
   --  If this property is not set, Godot will select a "best guess" based on surrounding nodes in the scene
   --  tree.
   function Get_Focus_Previous (Self : Godot.Control.Control) return Godot.NodePath;

   --  Forces drag and bypasses Get_Drag_Data and Set_Drag_Preview by passing Data and Preview. Drag will start
   --  even if the mouse is neither over nor pressed on this control.
   --  The methods Can_Drop_Data and Drop_Data must be implemented on controls that want to receive drop data.
   procedure Force_Drag
     (Self    : Godot.Control.Control;
      Data    : Godot.Variant;
      Preview : Godot.Control.Control'Class);

   --  Starts drag-and-drop operation without using a mouse.
   procedure Accessibility_Drag (Self : Godot.Control.Control);

   --  Ends drag-and-drop operation without using a mouse.
   procedure Accessibility_Drop (Self : Godot.Control.Control);

   --  The human-readable node name that is reported to assistive apps.
   procedure Set_Accessibility_Name (Self : Godot.Control.Control; Name : Godot.GString);

   --  The human-readable node name that is reported to assistive apps.
   function Get_Accessibility_Name (Self : Godot.Control.Control) return Godot.GString;

   --  The human-readable node description that is reported to assistive apps.
   procedure Set_Accessibility_Description (Self : Godot.Control.Control; Description : Godot.GString);

   --  The human-readable node description that is reported to assistive apps.
   function Get_Accessibility_Description (Self : Godot.Control.Control) return Godot.GString;

   --  The mode with which a live region updates. A live region is a Node that is updated as a result of an
   --  external event when the user's focus may be elsewhere.
   procedure Set_Accessibility_Live
     (Self : Godot.Control.Control;
      Mode : Godot.AccessibilityServer.AccessibilityLiveMode);

   --  The mode with which a live region updates. A live region is a Node that is updated as a result of an
   --  external event when the user's focus may be elsewhere.
   function Get_Accessibility_Live
     (Self : Godot.Control.Control) return Godot.AccessibilityServer.AccessibilityLiveMode;

   --  The paths to the nodes which are controlled by this node.
   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Controls_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  The paths to the nodes which are controlled by this node.
   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Controls_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  The paths to the nodes which are describing this node.
   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Described_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  The paths to the nodes which are describing this node.
   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Described_By_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  The paths to the nodes which label this node.
   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  The paths to the nodes which label this node.
   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Labeled_By_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  The paths to the nodes which this node flows into.
   --  Godot types: Node_Path is Array[NodePath].
   procedure Set_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control; Node_Path : Godot.GArray);

   --  The paths to the nodes which this node flows into.
   --  Godot types: the result is Array[NodePath].
   function Get_Accessibility_Flow_To_Nodes (Self : Godot.Control.Control) return Godot.GArray;

   --  Determines which controls will be able to receive mouse button input events through Gui_Input and the
   --  mouse_entered, and mouse_exited signals. Also determines how these events should be propagated. See the
   --  constants to learn what each does. Use Get_Mouse_Filter_With_Override to determine if a control can
   --  receive mouse input, since mouse_behavior_recursive also affects it.
   procedure Set_Mouse_Filter (Self : Godot.Control.Control; Filter : Godot.Control.MouseFilter);

   --  Determines which controls will be able to receive mouse button input events through Gui_Input and the
   --  mouse_entered, and mouse_exited signals. Also determines how these events should be propagated. See the
   --  constants to learn what each does. Use Get_Mouse_Filter_With_Override to determine if a control can
   --  receive mouse input, since mouse_behavior_recursive also affects it.
   function Get_Mouse_Filter (Self : Godot.Control.Control) return Godot.Control.MouseFilter;

   --  Returns the mouse_filter, but takes the mouse_behavior_recursive into account. If mouse_behavior_recursive
   --  is set to MOUSE_BEHAVIOR_DISABLED, or it is set to MOUSE_BEHAVIOR_INHERITED and its ancestor is set to
   --  MOUSE_BEHAVIOR_DISABLED, then this returns MOUSE_FILTER_IGNORE.
   function Get_Mouse_Filter_With_Override (Self : Godot.Control.Control) return Godot.Control.MouseFilter;

   --  Determines which controls can receive mouse input together with mouse_filter. See
   --  Get_Mouse_Filter_With_Override. Since the default behavior is MOUSE_BEHAVIOR_INHERITED, this can be used
   --  to prevent all children controls from receiving mouse input.
   procedure Set_Mouse_Behavior_Recursive
     (Self                     : Godot.Control.Control;
      Mouse_Behavior_Recursive : Godot.Control.MouseBehaviorRecursive);

   --  Determines which controls can receive mouse input together with mouse_filter. See
   --  Get_Mouse_Filter_With_Override. Since the default behavior is MOUSE_BEHAVIOR_INHERITED, this can be used
   --  to prevent all children controls from receiving mouse input.
   function Get_Mouse_Behavior_Recursive (Self : Godot.Control.Control) return Godot.Control.MouseBehaviorRecursive;

   --  When enabled, scroll wheel events processed by Gui_Input will be passed to the parent control even if
   --  mouse_filter is set to MOUSE_FILTER_STOP.
   --  You should disable it on the root of your UI if you do not want scroll events to go to the
   --  Node.Unhandled_Input processing.
   --  Note: Because this property defaults to true, this allows nested scrollable containers to work out of the
   --  box.
   procedure Set_Force_Pass_Scroll_Events (Self : Godot.Control.Control; Force_Pass_Scroll_Events : Boolean);

   --  When enabled, scroll wheel events processed by Gui_Input will be passed to the parent control even if
   --  mouse_filter is set to MOUSE_FILTER_STOP.
   --  You should disable it on the root of your UI if you do not want scroll events to go to the
   --  Node.Unhandled_Input processing.
   --  Note: Because this property defaults to true, this allows nested scrollable containers to work out of the
   --  box.
   function Is_Force_Pass_Scroll_Events (Self : Godot.Control.Control) return Boolean;

   --  Enables whether rendering of CanvasItem based children should be clipped to this control's rectangle. If
   --  true, parts of a child which would be visibly outside of this control's rectangle will not be rendered and
   --  won't receive input.
   procedure Set_Clip_Contents (Self : Godot.Control.Control; Enable : Boolean);

   --  Enables whether rendering of CanvasItem based children should be clipped to this control's rectangle. If
   --  true, parts of a child which would be visibly outside of this control's rectangle will not be rendered and
   --  won't receive input.
   function Is_Clipping_Contents (Self : Godot.Control.Control) return Boolean;

   --  Creates an InputEventMouseButton that attempts to click the control. If the event is received, the control
   --  gains focus.
   --
   --    func _process(delta):
   --        grab_click_focus() # When clicking another Control node, this node will be clicked instead.
   procedure Grab_Click_Focus (Self : Godot.Control.Control);

   --  Sets the given callables to be used instead of the control's own drag-and-drop virtual methods. If a
   --  callable is empty, its respective virtual method is used as normal.
   --  The arguments for each callable should be exactly the same as their respective virtual methods, which
   --  would be:
   --  - Drag_Func corresponds to Get_Drag_Data and requires a Vector2;
   --  - Can_Drop_Func corresponds to Can_Drop_Data and requires both a Vector2 and a Variant;
   --  - Drop_Func corresponds to Drop_Data and requires both a Vector2 and a Variant.
   procedure Set_Drag_Forwarding
     (Self          : Godot.Control.Control;
      Drag_Func     : Godot.Callable;
      Can_Drop_Func : Godot.Callable;
      Drop_Func     : Godot.Callable);

   --  Shows the given control at the mouse pointer. A good time to call this method is in Get_Drag_Data. The
   --  control must not be in the scene tree. You should not free the control, and you should not keep a
   --  reference to the control beyond the duration of the drag. It will be deleted automatically after the drag
   --  has ended.
   --
   --    @export var color = Color(1, 0, 0, 1)
   --
   --    func _get_drag_data(position):
   --        # Use a control that is not in the tree
   --        var cpb = ColorPickerButton.new()
   --        cpb.color = color
   --        cpb.size = Vector2(50, 50)
   --        set_drag_preview(cpb)
   --        return color
   procedure Set_Drag_Preview (Self : Godot.Control.Control; Control_Value : Godot.Control.Control'Class);

   --  Returns true if a drag operation is successful. Alternative to Viewport.Gui_Is_Drag_Successful.
   --  Best used with Node.NOTIFICATION_DRAG_END.
   function Is_Drag_Successful (Self : Godot.Control.Control) return Boolean;

   --  Moves the mouse cursor to Position, relative to position of this Control.
   --  Note: Warp_Mouse is only supported on Windows, macOS and Linux. It has no effect on Android, iOS and Web.
   procedure Warp_Mouse (Self : Godot.Control.Control; Position : Godot.Vector2);

   --  The Node which must be a parent of the focused Control for the shortcut to be activated. If null, the
   --  shortcut can be activated when any control is focused (a global shortcut). This allows shortcuts to be
   --  accepted only when the user has a certain area of the GUI focused.
   procedure Set_Shortcut_Context (Self : Godot.Control.Control; Node_Value : Godot.Node.Node'Class);

   --  The Node which must be a parent of the focused Control for the shortcut to be activated. If null, the
   --  shortcut can be activated when any control is focused (a global shortcut). This allows shortcuts to be
   --  accepted only when the user has a certain area of the GUI focused.
   function Get_Shortcut_Context (Self : Godot.Control.Control) return Godot.Node.Node'Class;

   --  Invalidates the maximum size cache in this node and in child nodes with CanvasItem.top_level set to false.
   --  Intended to be used with Get_Maximum_Size when the return value is changed. Setting custom_maximum_size
   --  directly calls this method automatically.
   --  Note: Calling this method also calls Update_Minimum_Size since the combined minimum size may be affected
   --  by the maximum size change.
   procedure Update_Maximum_Size (Self : Godot.Control.Control);

   --  Invalidates the minimum size cache in this node and in parent nodes up to top level. Intended to be used
   --  with Get_Minimum_Size when the return value is changed. Setting custom_minimum_size directly calls this
   --  method automatically.
   procedure Update_Minimum_Size (Self : Godot.Control.Control);

   --  Controls layout direction and text writing direction. Right-to-left layouts are necessary for certain
   --  languages (e.g. Arabic and Hebrew). See also Is_Layout_Rtl.
   procedure Set_Layout_Direction (Self : Godot.Control.Control; Direction : Godot.Control.LayoutDirection);

   --  Controls layout direction and text writing direction. Right-to-left layouts are necessary for certain
   --  languages (e.g. Arabic and Hebrew). See also Is_Layout_Rtl.
   function Get_Layout_Direction (Self : Godot.Control.Control) return Godot.Control.LayoutDirection;

   --  Returns true if the layout is right-to-left. See also layout_direction.
   function Is_Layout_Rtl (Self : Godot.Control.Control) return Boolean;

   --  Toggles if any text should automatically change to its translated version depending on the current locale.
   procedure Set_Auto_Translate (Self : Godot.Control.Control; Enable : Boolean);

   --  Toggles if any text should automatically change to its translated version depending on the current locale.
   function Is_Auto_Translating (Self : Godot.Control.Control) return Boolean;

   --  If true, automatically converts code line numbers, list indices, SpinBox and ProgressBar values from the
   --  Western Arabic (0..9) to the numeral systems used in current locale.
   --  Note: Numbers within the text are not automatically converted, it can be done manually, using
   --  TextServer.Format_Number.
   procedure Set_Localize_Numeral_System (Self : Godot.Control.Control; Enable : Boolean);

   --  If true, automatically converts code line numbers, list indices, SpinBox and ProgressBar values from the
   --  Western Arabic (0..9) to the numeral systems used in current locale.
   --  Note: Numbers within the text are not automatically converted, it can be done manually, using
   --  TextServer.Format_Number.
   function Is_Localizing_Numeral_System (Self : Godot.Control.Control) return Boolean;

   --  Make Extended, an Ada type derived from Control, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Control.Control with private;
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
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control.
      --  If not overridden, default behavior is checking if the point is within the control's Rect.
      --  Note: If you want to check if a point is inside the control, you can use Rect2(Vector2.ZERO,
      --  size).has_point(point).
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function.
      --  Returns an Array of Vector3i text ranges and text base directions, in the left-to-right order.
      --  Ranges should cover full source Text without overlaps. BiDi algorithm will be used on each range
      --  separately.
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately).
      --  If not overridden, defaults to Vector2.ZERO.
      --  Note: This method will not be called when the script is attached to a Control node that already
      --  overrides its maximum size (e.g. ScrollContainer).
      --  Note: It is recommended to use Get_Bound_Minimum_Size instead of Get_Combined_Minimum_Size when
      --  implementing this method, as the former respects maximum size limits when calculating the minimum
      --  size, while the latter does not.
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately).
      --  If not overridden, defaults to Vector2.ZERO.
      --  Note: This method will not be called when the script is attached to a Control node that already
      --  overrides its minimum size (e.g. Label, Button, PanelContainer etc.). It can only be used with most
      --  basic GUI nodes, like Control, Container, Panel etc.
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip.
      --  Note: If this method returns an empty String and Make_Custom_Tooltip is not overridden, no tooltip
      --  is displayed.
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead.
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag.
      --  A preview that will follow the mouse that should represent the data can be set with
      --  Set_Drag_Preview. A good time to set the preview is in this method.
      --  Note: If the drag was initiated by a keyboard shortcut or Accessibility_Drag, At_Position is set to
      --  Vector2.INF, and the currently selected item/text position should be used as the drag position.
      --
      --    func _get_drag_data(position):
      --        var mydata = make_data() # This is your custom method generating the drag data.
      --        set_drag_preview(make_preview(mydata)) # This is your custom method generating the preview of the drag d
      --  ata.
      --        return mydata
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control.
      --  This method should only be used to test the data. Process the data in Drop_Data.
      --  Note: If the drag was initiated by a keyboard shortcut or Accessibility_Drag, At_Position is set to
      --  Vector2.INF, and the currently selected item/text position should be used as the drop position.
      --
      --    func _can_drop_data(position, data):
      --        # Check position if it is relevant to you
      --        # Otherwise, just check data
      --        return typeof(data) == TYPE_DICTIONARY and data.has("expected")
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control.
      --  Note: If the drag was initiated by a keyboard shortcut or Accessibility_Drag, At_Position is set to
      --  Vector2.INF, and the currently selected item/text position should be used as the drop position.
      --
      --    func _can_drop_data(position, data):
      --        return typeof(data) == TYPE_DICTIONARY and data.has("color")
      --
      --    func _drop_data(position, data):
      --        var color = data["color"]
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip.
      --  The returned node must be of type Control or Control-derived. It can have child nodes of any type.
      --  It is freed when the tooltip disappears, so make sure you always provide a new instance (if you want
      --  to use a pre-existing node from your scene tree, you can duplicate it and pass the duplicated
      --  instance). When null or a non-Control node is returned, the default tooltip will be used instead.
      --  The returned node will be added as child to a PopupPanel, so you should only provide the contents of
      --  that panel. That PopupPanel can be themed using Theme.Set_Stylebox for the type "TooltipPanel" (see
      --  tooltip_text for an example).
      --  Note: The tooltip is shrunk to minimal size. If you want to ensure it's fully visible, you might
      --  want to set its custom_minimum_size to some non-zero value.
      --  Note: The node (and any relevant children) should have their CanvasItem.visible set to true when
      --  returned, otherwise, the viewport that instantiates it will not be able to calculate its minimum
      --  size reliably.
      --  Note: If overridden, this method is called even if Get_Tooltip returns an empty string. When this
      --  happens with the default tooltip, it is not displayed. To copy this behavior, return null in this
      --  method when For_Text is empty.
      --  Example: Use a constructed node as a tooltip:
      --
      --    func _make_custom_tooltip(for_text):
      --        var label = Label.new()
      --        label.text = for_text
      --        return label
      --
      --  Example: Use a scene instance as a tooltip:
      --
      --    func _make_custom_tooltip(for_text):
      --        var tooltip = preload("res://some_tooltip_scene.tscn").instantiate()
      --        tooltip.get_node("Label").text = for_text
      --        return tooltip
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape.
      --  If not overridden, defaults to mouse_default_cursor_shape.
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name.
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event.
      --  Example: Click on the control to print a message:
      --
      --    func _gui_input(event):
      --        if event is InputEventMouseButton:
      --            if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
      --                print("I've been clicked D:")
      --
      --  If the Event inherits InputEventMouse, this method will not be called when:
      --  - the control's mouse_filter is set to MOUSE_FILTER_IGNORE;
      --  - the control is obstructed by another control on top, that doesn't have mouse_filter set to
      --  MOUSE_FILTER_IGNORE;
      --  - a child of the control received the event and has mouse_filter set to MOUSE_FILTER_STOP or has
      --  accepted the event;
      --  - the control's parent has clip_contents enabled and the Event's position is outside the parent's
      --  rectangle;
      --  - the Event's position is outside the control (see Has_Point).
      --  Note: The Event's position is relative to this control's origin.
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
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
        (Extended, Name, "Control", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Control;
