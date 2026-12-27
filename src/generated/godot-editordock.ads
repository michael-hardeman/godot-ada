--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MarginContainer;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.ConfigFile;
limited with Godot.InputEvent;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.EditorDock is

   --  Dockable container for the editor.
   --
   --  EditorDock is a Container node that can be docked in one of the editor's dock slots. Docks are added by
   --  plugins to provide space for controls related to an EditorPlugin. The editor comes with a few built-in
   --  docks, such as the Scene dock, FileSystem dock, etc.
   --  You can add a dock by using EditorPlugin.Add_Dock. The dock can be customized by changing its properties.
   --
   --    @tool
   --    extends EditorPlugin
   --
   --    # Dock reference.
   --    var dock
   --
   --    # Plugin initialization.
   --    func _enter_tree():
   --        dock = EditorDock.new()
   --        dock.title = "My Dock"
   --        dock.dock_icon = preload("./dock_icon.png")
   --        dock.default_slot = EditorDock.DOCK_SLOT_RIGHT_UL
   --        var dock_content = preload("./dock_content.tscn").instantiate()
   --        dock.add_child(dock_content)
   --        add_dock(dock)
   --
   --    # Plugin clean-up.
   --    func _exit_tree():
   --        remove_dock(dock)
   --        dock.queue_free()
   --        dock = null
   type EditorDock is new Godot.MarginContainer.MarginContainer with null record;

   type DockLayout is new Interfaces.Unsigned_64;
   --  Allows placing the dock in the vertical dock slots on either side of the editor.
   DOCK_LAYOUT_VERTICAL    : constant DockLayout := 1;
   --  Allows placing the dock in the horizontal dock slots at the bottom.
   DOCK_LAYOUT_HORIZONTAL  : constant DockLayout := 2;
   --  Allows making the dock floating (opened as a separate window).
   DOCK_LAYOUT_FLOATING    : constant DockLayout := 4;
   --  Allows placing the dock in all available slots, except in main screen.
   DOCK_LAYOUT_ALL         : constant DockLayout := 7;
   --  Allows using the dock as main screen.
   DOCK_LAYOUT_MAIN_SCREEN : constant DockLayout := 8;

   type DockSlot is
      --  The dock is closed.
     (DOCK_SLOT_NONE,
      --  Dock slot, left side, upper-left (empty in default layout).
      DOCK_SLOT_LEFT_UL,
      --  Dock slot, left side, bottom-left (empty in default layout).
      DOCK_SLOT_LEFT_BL,
      --  Dock slot, left side, upper-right (in default layout includes Scene and Import docks).
      DOCK_SLOT_LEFT_UR,
      --  Dock slot, left side, bottom-right (in default layout includes FileSystem and History docks).
      DOCK_SLOT_LEFT_BR,
      --  Dock slot, right side, upper-left (in default layout includes Inspector, Signal, and Group docks).
      DOCK_SLOT_RIGHT_UL,
      --  Dock slot, right side, bottom-left (empty in default layout).
      DOCK_SLOT_RIGHT_BL,
      --  Dock slot, right side, upper-right (empty in default layout).
      DOCK_SLOT_RIGHT_UR,
      --  Dock slot, right side, bottom-right (empty in default layout).
      DOCK_SLOT_RIGHT_BR,
      --  Bottom panel.
      DOCK_SLOT_BOTTOM,
      --  Dock slot at the bottom, below bottom panel, on the left side.
      DOCK_SLOT_BOTTOM_L,
      --  Dock slot at the bottom, below bottom panel, on the right side.
      DOCK_SLOT_BOTTOM_R,
      --  The editor's main screen.
      DOCK_SLOT_MAIN_SCREEN,
      --  Represents the size of the DockSlot enum.
      DOCK_SLOT_MAX);
   for DockSlot use
     (DOCK_SLOT_NONE => -1,
      DOCK_SLOT_LEFT_UL => 0,
      DOCK_SLOT_LEFT_BL => 1,
      DOCK_SLOT_LEFT_UR => 2,
      DOCK_SLOT_LEFT_BR => 3,
      DOCK_SLOT_RIGHT_UL => 4,
      DOCK_SLOT_RIGHT_BL => 5,
      DOCK_SLOT_RIGHT_UR => 6,
      DOCK_SLOT_RIGHT_BR => 7,
      DOCK_SLOT_BOTTOM => 8,
      DOCK_SLOT_BOTTOM_L => 9,
      DOCK_SLOT_BOTTOM_R => 10,
      DOCK_SLOT_MAIN_SCREEN => 11,
      DOCK_SLOT_MAX => 12);
   for DockSlot'Size use 64;

   --  A new EditorDock, like EditorDock.new () in GDScript.
   function Create return EditorDock'Class;

   --  Opens the dock. It will appear in the last used dock slot. If the dock has no default slot, it will be
   --  opened floating.
   --  Note: This does not focus the dock. If you want to open and focus the dock, use Make_Visible.
   procedure Open (Self : Godot.EditorDock.EditorDock);

   --  Focuses the dock's tab (or window if it's floating). If the dock was closed, it will be opened. If it's a
   --  bottom dock, makes the bottom panel visible.
   procedure Make_Visible (Self : Godot.EditorDock.EditorDock);

   --  Closes the dock, making its tab hidden.
   procedure Close (Self : Godot.EditorDock.EditorDock);

   --  The title of the dock's tab. If empty, the dock's Node.name will be used. If the name is auto-generated
   --  (contains @), the first child's name will be used instead.
   procedure Set_Title (Self : Godot.EditorDock.EditorDock; Title : Godot.GString);

   --  The title of the dock's tab. If empty, the dock's Node.name will be used. If the name is auto-generated
   --  (contains @), the first child's name will be used instead.
   function Get_Title (Self : Godot.EditorDock.EditorDock) return Godot.GString;

   --  The key representing this dock in the editor's layout file. If empty, the dock's displayed name will be
   --  used instead.
   procedure Set_Layout_Key (Self : Godot.EditorDock.EditorDock; Layout_Key : Godot.GString);

   --  The key representing this dock in the editor's layout file. If empty, the dock's displayed name will be
   --  used instead.
   function Get_Layout_Key (Self : Godot.EditorDock.EditorDock) return Godot.GString;

   --  If true, the dock appears in the Editor > Editor Docks menu and can be closed. Non-global docks can still
   --  be closed using Close or when closable is true.
   procedure Set_Global (Self : Godot.EditorDock.EditorDock; Global : Boolean);

   --  If true, the dock appears in the Editor > Editor Docks menu and can be closed. Non-global docks can still
   --  be closed using Close or when closable is true.
   function Is_Global (Self : Godot.EditorDock.EditorDock) return Boolean;

   --  If true, the dock is not automatically opened or closed when loading an editor layout, only moved. It also
   --  can't be opened using a shortcut. This is meant for docks that are opened and closed in specific cases,
   --  such as when selecting a TileMap or AnimationTree node.
   procedure Set_Transient (Self : Godot.EditorDock.EditorDock; Transient : Boolean);

   --  If true, the dock is not automatically opened or closed when loading an editor layout, only moved. It also
   --  can't be opened using a shortcut. This is meant for docks that are opened and closed in specific cases,
   --  such as when selecting a TileMap or AnimationTree node.
   function Is_Transient (Self : Godot.EditorDock.EditorDock) return Boolean;

   --  If true, the dock can be closed with the Close button in the context popup. Docks with global enabled are
   --  always closable.
   procedure Set_Closable (Self : Godot.EditorDock.EditorDock; Closable : Boolean);

   --  If true, the dock can be closed with the Close button in the context popup. Docks with global enabled are
   --  always closable.
   function Is_Closable (Self : Godot.EditorDock.EditorDock) return Boolean;

   --  If true and this dock is docked in the main screen, selecting a node in the scene tree can switch away
   --  from this dock. The selected node needs to be handled by another main screen dock (2D, 3D) for the switch
   --  to happen.
   procedure Set_Allow_Switch_Screen (Self : Godot.EditorDock.EditorDock; Allow : Boolean);

   --  If true and this dock is docked in the main screen, selecting a node in the scene tree can switch away
   --  from this dock. The selected node needs to be handled by another main screen dock (2D, 3D) for the switch
   --  to happen.
   function Is_Allow_Switch_Screen (Self : Godot.EditorDock.EditorDock) return Boolean;

   --  The icon for the dock, as a name from the EditorIcons theme type in the editor theme. You can find the
   --  list of available icons here (https://godot-editor-icons.github.io/).
   procedure Set_Icon_Name (Self : Godot.EditorDock.EditorDock; Icon_Name : Godot.StringName);

   --  The icon for the dock, as a name from the EditorIcons theme type in the editor theme. You can find the
   --  list of available icons here (https://godot-editor-icons.github.io/).
   function Get_Icon_Name (Self : Godot.EditorDock.EditorDock) return Godot.StringName;

   --  The icon for the dock, as a texture. If specified, it will override icon_name.
   procedure Set_Dock_Icon (Self : Godot.EditorDock.EditorDock; Icon : Godot.Texture2D.Texture2D'Class);

   --  The icon for the dock, as a texture. If specified, it will override icon_name.
   function Get_Dock_Icon (Self : Godot.EditorDock.EditorDock) return Godot.Texture2D.Texture2D'Class;

   --  If true, the dock will always display an icon, regardless of
   --  EditorSettings.interface/editor/docks/dock_tab_style or
   --  EditorSettings.interface/editor/docks/bottom_dock_tab_style.
   procedure Set_Force_Show_Icon (Self : Godot.EditorDock.EditorDock; Force : Boolean);

   --  If true, the dock will always display an icon, regardless of
   --  EditorSettings.interface/editor/docks/dock_tab_style or
   --  EditorSettings.interface/editor/docks/bottom_dock_tab_style.
   function Get_Force_Show_Icon (Self : Godot.EditorDock.EditorDock) return Boolean;

   --  The color of the dock tab's title. If its alpha is 0.0, the default font color will be used.
   procedure Set_Title_Color (Self : Godot.EditorDock.EditorDock; Color_Value : Godot.Color);

   --  The color of the dock tab's title. If its alpha is 0.0, the default font color will be used.
   function Get_Title_Color (Self : Godot.EditorDock.EditorDock) return Godot.Color;

   --  The shortcut used to open the dock.
   procedure Set_Dock_Shortcut (Self : Godot.EditorDock.EditorDock; Shortcut_Value : Godot.Shortcut.Shortcut'Class);

   --  The shortcut used to open the dock.
   function Get_Dock_Shortcut (Self : Godot.EditorDock.EditorDock) return Godot.Shortcut.Shortcut'Class;

   --  The default dock slot used when adding the dock with EditorPlugin.Add_Dock.
   --  After the dock is added, it can be moved to a different slot and the editor will automatically remember
   --  its position between sessions. If you remove and re-add the dock, it will be reset to default.
   procedure Set_Default_Slot (Self : Godot.EditorDock.EditorDock; Slot : Godot.EditorDock.DockSlot);

   --  The default dock slot used when adding the dock with EditorPlugin.Add_Dock.
   --  After the dock is added, it can be moved to a different slot and the editor will automatically remember
   --  its position between sessions. If you remove and re-add the dock, it will be reset to default.
   function Get_Default_Slot (Self : Godot.EditorDock.EditorDock) return Godot.EditorDock.DockSlot;

   --  The available layouts for this dock, as a bitmask. By default, the dock allows vertical and floating
   --  layouts.
   procedure Set_Available_Layouts (Self : Godot.EditorDock.EditorDock; Layouts : Godot.EditorDock.DockLayout);

   --  The available layouts for this dock, as a bitmask. By default, the dock allows vertical and floating
   --  layouts.
   function Get_Available_Layouts (Self : Godot.EditorDock.EditorDock) return Godot.EditorDock.DockLayout;

   --  Make Extended, an Ada type derived from EditorDock, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.EditorDock.EditorDock with private;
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
      --  Implement this method to handle the layout/slot switching for this dock. Layout is one of the
      --  DockLayout constants, and Slot is one of the DockSlot ones.
      --
      --    func _update_layout_and_slot(layout, slot):
      --        box_container.vertical = (layout == DOCK_LAYOUT_VERTICAL)
      Update_Layout_And_Slot :
        access procedure
          (Self   : in out Extended;
           Layout : Integer;
           Slot   : Integer) := null;
      --  Implement this method to handle saving this dock's layout. It's equivalent to
      --  EditorPlugin.Get_Window_Layout. Section is a unique section based on layout_key.
      Save_Layout_To_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      --  Implement this method to handle loading this dock's layout. It's equivalent to
      --  EditorPlugin.Set_Window_Layout. Section is a unique section based on layout_key.
      Load_Layout_From_Config :
        access procedure
          (Self    : in out Extended;
           Config  : Godot.ConfigFile.ConfigFile'Class;
           Section : Godot.GString) := null;
      --  Implement this method to handle the layout switching for this dock. Layout is one of the DockLayout
      --  constants.
      --
      --    func _update_layout(layout):
      --        box_container.vertical = (layout == DOCK_LAYOUT_VERTICAL)
      Update_Layout :
        access procedure
          (Self   : in out Extended;
           Layout : Integer) := null;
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
        (Extended, Name, "EditorDock", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.EditorDock;
