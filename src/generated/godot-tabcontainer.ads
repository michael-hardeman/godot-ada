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
limited with Godot.Popup;
limited with Godot.TabBar;
limited with Godot.Texture2D;

package Godot.TabContainer is

   --  A container that creates a tab for each child control, displaying only the active tab's control.
   --
   --  Arranges child controls into a tabbed view, creating a tab for each one. The active tab's corresponding
   --  control is made visible, while all other child controls are hidden. Ignores non-control children.
   --  Note: The drawing of the clickable tabs is handled by this node; TabBar is not needed.
   type TabContainer is new Godot.Container.Container with null record;

   type TabPosition is
      --  Places the tab bar at the top.
     (POSITION_TOP,
      --  Places the tab bar at the bottom. The tab bar's StyleBox will be flipped vertically.
      POSITION_BOTTOM,
      --  Represents the size of the TabPosition enum.
      POSITION_MAX);
   for TabPosition use
     (POSITION_TOP => 0,
      POSITION_BOTTOM => 1,
      POSITION_MAX => 2);
   for TabPosition'Size use 64;

   --  A new TabContainer, like TabContainer.new () in GDScript.
   function Create return TabContainer'Class;

   --  Returns the number of tabs.
   function Get_Tab_Count (Self : Godot.TabContainer.TabContainer) return Integer;

   --  The current tab index. When set, this index's Control node's visible property is set to true and all
   --  others are set to false.
   --  A value of -1 means that no tab is selected.
   --  Note: Setting this property before the TabContainer is in the scene tree will not switch the current tab,
   --  even if the index is within bounds (but the property will still be assigned). The actual switch will
   --  happen when the container enters the tree.
   procedure Set_Current_Tab (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer);

   --  The current tab index. When set, this index's Control node's visible property is set to true and all
   --  others are set to false.
   --  A value of -1 means that no tab is selected.
   --  Note: Setting this property before the TabContainer is in the scene tree will not switch the current tab,
   --  even if the index is within bounds (but the property will still be assigned). The actual switch will
   --  happen when the container enters the tree.
   function Get_Current_Tab (Self : Godot.TabContainer.TabContainer) return Integer;

   --  Returns the previously active tab index.
   function Get_Previous_Tab (Self : Godot.TabContainer.TabContainer) return Integer;

   --  Selects the first available tab with lower index than the currently selected. Returns true if tab
   --  selection changed.
   function Select_Previous_Available (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  Selects the first available tab with greater index than the currently selected. Returns true if tab
   --  selection changed.
   function Select_Next_Available (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  Returns the child Control node located at the active tab index.
   function Get_Current_Tab_Control (Self : Godot.TabContainer.TabContainer) return Godot.Control.Control'Class;

   --  Returns the TabBar contained in this container.
   --  Warning: This is a required internal node, removing and freeing it or editing its tabs may cause a crash.
   --  If you wish to edit the tabs, use the methods provided in TabContainer.
   function Get_Tab_Bar (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.TabBar'Class;

   --  Returns the Control node from the tab at index Tab_Idx.
   function Get_Tab_Control
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Control.Control'Class;

   --  The position at which tabs will be placed.
   procedure Set_Tab_Alignment (Self : Godot.TabContainer.TabContainer; Alignment : Godot.TabBar.AlignmentMode);

   --  The position at which tabs will be placed.
   function Get_Tab_Alignment (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.AlignmentMode;

   --  The sizing strategy used to determine tab widths.
   procedure Set_Tab_Sizing (Self : Godot.TabContainer.TabContainer; Tab_Sizing : Godot.TabBar.SizingMode);

   --  The sizing strategy used to determine tab widths.
   function Get_Tab_Sizing (Self : Godot.TabContainer.TabContainer) return Godot.TabBar.SizingMode;

   --  The horizontal alignment of the tabs.
   procedure Set_Tabs_Position
     (Self          : Godot.TabContainer.TabContainer;
      Tabs_Position : Godot.TabContainer.TabPosition);

   --  The horizontal alignment of the tabs.
   function Get_Tabs_Position (Self : Godot.TabContainer.TabContainer) return Godot.TabContainer.TabPosition;

   --  If true, tabs overflowing this node's width will be hidden, displaying two navigation buttons instead.
   --  Otherwise, this node's minimum size is updated so that all tabs are visible.
   procedure Set_Clip_Tabs (Self : Godot.TabContainer.TabContainer; Clip_Tabs : Boolean);

   --  If true, tabs overflowing this node's width will be hidden, displaying two navigation buttons instead.
   --  Otherwise, this node's minimum size is updated so that all tabs are visible.
   function Get_Clip_Tabs (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  If true, tabs are visible. If false, tabs' content and titles are hidden.
   procedure Set_Tabs_Visible (Self : Godot.TabContainer.TabContainer; Visible : Boolean);

   --  If true, tabs are visible. If false, tabs' content and titles are hidden.
   function Are_Tabs_Visible (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  This doesn't do anything.
   procedure Set_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer; Is_Front : Boolean);

   --  This doesn't do anything.
   function Is_All_Tabs_In_Front (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  Sets a custom title for the tab at index Tab_Idx (tab titles default to the name of the indexed child
   --  node). Set it back to the child's name to make the tab default to it again.
   procedure Set_Tab_Title
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Title   : Godot.GString);

   --  Returns the title of the tab at index Tab_Idx. Tab titles default to the name of the indexed child node,
   --  but this can be overridden with Set_Tab_Title.
   function Get_Tab_Title (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString;

   --  Sets a custom tooltip text for tab at index Tab_Idx.
   --  Note: By default, if the Tooltip is empty and the tab text is truncated (not all characters fit into the
   --  tab), the title will be displayed as a tooltip. To hide the tooltip, assign " " as the Tooltip text.
   procedure Set_Tab_Tooltip
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Tooltip : Godot.GString);

   --  Returns the tooltip text of the tab at index Tab_Idx.
   function Get_Tab_Tooltip (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.GString;

   --  Sets an icon for the tab at index Tab_Idx.
   procedure Set_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class);

   --  Returns the Texture2D for the tab at index Tab_Idx or null if the tab has no Texture2D.
   function Get_Tab_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the maximum allowed width of the icon for the tab at index Tab_Idx. This limit is applied on top of
   --  the default size of the icon and on top of icon_max_width. The height is adjusted according to the icon's
   --  ratio.
   procedure Set_Tab_Icon_Max_Width
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Width   : Integer);

   --  Returns the maximum allowed width of the icon for the tab at index Tab_Idx.
   function Get_Tab_Icon_Max_Width (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Integer;

   --  If Disabled is true, disables the tab at index Tab_Idx, making it non-interactable.
   procedure Set_Tab_Disabled
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Disabled : Boolean);

   --  Returns true if the tab at index Tab_Idx is disabled.
   function Is_Tab_Disabled (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean;

   --  If Hidden is true, hides the tab at index Tab_Idx, making it disappear from the tab area.
   procedure Set_Tab_Hidden
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Hidden  : Boolean);

   --  Returns true if the tab at index Tab_Idx is hidden.
   function Is_Tab_Hidden (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Boolean;

   --  Sets the metadata value for the tab at index Tab_Idx, which can be retrieved later using Get_Tab_Metadata.
   procedure Set_Tab_Metadata
     (Self     : Godot.TabContainer.TabContainer;
      Tab_Idx  : Integer;
      Metadata : Godot.Variant);

   --  Returns the metadata value set to the tab at index Tab_Idx using Set_Tab_Metadata. If no metadata was
   --  previously set, returns null by default.
   function Get_Tab_Metadata (Self : Godot.TabContainer.TabContainer; Tab_Idx : Integer) return Godot.Variant;

   --  Sets the button icon from the tab at index Tab_Idx.
   procedure Set_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer;
      Icon    : Godot.Texture2D.Texture2D'Class);

   --  Returns the button icon from the tab at index Tab_Idx.
   function Get_Tab_Button_Icon
     (Self    : Godot.TabContainer.TabContainer;
      Tab_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Returns the index of the tab at local coordinates Point. Returns -1 if the point is outside the control
   --  boundaries or if there's no tab at the queried position.
   function Get_Tab_Idx_At_Point (Self : Godot.TabContainer.TabContainer; Point : Godot.Vector2) return Integer;

   --  Returns the index of the tab tied to the given Control. The control must be a child of the TabContainer.
   function Get_Tab_Idx_From_Control
     (Self          : Godot.TabContainer.TabContainer;
      Control_Value : Godot.Control.Control'Class) return Integer;

   --  If set on a Popup node instance, a popup menu icon appears in the top-right corner of the TabContainer
   --  (setting it to null will make it go away). Clicking it will expand the Popup node.
   procedure Set_Popup (Self : Godot.TabContainer.TabContainer; Popup : Godot.Node.Node'Class);

   --  Returns the Popup node instance if one has been set already with Set_Popup.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their Window.visible property.
   function Get_Popup (Self : Godot.TabContainer.TabContainer) return Godot.Popup.Popup'Class;

   --  If true, hovering over a tab while dragging something will switch to that tab. Does not have effect when
   --  hovering another tab to rearrange.
   procedure Set_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   --  If true, hovering over a tab while dragging something will switch to that tab. Does not have effect when
   --  hovering another tab to rearrange.
   function Get_Switch_On_Drag_Hover (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  If true, tabs can be rearranged with mouse drag.
   procedure Set_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   --  If true, tabs can be rearranged with mouse drag.
   function Get_Drag_To_Rearrange_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  TabContainers with the same rearrange group ID will allow dragging the tabs between them. Enable drag with
   --  drag_to_rearrange_enabled.
   --  Setting this to -1 will disable rearranging between TabContainers.
   procedure Set_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer; Group_Id : Integer);

   --  TabContainers with the same rearrange group ID will allow dragging the tabs between them. Enable drag with
   --  drag_to_rearrange_enabled.
   --  Setting this to -1 will disable rearranging between TabContainers.
   function Get_Tabs_Rearrange_Group (Self : Godot.TabContainer.TabContainer) return Integer;

   --  If true, child Control nodes that are hidden have their minimum size take into account in the total,
   --  instead of only the currently visible one.
   procedure Set_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   --  If true, child Control nodes that are hidden have their minimum size take into account in the total,
   --  instead of only the currently visible one.
   function Get_Use_Hidden_Tabs_For_Min_Size (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  The focus access mode for the internal TabBar node.
   procedure Set_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer; Focus_Mode : Godot.Control.FocusMode);

   --  The focus access mode for the internal TabBar node.
   function Get_Tab_Focus_Mode (Self : Godot.TabContainer.TabContainer) return Godot.Control.FocusMode;

   --  If true, all tabs can be deselected so that no tab is selected. Click on the current_tab to deselect it.
   --  Only the tab header will be shown if no tabs are selected.
   procedure Set_Deselect_Enabled (Self : Godot.TabContainer.TabContainer; Enabled : Boolean);

   --  If true, all tabs can be deselected so that no tab is selected. Click on the current_tab to deselect it.
   --  Only the tab header will be shown if no tabs are selected.
   function Get_Deselect_Enabled (Self : Godot.TabContainer.TabContainer) return Boolean;

   --  Make Extended, an Ada type derived from TabContainer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TabContainer.TabContainer with private;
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
        (Extended, Name, "TabContainer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TabContainer;
