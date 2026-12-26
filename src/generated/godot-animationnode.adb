--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNode is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNode.AnimationNode do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNode'Class is
   begin
      return AnimationNode'Class (Runtime.Construct_Object ("AnimationNode", AnimationNode'Tag, Counted => True));
   end Create;

   Add_Input_Bind : Runtime.Method_Cache;

   function Add_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Add_Input_Bind, "AnimationNode", "add_input", 2323990056, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Add_Input;

   Remove_Input_Bind : Runtime.Method_Cache;

   procedure Remove_Input (Self : Godot.AnimationNode.AnimationNode; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Input_Bind, "AnimationNode", "remove_input", 1286410249, Godot.Handle (Self),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Input;

   Set_Input_Name_Bind : Runtime.Method_Cache;

   function Set_Input_Name
     (Self  : Godot.AnimationNode.AnimationNode;
      Input : Integer;
      Name  : Godot.GString) return Boolean is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Set_Input_Name_Bind, "AnimationNode", "set_input_name", 215573526, Godot.Handle (Self),
         [Input_Argument'Address, Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Set_Input_Name;

   Get_Input_Name_Bind : Runtime.Method_Cache;

   function Get_Input_Name (Self : Godot.AnimationNode.AnimationNode; Input : Integer) return Godot.GString is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Input_Name_Bind, "AnimationNode", "get_input_name", 844755477, Godot.Handle (Self),
         [Input_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Input_Name;

   Get_Input_Count_Bind : Runtime.Method_Cache;

   function Get_Input_Count (Self : Godot.AnimationNode.AnimationNode) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Count_Bind, "AnimationNode", "get_input_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Count;

   Find_Input_Bind : Runtime.Method_Cache;

   function Find_Input (Self : Godot.AnimationNode.AnimationNode; Name : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Input_Bind, "AnimationNode", "find_input", 1321353865, Godot.Handle (Self),
         [Name.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Find_Input;

   Set_Filter_Path_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Path
     (Self   : Godot.AnimationNode.AnimationNode;
      Path   : Godot.NodePath;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Filter_Path_Bind, "AnimationNode", "set_filter_path", 3868023870, Godot.Handle (Self),
         [Path.Value.Native'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Filter_Path;

   Is_Path_Filtered_Bind : Runtime.Method_Cache;

   function Is_Path_Filtered (Self : Godot.AnimationNode.AnimationNode; Path : Godot.NodePath) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Path_Filtered_Bind, "AnimationNode", "is_path_filtered", 861721659, Godot.Handle (Self),
         [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Path_Filtered;

   Set_Filter_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Filter_Enabled_Bind, "AnimationNode", "set_filter_enabled", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Filter_Enabled;

   Is_Filter_Enabled_Bind : Runtime.Method_Cache;

   function Is_Filter_Enabled (Self : Godot.AnimationNode.AnimationNode) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Filter_Enabled_Bind, "AnimationNode", "is_filter_enabled", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Filter_Enabled;

   Get_Processing_Animation_Tree_Instance_Id_Bind : Runtime.Method_Cache;

   function Get_Processing_Animation_Tree_Instance_Id
     (Self : Godot.AnimationNode.AnimationNode) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Processing_Animation_Tree_Instance_Id_Bind, "AnimationNode",
         "get_processing_animation_tree_instance_id", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Processing_Animation_Tree_Instance_Id;

   Is_Process_Testing_Bind : Runtime.Method_Cache;

   function Is_Process_Testing (Self : Godot.AnimationNode.AnimationNode) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Process_Testing_Bind, "AnimationNode", "is_process_testing", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Process_Testing;

   Blend_Animation_Bind : Runtime.Method_Cache;

   procedure Blend_Animation
     (Self                : Godot.AnimationNode.AnimationNode;
      Animation_Value     : Godot.StringName;
      Time                : Long_Float;
      Delta_Value         : Long_Float;
      Seeked              : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Looped_Flag         : Godot.Animation.LoopedFlag) is
      Time_Argument : aliased constant Long_Float := Time;
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
      Seeked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seeked);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Looped_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Animation.LoopedFlag'Enum_Rep (Looped_Flag);
   begin
      Runtime.Call (Blend_Animation_Bind, "AnimationNode", "blend_animation", 1630801826, Godot.Handle (Self),
         [Animation_Value.Value.Native'Address, Time_Argument'Address, Delta_Value_Argument'Address,
         Seeked_Argument'Address, Is_External_Seeking_Argument'Address, Blend_Argument'Address,
         Looped_Flag_Argument'Address], System.Null_Address);
   end Blend_Animation;

   Blend_Node_Bind : Runtime.Method_Cache;

   function Blend_Node
     (Self                : Godot.AnimationNode.AnimationNode;
      Name                : Godot.StringName;
      Node                : Godot.AnimationNode.AnimationNode'Class;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float is
      Node_Argument : aliased constant System.Address := Godot.Handle (Node);
      Time_Argument : aliased constant Long_Float := Time;
      Seek_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seek);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.AnimationNode.FilterAction'Enum_Rep (Filter);
      Sync_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sync);
      Test_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Test_Only);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Blend_Node_Bind, "AnimationNode", "blend_node", 1746075988, Godot.Handle (Self),
         [Name.Value.Native'Address, Node_Argument'Address, Time_Argument'Address, Seek_Argument'Address,
         Is_External_Seeking_Argument'Address, Blend_Argument'Address, Filter_Argument'Address, Sync_Argument'Address,
         Test_Only_Argument'Address], Result'Address);
      return Result;
   end Blend_Node;

   Blend_Input_Bind : Runtime.Method_Cache;

   function Blend_Input
     (Self                : Godot.AnimationNode.AnimationNode;
      Input_Index         : Integer;
      Time                : Long_Float;
      Seek                : Boolean;
      Is_External_Seeking : Boolean;
      Blend               : Float;
      Filter              : Godot.AnimationNode.FilterAction := Godot.AnimationNode.FILTER_IGNORE;
      Sync                : Boolean := True;
      Test_Only           : Boolean := False) return Long_Float is
      Input_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Index);
      Time_Argument : aliased constant Long_Float := Time;
      Seek_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seek);
      Is_External_Seeking_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_External_Seeking);
      Blend_Argument : aliased constant Long_Float := Long_Float (Blend);
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.AnimationNode.FilterAction'Enum_Rep (Filter);
      Sync_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Sync);
      Test_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Test_Only);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Blend_Input_Bind, "AnimationNode", "blend_input", 1361527350, Godot.Handle (Self),
         [Input_Index_Argument'Address, Time_Argument'Address, Seek_Argument'Address,
         Is_External_Seeking_Argument'Address, Blend_Argument'Address, Filter_Argument'Address, Sync_Argument'Address,
         Test_Only_Argument'Address], Result'Address);
      return Result;
   end Blend_Input;

   Set_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Parameter
     (Self  : Godot.AnimationNode.AnimationNode;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Parameter_Bind, "AnimationNode", "set_parameter", 3776071444, Godot.Handle (Self),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Parameter;

   Get_Parameter_Bind : Runtime.Method_Cache;

   function Get_Parameter (Self : Godot.AnimationNode.AnimationNode; Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Parameter_Bind, "AnimationNode", "get_parameter", 2760726917, Godot.Handle (Self),
         [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Parameter;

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
         Class := Registry.New_Class (Name, "AnimationNode", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AnimationNode", Godot.AnimationNode.AnimationNode'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AnimationNode;
