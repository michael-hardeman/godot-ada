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
limited with Godot.InputEvent;

package Godot.SplitContainer is

   --  A container that arranges child controls horizontally or vertically and provides grabbers for adjusting
   --  the split ratios between them.
   --
   --  A container that arranges child controls horizontally or vertically and creates grabbers between them. The
   --  grabbers can be dragged around to change the size relations between the child controls.
   type SplitContainer is new Godot.Container.Container with null record;

   type DraggerVisibility is
      --  The split dragger icon is always visible when autohide is false, otherwise visible only when the
      --  cursor hovers it.
      --  The size of the grabber icon determines the minimum separation.
      --  The dragger icon is automatically hidden if the length of the grabber icon is longer than the split
      --  bar.
     (DRAGGER_VISIBLE,
      --  The split dragger icon is never visible regardless of the value of autohide.
      --  The size of the grabber icon determines the minimum separation.
      DRAGGER_HIDDEN,
      --  The split dragger icon is not visible, and the split bar is collapsed to zero thickness.
      DRAGGER_HIDDEN_COLLAPSED);
   for DraggerVisibility use
     (DRAGGER_VISIBLE => 0,
      DRAGGER_HIDDEN => 1,
      DRAGGER_HIDDEN_COLLAPSED => 2);
   for DraggerVisibility'Size use 64;

   --  A new SplitContainer, like SplitContainer.new () in GDScript.
   function Create return SplitContainer'Class;

   --  Offsets for each dragger in pixels. Each one is the offset of the split between the Control nodes before
   --  and after the dragger, with 0 being the default position. The default position is based on the Control
   --  nodes expand flags and minimum sizes. See Control.size_flags_horizontal, Control.size_flags_vertical, and
   --  Control.size_flags_stretch_ratio.
   --  If none of the Control nodes before the dragger are expanded, the default position will be at the start of
   --  the SplitContainer. If none of the Control nodes after the dragger are expanded, the default position will
   --  be at the end of the SplitContainer. If the dragger is in between expanded Control nodes, the default
   --  position will be in the middle, based on the Control.size_flags_stretch_ratios and minimum sizes.
   --  Note: If the split offsets cause Control nodes to overlap, the first split will take priority when
   --  resolving the positions.
   procedure Set_Split_Offsets (Self : Godot.SplitContainer.SplitContainer; Offsets : Godot.PackedInt32Array);

   --  Offsets for each dragger in pixels. Each one is the offset of the split between the Control nodes before
   --  and after the dragger, with 0 being the default position. The default position is based on the Control
   --  nodes expand flags and minimum sizes. See Control.size_flags_horizontal, Control.size_flags_vertical, and
   --  Control.size_flags_stretch_ratio.
   --  If none of the Control nodes before the dragger are expanded, the default position will be at the start of
   --  the SplitContainer. If none of the Control nodes after the dragger are expanded, the default position will
   --  be at the end of the SplitContainer. If the dragger is in between expanded Control nodes, the default
   --  position will be in the middle, based on the Control.size_flags_stretch_ratios and minimum sizes.
   --  Note: If the split offsets cause Control nodes to overlap, the first split will take priority when
   --  resolving the positions.
   function Get_Split_Offsets (Self : Godot.SplitContainer.SplitContainer) return Godot.PackedInt32Array;

   --  Clamps the split_offsets values to ensure they are within valid ranges and do not overlap with each other.
   --  When overlaps occur, this method prioritizes one split offset (at index Priority_Index) by clamping any
   --  overlapping split offsets to it.
   procedure Clamp_Split_Offset (Self : Godot.SplitContainer.SplitContainer; Priority_Index : Integer := 0);

   --  If true, the draggers will be disabled and the children will be sized as if all split_offsets were 0.
   procedure Set_Collapsed (Self : Godot.SplitContainer.SplitContainer; Collapsed : Boolean);

   --  If true, the draggers will be disabled and the children will be sized as if all split_offsets were 0.
   function Is_Collapsed (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Determines the dragger's visibility. This property does not determine whether dragging is enabled or not.
   --  Use dragging_enabled for that.
   procedure Set_Dragger_Visibility
     (Self : Godot.SplitContainer.SplitContainer;
      Mode : Godot.SplitContainer.DraggerVisibility);

   --  Determines the dragger's visibility. This property does not determine whether dragging is enabled or not.
   --  Use dragging_enabled for that.
   function Get_Dragger_Visibility
     (Self : Godot.SplitContainer.SplitContainer) return Godot.SplitContainer.DraggerVisibility;

   --  If true, the SplitContainer will arrange its children vertically, rather than horizontally.
   --  Can't be changed when using HSplitContainer and VSplitContainer.
   procedure Set_Vertical (Self : Godot.SplitContainer.SplitContainer; Vertical : Boolean);

   --  If true, the SplitContainer will arrange its children vertically, rather than horizontally.
   --  Can't be changed when using HSplitContainer and VSplitContainer.
   function Is_Vertical (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Enables or disables split dragging.
   procedure Set_Dragging_Enabled (Self : Godot.SplitContainer.SplitContainer; Dragging_Enabled : Boolean);

   --  Enables or disables split dragging.
   function Is_Dragging_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Reduces the size of the drag area and split bar split_bar_background at the beginning of the container.
   procedure Set_Drag_Area_Margin_Begin (Self : Godot.SplitContainer.SplitContainer; Margin : Integer);

   --  Reduces the size of the drag area and split bar split_bar_background at the beginning of the container.
   function Get_Drag_Area_Margin_Begin (Self : Godot.SplitContainer.SplitContainer) return Integer;

   --  Reduces the size of the drag area and split bar split_bar_background at the end of the container.
   procedure Set_Drag_Area_Margin_End (Self : Godot.SplitContainer.SplitContainer; Margin : Integer);

   --  Reduces the size of the drag area and split bar split_bar_background at the end of the container.
   function Get_Drag_Area_Margin_End (Self : Godot.SplitContainer.SplitContainer) return Integer;

   --  Shifts the drag area in the axis of the container to prevent the drag area from overlapping the ScrollBar
   --  or other selectable Control of a child node.
   procedure Set_Drag_Area_Offset (Self : Godot.SplitContainer.SplitContainer; Offset : Integer);

   --  Shifts the drag area in the axis of the container to prevent the drag area from overlapping the ScrollBar
   --  or other selectable Control of a child node.
   function Get_Drag_Area_Offset (Self : Godot.SplitContainer.SplitContainer) return Integer;

   --  Highlights the drag area Rect2 so you can see where it is during development. The drag area is gold if
   --  dragging_enabled is true, and red if false.
   procedure Set_Drag_Area_Highlight_In_Editor
     (Self                          : Godot.SplitContainer.SplitContainer;
      Drag_Area_Highlight_In_Editor : Boolean);

   --  Highlights the drag area Rect2 so you can see where it is during development. The drag area is gold if
   --  dragging_enabled is true, and red if false.
   function Is_Drag_Area_Highlight_In_Editor_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Returns an Array of the drag area Controls. These are the interactable Control nodes between each child.
   --  For example, this can be used to add a pre-configured button to a drag area Control so that it rides along
   --  with the split bar. Try setting the Button anchors to center prior to the Node.Reparent call.
   --
   --    $BarnacleButton.reparent($SplitContainer.get_drag_area_controls()[0])
   --
   --  Note: The drag area Controls are drawn over the SplitContainer's children, so CanvasItem draw objects
   --  called from a drag area and children added to it will also appear over the SplitContainer's children. Try
   --  setting Control.mouse_filter of custom children to Control.MOUSE_FILTER_IGNORE to prevent blocking the
   --  mouse from dragging if desired.
   --  Warning: These are required internal nodes, removing or freeing them may cause a crash.
   --  Godot types: the result is Array[Control].
   function Get_Drag_Area_Controls (Self : Godot.SplitContainer.SplitContainer) return Godot.GArray;

   --  If true, a touch-friendly drag handle will be enabled for better usability on smaller screens. Unlike the
   --  standard grabber, this drag handle overlaps the SplitContainer's children and does not affect their
   --  minimum separation. The standard grabber will no longer be drawn when this option is enabled.
   procedure Set_Touch_Dragger_Enabled (Self : Godot.SplitContainer.SplitContainer; Enabled : Boolean);

   --  If true, a touch-friendly drag handle will be enabled for better usability on smaller screens. Unlike the
   --  standard grabber, this drag handle overlaps the SplitContainer's children and does not affect their
   --  minimum separation. The standard grabber will no longer be drawn when this option is enabled.
   function Is_Touch_Dragger_Enabled (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Adds extra draggers at the intersection of the draggers of two SplitContainers to allow dragging both at
   --  once. This must be set to true for both SplitContainers, and one needs to be a descendant of the other.
   --  They also must be orthogonal (their vertical are different) and the descendant must be next to at least
   --  one of the ancestor's draggers (within minimum_grab_thickness).
   procedure Set_Drag_Nested_Intersections (Self : Godot.SplitContainer.SplitContainer; Enabled : Boolean);

   --  Adds extra draggers at the intersection of the draggers of two SplitContainers to allow dragging both at
   --  once. This must be set to true for both SplitContainers, and one needs to be a descendant of the other.
   --  They also must be orthogonal (their vertical are different) and the descendant must be next to at least
   --  one of the ancestor's draggers (within minimum_grab_thickness).
   function Is_Dragging_Nested_Intersections (Self : Godot.SplitContainer.SplitContainer) return Boolean;

   --  Returns the drag area Control. For example, you can move a pre-configured button into the drag area
   --  Control so that it rides along with the split bar. Try setting the Button anchors to center prior to the
   --  reparent() call.
   --
   --    $BarnacleButton.reparent($SplitContainer.get_drag_area_control())
   --
   --  Note: The drag area Control is drawn over the SplitContainer's children, so CanvasItem draw objects called
   --  from the Control and children added to the Control will also appear over the SplitContainer's children.
   --  Try setting Control.mouse_filter of custom children to Control.MOUSE_FILTER_IGNORE to prevent blocking the
   --  mouse from dragging if desired.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash.
   function Get_Drag_Area_Control (Self : Godot.SplitContainer.SplitContainer) return Godot.Control.Control'Class;

   --  The first element of split_offsets.
   procedure Set_Split_Offset (Self : Godot.SplitContainer.SplitContainer; Offset : Integer);

   --  The first element of split_offsets.
   function Get_Split_Offset (Self : Godot.SplitContainer.SplitContainer) return Integer;

   --  Make Extended, an Ada type derived from SplitContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SplitContainer.SplitContainer with private;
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
        (Extended, Name, "SplitContainer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SplitContainer;
