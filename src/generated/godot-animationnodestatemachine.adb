--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationNodeStateMachineTransition;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeStateMachine is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeStateMachine'Class is
   begin
      return AnimationNodeStateMachine'Class (Runtime.Construct_Object ("AnimationNodeStateMachine",
        AnimationNodeStateMachine'Tag, Counted => True));
   end Create;

   Add_Node_Bind : Runtime.Method_Cache;

   procedure Add_Node
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      Node     : Godot.AnimationNode.AnimationNode'Class;
      Position : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Add_Node_Bind, "AnimationNodeStateMachine", "add_node", 1980270704, Godot.Handle (Self),
         [Name.Value.Native'Address, Node_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Add_Node;

   Replace_Node_Bind : Runtime.Method_Cache;

   procedure Replace_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName;
      Node : Godot.AnimationNode.AnimationNode'Class) is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
   begin
      Runtime.Call (Replace_Node_Bind, "AnimationNodeStateMachine", "replace_node", 2559412862, Godot.Handle (Self),
         [Name.Value.Native'Address, Node_Argument'Address], System.Null_Address);
   end Replace_Node;

   Get_Node_Bind : Runtime.Method_Cache;

   function Get_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Godot.AnimationNode.AnimationNode'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Node_Bind, "AnimationNodeStateMachine", "get_node", 625644256, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Godot.AnimationNode.AnimationNode'Class (Runtime.Wrap (Result, Godot.AnimationNode.AnimationNode'Tag,
         Counted => True, Owned => True));
   end Get_Node;

   Remove_Node_Bind : Runtime.Method_Cache;

   procedure Remove_Node (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Node_Bind, "AnimationNodeStateMachine", "remove_node", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Remove_Node;

   Rename_Node_Bind : Runtime.Method_Cache;

   procedure Rename_Node
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      New_Name : Godot.StringName) is
   begin
      Runtime.Call (Rename_Node_Bind, "AnimationNodeStateMachine", "rename_node", 3740211285, Godot.Handle (Self),
         [Name.Value.Native'Address, New_Name.Value.Native'Address], System.Null_Address);
   end Rename_Node;

   Has_Node_Bind : Runtime.Method_Cache;

   function Has_Node
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Node_Bind, "AnimationNodeStateMachine", "has_node", 2619796661, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Node;

   Get_Node_Name_Bind : Runtime.Method_Cache;

   function Get_Node_Name
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Node : Godot.AnimationNode.AnimationNode'Class) return Godot.StringName is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Node_Name_Bind, "AnimationNodeStateMachine", "get_node_name", 739213945, Godot.Handle (Self),
         [Node_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Node_Name;

   Get_Node_List_Bind : Runtime.Method_Cache;

   function Get_Node_List (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Node_List_Bind, "AnimationNodeStateMachine", "get_node_list", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Node_List;

   Set_Node_Position_Bind : Runtime.Method_Cache;

   procedure Set_Node_Position
     (Self     : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name     : Godot.StringName;
      Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Set_Node_Position_Bind, "AnimationNodeStateMachine", "set_node_position", 1999414630,
         Godot.Handle (Self), [Name.Value.Native'Address, Position_Argument'Address], System.Null_Address);
   end Set_Node_Position;

   Get_Node_Position_Bind : Runtime.Method_Cache;

   function Get_Node_Position
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Name : Godot.StringName) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Node_Position_Bind, "AnimationNodeStateMachine", "get_node_position", 3100822709,
         Godot.Handle (Self), [Name.Value.Native'Address], Result'Address);
      return Result;
   end Get_Node_Position;

   Has_Transition_Bind : Runtime.Method_Cache;

   function Has_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From : Godot.StringName;
      To   : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Transition_Bind, "AnimationNodeStateMachine", "has_transition", 471820014,
         Godot.Handle (Self), [From.Value.Native'Address, To.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Transition;

   Add_Transition_Bind : Runtime.Method_Cache;

   procedure Add_Transition
     (Self       : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From       : Godot.StringName;
      To         : Godot.StringName;
      Transition : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Class) is
      Transition_Argument : aliased constant System.Address := Godot.Handle (Transition);
   begin
      Runtime.Call (Add_Transition_Bind, "AnimationNodeStateMachine", "add_transition", 795486887,
         Godot.Handle (Self), [From.Value.Native'Address, To.Value.Native'Address, Transition_Argument'Address],
         System.Null_Address);
   end Add_Transition;

   Get_Transition_Bind : Runtime.Method_Cache;

   function Get_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Transition_Bind, "AnimationNodeStateMachine", "get_transition", 4192381260,
         Godot.Handle (Self), [Idx_Argument'Address], Result'Address);
      return Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Class (Runtime.Wrap (Result,
        Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Tag, Counted => True,
        Owned => True));
   end Get_Transition;

   Get_Transition_From_Bind : Runtime.Method_Cache;

   function Get_Transition_From
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Transition_From_Bind, "AnimationNodeStateMachine", "get_transition_from", 659327637,
         Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Transition_From;

   Get_Transition_To_Bind : Runtime.Method_Cache;

   function Get_Transition_To
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) return Godot.StringName is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Transition_To_Bind, "AnimationNodeStateMachine", "get_transition_to", 659327637,
         Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Transition_To;

   Get_Transition_Count_Bind : Runtime.Method_Cache;

   function Get_Transition_Count (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transition_Count_Bind, "AnimationNodeStateMachine", "get_transition_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Transition_Count;

   Remove_Transition_By_Index_Bind : Runtime.Method_Cache;

   procedure Remove_Transition_By_Index
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Idx  : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Transition_By_Index_Bind, "AnimationNodeStateMachine", "remove_transition_by_index",
         1286410249, Godot.Handle (Self), [Idx_Argument'Address], System.Null_Address);
   end Remove_Transition_By_Index;

   Remove_Transition_Bind : Runtime.Method_Cache;

   procedure Remove_Transition
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      From : Godot.StringName;
      To   : Godot.StringName) is
   begin
      Runtime.Call (Remove_Transition_Bind, "AnimationNodeStateMachine", "remove_transition", 3740211285,
         Godot.Handle (Self), [From.Value.Native'Address, To.Value.Native'Address], System.Null_Address);
   end Remove_Transition;

   Set_Graph_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Graph_Offset
     (Self   : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Graph_Offset_Bind, "AnimationNodeStateMachine", "set_graph_offset", 743155724,
         Godot.Handle (Self), [Offset_Argument'Address], System.Null_Address);
   end Set_Graph_Offset;

   Get_Graph_Offset_Bind : Runtime.Method_Cache;

   function Get_Graph_Offset (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Graph_Offset_Bind, "AnimationNodeStateMachine", "get_graph_offset", 3341600327,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Graph_Offset;

   Set_State_Machine_Type_Bind : Runtime.Method_Cache;

   procedure Set_State_Machine_Type
     (Self               : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      State_Machine_Type : Godot.AnimationNodeStateMachine.StateMachineType) is
      State_Machine_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationNodeStateMachine.StateMachineType'Enum_Rep (State_Machine_Type);
   begin
      Runtime.Call (Set_State_Machine_Type_Bind, "AnimationNodeStateMachine", "set_state_machine_type", 2584759088,
         Godot.Handle (Self), [State_Machine_Type_Argument'Address], System.Null_Address);
   end Set_State_Machine_Type;

   Get_State_Machine_Type_Bind : Runtime.Method_Cache;

   function Get_State_Machine_Type
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine)
     return Godot.AnimationNodeStateMachine.StateMachineType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_State_Machine_Type_Bind, "AnimationNodeStateMachine", "get_state_machine_type", 1140726469,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeStateMachine.StateMachineType'Enum_Val (Result);
   end Get_State_Machine_Type;

   Set_Allow_Transition_To_Self_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Transition_To_Self
     (Self   : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Allow_Transition_To_Self_Bind, "AnimationNodeStateMachine", "set_allow_transition_to_self",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Allow_Transition_To_Self;

   Is_Allow_Transition_To_Self_Bind : Runtime.Method_Cache;

   function Is_Allow_Transition_To_Self
     (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Allow_Transition_To_Self_Bind, "AnimationNodeStateMachine", "is_allow_transition_to_self",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Allow_Transition_To_Self;

   Set_Reset_Ends_Bind : Runtime.Method_Cache;

   procedure Set_Reset_Ends (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Reset_Ends_Bind, "AnimationNodeStateMachine", "set_reset_ends", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Reset_Ends;

   Are_Ends_Reset_Bind : Runtime.Method_Cache;

   function Are_Ends_Reset (Self : Godot.AnimationNodeStateMachine.AnimationNodeStateMachine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Ends_Reset_Bind, "AnimationNodeStateMachine", "are_ends_reset", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Ends_Reset;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Child_Nodes_Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := Get_Child_Nodes;
      procedure Get_Child_Nodes_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_Nodes
          (Extended, Get_Child_Nodes_Callback);
      Get_Parameter_List_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Get_Parameter_List;
      procedure Get_Parameter_List_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_List
          (Extended, Get_Parameter_List_Callback);
      Get_Child_By_Name_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.AnimationNode.AnimationNode'Class := Get_Child_By_Name;
      procedure Get_Child_By_Name_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Child_By_Name
          (Extended, Get_Child_By_Name_Callback);
      Get_Parameter_Default_Value_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Godot.Variant := Get_Parameter_Default_Value;
      procedure Get_Parameter_Default_Value_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Parameter_Default_Value
          (Extended, Get_Parameter_Default_Value_Callback);
      Is_Parameter_Read_Only_Callback :
        access function
          (Self      : in out Extended;
           Parameter : Godot.StringName)
          return Boolean := Is_Parameter_Read_Only;
      procedure Is_Parameter_Read_Only_Thunk
        is new Godot.Virtuals.AnimationNode.Is_Parameter_Read_Only
          (Extended, Is_Parameter_Read_Only_Callback);
      Process_Callback :
        access function
          (Self                : in out Extended;
           Time                : Long_Float;
           Seek                : Boolean;
           Is_External_Seeking : Boolean;
           Test_Only           : Boolean)
          return Long_Float := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.AnimationNode.Process
          (Extended, Process_Callback);
      Get_Caption_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Caption;
      procedure Get_Caption_Thunk
        is new Godot.Virtuals.AnimationNode.Get_Caption
          (Extended, Get_Caption_Callback);
      Has_Filter_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Filter;
      procedure Has_Filter_Thunk
        is new Godot.Virtuals.AnimationNode.Has_Filter
          (Extended, Has_Filter_Callback);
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
         Class := Registry.New_Class (Name, "AnimationNodeStateMachine", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Child_Nodes /= null then
            Registry.Add_Virtual (Class, "_get_child_nodes", Get_Child_Nodes_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Registry.Add_Virtual (Class, "_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Child_By_Name /= null then
            Registry.Add_Virtual (Class, "_get_child_by_name", Get_Child_By_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_Default_Value /= null then
            Registry.Add_Virtual (Class, "_get_parameter_default_value",
              Get_Parameter_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Is_Parameter_Read_Only /= null then
            Registry.Add_Virtual (Class, "_is_parameter_read_only", Is_Parameter_Read_Only_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Caption /= null then
            Registry.Add_Virtual (Class, "_get_caption", Get_Caption_Thunk'Unrestricted_Access);
         end if;
         if Has_Filter /= null then
            Registry.Add_Virtual (Class, "_has_filter", Has_Filter_Thunk'Unrestricted_Access);
         end if;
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AnimationNodeStateMachine",
        Godot.AnimationNodeStateMachine.AnimationNodeStateMachine'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AnimationNodeStateMachine;
