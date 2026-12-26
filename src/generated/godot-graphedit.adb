--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GraphFrame;
with Godot.HBoxContainer;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.GraphEdit;
with Godot.Virtuals.Node;

package body Godot.GraphEdit is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GraphEdit.GraphEdit do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GraphEdit'Class is
   begin
      return GraphEdit'Class (Runtime.Construct_Object ("GraphEdit", GraphEdit'Tag));
   end Create;

   Connect_Node_Bind : Runtime.Method_Cache;

   function Connect_Node
     (Self       : Godot.GraphEdit.GraphEdit;
      From_Node  : Godot.StringName;
      From_Port  : Integer;
      To_Node    : Godot.StringName;
      To_Port    : Integer;
      Keep_Alive : Boolean := False) return Godot.Global_Scope.Error is
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Keep_Alive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Alive);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_Node_Bind, "GraphEdit", "connect_node", 1376144231,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node.Value.Native'Address, From_Port_Argument'Address,
         To_Node.Value.Native'Address, To_Port_Argument'Address, Keep_Alive_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_Node;

   procedure Connect_Node
     (Self       : Godot.GraphEdit.GraphEdit;
      From_Node  : Godot.StringName;
      From_Port  : Integer;
      To_Node    : Godot.StringName;
      To_Port    : Integer;
      Keep_Alive : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_Node (Self => Self, From_Node => From_Node,
        From_Port => From_Port, To_Node => To_Node, To_Port => To_Port, Keep_Alive => Keep_Alive);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GraphEdit.connect_node: " & Status_Of_Call'Image;
      end if;
   end Connect_Node;

   Is_Node_Connected_Bind : Runtime.Method_Cache;

   function Is_Node_Connected
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer) return Boolean is
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_Connected_Bind, "GraphEdit", "is_node_connected", 4216241294,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node.Value.Native'Address, From_Port_Argument'Address,
         To_Node.Value.Native'Address, To_Port_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Node_Connected;

   Disconnect_Node_Bind : Runtime.Method_Cache;

   procedure Disconnect_Node
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer) is
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
   begin
      Runtime.Call (Disconnect_Node_Bind, "GraphEdit", "disconnect_node", 1933654315,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node.Value.Native'Address, From_Port_Argument'Address,
         To_Node.Value.Native'Address, To_Port_Argument'Address], System.Null_Address);
   end Disconnect_Node;

   Set_Connection_Activity_Bind : Runtime.Method_Cache;

   procedure Set_Connection_Activity
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer;
      To_Node   : Godot.StringName;
      To_Port   : Integer;
      Amount    : Float) is
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Connection_Activity_Bind, "GraphEdit", "set_connection_activity", 1141899943,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node.Value.Native'Address, From_Port_Argument'Address,
         To_Node.Value.Native'Address, To_Port_Argument'Address, Amount_Argument'Address], System.Null_Address);
   end Set_Connection_Activity;

   Set_Connections_Bind : Runtime.Method_Cache;

   procedure Set_Connections (Self : Godot.GraphEdit.GraphEdit; Connections : Godot.GArray) is
   begin
      Runtime.Call (Set_Connections_Bind, "GraphEdit", "set_connections", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Connections.Value.Native'Address], System.Null_Address);
   end Set_Connections;

   Get_Connection_List_Bind : Runtime.Method_Cache;

   function Get_Connection_List (Self : Godot.GraphEdit.GraphEdit) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connection_List_Bind, "GraphEdit", "get_connection_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connection_List;

   Get_Connection_Count_Bind : Runtime.Method_Cache;

   function Get_Connection_Count
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.StringName;
      From_Port : Integer) return Integer is
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Count_Bind, "GraphEdit", "get_connection_count", 861718734,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node.Value.Native'Address, From_Port_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Connection_Count;

   Get_Closest_Connection_At_Point_Bind : Runtime.Method_Cache;

   function Get_Closest_Connection_At_Point
     (Self         : Godot.GraphEdit.GraphEdit;
      Point        : Godot.Vector2;
      Max_Distance : Float := 4.0) return Godot.Dictionary is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Max_Distance_Argument : aliased constant Long_Float := Long_Float (Max_Distance);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Closest_Connection_At_Point_Bind, "GraphEdit", "get_closest_connection_at_point", 453879819,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Argument'Address, Max_Distance_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Closest_Connection_At_Point;

   Get_Connection_List_From_Node_Bind : Runtime.Method_Cache;

   function Get_Connection_List_From_Node
     (Self : Godot.GraphEdit.GraphEdit;
      Node : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connection_List_From_Node_Bind, "GraphEdit", "get_connection_list_from_node", 3147814860,
         Runtime.Not_Null (Godot.Handle (Self)), [Node.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connection_List_From_Node;

   Get_Connections_Intersecting_With_Rect_Bind : Runtime.Method_Cache;

   function Get_Connections_Intersecting_With_Rect
     (Self : Godot.GraphEdit.GraphEdit;
      Rect : Godot.Rect2) return Godot.GArray is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connections_Intersecting_With_Rect_Bind, "GraphEdit",
         "get_connections_intersecting_with_rect", 2709748719, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Connections_Intersecting_With_Rect;

   Clear_Connections_Bind : Runtime.Method_Cache;

   procedure Clear_Connections (Self : Godot.GraphEdit.GraphEdit) is
   begin
      Runtime.Call (Clear_Connections_Bind, "GraphEdit", "clear_connections", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Connections;

   Force_Connection_Drag_End_Bind : Runtime.Method_Cache;

   procedure Force_Connection_Drag_End (Self : Godot.GraphEdit.GraphEdit) is
   begin
      Runtime.Call (Force_Connection_Drag_End_Bind, "GraphEdit", "force_connection_drag_end", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Connection_Drag_End;

   Get_Scroll_Offset_Bind : Runtime.Method_Cache;

   function Get_Scroll_Offset (Self : Godot.GraphEdit.GraphEdit) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Scroll_Offset_Bind, "GraphEdit", "get_scroll_offset", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scroll_Offset;

   Set_Scroll_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Offset (Self : Godot.GraphEdit.GraphEdit; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Scroll_Offset_Bind, "GraphEdit", "set_scroll_offset", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Scroll_Offset;

   Add_Valid_Right_Disconnect_Type_Bind : Runtime.Method_Cache;

   procedure Add_Valid_Right_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Add_Valid_Right_Disconnect_Type_Bind, "GraphEdit", "add_valid_right_disconnect_type", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Add_Valid_Right_Disconnect_Type;

   Remove_Valid_Right_Disconnect_Type_Bind : Runtime.Method_Cache;

   procedure Remove_Valid_Right_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Remove_Valid_Right_Disconnect_Type_Bind, "GraphEdit", "remove_valid_right_disconnect_type",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Remove_Valid_Right_Disconnect_Type;

   Add_Valid_Left_Disconnect_Type_Bind : Runtime.Method_Cache;

   procedure Add_Valid_Left_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Add_Valid_Left_Disconnect_Type_Bind, "GraphEdit", "add_valid_left_disconnect_type", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Add_Valid_Left_Disconnect_Type;

   Remove_Valid_Left_Disconnect_Type_Bind : Runtime.Method_Cache;

   procedure Remove_Valid_Left_Disconnect_Type (Self : Godot.GraphEdit.GraphEdit; Type_Value : Integer) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Type_Value);
   begin
      Runtime.Call (Remove_Valid_Left_Disconnect_Type_Bind, "GraphEdit", "remove_valid_left_disconnect_type",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address], System.Null_Address);
   end Remove_Valid_Left_Disconnect_Type;

   Add_Valid_Connection_Type_Bind : Runtime.Method_Cache;

   procedure Add_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer) is
      From_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Type);
      To_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Type);
   begin
      Runtime.Call (Add_Valid_Connection_Type_Bind, "GraphEdit", "add_valid_connection_type", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Type_Argument'Address, To_Type_Argument'Address],
         System.Null_Address);
   end Add_Valid_Connection_Type;

   Remove_Valid_Connection_Type_Bind : Runtime.Method_Cache;

   procedure Remove_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer) is
      From_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Type);
      To_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Type);
   begin
      Runtime.Call (Remove_Valid_Connection_Type_Bind, "GraphEdit", "remove_valid_connection_type", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Type_Argument'Address, To_Type_Argument'Address],
         System.Null_Address);
   end Remove_Valid_Connection_Type;

   Is_Valid_Connection_Type_Bind : Runtime.Method_Cache;

   function Is_Valid_Connection_Type
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Type : Integer;
      To_Type   : Integer) return Boolean is
      From_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Type);
      To_Type_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Type);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Connection_Type_Bind, "GraphEdit", "is_valid_connection_type", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Type_Argument'Address, To_Type_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Valid_Connection_Type;

   Get_Connection_Line_Bind : Runtime.Method_Cache;

   function Get_Connection_Line
     (Self      : Godot.GraphEdit.GraphEdit;
      From_Node : Godot.Vector2;
      To_Node   : Godot.Vector2) return Godot.PackedVector2Array is
      From_Node_Argument : aliased constant Godot.Vector2 := From_Node;
      To_Node_Argument : aliased constant Godot.Vector2 := To_Node;
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Connection_Line_Bind, "GraphEdit", "get_connection_line", 3932192302,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, To_Node_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Connection_Line;

   Attach_Graph_Element_To_Frame_Bind : Runtime.Method_Cache;

   procedure Attach_Graph_Element_To_Frame
     (Self    : Godot.GraphEdit.GraphEdit;
      Element : Godot.StringName;
      Frame   : Godot.StringName) is
   begin
      Runtime.Call (Attach_Graph_Element_To_Frame_Bind, "GraphEdit", "attach_graph_element_to_frame", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Element.Value.Native'Address, Frame.Value.Native'Address],
         System.Null_Address);
   end Attach_Graph_Element_To_Frame;

   Detach_Graph_Element_From_Frame_Bind : Runtime.Method_Cache;

   procedure Detach_Graph_Element_From_Frame (Self : Godot.GraphEdit.GraphEdit; Element : Godot.StringName) is
   begin
      Runtime.Call (Detach_Graph_Element_From_Frame_Bind, "GraphEdit", "detach_graph_element_from_frame", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Element.Value.Native'Address], System.Null_Address);
   end Detach_Graph_Element_From_Frame;

   Get_Element_Frame_Bind : Runtime.Method_Cache;

   function Get_Element_Frame
     (Self    : Godot.GraphEdit.GraphEdit;
      Element : Godot.StringName) return Godot.GraphFrame.GraphFrame'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Element_Frame_Bind, "GraphEdit", "get_element_frame", 988084372,
         Runtime.Not_Null (Godot.Handle (Self)), [Element.Value.Native'Address], Result'Address);
      return Godot.GraphFrame.GraphFrame'Class (Runtime.Wrap (Result, Godot.GraphFrame.GraphFrame'Tag, Owned => False));
   end Get_Element_Frame;

   Get_Attached_Nodes_Of_Frame_Bind : Runtime.Method_Cache;

   function Get_Attached_Nodes_Of_Frame
     (Self  : Godot.GraphEdit.GraphEdit;
      Frame : Godot.StringName) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Attached_Nodes_Of_Frame_Bind, "GraphEdit", "get_attached_nodes_of_frame", 689397652,
         Runtime.Not_Null (Godot.Handle (Self)), [Frame.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Attached_Nodes_Of_Frame;

   Set_Panning_Scheme_Bind : Runtime.Method_Cache;

   procedure Set_Panning_Scheme (Self : Godot.GraphEdit.GraphEdit; Scheme : Godot.GraphEdit.PanningScheme) is
      Scheme_Argument : aliased constant Interfaces.Integer_64 := Godot.GraphEdit.PanningScheme'Enum_Rep (Scheme);
   begin
      Runtime.Call (Set_Panning_Scheme_Bind, "GraphEdit", "set_panning_scheme", 18893313,
         Runtime.Not_Null (Godot.Handle (Self)), [Scheme_Argument'Address], System.Null_Address);
   end Set_Panning_Scheme;

   Get_Panning_Scheme_Bind : Runtime.Method_Cache;

   function Get_Panning_Scheme (Self : Godot.GraphEdit.GraphEdit) return Godot.GraphEdit.PanningScheme is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Panning_Scheme_Bind, "GraphEdit", "get_panning_scheme", 549924446,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GraphEdit.PanningScheme'Enum_Val (Result);
   end Get_Panning_Scheme;

   Set_Zoom_Bind : Runtime.Method_Cache;

   procedure Set_Zoom (Self : Godot.GraphEdit.GraphEdit; Zoom : Float) is
      Zoom_Argument : aliased constant Long_Float := Long_Float (Zoom);
   begin
      Runtime.Call (Set_Zoom_Bind, "GraphEdit", "set_zoom", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Zoom_Argument'Address], System.Null_Address);
   end Set_Zoom;

   Get_Zoom_Bind : Runtime.Method_Cache;

   function Get_Zoom (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Zoom_Bind, "GraphEdit", "get_zoom", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Zoom;

   Set_Zoom_Min_Bind : Runtime.Method_Cache;

   procedure Set_Zoom_Min (Self : Godot.GraphEdit.GraphEdit; Zoom_Min : Float) is
      Zoom_Min_Argument : aliased constant Long_Float := Long_Float (Zoom_Min);
   begin
      Runtime.Call (Set_Zoom_Min_Bind, "GraphEdit", "set_zoom_min", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Zoom_Min_Argument'Address], System.Null_Address);
   end Set_Zoom_Min;

   Get_Zoom_Min_Bind : Runtime.Method_Cache;

   function Get_Zoom_Min (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Zoom_Min_Bind, "GraphEdit", "get_zoom_min", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Zoom_Min;

   Set_Zoom_Max_Bind : Runtime.Method_Cache;

   procedure Set_Zoom_Max (Self : Godot.GraphEdit.GraphEdit; Zoom_Max : Float) is
      Zoom_Max_Argument : aliased constant Long_Float := Long_Float (Zoom_Max);
   begin
      Runtime.Call (Set_Zoom_Max_Bind, "GraphEdit", "set_zoom_max", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Zoom_Max_Argument'Address], System.Null_Address);
   end Set_Zoom_Max;

   Get_Zoom_Max_Bind : Runtime.Method_Cache;

   function Get_Zoom_Max (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Zoom_Max_Bind, "GraphEdit", "get_zoom_max", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Zoom_Max;

   Set_Zoom_Step_Bind : Runtime.Method_Cache;

   procedure Set_Zoom_Step (Self : Godot.GraphEdit.GraphEdit; Zoom_Step : Float) is
      Zoom_Step_Argument : aliased constant Long_Float := Long_Float (Zoom_Step);
   begin
      Runtime.Call (Set_Zoom_Step_Bind, "GraphEdit", "set_zoom_step", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Zoom_Step_Argument'Address], System.Null_Address);
   end Set_Zoom_Step;

   Get_Zoom_Step_Bind : Runtime.Method_Cache;

   function Get_Zoom_Step (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Zoom_Step_Bind, "GraphEdit", "get_zoom_step", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Zoom_Step;

   Set_Show_Grid_Bind : Runtime.Method_Cache;

   procedure Set_Show_Grid (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Show_Grid_Bind, "GraphEdit", "set_show_grid", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Show_Grid;

   Is_Showing_Grid_Bind : Runtime.Method_Cache;

   function Is_Showing_Grid (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Grid_Bind, "GraphEdit", "is_showing_grid", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Grid;

   Set_Grid_Pattern_Bind : Runtime.Method_Cache;

   procedure Set_Grid_Pattern (Self : Godot.GraphEdit.GraphEdit; Pattern : Godot.GraphEdit.GridPattern) is
      Pattern_Argument : aliased constant Interfaces.Integer_64 := Godot.GraphEdit.GridPattern'Enum_Rep (Pattern);
   begin
      Runtime.Call (Set_Grid_Pattern_Bind, "GraphEdit", "set_grid_pattern", 1074098205,
         Runtime.Not_Null (Godot.Handle (Self)), [Pattern_Argument'Address], System.Null_Address);
   end Set_Grid_Pattern;

   Get_Grid_Pattern_Bind : Runtime.Method_Cache;

   function Get_Grid_Pattern (Self : Godot.GraphEdit.GraphEdit) return Godot.GraphEdit.GridPattern is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Grid_Pattern_Bind, "GraphEdit", "get_grid_pattern", 1286127528,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GraphEdit.GridPattern'Enum_Val (Result);
   end Get_Grid_Pattern;

   Set_Snapping_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Snapping_Enabled (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Snapping_Enabled_Bind, "GraphEdit", "set_snapping_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Snapping_Enabled;

   Is_Snapping_Enabled_Bind : Runtime.Method_Cache;

   function Is_Snapping_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Snapping_Enabled_Bind, "GraphEdit", "is_snapping_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Snapping_Enabled;

   Set_Snapping_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Snapping_Distance (Self : Godot.GraphEdit.GraphEdit; Pixels : Integer) is
      Pixels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pixels);
   begin
      Runtime.Call (Set_Snapping_Distance_Bind, "GraphEdit", "set_snapping_distance", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Pixels_Argument'Address], System.Null_Address);
   end Set_Snapping_Distance;

   Get_Snapping_Distance_Bind : Runtime.Method_Cache;

   function Get_Snapping_Distance (Self : Godot.GraphEdit.GraphEdit) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Snapping_Distance_Bind, "GraphEdit", "get_snapping_distance", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Snapping_Distance;

   Set_Connection_Lines_Curvature_Bind : Runtime.Method_Cache;

   procedure Set_Connection_Lines_Curvature (Self : Godot.GraphEdit.GraphEdit; Curvature : Float) is
      Curvature_Argument : aliased constant Long_Float := Long_Float (Curvature);
   begin
      Runtime.Call (Set_Connection_Lines_Curvature_Bind, "GraphEdit", "set_connection_lines_curvature", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curvature_Argument'Address], System.Null_Address);
   end Set_Connection_Lines_Curvature;

   Get_Connection_Lines_Curvature_Bind : Runtime.Method_Cache;

   function Get_Connection_Lines_Curvature (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Connection_Lines_Curvature_Bind, "GraphEdit", "get_connection_lines_curvature", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Connection_Lines_Curvature;

   Set_Connection_Lines_Thickness_Bind : Runtime.Method_Cache;

   procedure Set_Connection_Lines_Thickness (Self : Godot.GraphEdit.GraphEdit; Pixels : Float) is
      Pixels_Argument : aliased constant Long_Float := Long_Float (Pixels);
   begin
      Runtime.Call (Set_Connection_Lines_Thickness_Bind, "GraphEdit", "set_connection_lines_thickness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pixels_Argument'Address], System.Null_Address);
   end Set_Connection_Lines_Thickness;

   Get_Connection_Lines_Thickness_Bind : Runtime.Method_Cache;

   function Get_Connection_Lines_Thickness (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Connection_Lines_Thickness_Bind, "GraphEdit", "get_connection_lines_thickness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Connection_Lines_Thickness;

   Set_Connection_Lines_Antialiased_Bind : Runtime.Method_Cache;

   procedure Set_Connection_Lines_Antialiased (Self : Godot.GraphEdit.GraphEdit; Pixels : Boolean) is
      Pixels_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pixels);
   begin
      Runtime.Call (Set_Connection_Lines_Antialiased_Bind, "GraphEdit", "set_connection_lines_antialiased",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Pixels_Argument'Address], System.Null_Address);
   end Set_Connection_Lines_Antialiased;

   Is_Connection_Lines_Antialiased_Bind : Runtime.Method_Cache;

   function Is_Connection_Lines_Antialiased (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Connection_Lines_Antialiased_Bind, "GraphEdit", "is_connection_lines_antialiased", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Connection_Lines_Antialiased;

   Set_Minimap_Size_Bind : Runtime.Method_Cache;

   procedure Set_Minimap_Size (Self : Godot.GraphEdit.GraphEdit; Size : Godot.Vector2) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Set_Minimap_Size_Bind, "GraphEdit", "set_minimap_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Minimap_Size;

   Get_Minimap_Size_Bind : Runtime.Method_Cache;

   function Get_Minimap_Size (Self : Godot.GraphEdit.GraphEdit) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Minimap_Size_Bind, "GraphEdit", "get_minimap_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Minimap_Size;

   Set_Minimap_Opacity_Bind : Runtime.Method_Cache;

   procedure Set_Minimap_Opacity (Self : Godot.GraphEdit.GraphEdit; Opacity : Float) is
      Opacity_Argument : aliased constant Long_Float := Long_Float (Opacity);
   begin
      Runtime.Call (Set_Minimap_Opacity_Bind, "GraphEdit", "set_minimap_opacity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Opacity_Argument'Address], System.Null_Address);
   end Set_Minimap_Opacity;

   Get_Minimap_Opacity_Bind : Runtime.Method_Cache;

   function Get_Minimap_Opacity (Self : Godot.GraphEdit.GraphEdit) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Minimap_Opacity_Bind, "GraphEdit", "get_minimap_opacity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Minimap_Opacity;

   Set_Minimap_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Minimap_Enabled (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Minimap_Enabled_Bind, "GraphEdit", "set_minimap_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Minimap_Enabled;

   Is_Minimap_Enabled_Bind : Runtime.Method_Cache;

   function Is_Minimap_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Minimap_Enabled_Bind, "GraphEdit", "is_minimap_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Minimap_Enabled;

   Set_Show_Menu_Bind : Runtime.Method_Cache;

   procedure Set_Show_Menu (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Show_Menu_Bind, "GraphEdit", "set_show_menu", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Show_Menu;

   Is_Showing_Menu_Bind : Runtime.Method_Cache;

   function Is_Showing_Menu (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Menu_Bind, "GraphEdit", "is_showing_menu", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Menu;

   Set_Show_Zoom_Label_Bind : Runtime.Method_Cache;

   procedure Set_Show_Zoom_Label (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Show_Zoom_Label_Bind, "GraphEdit", "set_show_zoom_label", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Show_Zoom_Label;

   Is_Showing_Zoom_Label_Bind : Runtime.Method_Cache;

   function Is_Showing_Zoom_Label (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Zoom_Label_Bind, "GraphEdit", "is_showing_zoom_label", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Zoom_Label;

   Set_Show_Grid_Buttons_Bind : Runtime.Method_Cache;

   procedure Set_Show_Grid_Buttons (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Show_Grid_Buttons_Bind, "GraphEdit", "set_show_grid_buttons", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Show_Grid_Buttons;

   Is_Showing_Grid_Buttons_Bind : Runtime.Method_Cache;

   function Is_Showing_Grid_Buttons (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Grid_Buttons_Bind, "GraphEdit", "is_showing_grid_buttons", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Grid_Buttons;

   Set_Show_Zoom_Buttons_Bind : Runtime.Method_Cache;

   procedure Set_Show_Zoom_Buttons (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Show_Zoom_Buttons_Bind, "GraphEdit", "set_show_zoom_buttons", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Show_Zoom_Buttons;

   Is_Showing_Zoom_Buttons_Bind : Runtime.Method_Cache;

   function Is_Showing_Zoom_Buttons (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Zoom_Buttons_Bind, "GraphEdit", "is_showing_zoom_buttons", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Zoom_Buttons;

   Set_Show_Minimap_Button_Bind : Runtime.Method_Cache;

   procedure Set_Show_Minimap_Button (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Show_Minimap_Button_Bind, "GraphEdit", "set_show_minimap_button", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Show_Minimap_Button;

   Is_Showing_Minimap_Button_Bind : Runtime.Method_Cache;

   function Is_Showing_Minimap_Button (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Minimap_Button_Bind, "GraphEdit", "is_showing_minimap_button", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Minimap_Button;

   Set_Show_Arrange_Button_Bind : Runtime.Method_Cache;

   procedure Set_Show_Arrange_Button (Self : Godot.GraphEdit.GraphEdit; Hidden : Boolean) is
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Show_Arrange_Button_Bind, "GraphEdit", "set_show_arrange_button", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hidden_Argument'Address], System.Null_Address);
   end Set_Show_Arrange_Button;

   Is_Showing_Arrange_Button_Bind : Runtime.Method_Cache;

   function Is_Showing_Arrange_Button (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Showing_Arrange_Button_Bind, "GraphEdit", "is_showing_arrange_button", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Showing_Arrange_Button;

   Set_Right_Disconnects_Bind : Runtime.Method_Cache;

   procedure Set_Right_Disconnects (Self : Godot.GraphEdit.GraphEdit; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Right_Disconnects_Bind, "GraphEdit", "set_right_disconnects", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Right_Disconnects;

   Is_Right_Disconnects_Enabled_Bind : Runtime.Method_Cache;

   function Is_Right_Disconnects_Enabled (Self : Godot.GraphEdit.GraphEdit) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Right_Disconnects_Enabled_Bind, "GraphEdit", "is_right_disconnects_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Right_Disconnects_Enabled;

   Set_Type_Names_Bind : Runtime.Method_Cache;

   procedure Set_Type_Names (Self : Godot.GraphEdit.GraphEdit; Type_Names : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Type_Names_Bind, "GraphEdit", "set_type_names", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Type_Names.Value.Native'Address], System.Null_Address);
   end Set_Type_Names;

   Get_Type_Names_Bind : Runtime.Method_Cache;

   function Get_Type_Names (Self : Godot.GraphEdit.GraphEdit) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Type_Names_Bind, "GraphEdit", "get_type_names", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Type_Names;

   Get_Menu_Hbox_Bind : Runtime.Method_Cache;

   function Get_Menu_Hbox (Self : Godot.GraphEdit.GraphEdit) return Godot.HBoxContainer.HBoxContainer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Menu_Hbox_Bind, "GraphEdit", "get_menu_hbox", 3590609951,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.HBoxContainer.HBoxContainer'Class (Runtime.Wrap (Result, Godot.HBoxContainer.HBoxContainer'Tag,
         Owned => False));
   end Get_Menu_Hbox;

   Arrange_Nodes_Bind : Runtime.Method_Cache;

   procedure Arrange_Nodes (Self : Godot.GraphEdit.GraphEdit) is
   begin
      Runtime.Call (Arrange_Nodes_Bind, "GraphEdit", "arrange_nodes", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Arrange_Nodes;

   Set_Selected_Bind : Runtime.Method_Cache;

   procedure Set_Selected (Self : Godot.GraphEdit.GraphEdit; Node_Value : Godot.Node.Node'Class) is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
   begin
      Runtime.Call (Set_Selected_Bind, "GraphEdit", "set_selected", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address], System.Null_Address);
   end Set_Selected;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Is_In_Input_Hotzone_Callback :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean := Is_In_Input_Hotzone;
      procedure Is_In_Input_Hotzone_Thunk
        is new Godot.Virtuals.GraphEdit.Is_In_Input_Hotzone
          (Extended, Is_In_Input_Hotzone_Callback);
      Is_In_Output_Hotzone_Callback :
        access function
          (Self           : in out Extended;
           In_Node        : Godot.Object.Object'Class;
           In_Port        : Integer;
           Mouse_Position : Godot.Vector2)
          return Boolean := Is_In_Output_Hotzone;
      procedure Is_In_Output_Hotzone_Thunk
        is new Godot.Virtuals.GraphEdit.Is_In_Output_Hotzone
          (Extended, Is_In_Output_Hotzone_Callback);
      Get_Connection_Line_Callback :
        access function
          (Self          : in out Extended;
           From_Position : Godot.Vector2;
           To_Position   : Godot.Vector2)
          return Godot.PackedVector2Array := Get_Connection_Line;
      procedure Get_Connection_Line_Thunk
        is new Godot.Virtuals.GraphEdit.Get_Connection_Line
          (Extended, Get_Connection_Line_Callback);
      Is_Node_Hover_Valid_Callback :
        access function
          (Self      : in out Extended;
           From_Node : Godot.StringName;
           From_Port : Integer;
           To_Node   : Godot.StringName;
           To_Port   : Integer)
          return Boolean := Is_Node_Hover_Valid;
      procedure Is_Node_Hover_Valid_Thunk
        is new Godot.Virtuals.GraphEdit.Is_Node_Hover_Valid
          (Extended, Is_Node_Hover_Valid_Callback);
      Has_Point_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := Has_Point;
      procedure Has_Point_Thunk
        is new Godot.Virtuals.Control.Has_Point
          (Extended, Has_Point_Callback);
      Structured_Text_Parser_Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := Structured_Text_Parser;
      procedure Structured_Text_Parser_Thunk
        is new Godot.Virtuals.Control.Structured_Text_Parser
          (Extended, Structured_Text_Parser_Callback);
      Get_Maximum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Maximum_Size;
      procedure Get_Maximum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Maximum_Size
          (Extended, Get_Maximum_Size_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Get_Tooltip_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := Get_Tooltip;
      procedure Get_Tooltip_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip
          (Extended, Get_Tooltip_Callback);
      Get_Tooltip_Auto_Translate_Mode_At_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := Get_Tooltip_Auto_Translate_Mode_At;
      procedure Get_Tooltip_Auto_Translate_Mode_At_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip_Auto_Translate_Mode_At
          (Extended, Get_Tooltip_Auto_Translate_Mode_At_Callback);
      Get_Drag_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := Get_Drag_Data;
      procedure Get_Drag_Data_Thunk
        is new Godot.Virtuals.Control.Get_Drag_Data
          (Extended, Get_Drag_Data_Callback);
      Can_Drop_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := Can_Drop_Data;
      procedure Can_Drop_Data_Thunk
        is new Godot.Virtuals.Control.Can_Drop_Data
          (Extended, Can_Drop_Data_Callback);
      Drop_Data_Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := Drop_Data;
      procedure Drop_Data_Thunk
        is new Godot.Virtuals.Control.Drop_Data
          (Extended, Drop_Data_Callback);
      Make_Custom_Tooltip_Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := Make_Custom_Tooltip;
      procedure Make_Custom_Tooltip_Thunk
        is new Godot.Virtuals.Control.Make_Custom_Tooltip
          (Extended, Make_Custom_Tooltip_Callback);
      Get_Cursor_Shape_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := Get_Cursor_Shape;
      procedure Get_Cursor_Shape_Thunk
        is new Godot.Virtuals.Control.Get_Cursor_Shape
          (Extended, Get_Cursor_Shape_Callback);
      Accessibility_Get_Contextual_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Accessibility_Get_Contextual_Info;
      procedure Accessibility_Get_Contextual_Info_Thunk
        is new Godot.Virtuals.Control.Accessibility_Get_Contextual_Info
          (Extended, Accessibility_Get_Contextual_Info_Callback);
      Get_Accessibility_Container_Name_Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := Get_Accessibility_Container_Name;
      procedure Get_Accessibility_Container_Name_Thunk
        is new Godot.Virtuals.Control.Get_Accessibility_Container_Name
          (Extended, Get_Accessibility_Container_Name_Callback);
      Gui_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Gui_Input;
      procedure Gui_Input_Thunk
        is new Godot.Virtuals.Control.Gui_Input
          (Extended, Gui_Input_Callback);
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "GraphEdit", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Is_In_Input_Hotzone /= null then
            Registry.Add_Virtual (Class, "_is_in_input_hotzone", Is_In_Input_Hotzone_Thunk'Unrestricted_Access);
         end if;
         if Is_In_Output_Hotzone /= null then
            Registry.Add_Virtual (Class, "_is_in_output_hotzone", Is_In_Output_Hotzone_Thunk'Unrestricted_Access);
         end if;
         if Get_Connection_Line /= null then
            Registry.Add_Virtual (Class, "_get_connection_line", Get_Connection_Line_Thunk'Unrestricted_Access);
         end if;
         if Is_Node_Hover_Valid /= null then
            Registry.Add_Virtual (Class, "_is_node_hover_valid", Is_Node_Hover_Valid_Thunk'Unrestricted_Access);
         end if;
         if Has_Point /= null then
            Registry.Add_Virtual (Class, "_has_point", Has_Point_Thunk'Unrestricted_Access);
         end if;
         if Structured_Text_Parser /= null then
            Registry.Add_Virtual (Class, "_structured_text_parser", Structured_Text_Parser_Thunk'Unrestricted_Access);
         end if;
         if Get_Maximum_Size /= null then
            Registry.Add_Virtual (Class, "_get_maximum_size", Get_Maximum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_tooltip", Get_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip_Auto_Translate_Mode_At /= null then
            Registry.Add_Virtual (Class, "_get_tooltip_auto_translate_mode_at",
              Get_Tooltip_Auto_Translate_Mode_At_Thunk'Unrestricted_Access);
         end if;
         if Get_Drag_Data /= null then
            Registry.Add_Virtual (Class, "_get_drag_data", Get_Drag_Data_Thunk'Unrestricted_Access);
         end if;
         if Can_Drop_Data /= null then
            Registry.Add_Virtual (Class, "_can_drop_data", Can_Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Drop_Data /= null then
            Registry.Add_Virtual (Class, "_drop_data", Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Make_Custom_Tooltip /= null then
            Registry.Add_Virtual (Class, "_make_custom_tooltip", Make_Custom_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Cursor_Shape /= null then
            Registry.Add_Virtual (Class, "_get_cursor_shape", Get_Cursor_Shape_Thunk'Unrestricted_Access);
         end if;
         if Accessibility_Get_Contextual_Info /= null then
            Registry.Add_Virtual (Class, "_accessibility_get_contextual_info",
              Accessibility_Get_Contextual_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Container_Name /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_container_name",
              Get_Accessibility_Container_Name_Thunk'Unrestricted_Access);
         end if;
         if Gui_Input /= null then
            Registry.Add_Virtual (Class, "_gui_input", Gui_Input_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GraphEdit", Godot.GraphEdit.GraphEdit'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GraphEdit;
