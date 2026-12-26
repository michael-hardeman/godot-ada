--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Animation;
with Godot.AnimationLibrary;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.Tween;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.AnimationMixer;
with Godot.Virtuals.Node;

package body Godot.AnimationMixer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AnimationMixer.AnimationMixer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Add_Animation_Library_Bind : Runtime.Method_Cache;

   function Add_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Library : Godot.AnimationLibrary.AnimationLibrary'Class) return Godot.Global_Scope.Error is
      Library_Argument : aliased constant System.Address := Godot.Handle (Library);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Animation_Library_Bind, "AnimationMixer", "add_animation_library", 618909818,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Library_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Animation_Library;

   procedure Add_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Library : Godot.AnimationLibrary.AnimationLibrary'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Animation_Library (Self => Self, Name => Name,
        Library => Library);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "AnimationMixer.add_animation_library: " & Status_Of_Call'Image;
      end if;
   end Add_Animation_Library;

   Remove_Animation_Library_Bind : Runtime.Method_Cache;

   procedure Remove_Animation_Library (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Animation_Library_Bind, "AnimationMixer", "remove_animation_library", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Animation_Library;

   Rename_Animation_Library_Bind : Runtime.Method_Cache;

   procedure Rename_Animation_Library
     (Self    : Godot.AnimationMixer.AnimationMixer;
      Name    : Godot.StringName;
      Newname : Godot.StringName) is
   begin
      Runtime.Call (Rename_Animation_Library_Bind, "AnimationMixer", "rename_animation_library", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Newname.Value.Native'Address],
         System.Null_Address);
   end Rename_Animation_Library;

   Has_Animation_Library_Bind : Runtime.Method_Cache;

   function Has_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Animation_Library_Bind, "AnimationMixer", "has_animation_library", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Animation_Library;

   Get_Animation_Library_Bind : Runtime.Method_Cache;

   function Get_Animation_Library
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.AnimationLibrary.AnimationLibrary'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Animation_Library_Bind, "AnimationMixer", "get_animation_library", 147342321,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.AnimationLibrary.AnimationLibrary'Class (Runtime.Wrap (Result,
         Godot.AnimationLibrary.AnimationLibrary'Tag, Owned => True));
   end Get_Animation_Library;

   Get_Animation_Library_List_Bind : Runtime.Method_Cache;

   function Get_Animation_Library_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Animation_Library_List_Bind, "AnimationMixer", "get_animation_library_list", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animation_Library_List;

   Has_Animation_Bind : Runtime.Method_Cache;

   function Has_Animation (Self : Godot.AnimationMixer.AnimationMixer; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Animation_Bind, "AnimationMixer", "has_animation", 2619796661,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Animation;

   Get_Animation_Bind : Runtime.Method_Cache;

   function Get_Animation
     (Self : Godot.AnimationMixer.AnimationMixer;
      Name : Godot.StringName) return Godot.Animation.Animation'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Animation_Bind, "AnimationMixer", "get_animation", 2933122410,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.Animation.Animation'Class (Runtime.Wrap (Result, Godot.Animation.Animation'Tag, Owned => True));
   end Get_Animation;

   Get_Animation_List_Bind : Runtime.Method_Cache;

   function Get_Animation_List (Self : Godot.AnimationMixer.AnimationMixer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Animation_List_Bind, "AnimationMixer", "get_animation_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animation_List;

   Set_Active_Bind : Runtime.Method_Cache;

   procedure Set_Active (Self : Godot.AnimationMixer.AnimationMixer; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Active_Bind, "AnimationMixer", "set_active", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], System.Null_Address);
   end Set_Active;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.AnimationMixer.AnimationMixer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "AnimationMixer", "is_active", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

   Set_Deterministic_Bind : Runtime.Method_Cache;

   procedure Set_Deterministic (Self : Godot.AnimationMixer.AnimationMixer; Deterministic : Boolean) is
      Deterministic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deterministic);
   begin
      Runtime.Call (Set_Deterministic_Bind, "AnimationMixer", "set_deterministic", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Deterministic_Argument'Address], System.Null_Address);
   end Set_Deterministic;

   Is_Deterministic_Bind : Runtime.Method_Cache;

   function Is_Deterministic (Self : Godot.AnimationMixer.AnimationMixer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Deterministic_Bind, "AnimationMixer", "is_deterministic", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Deterministic;

   Set_Root_Node_Bind : Runtime.Method_Cache;

   procedure Set_Root_Node (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Node_Bind, "AnimationMixer", "set_root_node", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Root_Node;

   Get_Root_Node_Bind : Runtime.Method_Cache;

   function Get_Root_Node (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Node_Bind, "AnimationMixer", "get_root_node", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Node;

   Set_Callback_Mode_Process_Bind : Runtime.Method_Cache;

   procedure Set_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeProcess) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationMixer.AnimationCallbackModeProcess'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Callback_Mode_Process_Bind, "AnimationMixer", "set_callback_mode_process", 2153733086,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Callback_Mode_Process;

   Get_Callback_Mode_Process_Bind : Runtime.Method_Cache;

   function Get_Callback_Mode_Process
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeProcess is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Callback_Mode_Process_Bind, "AnimationMixer", "get_callback_mode_process", 1394468472,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationMixer.AnimationCallbackModeProcess'Enum_Val (Result);
   end Get_Callback_Mode_Process;

   Set_Callback_Mode_Method_Bind : Runtime.Method_Cache;

   procedure Set_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeMethod) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationMixer.AnimationCallbackModeMethod'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Callback_Mode_Method_Bind, "AnimationMixer", "set_callback_mode_method", 742218271,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Callback_Mode_Method;

   Get_Callback_Mode_Method_Bind : Runtime.Method_Cache;

   function Get_Callback_Mode_Method
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeMethod is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Callback_Mode_Method_Bind, "AnimationMixer", "get_callback_mode_method", 489449656,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationMixer.AnimationCallbackModeMethod'Enum_Val (Result);
   end Get_Callback_Mode_Method;

   Set_Callback_Mode_Discrete_Bind : Runtime.Method_Cache;

   procedure Set_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer;
      Mode : Godot.AnimationMixer.AnimationCallbackModeDiscrete) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AnimationMixer.AnimationCallbackModeDiscrete'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Callback_Mode_Discrete_Bind, "AnimationMixer", "set_callback_mode_discrete", 1998944670,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Callback_Mode_Discrete;

   Get_Callback_Mode_Discrete_Bind : Runtime.Method_Cache;

   function Get_Callback_Mode_Discrete
     (Self : Godot.AnimationMixer.AnimationMixer) return Godot.AnimationMixer.AnimationCallbackModeDiscrete is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Callback_Mode_Discrete_Bind, "AnimationMixer", "get_callback_mode_discrete", 3493168860,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.AnimationMixer.AnimationCallbackModeDiscrete'Enum_Val (Result);
   end Get_Callback_Mode_Discrete;

   Set_Audio_Max_Polyphony_Bind : Runtime.Method_Cache;

   procedure Set_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer; Max_Polyphony : Integer) is
      Max_Polyphony_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Polyphony);
   begin
      Runtime.Call (Set_Audio_Max_Polyphony_Bind, "AnimationMixer", "set_audio_max_polyphony", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Polyphony_Argument'Address], System.Null_Address);
   end Set_Audio_Max_Polyphony;

   Get_Audio_Max_Polyphony_Bind : Runtime.Method_Cache;

   function Get_Audio_Max_Polyphony (Self : Godot.AnimationMixer.AnimationMixer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Audio_Max_Polyphony_Bind, "AnimationMixer", "get_audio_max_polyphony", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Audio_Max_Polyphony;

   Set_Root_Motion_Track_Bind : Runtime.Method_Cache;

   procedure Set_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Motion_Track_Bind, "AnimationMixer", "set_root_motion_track", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Root_Motion_Track;

   Get_Root_Motion_Track_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Track (Self : Godot.AnimationMixer.AnimationMixer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Motion_Track_Bind, "AnimationMixer", "get_root_motion_track", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Motion_Track;

   Set_Root_Motion_Local_Bind : Runtime.Method_Cache;

   procedure Set_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Root_Motion_Local_Bind, "AnimationMixer", "set_root_motion_local", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Root_Motion_Local;

   Is_Root_Motion_Local_Bind : Runtime.Method_Cache;

   function Is_Root_Motion_Local (Self : Godot.AnimationMixer.AnimationMixer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Root_Motion_Local_Bind, "AnimationMixer", "is_root_motion_local", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Root_Motion_Local;

   Get_Root_Motion_Position_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Position (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Root_Motion_Position_Bind, "AnimationMixer", "get_root_motion_position", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Position;

   Get_Root_Motion_Rotation_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Rotation (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Root_Motion_Rotation_Bind, "AnimationMixer", "get_root_motion_rotation", 1222331677,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Rotation;

   Get_Root_Motion_Scale_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Scale (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Root_Motion_Scale_Bind, "AnimationMixer", "get_root_motion_scale", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Scale;

   Get_Root_Motion_Position_Accumulator_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Position_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Root_Motion_Position_Accumulator_Bind, "AnimationMixer",
         "get_root_motion_position_accumulator", 3360562783, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Position_Accumulator;

   Get_Root_Motion_Rotation_Accumulator_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Rotation_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Root_Motion_Rotation_Accumulator_Bind, "AnimationMixer",
         "get_root_motion_rotation_accumulator", 1222331677, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Rotation_Accumulator;

   Get_Root_Motion_Scale_Accumulator_Bind : Runtime.Method_Cache;

   function Get_Root_Motion_Scale_Accumulator (Self : Godot.AnimationMixer.AnimationMixer) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Root_Motion_Scale_Accumulator_Bind, "AnimationMixer", "get_root_motion_scale_accumulator",
         3360562783, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Root_Motion_Scale_Accumulator;

   Clear_Caches_Bind : Runtime.Method_Cache;

   procedure Clear_Caches (Self : Godot.AnimationMixer.AnimationMixer) is
   begin
      Runtime.Call (Clear_Caches_Bind, "AnimationMixer", "clear_caches", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Caches;

   Advance_Bind : Runtime.Method_Cache;

   procedure Advance (Self : Godot.AnimationMixer.AnimationMixer; Delta_Value : Long_Float) is
      Delta_Value_Argument : aliased constant Long_Float := Delta_Value;
   begin
      Runtime.Call (Advance_Bind, "AnimationMixer", "advance", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Delta_Value_Argument'Address], System.Null_Address);
   end Advance;

   Capture_Bind : Runtime.Method_Cache;

   procedure Capture
     (Self       : Godot.AnimationMixer.AnimationMixer;
      Name       : Godot.StringName;
      Duration   : Long_Float;
      Trans_Type : Godot.Tween.TransitionType;
      Ease_Type  : Godot.Tween.EaseType) is
      Duration_Argument : aliased constant Long_Float := Duration;
      Trans_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans_Type);
      Ease_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease_Type);
   begin
      Runtime.Call (Capture_Bind, "AnimationMixer", "capture", 1333632127, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Duration_Argument'Address, Trans_Type_Argument'Address,
         Ease_Type_Argument'Address], System.Null_Address);
   end Capture;

   procedure Capture
     (Self     : Godot.AnimationMixer.AnimationMixer;
      Name     : Godot.StringName;
      Duration : Long_Float) is
      Duration_Argument : aliased constant Long_Float := Duration;
      Trans_Type_Argument : aliased constant Interfaces.Integer_64 := 0;
      Ease_Type_Argument : aliased constant Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Capture_Bind, "AnimationMixer", "capture", 1333632127, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Duration_Argument'Address, Trans_Type_Argument'Address,
         Ease_Type_Argument'Address], System.Null_Address);
   end Capture;

   Set_Reset_On_Save_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Reset_On_Save_Enabled_Bind, "AnimationMixer", "set_reset_on_save_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Reset_On_Save_Enabled;

   Is_Reset_On_Save_Enabled_Bind : Runtime.Method_Cache;

   function Is_Reset_On_Save_Enabled (Self : Godot.AnimationMixer.AnimationMixer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Reset_On_Save_Enabled_Bind, "AnimationMixer", "is_reset_on_save_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Reset_On_Save_Enabled;

   Find_Animation_Bind : Runtime.Method_Cache;

   function Find_Animation
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName is
      Animation_Value_Argument : aliased constant System.Address := Godot.Handle (Animation_Value);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Find_Animation_Bind, "AnimationMixer", "find_animation", 1559484580,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Find_Animation;

   Find_Animation_Library_Bind : Runtime.Method_Cache;

   function Find_Animation_Library
     (Self            : Godot.AnimationMixer.AnimationMixer;
      Animation_Value : Godot.Animation.Animation'Class) return Godot.StringName is
      Animation_Value_Argument : aliased constant System.Address := Godot.Handle (Animation_Value);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Find_Animation_Library_Bind, "AnimationMixer", "find_animation_library", 1559484580,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Find_Animation_Library;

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
      Post_Process_Key_Value_Callback :
        access function
          (Self            : in out Extended;
           Animation_Value : Godot.Animation.Animation'Class;
           Track           : Integer;
           Value           : Godot.Variant;
           Object_Id       : Interfaces.Unsigned_64;
           Object_Sub_Idx  : Integer)
          return Godot.Variant := Post_Process_Key_Value;
      procedure Post_Process_Key_Value_Thunk
        is new Godot.Virtuals.AnimationMixer.Post_Process_Key_Value
          (Extended, Post_Process_Key_Value_Callback);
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
         Class := Registry.New_Class (Name, "AnimationMixer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Post_Process_Key_Value /= null then
            Registry.Add_Virtual (Class, "_post_process_key_value", Post_Process_Key_Value_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("AnimationMixer", Godot.AnimationMixer.AnimationMixer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.AnimationMixer;
