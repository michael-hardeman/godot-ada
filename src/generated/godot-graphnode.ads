--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.GraphElement;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.HBoxContainer;
limited with Godot.InputEvent;
limited with Godot.Texture2D;

package Godot.GraphNode is

   --  A container with connection ports, representing a node in a GraphEdit.
   --
   --  GraphNode allows to create nodes for a GraphEdit graph with customizable content based on its child
   --  controls. GraphNode is derived from Container and it is responsible for placing its children on screen.
   --  This works similar to VBoxContainer. Children, in turn, provide GraphNode with so-called slots, each of
   --  which can have a connection port on either side.
   --  Each GraphNode slot is defined by its index and can provide the node with up to two ports: one on the
   --  left, and one on the right. By convention the left port is also referred to as the input port and the
   --  right port is referred to as the output port. Each port can be enabled and configured individually, using
   --  different type and color. The type is an arbitrary value that you can define using your own
   --  considerations. The parent GraphEdit will receive this information on each connect and disconnect request.
   --  Slots can be configured in the Inspector dock once you add at least one child Control. The properties are
   --  grouped by each slot's index in the "Slot" section.
   --  Note: While GraphNode is set up using slots and slot indices, connections are made between the ports which
   --  are enabled. Because of that GraphEdit uses the port's index and not the slot's index. You can use
   --  Get_Input_Port_Slot and Get_Output_Port_Slot to get the slot index from the port index.
   type GraphNode is new Godot.GraphElement.GraphElement with null record;

   --  A new GraphNode, like GraphNode.new () in GDScript.
   function Create return GraphNode'Class;

   --  The text displayed in the GraphNode's title bar.
   procedure Set_Title (Self : Godot.GraphNode.GraphNode; Title : Godot.GString);

   --  The text displayed in the GraphNode's title bar.
   function Get_Title (Self : Godot.GraphNode.GraphNode) return Godot.GString;

   --  Returns the HBoxContainer used for the title bar, only containing a Label for displaying the title by
   --  default. This can be used to add custom controls to the title bar such as option or close buttons.
   function Get_Titlebar_Hbox (Self : Godot.GraphNode.GraphNode) return Godot.HBoxContainer.HBoxContainer'Class;

   --  Sets properties of the slot with the given Slot_Index.
   --  If Enable_Left_Port/Enable_Right_Port is true, a port will appear and the slot will be able to be
   --  connected from this side.
   --  With Type_Left/Type_Right an arbitrary type can be assigned to each port. Two ports can be connected if
   --  they share the same type, or if the connection between their types is allowed in the parent GraphEdit (see
   --  GraphEdit.Add_Valid_Connection_Type). Keep in mind that the GraphEdit has the final say in accepting the
   --  connection. Type compatibility simply allows the GraphEdit.connection_request signal to be emitted.
   --  Ports can be further customized using Color_Left/Color_Right and Custom_Icon_Left/Custom_Icon_Right. The
   --  color parameter adds a tint to the icon. The custom icon can be used to override the default port dot.
   --  Additionally, Draw_Stylebox can be used to enable or disable drawing of the background stylebox for each
   --  slot. See slot.
   --  Individual properties can also be set using one of the set_slot_* methods.
   --  Note: This method only sets properties of the slot. To create the slot itself, add a Control-derived child
   --  to the GraphNode.
   procedure Set_Slot
     (Self              : Godot.GraphNode.GraphNode;
      Slot_Index        : Integer;
      Enable_Left_Port  : Boolean;
      Type_Left         : Integer;
      Color_Left        : Godot.Color;
      Enable_Right_Port : Boolean;
      Type_Right        : Integer;
      Color_Right       : Godot.Color;
      Custom_Icon_Left  : Godot.Texture2D.Texture2D'Class;
      Custom_Icon_Right : Godot.Texture2D.Texture2D'Class;
      Draw_Stylebox     : Boolean := True);

   --  Set_Slot with Custom_Icon_Left, Custom_Icon_Right at their defaults.
   procedure Set_Slot
     (Self              : Godot.GraphNode.GraphNode;
      Slot_Index        : Integer;
      Enable_Left_Port  : Boolean;
      Type_Left         : Integer;
      Color_Left        : Godot.Color;
      Enable_Right_Port : Boolean;
      Type_Right        : Integer;
      Color_Right       : Godot.Color;
      Draw_Stylebox     : Boolean := True);

   --  Disables the slot with the given Slot_Index. This will remove the corresponding input and output port from
   --  the GraphNode.
   procedure Clear_Slot (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer);

   --  Disables all slots of the GraphNode. This will remove all input/output ports from the GraphNode.
   procedure Clear_All_Slots (Self : Godot.GraphNode.GraphNode);

   --  Returns true if left (input) side of the slot with the given Slot_Index is enabled.
   function Is_Slot_Enabled_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   --  Toggles the left (input) side of the slot with the given Slot_Index. If Enable is true, a port will appear
   --  on the left side and the slot will be able to be connected from this side.
   procedure Set_Slot_Enabled_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   --  Sets the left (input) type of the slot with the given Slot_Index to Type_Value. If the value is negative,
   --  all connections will be disallowed to be created via user inputs.
   procedure Set_Slot_Type_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Type_Value : Integer);

   --  Returns the left (input) type of the slot with the given Slot_Index.
   function Get_Slot_Type_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Integer;

   --  Sets the Color of the left (input) side of the slot with the given Slot_Index to Color.
   procedure Set_Slot_Color_Left
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Color_Value : Godot.Color);

   --  Returns the left (input) Color of the slot with the given Slot_Index.
   function Get_Slot_Color_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Color;

   --  Sets the custom Texture2D of the left (input) side of the slot with the given Slot_Index to Custom_Icon.
   procedure Set_Slot_Custom_Icon_Left
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Custom_Icon : Godot.Texture2D.Texture2D'Class);

   --  Returns the left (input) custom Texture2D of the slot with the given Slot_Index.
   function Get_Slot_Custom_Icon_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the custom metadata for the left (input) side of the slot with the given Slot_Index to Value.
   procedure Set_Slot_Metadata_Left
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Value      : Godot.Variant);

   --  Returns the left (input) metadata of the slot with the given Slot_Index.
   function Get_Slot_Metadata_Left (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Variant;

   --  Returns true if right (output) side of the slot with the given Slot_Index is enabled.
   function Is_Slot_Enabled_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   --  Toggles the right (output) side of the slot with the given Slot_Index. If Enable is true, a port will
   --  appear on the right side and the slot will be able to be connected from this side.
   procedure Set_Slot_Enabled_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   --  Sets the right (output) type of the slot with the given Slot_Index to Type_Value. If the value is
   --  negative, all connections will be disallowed to be created via user inputs.
   procedure Set_Slot_Type_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Type_Value : Integer);

   --  Returns the right (output) type of the slot with the given Slot_Index.
   function Get_Slot_Type_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Integer;

   --  Sets the Color of the right (output) side of the slot with the given Slot_Index to Color.
   procedure Set_Slot_Color_Right
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Color_Value : Godot.Color);

   --  Returns the right (output) Color of the slot with the given Slot_Index.
   function Get_Slot_Color_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Color;

   --  Sets the custom Texture2D of the right (output) side of the slot with the given Slot_Index to Custom_Icon.
   procedure Set_Slot_Custom_Icon_Right
     (Self        : Godot.GraphNode.GraphNode;
      Slot_Index  : Integer;
      Custom_Icon : Godot.Texture2D.Texture2D'Class);

   --  Returns the right (output) custom Texture2D of the slot with the given Slot_Index.
   function Get_Slot_Custom_Icon_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the custom metadata for the right (output) side of the slot with the given Slot_Index to Value.
   procedure Set_Slot_Metadata_Right
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Value      : Godot.Variant);

   --  Returns the right (output) metadata of the slot with the given Slot_Index.
   function Get_Slot_Metadata_Right (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Godot.Variant;

   --  Returns true if the background StyleBox of the slot with the given Slot_Index is drawn.
   function Is_Slot_Draw_Stylebox (Self : Godot.GraphNode.GraphNode; Slot_Index : Integer) return Boolean;

   --  Toggles the background StyleBox of the slot with the given Slot_Index.
   procedure Set_Slot_Draw_Stylebox
     (Self       : Godot.GraphNode.GraphNode;
      Slot_Index : Integer;
      Enable     : Boolean);

   --  If true, you can connect ports with different types, even if the connection was not explicitly allowed in
   --  the parent GraphEdit.
   procedure Set_Ignore_Invalid_Connection_Type (Self : Godot.GraphNode.GraphNode; Ignore : Boolean);

   --  If true, you can connect ports with different types, even if the connection was not explicitly allowed in
   --  the parent GraphEdit.
   function Is_Ignoring_Valid_Connection_Type (Self : Godot.GraphNode.GraphNode) return Boolean;

   --  Determines how connection slots can be focused.
   --  - If set to Control.FOCUS_CLICK, connections can only be made with the mouse.
   --  - If set to Control.FOCUS_ALL, slots can also be focused using the ProjectSettings.input/ui_up and
   --  ProjectSettings.input/ui_down and connected using ProjectSettings.input/ui_left and
   --  ProjectSettings.input/ui_right input actions.
   --  - If set to Control.FOCUS_ACCESSIBILITY, slot input actions are only enabled when the screen reader is
   --  active.
   procedure Set_Slots_Focus_Mode (Self : Godot.GraphNode.GraphNode; Focus_Mode : Godot.Control.FocusMode);

   --  Determines how connection slots can be focused.
   --  - If set to Control.FOCUS_CLICK, connections can only be made with the mouse.
   --  - If set to Control.FOCUS_ALL, slots can also be focused using the ProjectSettings.input/ui_up and
   --  ProjectSettings.input/ui_down and connected using ProjectSettings.input/ui_left and
   --  ProjectSettings.input/ui_right input actions.
   --  - If set to Control.FOCUS_ACCESSIBILITY, slot input actions are only enabled when the screen reader is
   --  active.
   function Get_Slots_Focus_Mode (Self : Godot.GraphNode.GraphNode) return Godot.Control.FocusMode;

   --  Returns the number of slots with an enabled input port.
   function Get_Input_Port_Count (Self : Godot.GraphNode.GraphNode) return Integer;

   --  Returns the position of the input port with the given Port_Idx.
   function Get_Input_Port_Position (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Vector2;

   --  Returns the type of the input port with the given Port_Idx.
   function Get_Input_Port_Type (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   --  Returns the Color of the input port with the given Port_Idx.
   function Get_Input_Port_Color (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Color;

   --  Returns the corresponding slot index of the input port with the given Port_Idx.
   function Get_Input_Port_Slot (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   --  Returns the number of slots with an enabled output port.
   function Get_Output_Port_Count (Self : Godot.GraphNode.GraphNode) return Integer;

   --  Returns the position of the output port with the given Port_Idx.
   function Get_Output_Port_Position (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Vector2;

   --  Returns the type of the output port with the given Port_Idx.
   function Get_Output_Port_Type (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   --  Returns the Color of the output port with the given Port_Idx.
   function Get_Output_Port_Color (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Godot.Color;

   --  Returns the corresponding slot index of the output port with the given Port_Idx.
   function Get_Output_Port_Slot (Self : Godot.GraphNode.GraphNode; Port_Idx : Integer) return Integer;

   --  Make Extended, an Ada type derived from GraphNode, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GraphNode.GraphNode with private;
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
      Draw_Port :
        access procedure
          (Self        : in out Extended;
           Slot_Index  : Integer;
           Position    : Godot.Vector2i;
           Left        : Boolean;
           Color_Value : Godot.Color) := null;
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
        (Extended, Name, "GraphNode", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GraphNode;
