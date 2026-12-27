--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.GraphFrame;
limited with Godot.HBoxContainer;
limited with Godot.InputEvent;

package Godot.GraphEdit is

   --  An editor for graph-like structures, using GraphNodes.
   --
   --  GraphEdit provides tools for creation, manipulation, and display of various graphs. Its main purpose in
   --  the engine is to power the visual programming systems, such as visual shaders, but it is also available
   --  for use in user projects.
   --  GraphEdit by itself is only an empty container, representing an infinite grid where GraphNodes can be
   --  placed. Each GraphNode represents a node in the graph, a single unit of data in the connected scheme.
   --  GraphEdit, in turn, helps to control various interactions with nodes and between nodes. When the user
   --  attempts to connect, disconnect, or delete a GraphNode, a signal is emitted in the GraphEdit, but no
   --  action is taken by default. It is the responsibility of the programmer utilizing this control to implement
   --  the necessary logic to determine how each request should be handled.
   --  Performance: It is greatly advised to enable low-processor usage mode (see OS.low_processor_usage_mode)
   --  when using GraphEdits.
   --  Note: Keep in mind that Node.Get_Children will also return the connection layer node named
   --  _connection_layer due to technical limitations. This behavior may change in future releases.
   type GraphEdit is new Godot.Control.Control with null record;

   type PanningScheme is
      --  Mouse Wheel will zoom, Ctrl + Mouse Wheel will move the view.
     (SCROLL_ZOOMS,
      --  Mouse Wheel will move the view, Ctrl + Mouse Wheel will zoom.
      SCROLL_PANS);
   for PanningScheme use
     (SCROLL_ZOOMS => 0,
      SCROLL_PANS => 1);
   for PanningScheme'Size use 64;

   type GridPattern is
      --  Draw the grid using solid lines.
     (GRID_PATTERN_LINES,
      --  Draw the grid using dots.
      GRID_PATTERN_DOTS);
   for GridPattern use
     (GRID_PATTERN_LINES => 0,
      GRID_PATTERN_DOTS => 1);
   for GridPattern'Size use 64;

   --  A new GraphEdit, like GraphEdit.new () in GDScript.
   function Create return GraphEdit'Class;

   --  Create a connection between the From_Port of the From_Node GraphNode and the To_Port of the To_Node
   --  GraphNode. If the connection already exists, no connection is created.
   --  Connections with Keep_Alive set to false may be deleted automatically if invalid during a redraw.
   function Connect_Node
     (Self       : Godot.GraphEdit.GraphEdit;
      From_Node  : Godot.StringName;
      From_Port  : Integer;
      To_Node    : Godot.StringName;
      To_Port    : Integer;
      Keep_Alive : Boolean := False) return Godot.Global_Scope.Error;

   --  Connect_Node, raising Godot_Error unless the result is OK.
   procedure Connect_Node
     (Self       : Godot.GraphEdit.GraphEdit;
      From_Node  : Godot.StringName;
      From_Port  : Integer;
      To_Node    : Godot.StringName;
      To_Port    : Integer;
      Keep_Alive : Boolean := False);

   --  Returns true if the From_Port of the From_Node GraphNode is connected to the To_Port of the To_Node
   --  GraphNode.
   function Is_Node_Connected
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer) return Boolean;

   --  Removes the connection between the From_Port of the From_Node GraphNode and the To_Port of the To_Node
   --  GraphNode. If the connection does not exist, no connection is removed.
   procedure Disconnect_Node
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer);

   --  Sets the coloration of the connection between From_Node's From_Port and To_Node's To_Port with the color
   --  provided in the activity theme property. The color is linearly interpolated between the connection color
   --  and the activity color using Amount as weight.
   procedure Set_Connection_Activity
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer;
      Amount    : Float);

   --  The connections between GraphNodes.
   --  A connection is represented as a Dictionary in the form of:
   --
   --    {
   --        from_node: StringName,
   --        from_port: int,
   --        to_node: StringName,
   --        to_port: int,
   --        keep_alive: bool
   --    }
   --
   --  Connections with keep_alive set to false may be deleted automatically if invalid during a redraw.
   --  Godot types: Connections is Array[Dictionary].
   procedure Set_Connections (Self : Godot.GraphEdit.GraphEdit; Connections : Godot.GArray);

   --  The connections between GraphNodes.
   --  A connection is represented as a Dictionary in the form of:
   --
   --    {
   --        from_node: StringName,
   --        from_port: int,
   --        to_node: StringName,
   --        to_port: int,
   --        keep_alive: bool
   --    }
   --
   --  Connections with keep_alive set to false may be deleted automatically if invalid during a redraw.
   --  Godot types: the result is Array[Dictionary].
   function Get_Connection_List (Self : Godot.GraphEdit.GraphEdit) return Godot.GArray;

   --  Returns the number of connections from From_Port of From_Node.
   function Get_Connection_Count
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer) return Integer;

   --  Returns the closest connection to the given point in screen space. If no connection is found within
   --  Max_Distance pixels, an empty Dictionary is returned.
   --  A connection is represented as a Dictionary in the form of:
   --
   --    {
   --        from_node: StringName,
   --        from_port: int,
   --        to_node: StringName,
   --        to_port: int,
   --        keep_alive: bool
   --    }
   --
   --  For example, getting a connection at a given mouse position can be achieved like this:
   --
   --    var connection = get_closest_connection_at_point(mouse_event.get_position())
   function Get_Closest_Connection_At_Point
     (Self         : Godot.GraphEdit.GraphEdit;
      Point        : Godot.Vector2;
      Max_Distance : Float := 4.0) return Godot.Dictionary;

   --  Returns an Array containing a list of all connections for Node.
   --  A connection is represented as a Dictionary in the form of:
   --
   --    {
   --        from_node: StringName,
   --        from_port: int,
   --        to_node: StringName,
   --        to_port: int,
   --        keep_alive: bool
   --    }
   --
   --  Example: Get all connections on a specific port:
   --
   --    func get_connection_list_from_port(node, port):
   --        var connections = get_connection_list_from_node(node)
   --        var result = []
   --        for connection in connections:
   --            var dict = {}
   --            if connection["from_node"] == node and connection["from_port"] == port:
   --                dict["node"] = connection["to_node"]
   --                dict["port"] = connection["to_port"]
   --                dict["type"] = "left"
   --                result.push_back(dict)
   --            elif connection["to_node"] == node and connection["to_port"] == port:
   --                dict["node"] = connection["from_node"]
   --                dict["port"] = connection["from_port"]
   --                dict["type"] = "right"
   --                result.push_back(dict)
   --        return result
   --  Godot types: the result is Array[Dictionary].
   function Get_Connection_List_From_Node
     (Self : Godot.GraphEdit.GraphEdit;
      Node : Godot.StringName) return Godot.GArray;

   --  Returns an Array containing the list of connections that intersect with the given Rect2.
   --  A connection is represented as a Dictionary in the form of:
   --
   --    {
   --        from_node: StringName,
   --        from_port: int,
   --        to_node: StringName,
   --        to_port: int,
   --        keep_alive: bool
   --    }
   --  Godot types: the result is Array[Dictionary].
   function Get_Connections_Intersecting_With_Rect
     (Self : Godot.GraphEdit.GraphEdit;
      Rect : Godot.Rect2) return Godot.GArray;

   --  Removes all connections between nodes.
   procedure Clear_Connections (Self : Godot.GraphEdit.GraphEdit);

   --  Ends the creation of the current connection. In other words, if you are dragging a connection you can use
   --  this method to abort the process and remove the line that followed your cursor.
   --  This is best used together with connection_drag_started and connection_drag_ended to add custom behavior
   --  like node addition through shortcuts.
   --  Note: This method suppresses any other connection request signals apart from connection_drag_ended.
   procedure Force_Connection_Drag_End (Self : Godot.GraphEdit.GraphEdit);

   --  The scroll offset.
   function Get_Scroll_Offset (Self : Godot.GraphEdit.GraphEdit) return Godot.Vector2;

   --  The scroll offset.
   procedure Set_Scroll_Offset (Self : Godot.GraphEdit.GraphEdit; Offset : Godot.Vector2);

   --  Allows to disconnect nodes when dragging from the right port of the GraphNode's slot if it has the
   --  specified type. See also Remove_Valid_Right_Disconnect_Type.
   procedure Add_Valid_Right_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer);

   --  Disallows to disconnect nodes when dragging from the right port of the GraphNode's slot if it has the
   --  specified type. Use this to disable a disconnection previously allowed with
   --  Add_Valid_Right_Disconnect_Type.
   procedure Remove_Valid_Right_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer);

   --  Allows to disconnect nodes when dragging from the left port of the GraphNode's slot if it has the
   --  specified type. See also Remove_Valid_Left_Disconnect_Type.
   procedure Add_Valid_Left_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer);

   --  Disallows to disconnect nodes when dragging from the left port of the GraphNode's slot if it has the
   --  specified type. Use this to disable a disconnection previously allowed with
   --  Add_Valid_Left_Disconnect_Type.
   procedure Remove_Valid_Left_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer);

   --  Allows the connection between two different port types. The port type is defined individually for the left
   --  and the right port of each slot with the GraphNode.Set_Slot method.
   --  See also Is_Valid_Connection_Type and Remove_Valid_Connection_Type.
   procedure Add_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer);

   --  Disallows the connection between two different port types previously allowed by Add_Valid_Connection_Type.
   --  The port type is defined individually for the left and the right port of each slot with the
   --  GraphNode.Set_Slot method.
   --  See also Is_Valid_Connection_Type.
   procedure Remove_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer);

   --  Returns whether it's possible to make a connection between two different port types. The port type is
   --  defined individually for the left and the right port of each slot with the GraphNode.Set_Slot method.
   --  See also Add_Valid_Connection_Type and Remove_Valid_Connection_Type.
   function Is_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer) return Boolean;

   --  Returns the points which would make up a connection between From_Node and To_Node.
   function Get_Connection_Line
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.Vector2;
      To_Node   : Godot.Vector2) return Godot.PackedVector2Array;

   --  Attaches the Element GraphElement to the Frame GraphFrame.
   procedure Attach_Graph_Element_To_Frame
     (Self    : Godot.GraphEdit.GraphEdit;
      Element : Godot.StringName;
      Frame   : Godot.StringName);

   --  Detaches the Element GraphElement from the GraphFrame it is currently attached to.
   procedure Detach_Graph_Element_From_Frame (Self : Godot.GraphEdit.GraphEdit; Element : Godot.StringName);

   --  Returns the GraphFrame that contains the GraphElement with the given name.
   function Get_Element_Frame
     (Self    : Godot.GraphEdit.GraphEdit;
      Element : Godot.StringName) return Godot.GraphFrame.GraphFrame'Class;

   --  Returns an array of node names that are attached to the GraphFrame with the given name.
   --  Godot types: the result is Array[StringName].
   function Get_Attached_Nodes_Of_Frame
     (Self  : Godot.GraphEdit.GraphEdit;
      Frame : Godot.StringName) return Godot.GArray;

   --  Defines the control scheme for panning with mouse wheel.
   procedure Set_Panning_Scheme (Self : Godot.GraphEdit.GraphEdit; Scheme : Godot.GraphEdit.PanningScheme);

   --  Defines the control scheme for panning with mouse wheel.
   function Get_Panning_Scheme (Self : Godot.GraphEdit.GraphEdit) return Godot.GraphEdit.PanningScheme;

   --  The current zoom value.
   procedure Set_Zoom (Self : Godot.GraphEdit.GraphEdit; Zoom : Float);

   --  The current zoom value.
   function Get_Zoom (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  The lower zoom limit.
   procedure Set_Zoom_Min (Self : Godot.GraphEdit.GraphEdit; Zoom_Min : Float);

   --  The lower zoom limit.
   function Get_Zoom_Min (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  The upper zoom limit.
   procedure Set_Zoom_Max (Self : Godot.GraphEdit.GraphEdit; Zoom_Max : Float);

   --  The upper zoom limit.
   function Get_Zoom_Max (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  The step of each zoom level.
   procedure Set_Zoom_Step (Self : Godot.GraphEdit.GraphEdit; Zoom_Step : Float);

   --  The step of each zoom level.
   function Get_Zoom_Step (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  If true, the grid is visible.
   procedure Set_Show_Grid (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean);

   --  If true, the grid is visible.
   function Is_Showing_Grid (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  The pattern used for drawing the grid.
   procedure Set_Grid_Pattern (Self : Godot.GraphEdit.GraphEdit; Pattern : Godot.GraphEdit.GridPattern);

   --  The pattern used for drawing the grid.
   function Get_Grid_Pattern (Self : Godot.GraphEdit.GraphEdit) return Godot.GraphEdit.GridPattern;

   --  If true, enables snapping.
   procedure Set_Snapping_Enabled (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean);

   --  If true, enables snapping.
   function Is_Snapping_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  The snapping distance in pixels, also determines the grid line distance.
   procedure Set_Snapping_Distance (Self : Godot.GraphEdit.GraphEdit; Pixels : Integer);

   --  The snapping distance in pixels, also determines the grid line distance.
   function Get_Snapping_Distance (Self : Godot.GraphEdit.GraphEdit) return Integer;

   --  The curvature of the lines between the nodes. 0 results in straight lines.
   procedure Set_Connection_Lines_Curvature (Self : Godot.GraphEdit.GraphEdit; Curvature : Float);

   --  The curvature of the lines between the nodes. 0 results in straight lines.
   function Get_Connection_Lines_Curvature (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  The thickness of the lines between the nodes.
   procedure Set_Connection_Lines_Thickness (Self : Godot.GraphEdit.GraphEdit; Pixels : Float);

   --  The thickness of the lines between the nodes.
   function Get_Connection_Lines_Thickness (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  If true, the lines between nodes will use antialiasing.
   procedure Set_Connection_Lines_Antialiased (Self : Godot.GraphEdit.GraphEdit; Pixels : Boolean);

   --  If true, the lines between nodes will use antialiasing.
   function Is_Connection_Lines_Antialiased (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  The size of the minimap rectangle. The map itself is based on the size of the grid area and is scaled to
   --  fit this rectangle.
   procedure Set_Minimap_Size (Self : Godot.GraphEdit.GraphEdit; Size : Godot.Vector2);

   --  The size of the minimap rectangle. The map itself is based on the size of the grid area and is scaled to
   --  fit this rectangle.
   function Get_Minimap_Size (Self : Godot.GraphEdit.GraphEdit) return Godot.Vector2;

   --  The opacity of the minimap rectangle.
   procedure Set_Minimap_Opacity (Self : Godot.GraphEdit.GraphEdit; Opacity : Float);

   --  The opacity of the minimap rectangle.
   function Get_Minimap_Opacity (Self : Godot.GraphEdit.GraphEdit) return Float;

   --  If true, the minimap is visible.
   procedure Set_Minimap_Enabled (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean);

   --  If true, the minimap is visible.
   function Is_Minimap_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, the menu toolbar is visible.
   procedure Set_Show_Menu (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean);

   --  If true, the menu toolbar is visible.
   function Is_Showing_Menu (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, the label with the current zoom level is visible. The zoom level is displayed in percents.
   procedure Set_Show_Zoom_Label (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean);

   --  If true, the label with the current zoom level is visible. The zoom level is displayed in percents.
   function Is_Showing_Zoom_Label (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, buttons that allow to configure grid and snapping options are visible.
   procedure Set_Show_Grid_Buttons (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean);

   --  If true, buttons that allow to configure grid and snapping options are visible.
   function Is_Showing_Grid_Buttons (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, buttons that allow to change and reset the zoom level are visible.
   procedure Set_Show_Zoom_Buttons (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean);

   --  If true, buttons that allow to change and reset the zoom level are visible.
   function Is_Showing_Zoom_Buttons (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, the button to toggle the minimap is visible.
   procedure Set_Show_Minimap_Button (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean);

   --  If true, the button to toggle the minimap is visible.
   function Is_Showing_Minimap_Button (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, the button to automatically arrange graph nodes is visible.
   procedure Set_Show_Arrange_Button (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean);

   --  If true, the button to automatically arrange graph nodes is visible.
   function Is_Showing_Arrange_Button (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  If true, enables disconnection of existing connections in the GraphEdit by dragging the right end.
   procedure Set_Right_Disconnects (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean);

   --  If true, enables disconnection of existing connections in the GraphEdit by dragging the right end.
   function Is_Right_Disconnects_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean;

   --  Dictionary of human-readable port type names.
   procedure Set_Type_Names (Self : Godot.GraphEdit.GraphEdit; Type_Names : Godot.Dictionary);

   --  Dictionary of human-readable port type names.
   function Get_Type_Names (Self : Godot.GraphEdit.GraphEdit) return Godot.Dictionary;

   --  Gets the HBoxContainer that contains the zooming and grid snap controls in the top left of the graph. You
   --  can use this method to reposition the toolbar or to add your own custom controls to it.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_Menu_Hbox (Self : Godot.GraphEdit.GraphEdit) return Godot.HBoxContainer.HBoxContainer'Class;

   --  Rearranges selected nodes in a layout with minimum crossings between connections and uniform horizontal
   --  and vertical gap between nodes.
   procedure Arrange_Nodes (Self : Godot.GraphEdit.GraphEdit);

   --  Sets the specified Node as the one selected.
   procedure Set_Selected (Self : Godot.GraphEdit.GraphEdit; Node_Value : Godot.Node.Node'Class);

   --  Make Extended, an Ada type derived from GraphEdit, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GraphEdit.GraphEdit with private;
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
      --  Returns whether the Mouse_Position is in the input hot zone.
      --  By default, a hot zone is a Rect2 positioned such that its center is at
      --  In_Node.GraphNode.Get_Input_Port_Position(In_Port) (For output's case, call
      --  GraphNode.Get_Output_Port_Position instead). The hot zone's width is twice the Theme Property
      --  port_grab_distance_horizontal, and its height is twice the port_grab_distance_vertical.
      --  Below is a sample code to help get started:
      --
      --    func _is_in_input_hotzone(in_node, in_port, mouse_position):
      --        var port_size = Vector2(get_theme_constant("port_grab_distance_horizontal"), get_theme_constant("port_gr
      --  ab_distance_vertical"))
      --        var port_pos = in_node.get_position() + in_node.get_input_port_position(in_port) - port_size / 2
      --        var rect = Rect2(port_pos, port_size)
      --
      --        return rect.has_point(mouse_position)
      Is_In_Input_Hotzone :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean := null;
      --  Returns whether the Mouse_Position is in the output hot zone. For more information on hot zones, see
      --  Is_In_Input_Hotzone.
      --  Below is a sample code to help get started:
      --
      --    func _is_in_output_hotzone(in_node, in_port, mouse_position):
      --        var port_size = Vector2(get_theme_constant("port_grab_distance_horizontal"), get_theme_constant("port_gr
      --  ab_distance_vertical"))
      --        var port_pos = in_node.get_position() + in_node.get_output_port_position(in_port) - port_size / 2
      --        var rect = Rect2(port_pos, port_size)
      --
      --        return rect.has_point(mouse_position)
      Is_In_Output_Hotzone :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean := null;
      --  Virtual method which can be overridden to customize how connections are drawn.
      Get_Connection_Line :
        access function
          (Self          : in out Extended;
           From_Position : Godot.Vector2;
           To_Position   : Godot.Vector2)
          return Godot.PackedVector2Array := null;
      --  This virtual method can be used to insert additional error detection while the user is dragging a
      --  connection over a valid port.
      --  Return true if the connection is indeed valid or return false if the connection is impossible. If
      --  the connection is impossible, no snapping to the port and thus no connection request to that port
      --  will happen.
      --  In this example a connection to same node is suppressed:
      --
      --    func _is_node_hover_valid(from, from_port, to, to_port):
      --        return from != to
      Is_Node_Hover_Valid :
        access function
          (Self      : in out Extended;
           From_Node : Godot.StringName;
           From_Port : Integer;
           To_Node   : Godot.StringName;
           To_Port   : Integer)
          return Boolean := null;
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
        (Extended, Name, "GraphEdit", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GraphEdit;
