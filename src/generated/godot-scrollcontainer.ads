--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Container;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.HScrollBar;
limited with Godot.InputEvent;
limited with Godot.VScrollBar;

package Godot.ScrollContainer is

   --  A container used to provide scrollbars to a child control when needed.
   --
   --  A container used to provide a child control with scrollbars when needed. Scrollbars will automatically be
   --  drawn at the right (for vertical) or bottom (for horizontal) and will enable dragging to move the viewable
   --  Control (and its children) within the ScrollContainer. Scrollbars will also automatically resize the
   --  grabber based on the Control.custom_minimum_size of the Control relative to the ScrollContainer.
   type ScrollContainer is new Godot.Container.Container with null record;

   type ScrollMode is
      --  Scrolling disabled, scrollbar will be invisible.
     (SCROLL_MODE_DISABLED,
      --  Scrolling enabled, scrollbar will be visible only if necessary, i.e. container's content is bigger
      --  than the container.
      SCROLL_MODE_AUTO,
      --  Scrolling enabled, scrollbar will be always visible.
      SCROLL_MODE_SHOW_ALWAYS,
      --  Scrolling enabled, scrollbar will be hidden.
      SCROLL_MODE_SHOW_NEVER,
      --  Combines SCROLL_MODE_AUTO and SCROLL_MODE_SHOW_ALWAYS. The scrollbar is only visible if necessary,
      --  but the content size is adjusted as if it was always visible. It's useful for ensuring that content
      --  size stays the same regardless if the scrollbar is visible.
      SCROLL_MODE_RESERVE,
      --  Behaves like SCROLL_MODE_AUTO, but makes the ScrollContainer report a minimum size based on its
      --  content (limited by Control.custom_maximum_size when set on the corresponding axis). This allows it
      --  to grow first and only start scrolling once constrained.
      SCROLL_MODE_MAXIMIZE_FIRST);
   for ScrollMode use
     (SCROLL_MODE_DISABLED => 0,
      SCROLL_MODE_AUTO => 1,
      SCROLL_MODE_SHOW_ALWAYS => 2,
      SCROLL_MODE_SHOW_NEVER => 3,
      SCROLL_MODE_RESERVE => 4,
      SCROLL_MODE_MAXIMIZE_FIRST => 5);
   for ScrollMode'Size use 64;

   type ScrollHintMode is
      --  Scroll hints will never be shown.
     (SCROLL_HINT_MODE_DISABLED,
      --  Scroll hints will be shown at the top and bottom (if vertical), or left and right (if horizontal).
      SCROLL_HINT_MODE_ALL,
      --  Scroll hints will be shown at the top (if vertical), or the left (if horizontal).
      SCROLL_HINT_MODE_TOP_AND_LEFT,
      --  Scroll hints will be shown at the bottom (if horizontal), or the right (if horizontal).
      SCROLL_HINT_MODE_BOTTOM_AND_RIGHT,
      --  Scroll hints will be shown at the top and bottom.
      SCROLL_HINT_MODE_TOP_AND_BOTTOM,
      --  Scroll hints will be shown on the left and right.
      SCROLL_HINT_MODE_LEFT_AND_RIGHT,
      --  Scroll hint will be shown at the top.
      SCROLL_HINT_MODE_TOP,
      --  Scroll hint will be shown at the bottom.
      SCROLL_HINT_MODE_BOTTOM,
      --  Scroll hint will be shown on the left.
      SCROLL_HINT_MODE_LEFT,
      --  Scroll hint will be shown on the right.
      SCROLL_HINT_MODE_RIGHT);
   for ScrollHintMode use
     (SCROLL_HINT_MODE_DISABLED => 0,
      SCROLL_HINT_MODE_ALL => 1,
      SCROLL_HINT_MODE_TOP_AND_LEFT => 2,
      SCROLL_HINT_MODE_BOTTOM_AND_RIGHT => 3,
      SCROLL_HINT_MODE_TOP_AND_BOTTOM => 4,
      SCROLL_HINT_MODE_LEFT_AND_RIGHT => 5,
      SCROLL_HINT_MODE_TOP => 6,
      SCROLL_HINT_MODE_BOTTOM => 7,
      SCROLL_HINT_MODE_LEFT => 8,
      SCROLL_HINT_MODE_RIGHT => 9);
   for ScrollHintMode'Size use 64;

   --  A new ScrollContainer, like ScrollContainer.new () in GDScript.
   function Create return ScrollContainer'Class;

   --  The current horizontal scroll value.
   --  Note: If you are setting this value in the Node.Ready function or earlier, it needs to be wrapped with
   --  Object.Set_Deferred, since scroll bar's Range.max_value is not initialized yet.
   --
   --    func _ready():
   --        set_deferred("scroll_horizontal", 600)
   procedure Set_H_Scroll (Self : Godot.ScrollContainer.ScrollContainer; Value : Integer);

   --  The current horizontal scroll value.
   --  Note: If you are setting this value in the Node.Ready function or earlier, it needs to be wrapped with
   --  Object.Set_Deferred, since scroll bar's Range.max_value is not initialized yet.
   --
   --    func _ready():
   --        set_deferred("scroll_horizontal", 600)
   function Get_H_Scroll (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   --  The current vertical scroll value.
   --  Note: Setting it early needs to be deferred, just like in scroll_horizontal.
   --
   --    func _ready():
   --        set_deferred("scroll_vertical", 600)
   procedure Set_V_Scroll (Self : Godot.ScrollContainer.ScrollContainer; Value : Integer);

   --  The current vertical scroll value.
   --  Note: Setting it early needs to be deferred, just like in scroll_horizontal.
   --
   --    func _ready():
   --        set_deferred("scroll_vertical", 600)
   function Get_V_Scroll (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   --  Overrides the ScrollBar.custom_step used when clicking the internal scroll bar's horizontal increment and
   --  decrement buttons or when using arrow keys when the ScrollBar is focused.
   procedure Set_Horizontal_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer; Value : Float);

   --  Overrides the ScrollBar.custom_step used when clicking the internal scroll bar's horizontal increment and
   --  decrement buttons or when using arrow keys when the ScrollBar is focused.
   function Get_Horizontal_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer) return Float;

   --  Overrides the ScrollBar.custom_step used when clicking the internal scroll bar's vertical increment and
   --  decrement buttons or when using arrow keys when the ScrollBar is focused.
   procedure Set_Vertical_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer; Value : Float);

   --  Overrides the ScrollBar.custom_step used when clicking the internal scroll bar's vertical increment and
   --  decrement buttons or when using arrow keys when the ScrollBar is focused.
   function Get_Vertical_Custom_Step (Self : Godot.ScrollContainer.ScrollContainer) return Float;

   --  Controls whether horizontal scrollbar can be used and when it should be visible.
   procedure Set_Horizontal_Scroll_Mode
     (Self   : Godot.ScrollContainer.ScrollContainer;
      Enable : Godot.ScrollContainer.ScrollMode);

   --  Controls whether horizontal scrollbar can be used and when it should be visible.
   function Get_Horizontal_Scroll_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollMode;

   --  Controls whether vertical scrollbar can be used and when it should be visible.
   procedure Set_Vertical_Scroll_Mode
     (Self   : Godot.ScrollContainer.ScrollContainer;
      Enable : Godot.ScrollContainer.ScrollMode);

   --  Controls whether vertical scrollbar can be used and when it should be visible.
   function Get_Vertical_Scroll_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollMode;

   --  If true, the mouse wheel scrolls the view horizontally, and holding Shift scrolls vertically.
   --  If false (default), the mouse wheel scrolls the view vertically, and holding Shift scrolls horizontally.
   procedure Set_Scroll_Horizontal_By_Default (Self : Godot.ScrollContainer.ScrollContainer; Enable : Boolean);

   --  If true, the mouse wheel scrolls the view horizontally, and holding Shift scrolls vertically.
   --  If false (default), the mouse wheel scrolls the view vertically, and holding Shift scrolls horizontally.
   function Is_Scroll_Horizontal_By_Default (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   --  Deadzone for touch scrolling. Lower deadzone makes the scrolling more sensitive.
   procedure Set_Deadzone (Self : Godot.ScrollContainer.ScrollContainer; Deadzone : Integer);

   --  Deadzone for touch scrolling. Lower deadzone makes the scrolling more sensitive.
   function Get_Deadzone (Self : Godot.ScrollContainer.ScrollContainer) return Integer;

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   --  Note: Modes with perpendicular hints won't be shown if the content can be scrolled both vertically and
   --  horizontally.
   procedure Set_Scroll_Hint_Mode
     (Self             : Godot.ScrollContainer.ScrollContainer;
      Scroll_Hint_Mode : Godot.ScrollContainer.ScrollHintMode);

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   --  Note: Modes with perpendicular hints won't be shown if the content can be scrolled both vertically and
   --  horizontally.
   function Get_Scroll_Hint_Mode
     (Self : Godot.ScrollContainer.ScrollContainer) return Godot.ScrollContainer.ScrollHintMode;

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   procedure Set_Tile_Scroll_Hint (Self : Godot.ScrollContainer.ScrollContainer; Tile_Scroll_Hint : Boolean);

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   function Is_Scroll_Hint_Tiled (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   --  If true, the ScrollContainer will automatically scroll to focused children (including indirect children)
   --  to make sure they are fully visible.
   procedure Set_Follow_Focus (Self : Godot.ScrollContainer.ScrollContainer; Enabled : Boolean);

   --  If true, the ScrollContainer will automatically scroll to focused children (including indirect children)
   --  to make sure they are fully visible.
   function Is_Following_Focus (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   --  Returns the horizontal scrollbar HScrollBar of this ScrollContainer.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to
   --  disable or hide a scrollbar, you can use horizontal_scroll_mode.
   function Get_H_Scroll_Bar (Self : Godot.ScrollContainer.ScrollContainer) return Godot.HScrollBar.HScrollBar'Class;

   --  Returns the vertical scrollbar VScrollBar of this ScrollContainer.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to
   --  disable or hide a scrollbar, you can use vertical_scroll_mode.
   function Get_V_Scroll_Bar (Self : Godot.ScrollContainer.ScrollContainer) return Godot.VScrollBar.VScrollBar'Class;

   --  Ensures the given Control is visible (must be a direct or indirect child of the ScrollContainer). Used by
   --  follow_focus.
   --  Note: This will not work on a node that was just added during the same frame. If you want to scroll to a
   --  newly added child, you must wait until the next frame using SceneTree.process_frame:
   --
   --    add_child(child_node)
   --    await get_tree().process_frame
   --    ensure_control_visible(child_node)
   procedure Ensure_Control_Visible
     (Self          : Godot.ScrollContainer.ScrollContainer;
      Control_Value : Godot.Control.Control'Class);

   --  If true, focus is drawn when the ScrollContainer or one of its descendant nodes is focused.
   procedure Set_Draw_Focus_Border (Self : Godot.ScrollContainer.ScrollContainer; Draw : Boolean);

   --  If true, focus is drawn when the ScrollContainer or one of its descendant nodes is focused.
   function Get_Draw_Focus_Border (Self : Godot.ScrollContainer.ScrollContainer) return Boolean;

   --  Make Extended, an Ada type derived from ScrollContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ScrollContainer.ScrollContainer with private;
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
      --  Implement to return a list of allowed horizontal Control.SizeFlags for child nodes. This doesn't
      --  technically prevent the usages of any other size flags, if your implementation requires that. This
      --  only limits the options available to the user in the Inspector dock. (Godot's
      --  _get_allowed_size_flags_horizontal; in full: Godot.Container.Extension)
      Get_Allowed_Size_Flags_Horizontal :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      --  Implement to return a list of allowed vertical Control.SizeFlags for child nodes. This doesn't
      --  technically prevent the usages of any other size flags, if your implementation requires that. This
      --  only limits the options available to the user in the Inspector dock. (Godot's
      --  _get_allowed_size_flags_vertical; in full: Godot.Container.Extension)
      Get_Allowed_Size_Flags_Vertical :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control. (Godot's _has_point; in full: Godot.Control.Extension)
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function. (Godot's _structured_text_parser; in full:
      --  Godot.Control.Extension)
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_maximum_size; in full:
      --  Godot.Control.Extension)
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_minimum_size; in full:
      --  Godot.Control.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip. (Godot's _get_tooltip; in full: Godot.Control.Extension)
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead. (Godot's
      --  _get_tooltip_auto_translate_mode_at; in full: Godot.Control.Extension)
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag. (Godot's _get_drag_data; in full: Godot.Control.Extension)
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control. (Godot's _can_drop_data; in full:
      --  Godot.Control.Extension)
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control. (Godot's _drop_data; in full: Godot.Control.Extension)
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip. (Godot's
      --  _make_custom_tooltip; in full: Godot.Control.Extension)
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape. (Godot's _get_cursor_shape; in full: Godot.Control.Extension)
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      --  (Godot's _accessibility_get_contextual_info; in full: Godot.Control.Extension)
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name. (Godot's _get_accessibility_container_name; in
      --  full: Godot.Control.Extension)
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event. (Godot's _gui_input; in full: Godot.Control.Extension)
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
        (Extended, Name, "ScrollContainer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ScrollContainer;
