--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.AnimationNodeStateMachineTransition is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AnimationNodeStateMachineTransition'Class is
   begin
      return AnimationNodeStateMachineTransition'Class (Runtime.Construct_Object
        ("AnimationNodeStateMachineTransition", AnimationNodeStateMachineTransition'Tag, Counted => True));
   end Create;

   Set_Switch_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.SwitchMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationNodeStateMachineTransition.SwitchMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Switch_Mode_Bind, "AnimationNodeStateMachineTransition", "set_switch_mode", 2074906633,
         Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_Switch_Mode;

   Get_Switch_Mode_Bind : Runtime.Method_Cache;

   function Get_Switch_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.SwitchMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Switch_Mode_Bind, "AnimationNodeStateMachineTransition", "get_switch_mode", 2138562085,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeStateMachineTransition.SwitchMode'Enum_Val (Result);
   end Get_Switch_Mode;

   Set_Advance_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Mode : Godot.AnimationNodeStateMachineTransition.AdvanceMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationNodeStateMachineTransition.AdvanceMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Advance_Mode_Bind, "AnimationNodeStateMachineTransition", "set_advance_mode", 1210869868,
         Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_Advance_Mode;

   Get_Advance_Mode_Bind : Runtime.Method_Cache;

   function Get_Advance_Mode
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.AnimationNodeStateMachineTransition.AdvanceMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Advance_Mode_Bind, "AnimationNodeStateMachineTransition", "get_advance_mode", 61101689,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationNodeStateMachineTransition.AdvanceMode'Enum_Val (Result);
   end Get_Advance_Mode;

   Set_Advance_Condition_Bind : Runtime.Method_Cache;

   procedure Set_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Advance_Condition_Bind, "AnimationNodeStateMachineTransition", "set_advance_condition",
         3304788590, Godot.Handle (Self), [Name.Value.Native'Address], System.Null_Address);
   end Set_Advance_Condition;

   Get_Advance_Condition_Bind : Runtime.Method_Cache;

   function Get_Advance_Condition
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Advance_Condition_Bind, "AnimationNodeStateMachineTransition", "get_advance_condition",
         2002593661, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Advance_Condition;

   Set_Xfade_Time_Bind : Runtime.Method_Cache;

   procedure Set_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Secs : Float) is
      Secs_Argument : aliased constant Long_Float := Long_Float (Secs);
   begin
      Runtime.Call (Set_Xfade_Time_Bind, "AnimationNodeStateMachineTransition", "set_xfade_time", 373806689,
         Godot.Handle (Self), [Secs_Argument'Address], System.Null_Address);
   end Set_Xfade_Time;

   Get_Xfade_Time_Bind : Runtime.Method_Cache;

   function Get_Xfade_Time
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Xfade_Time_Bind, "AnimationNodeStateMachineTransition", "get_xfade_time", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Xfade_Time;

   Set_Xfade_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Xfade_Curve
     (Self        : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Xfade_Curve_Bind, "AnimationNodeStateMachineTransition", "set_xfade_curve", 270443179,
         Godot.Handle (Self), [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Xfade_Curve;

   Get_Xfade_Curve_Bind : Runtime.Method_Cache;

   function Get_Xfade_Curve
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition)
     return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Xfade_Curve_Bind, "AnimationNodeStateMachineTransition", "get_xfade_curve", 2460114913,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Xfade_Curve;

   Set_Break_Loop_At_End_Bind : Runtime.Method_Cache;

   procedure Set_Break_Loop_At_End
     (Self   : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Break_Loop_At_End_Bind, "AnimationNodeStateMachineTransition", "set_break_loop_at_end",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Break_Loop_At_End;

   Is_Loop_Broken_At_End_Bind : Runtime.Method_Cache;

   function Is_Loop_Broken_At_End
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Loop_Broken_At_End_Bind, "AnimationNodeStateMachineTransition", "is_loop_broken_at_end",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Loop_Broken_At_End;

   Set_Reset_Bind : Runtime.Method_Cache;

   procedure Set_Reset
     (Self  : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Reset : Boolean) is
      Reset_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Reset);
   begin
      Runtime.Call (Set_Reset_Bind, "AnimationNodeStateMachineTransition", "set_reset", 2586408642,
         Godot.Handle (Self), [Reset_Argument'Address], System.Null_Address);
   end Set_Reset;

   Is_Reset_Bind : Runtime.Method_Cache;

   function Is_Reset
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Reset_Bind, "AnimationNodeStateMachineTransition", "is_reset", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Reset;

   Set_Priority_Bind : Runtime.Method_Cache;

   procedure Set_Priority
     (Self     : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Priority : Integer) is
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Set_Priority_Bind, "AnimationNodeStateMachineTransition", "set_priority", 1286410249,
         Godot.Handle (Self), [Priority_Argument'Address], System.Null_Address);
   end Set_Priority;

   Get_Priority_Bind : Runtime.Method_Cache;

   function Get_Priority
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Priority_Bind, "AnimationNodeStateMachineTransition", "get_priority", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Priority;

   Set_Advance_Expression_Bind : Runtime.Method_Cache;

   procedure Set_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition;
      Text : Godot.GString) is
   begin
      Runtime.Call (Set_Advance_Expression_Bind, "AnimationNodeStateMachineTransition", "set_advance_expression",
         83702148, Godot.Handle (Self), [Text.Value.Native'Address], System.Null_Address);
   end Set_Advance_Expression;

   Get_Advance_Expression_Bind : Runtime.Method_Cache;

   function Get_Advance_Expression
     (Self : Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Advance_Expression_Bind, "AnimationNodeStateMachineTransition", "get_advance_expression",
         201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Advance_Expression;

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
         Class := Registry.New_Class (Name, "AnimationNodeStateMachineTransition", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AnimationNodeStateMachineTransition",
        Godot.AnimationNodeStateMachineTransition.AnimationNodeStateMachineTransition'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.AnimationNodeStateMachineTransition;
