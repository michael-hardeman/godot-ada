--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeTransition is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeTransition.AnimationNodeTransition do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeTransition'Class is
   begin
      return AnimationNodeTransition'Class (Runtime.Construct_Object ("AnimationNodeTransition",
        AnimationNodeTransition'Tag));
   end Create;

   Set_Input_Count_Bind : Runtime.Method_Cache;

   procedure Set_Input_Count (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Input_Count : Integer) is
      Input_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input_Count);
   begin
      Runtime.Call (Set_Input_Count_Bind, "AnimationNodeTransition", "set_input_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Count_Argument'Address], System.Null_Address);
   end Set_Input_Count;

   Set_Input_As_Auto_Advance_Bind : Runtime.Method_Cache;

   procedure Set_Input_As_Auto_Advance
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean) is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Input_As_Auto_Advance_Bind, "AnimationNodeTransition", "set_input_as_auto_advance", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Input_As_Auto_Advance;

   Is_Input_Set_As_Auto_Advance_Bind : Runtime.Method_Cache;

   function Is_Input_Set_As_Auto_Advance
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Set_As_Auto_Advance_Bind, "AnimationNodeTransition", "is_input_set_as_auto_advance",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Input_Set_As_Auto_Advance;

   Set_Input_Break_Loop_At_End_Bind : Runtime.Method_Cache;

   procedure Set_Input_Break_Loop_At_End
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean) is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Input_Break_Loop_At_End_Bind, "AnimationNodeTransition", "set_input_break_loop_at_end",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Input_Break_Loop_At_End;

   Is_Input_Loop_Broken_At_End_Bind : Runtime.Method_Cache;

   function Is_Input_Loop_Broken_At_End
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Loop_Broken_At_End_Bind, "AnimationNodeTransition", "is_input_loop_broken_at_end",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Input_Loop_Broken_At_End;

   Set_Input_Reset_Bind : Runtime.Method_Cache;

   procedure Set_Input_Reset
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input  : Integer;
      Enable : Boolean) is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Input_Reset_Bind, "AnimationNodeTransition", "set_input_reset", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Input_Reset;

   Is_Input_Reset_Bind : Runtime.Method_Cache;

   function Is_Input_Reset
     (Self  : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Input : Integer) return Boolean is
      Input_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Input);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Input_Reset_Bind, "AnimationNodeTransition", "is_input_reset", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Input_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Input_Reset;

   Set_Xfade_Time_Bind : Runtime.Method_Cache;

   procedure Set_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition; Time : Long_Float) is
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Set_Xfade_Time_Bind, "AnimationNodeTransition", "set_xfade_time", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Argument'Address], System.Null_Address);
   end Set_Xfade_Time;

   Get_Xfade_Time_Bind : Runtime.Method_Cache;

   function Get_Xfade_Time (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Xfade_Time_Bind, "AnimationNodeTransition", "get_xfade_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Xfade_Time;

   Set_Xfade_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Xfade_Curve_Bind, "AnimationNodeTransition", "set_xfade_curve", 270443179,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Xfade_Curve;

   Get_Xfade_Curve_Bind : Runtime.Method_Cache;

   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Xfade_Curve_Bind, "AnimationNodeTransition", "get_xfade_curve", 2460114913,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Xfade_Curve;

   Set_Allow_Transition_To_Self_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Transition_To_Self
     (Self   : Godot.AnimationNodeTransition.AnimationNodeTransition;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Allow_Transition_To_Self_Bind, "AnimationNodeTransition", "set_allow_transition_to_self",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Allow_Transition_To_Self;

   Is_Allow_Transition_To_Self_Bind : Runtime.Method_Cache;

   function Is_Allow_Transition_To_Self (Self : Godot.AnimationNodeTransition.AnimationNodeTransition) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Allow_Transition_To_Self_Bind, "AnimationNodeTransition", "is_allow_transition_to_self",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Allow_Transition_To_Self;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Child_Nodes /= null then
            Shared.Add_Virtual ("_get_child_nodes", Get_Child_Nodes_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_List /= null then
            Shared.Add_Virtual ("_get_parameter_list", Get_Parameter_List_Thunk'Unrestricted_Access);
         end if;
         if Get_Child_By_Name /= null then
            Shared.Add_Virtual ("_get_child_by_name", Get_Child_By_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Parameter_Default_Value /= null then
            Shared.Add_Virtual ("_get_parameter_default_value", Get_Parameter_Default_Value_Thunk'Unrestricted_Access);
         end if;
         if Is_Parameter_Read_Only /= null then
            Shared.Add_Virtual ("_is_parameter_read_only", Is_Parameter_Read_Only_Thunk'Unrestricted_Access);
         end if;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Get_Caption /= null then
            Shared.Add_Virtual ("_get_caption", Get_Caption_Thunk'Unrestricted_Access);
         end if;
         if Has_Filter /= null then
            Shared.Add_Virtual ("_has_filter", Has_Filter_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AnimationNodeTransition", Godot.AnimationNodeTransition.AnimationNodeTransition'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AnimationNodeTransition;
