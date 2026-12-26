--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationNode;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeAnimation is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeAnimation.AnimationNodeAnimation do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeAnimation'Class is
   begin
      return AnimationNodeAnimation'Class (Runtime.Construct_Object ("AnimationNodeAnimation",
        AnimationNodeAnimation'Tag, Counted => True));
   end Create;

   Set_Animation_Bind : Runtime.Method_Cache;

   procedure Set_Animation (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation; Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Animation_Bind, "AnimationNodeAnimation", "set_animation", 3304788590, Godot.Handle (Self),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Animation;

   Get_Animation_Bind : Runtime.Method_Cache;

   function Get_Animation (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Animation_Bind, "AnimationNodeAnimation", "get_animation", 2002593661, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animation;

   Set_Play_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Play_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Mode : Godot.AnimationNodeAnimation.PlayMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.AnimationNodeAnimation.PlayMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Play_Mode_Bind, "AnimationNodeAnimation", "set_play_mode", 3347718873, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Play_Mode;

   Get_Play_Mode_Bind : Runtime.Method_Cache;

   function Get_Play_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.AnimationNodeAnimation.PlayMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Play_Mode_Bind, "AnimationNodeAnimation", "get_play_mode", 2061244637, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeAnimation.PlayMode'Enum_Val (Result);
   end Get_Play_Mode;

   Set_Advance_On_Start_Bind : Runtime.Method_Cache;

   procedure Set_Advance_On_Start
     (Self             : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Advance_On_Start : Boolean) is
      Advance_On_Start_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Advance_On_Start);
   begin
      Runtime.Call (Set_Advance_On_Start_Bind, "AnimationNodeAnimation", "set_advance_on_start", 2586408642,
         Godot.Handle (Self), [Advance_On_Start_Argument'Address], System.Null_Address);
   end Set_Advance_On_Start;

   Is_Advance_On_Start_Bind : Runtime.Method_Cache;

   function Is_Advance_On_Start (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Advance_On_Start_Bind, "AnimationNodeAnimation", "is_advance_on_start", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Advance_On_Start;

   Set_Use_Custom_Timeline_Bind : Runtime.Method_Cache;

   procedure Set_Use_Custom_Timeline
     (Self                : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Use_Custom_Timeline : Boolean) is
      Use_Custom_Timeline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Custom_Timeline);
   begin
      Runtime.Call (Set_Use_Custom_Timeline_Bind, "AnimationNodeAnimation", "set_use_custom_timeline", 2586408642,
         Godot.Handle (Self), [Use_Custom_Timeline_Argument'Address], System.Null_Address);
   end Set_Use_Custom_Timeline;

   Is_Using_Custom_Timeline_Bind : Runtime.Method_Cache;

   function Is_Using_Custom_Timeline (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Custom_Timeline_Bind, "AnimationNodeAnimation", "is_using_custom_timeline", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Custom_Timeline;

   Set_Timeline_Length_Bind : Runtime.Method_Cache;

   procedure Set_Timeline_Length
     (Self            : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Timeline_Length : Long_Float) is
      Timeline_Length_Argument : aliased constant Long_Float := Timeline_Length;
   begin
      Runtime.Call (Set_Timeline_Length_Bind, "AnimationNodeAnimation", "set_timeline_length", 373806689,
         Godot.Handle (Self), [Timeline_Length_Argument'Address], System.Null_Address);
   end Set_Timeline_Length;

   Get_Timeline_Length_Bind : Runtime.Method_Cache;

   function Get_Timeline_Length (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Timeline_Length_Bind, "AnimationNodeAnimation", "get_timeline_length", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Timeline_Length;

   Set_Stretch_Time_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Stretch_Time_Scale
     (Self               : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Stretch_Time_Scale : Boolean) is
      Stretch_Time_Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Stretch_Time_Scale);
   begin
      Runtime.Call (Set_Stretch_Time_Scale_Bind, "AnimationNodeAnimation", "set_stretch_time_scale", 2586408642,
         Godot.Handle (Self), [Stretch_Time_Scale_Argument'Address], System.Null_Address);
   end Set_Stretch_Time_Scale;

   Is_Stretching_Time_Scale_Bind : Runtime.Method_Cache;

   function Is_Stretching_Time_Scale (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Stretching_Time_Scale_Bind, "AnimationNodeAnimation", "is_stretching_time_scale", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Stretching_Time_Scale;

   Set_Start_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Start_Offset (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation; Start_Offset : Long_Float) is
      Start_Offset_Argument : aliased constant Long_Float := Start_Offset;
   begin
      Runtime.Call (Set_Start_Offset_Bind, "AnimationNodeAnimation", "set_start_offset", 373806689,
         Godot.Handle (Self), [Start_Offset_Argument'Address], System.Null_Address);
   end Set_Start_Offset;

   Get_Start_Offset_Bind : Runtime.Method_Cache;

   function Get_Start_Offset (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Start_Offset_Bind, "AnimationNodeAnimation", "get_start_offset", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Start_Offset;

   Set_Loop_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Loop_Mode
     (Self      : Godot.AnimationNodeAnimation.AnimationNodeAnimation;
      Loop_Mode : Godot.Animation.LoopMode) is
      Loop_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.LoopMode'Enum_Rep (Loop_Mode);
   begin
      Runtime.Call (Set_Loop_Mode_Bind, "AnimationNodeAnimation", "set_loop_mode", 3155355575, Godot.Handle (Self),
         [Loop_Mode_Argument'Address], System.Null_Address);
   end Set_Loop_Mode;

   Get_Loop_Mode_Bind : Runtime.Method_Cache;

   function Get_Loop_Mode
     (Self : Godot.AnimationNodeAnimation.AnimationNodeAnimation) return Godot.Animation.LoopMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_Mode_Bind, "AnimationNodeAnimation", "get_loop_mode", 1988889481, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Animation.LoopMode'Enum_Val (Result);
   end Get_Loop_Mode;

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
         Class := Registry.New_Class (Name, "AnimationNodeAnimation", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("AnimationNodeAnimation", Godot.AnimationNodeAnimation.AnimationNodeAnimation'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.AnimationNodeAnimation;
