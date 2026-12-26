--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Godot.VisualShaderNode;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.VisualShaderGroup is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.VisualShaderGroup.VisualShaderGroup do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return VisualShaderGroup'Class is
   begin
      return VisualShaderGroup'Class (Runtime.Construct_Object ("VisualShaderGroup", VisualShaderGroup'Tag));
   end Create;

   Set_Group_Name_Bind : Runtime.Method_Cache;

   procedure Set_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Group_Name_Bind, "VisualShaderGroup", "set_group_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Group_Name;

   Get_Group_Name_Bind : Runtime.Method_Cache;

   function Get_Group_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Group_Name_Bind, "VisualShaderGroup", "get_group_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Group_Name;

   Insert_Input_Port_Bind : Runtime.Method_Cache;

   function Insert_Input_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNode.PortType'Enum_Rep (Type_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Insert_Input_Port_Bind, "VisualShaderGroup", "insert_input_port", 3880595796,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Type_Value_Argument'Address,
         Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Insert_Input_Port;

   Remove_Input_Port_Bind : Runtime.Method_Cache;

   procedure Remove_Input_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Input_Port_Bind, "VisualShaderGroup", "remove_input_port", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Remove_Input_Port;

   Move_Input_Port_Bind : Runtime.Method_Cache;

   procedure Move_Input_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer) is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
   begin
      Runtime.Call (Move_Input_Port_Bind, "VisualShaderGroup", "move_input_port", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address], System.Null_Address);
   end Move_Input_Port;

   Set_Input_Port_Name_Bind : Runtime.Method_Cache;

   procedure Set_Input_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Input_Port_Name_Bind, "VisualShaderGroup", "set_input_port_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Input_Port_Name;

   Set_Input_Port_Type_Bind : Runtime.Method_Cache;

   procedure Set_Input_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNode.PortType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Input_Port_Type_Bind, "VisualShaderGroup", "set_input_port_type", 1959648900,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Type_Value_Argument'Address],
         System.Null_Address);
   end Set_Input_Port_Type;

   Set_Input_Port_Count_Bind : Runtime.Method_Cache;

   procedure Set_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Input_Port_Count_Bind, "VisualShaderGroup", "set_input_port_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Input_Port_Count;

   Get_Input_Port_Count_Bind : Runtime.Method_Cache;

   function Get_Input_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Port_Count_Bind, "VisualShaderGroup", "get_input_port_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Port_Count;

   Get_Input_Port_Name_Bind : Runtime.Method_Cache;

   function Get_Input_Port_Name (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Port_Name_Bind, "VisualShaderGroup", "get_input_port_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Port_Name;

   Get_Input_Port_Type_Bind : Runtime.Method_Cache;

   function Get_Input_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Port_Type_Bind, "VisualShaderGroup", "get_input_port_type", 4102573379,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.VisualShaderNode.PortType'Enum_Val (Result);
   end Get_Input_Port_Type;

   Insert_Output_Port_Bind : Runtime.Method_Cache;

   function Insert_Output_Port
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType;
      Name       : Godot.GString) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNode.PortType'Enum_Rep (Type_Value);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Insert_Output_Port_Bind, "VisualShaderGroup", "insert_output_port", 3880595796,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Type_Value_Argument'Address,
         Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Insert_Output_Port;

   Remove_Output_Port_Bind : Runtime.Method_Cache;

   procedure Remove_Output_Port (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Output_Port_Bind, "VisualShaderGroup", "remove_output_port", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Remove_Output_Port;

   Move_Output_Port_Bind : Runtime.Method_Cache;

   procedure Move_Output_Port
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      From : Integer;
      To   : Integer) is
      From_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From);
      To_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To);
   begin
      Runtime.Call (Move_Output_Port_Bind, "VisualShaderGroup", "move_output_port", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address], System.Null_Address);
   end Move_Output_Port;

   Set_Output_Port_Name_Bind : Runtime.Method_Cache;

   procedure Set_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer;
      Name : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Output_Port_Name_Bind, "VisualShaderGroup", "set_output_port_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_Output_Port_Name;

   Set_Output_Port_Type_Bind : Runtime.Method_Cache;

   procedure Set_Output_Port_Type
     (Self       : Godot.VisualShaderGroup.VisualShaderGroup;
      Id         : Integer;
      Type_Value : Godot.VisualShaderNode.PortType) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.VisualShaderNode.PortType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Set_Output_Port_Type_Bind, "VisualShaderGroup", "set_output_port_type", 1959648900,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Type_Value_Argument'Address],
         System.Null_Address);
   end Set_Output_Port_Type;

   Set_Output_Port_Count_Bind : Runtime.Method_Cache;

   procedure Set_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Output_Port_Count_Bind, "VisualShaderGroup", "set_output_port_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Output_Port_Count;

   Get_Output_Port_Count_Bind : Runtime.Method_Cache;

   function Get_Output_Port_Count (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Output_Port_Count_Bind, "VisualShaderGroup", "get_output_port_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Output_Port_Count;

   Get_Output_Port_Name_Bind : Runtime.Method_Cache;

   function Get_Output_Port_Name
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Output_Port_Name_Bind, "VisualShaderGroup", "get_output_port_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Output_Port_Name;

   Get_Output_Port_Type_Bind : Runtime.Method_Cache;

   function Get_Output_Port_Type
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.PortType is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Output_Port_Type_Bind, "VisualShaderGroup", "get_output_port_type", 4102573379,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.VisualShaderNode.PortType'Enum_Val (Result);
   end Get_Output_Port_Type;

   Add_Node_Bind : Runtime.Method_Cache;

   procedure Add_Node
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Node     : Godot.VisualShaderNode.VisualShaderNode'Class;
      Position : Godot.Vector2;
      Id       : Integer) is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Node_Bind, "VisualShaderGroup", "add_node", 3625527446,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Argument'Address, Position_Argument'Address,
         Id_Argument'Address], System.Null_Address);
   end Add_Node;

   Get_Node_Bind : Runtime.Method_Cache;

   function Get_Node
     (Self : Godot.VisualShaderGroup.VisualShaderGroup;
      Id   : Integer) return Godot.VisualShaderNode.VisualShaderNode'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Bind, "VisualShaderGroup", "get_node", 1177927464,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.VisualShaderNode.VisualShaderNode'Class (Runtime.Wrap (Result,
         Godot.VisualShaderNode.VisualShaderNode'Tag, Owned => True));
   end Get_Node;

   Set_Node_Position_Bind : Runtime.Method_Cache;

   procedure Set_Node_Position
     (Self     : Godot.VisualShaderGroup.VisualShaderGroup;
      Id       : Integer;
      Position : Godot.Vector2) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Node_Position_Bind, "VisualShaderGroup", "set_node_position", 163021252,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Set_Node_Position;

   Get_Node_Position_Bind : Runtime.Method_Cache;

   function Get_Node_Position (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) return Godot.Vector2 is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Node_Position_Bind, "VisualShaderGroup", "get_node_position", 2299179447,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result;
   end Get_Node_Position;

   Get_Node_List_Bind : Runtime.Method_Cache;

   function Get_Node_List (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Node_List_Bind, "VisualShaderGroup", "get_node_list", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_List;

   Get_Valid_Node_Id_Bind : Runtime.Method_Cache;

   function Get_Valid_Node_Id (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Valid_Node_Id_Bind, "VisualShaderGroup", "get_valid_node_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Valid_Node_Id;

   Remove_Node_Bind : Runtime.Method_Cache;

   procedure Remove_Node (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Remove_Node_Bind, "VisualShaderGroup", "remove_node", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Remove_Node;

   Replace_Node_Bind : Runtime.Method_Cache;

   procedure Replace_Node
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      Id        : Integer;
      New_Class : Godot.StringName) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Replace_Node_Bind, "VisualShaderGroup", "replace_node", 3780747571,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, New_Class.Value.Native'Address],
         System.Null_Address);
   end Replace_Node;

   Is_Node_Connection_Bind : Runtime.Method_Cache;

   function Is_Node_Connection
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean is
      From_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Node);
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Node);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Node_Connection_Bind, "VisualShaderGroup", "is_node_connection", 1701679529,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, From_Port_Argument'Address,
         To_Node_Argument'Address, To_Port_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Node_Connection;

   Can_Connect_Nodes_Bind : Runtime.Method_Cache;

   function Can_Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Boolean is
      From_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Node);
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Node);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Can_Connect_Nodes_Bind, "VisualShaderGroup", "can_connect_nodes", 1701679529,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, From_Port_Argument'Address,
         To_Node_Argument'Address, To_Port_Argument'Address], Result'Address);
      return Result /= 0;
   end Can_Connect_Nodes;

   Connect_Nodes_Bind : Runtime.Method_Cache;

   function Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) return Godot.Global_Scope.Error is
      From_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Node);
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Node);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_Nodes_Bind, "VisualShaderGroup", "connect_nodes", 3684568301,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, From_Port_Argument'Address,
         To_Node_Argument'Address, To_Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_Nodes;

   procedure Connect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_Nodes (Self => Self, From_Node => From_Node,
        From_Port => From_Port, To_Node => To_Node, To_Port => To_Port);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "VisualShaderGroup.connect_nodes: " & Status_Of_Call'Image;
      end if;
   end Connect_Nodes;

   Disconnect_Nodes_Bind : Runtime.Method_Cache;

   procedure Disconnect_Nodes
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) is
      From_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Node);
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Node);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
   begin
      Runtime.Call (Disconnect_Nodes_Bind, "VisualShaderGroup", "disconnect_nodes", 4275841770,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, From_Port_Argument'Address,
         To_Node_Argument'Address, To_Port_Argument'Address], System.Null_Address);
   end Disconnect_Nodes;

   Connect_Nodes_Forced_Bind : Runtime.Method_Cache;

   procedure Connect_Nodes_Forced
     (Self      : Godot.VisualShaderGroup.VisualShaderGroup;
      From_Node : Integer;
      From_Port : Integer;
      To_Node   : Integer;
      To_Port   : Integer) is
      From_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Node);
      From_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Port);
      To_Node_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Node);
      To_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Port);
   begin
      Runtime.Call (Connect_Nodes_Forced_Bind, "VisualShaderGroup", "connect_nodes_forced", 4275841770,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Node_Argument'Address, From_Port_Argument'Address,
         To_Node_Argument'Address, To_Port_Argument'Address], System.Null_Address);
   end Connect_Nodes_Forced;

   Get_Node_Connections_Bind : Runtime.Method_Cache;

   function Get_Node_Connections (Self : Godot.VisualShaderGroup.VisualShaderGroup) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Node_Connections_Bind, "VisualShaderGroup", "get_node_connections", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_Connections;

   Attach_Node_To_Frame_Bind : Runtime.Method_Cache;

   procedure Attach_Node_To_Frame
     (Self  : Godot.VisualShaderGroup.VisualShaderGroup;
      Id    : Integer;
      Frame : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Frame_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frame);
   begin
      Runtime.Call (Attach_Node_To_Frame_Bind, "VisualShaderGroup", "attach_node_to_frame", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Frame_Argument'Address], System.Null_Address);
   end Attach_Node_To_Frame;

   Detach_Node_From_Frame_Bind : Runtime.Method_Cache;

   procedure Detach_Node_From_Frame (Self : Godot.VisualShaderGroup.VisualShaderGroup; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Detach_Node_From_Frame_Bind, "VisualShaderGroup", "detach_node_from_frame", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Detach_Node_From_Frame;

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
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "VisualShaderGroup", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("VisualShaderGroup", Godot.VisualShaderGroup.VisualShaderGroup'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.VisualShaderGroup;
