--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Animation is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Animation.Animation do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Animation'Class is
   begin
      return Animation'Class (Runtime.Construct_Object ("Animation", Animation'Tag));
   end Create;

   Add_Track_Bind : Runtime.Method_Cache;

   function Add_Track
     (Self        : Godot.Animation.Animation;
      Type_Value  : Godot.Animation.TrackType;
      At_Position : Integer := -1) return Integer is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.TrackType'Enum_Rep (Type_Value);
      At_Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (At_Position);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Track_Bind, "Animation", "add_track", 3843682357, Runtime.Not_Null (Godot.Handle (Self)),
         [Type_Value_Argument'Address, At_Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Track;

   Remove_Track_Bind : Runtime.Method_Cache;

   procedure Remove_Track (Self : Godot.Animation.Animation; Track_Idx : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
   begin
      Runtime.Call (Remove_Track_Bind, "Animation", "remove_track", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], System.Null_Address);
   end Remove_Track;

   Get_Track_Count_Bind : Runtime.Method_Cache;

   function Get_Track_Count (Self : Godot.Animation.Animation) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Track_Count_Bind, "Animation", "get_track_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Track_Count;

   Track_Get_Type_Bind : Runtime.Method_Cache;

   function Track_Get_Type (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.Animation.TrackType is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Track_Get_Type_Bind, "Animation", "track_get_type", 3445944217,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Godot.Animation.TrackType'Enum_Val (Result);
   end Track_Get_Type;

   Track_Get_Path_Bind : Runtime.Method_Cache;

   function Track_Get_Path (Self : Godot.Animation.Animation; Track_Idx : Integer) return Godot.NodePath is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Track_Get_Path_Bind, "Animation", "track_get_path", 408788394,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Track_Get_Path;

   Track_Set_Path_Bind : Runtime.Method_Cache;

   procedure Track_Set_Path
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Path      : Godot.NodePath) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
   begin
      Runtime.Call (Track_Set_Path_Bind, "Animation", "track_set_path", 2761262315,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Path.Value.Native'Address],
         System.Null_Address);
   end Track_Set_Path;

   Find_Track_Bind : Runtime.Method_Cache;

   function Find_Track
     (Self       : Godot.Animation.Animation;
      Path       : Godot.NodePath;
      Type_Value : Godot.Animation.TrackType) return Integer is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.TrackType'Enum_Rep (Type_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Track_Bind, "Animation", "find_track", 245376003, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Type_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Find_Track;

   Track_Move_Up_Bind : Runtime.Method_Cache;

   procedure Track_Move_Up (Self : Godot.Animation.Animation; Track_Idx : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
   begin
      Runtime.Call (Track_Move_Up_Bind, "Animation", "track_move_up", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], System.Null_Address);
   end Track_Move_Up;

   Track_Move_Down_Bind : Runtime.Method_Cache;

   procedure Track_Move_Down (Self : Godot.Animation.Animation; Track_Idx : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
   begin
      Runtime.Call (Track_Move_Down_Bind, "Animation", "track_move_down", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], System.Null_Address);
   end Track_Move_Down;

   Track_Move_To_Bind : Runtime.Method_Cache;

   procedure Track_Move_To
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      To_Idx    : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      To_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Idx);
   begin
      Runtime.Call (Track_Move_To_Bind, "Animation", "track_move_to", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, To_Idx_Argument'Address],
         System.Null_Address);
   end Track_Move_To;

   Track_Swap_Bind : Runtime.Method_Cache;

   procedure Track_Swap
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      With_Idx  : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      With_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (With_Idx);
   begin
      Runtime.Call (Track_Swap_Bind, "Animation", "track_swap", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Track_Idx_Argument'Address, With_Idx_Argument'Address], System.Null_Address);
   end Track_Swap;

   Track_Set_Imported_Bind : Runtime.Method_Cache;

   procedure Track_Set_Imported
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Imported  : Boolean) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Imported_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Imported);
   begin
      Runtime.Call (Track_Set_Imported_Bind, "Animation", "track_set_imported", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Imported_Argument'Address],
         System.Null_Address);
   end Track_Set_Imported;

   Track_Is_Imported_Bind : Runtime.Method_Cache;

   function Track_Is_Imported (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Track_Is_Imported_Bind, "Animation", "track_is_imported", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Track_Is_Imported;

   Track_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Track_Set_Enabled
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enabled   : Boolean) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Track_Set_Enabled_Bind, "Animation", "track_set_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Track_Set_Enabled;

   Track_Is_Enabled_Bind : Runtime.Method_Cache;

   function Track_Is_Enabled (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Track_Is_Enabled_Bind, "Animation", "track_is_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Track_Is_Enabled;

   Position_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Position_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Position  : Godot.Vector3) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Position_Argument : aliased constant Godot.Vector3 := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Position_Track_Insert_Key_Bind, "Animation", "position_track_insert_key", 2540608232,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Position_Track_Insert_Key;

   Rotation_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Rotation_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Rotation  : Godot.Quaternion) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Rotation_Argument : aliased constant Godot.Quaternion := Rotation;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rotation_Track_Insert_Key_Bind, "Animation", "rotation_track_insert_key", 4165004800,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Rotation_Argument'Address], Result'Address);
      return Integer (Result);
   end Rotation_Track_Insert_Key;

   Scale_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Scale_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Scale     : Godot.Vector3) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Scale_Track_Insert_Key_Bind, "Animation", "scale_track_insert_key", 2540608232,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Scale_Argument'Address], Result'Address);
      return Integer (Result);
   end Scale_Track_Insert_Key;

   Blend_Shape_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Blend_Shape_Track_Insert_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Amount    : Float) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Blend_Shape_Track_Insert_Key_Bind, "Animation", "blend_shape_track_insert_key", 1534913637,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Amount_Argument'Address], Result'Address);
      return Integer (Result);
   end Blend_Shape_Track_Insert_Key;

   Position_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Position_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3 is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Position_Track_Interpolate_Bind, "Animation", "position_track_interpolate", 3530011197,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Sec_Argument'Address,
         Backward_Argument'Address], Result'Address);
      return Result;
   end Position_Track_Interpolate;

   Rotation_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Rotation_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Quaternion is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Rotation_Track_Interpolate_Bind, "Animation", "rotation_track_interpolate", 2915876792,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Sec_Argument'Address,
         Backward_Argument'Address], Result'Address);
      return Result;
   end Rotation_Track_Interpolate;

   Scale_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Scale_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Vector3 is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Scale_Track_Interpolate_Bind, "Animation", "scale_track_interpolate", 3530011197,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Sec_Argument'Address,
         Backward_Argument'Address], Result'Address);
      return Result;
   end Scale_Track_Interpolate;

   Blend_Shape_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Blend_Shape_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Blend_Shape_Track_Interpolate_Bind, "Animation", "blend_shape_track_interpolate", 2482365182,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Sec_Argument'Address,
         Backward_Argument'Address], Result'Address);
      return Float (Result);
   end Blend_Shape_Track_Interpolate;

   Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Key        : Godot.Variant;
      Transition : Float := 1.0) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Transition_Argument : aliased constant Long_Float := Long_Float (Transition);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Track_Insert_Key_Bind, "Animation", "track_insert_key", 808952278,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Key.Value.Native'Address, Transition_Argument'Address], Result'Address);
      return Integer (Result);
   end Track_Insert_Key;

   Track_Remove_Key_Bind : Runtime.Method_Cache;

   procedure Track_Remove_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
   begin
      Runtime.Call (Track_Remove_Key_Bind, "Animation", "track_remove_key", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         System.Null_Address);
   end Track_Remove_Key;

   Track_Remove_Key_At_Time_Bind : Runtime.Method_Cache;

   procedure Track_Remove_Key_At_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Track_Remove_Key_At_Time_Bind, "Animation", "track_remove_key_at_time", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address],
         System.Null_Address);
   end Track_Remove_Key_At_Time;

   Track_Set_Key_Value_Bind : Runtime.Method_Cache;

   procedure Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key       : Integer;
      Value     : Godot.Variant) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key);
   begin
      Runtime.Call (Track_Set_Key_Value_Bind, "Animation", "track_set_key_value", 2060538656,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Argument'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Track_Set_Key_Value;

   Track_Set_Key_Transition_Bind : Runtime.Method_Cache;

   procedure Track_Set_Key_Transition
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Key_Idx    : Integer;
      Transition : Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Transition_Argument : aliased constant Long_Float := Long_Float (Transition);
   begin
      Runtime.Call (Track_Set_Key_Transition_Bind, "Animation", "track_set_key_transition", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Transition_Argument'Address], System.Null_Address);
   end Track_Set_Key_Transition;

   Track_Set_Key_Time_Bind : Runtime.Method_Cache;

   procedure Track_Set_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Time      : Long_Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Track_Set_Key_Time_Bind, "Animation", "track_set_key_time", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Time_Argument'Address], System.Null_Address);
   end Track_Set_Key_Time;

   Track_Get_Key_Transition_Bind : Runtime.Method_Cache;

   function Track_Get_Key_Transition
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Track_Get_Key_Transition_Bind, "Animation", "track_get_key_transition", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Track_Get_Key_Transition;

   Track_Get_Key_Count_Bind : Runtime.Method_Cache;

   function Track_Get_Key_Count (Self : Godot.Animation.Animation; Track_Idx : Integer) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Track_Get_Key_Count_Bind, "Animation", "track_get_key_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Track_Get_Key_Count;

   Track_Get_Key_Value_Bind : Runtime.Method_Cache;

   function Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Variant is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Track_Get_Key_Value_Bind, "Animation", "track_get_key_value", 678354945,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Track_Get_Key_Value;

   Track_Get_Key_Time_Bind : Runtime.Method_Cache;

   function Track_Get_Key_Time
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Long_Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Track_Get_Key_Time_Bind, "Animation", "track_get_key_time", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Result;
   end Track_Get_Key_Time;

   Track_Find_Key_Bind : Runtime.Method_Cache;

   function Track_Find_Key
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float;
      Find_Mode : Godot.Animation.FindMode := Godot.Animation.FIND_MODE_NEAREST;
      Limit     : Boolean := False;
      Backward  : Boolean := False) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Find_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.FindMode'Enum_Rep (Find_Mode);
      Limit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Limit);
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Track_Find_Key_Bind, "Animation", "track_find_key", 4230953007,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Find_Mode_Argument'Address, Limit_Argument'Address, Backward_Argument'Address], Result'Address);
      return Integer (Result);
   end Track_Find_Key;

   Track_Set_Interpolation_Type_Bind : Runtime.Method_Cache;

   procedure Track_Set_Interpolation_Type
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Godot.Animation.InterpolationType) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Interpolation_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Animation.InterpolationType'Enum_Rep (Interpolation);
   begin
      Runtime.Call (Track_Set_Interpolation_Type_Bind, "Animation", "track_set_interpolation_type", 4112932513,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Interpolation_Argument'Address],
         System.Null_Address);
   end Track_Set_Interpolation_Type;

   Track_Get_Interpolation_Type_Bind : Runtime.Method_Cache;

   function Track_Get_Interpolation_Type
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.InterpolationType is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Track_Get_Interpolation_Type_Bind, "Animation", "track_get_interpolation_type", 1530756894,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Godot.Animation.InterpolationType'Enum_Val (Result);
   end Track_Get_Interpolation_Type;

   Track_Set_Interpolation_Loop_Wrap_Bind : Runtime.Method_Cache;

   procedure Track_Set_Interpolation_Loop_Wrap
     (Self          : Godot.Animation.Animation;
      Track_Idx     : Integer;
      Interpolation : Boolean) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Interpolation_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interpolation);
   begin
      Runtime.Call (Track_Set_Interpolation_Loop_Wrap_Bind, "Animation", "track_set_interpolation_loop_wrap",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address,
         Interpolation_Argument'Address], System.Null_Address);
   end Track_Set_Interpolation_Loop_Wrap;

   Track_Get_Interpolation_Loop_Wrap_Bind : Runtime.Method_Cache;

   function Track_Get_Interpolation_Loop_Wrap (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Track_Get_Interpolation_Loop_Wrap_Bind, "Animation", "track_get_interpolation_loop_wrap",
         1116898809, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Track_Get_Interpolation_Loop_Wrap;

   Track_Is_Compressed_Bind : Runtime.Method_Cache;

   function Track_Is_Compressed (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Track_Is_Compressed_Bind, "Animation", "track_is_compressed", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Track_Is_Compressed;

   Value_Track_Set_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Value_Track_Set_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Mode      : Godot.Animation.UpdateMode) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.UpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Value_Track_Set_Update_Mode_Bind, "Animation", "value_track_set_update_mode", 2854058312,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Value_Track_Set_Update_Mode;

   Value_Track_Get_Update_Mode_Bind : Runtime.Method_Cache;

   function Value_Track_Get_Update_Mode
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer) return Godot.Animation.UpdateMode is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Value_Track_Get_Update_Mode_Bind, "Animation", "value_track_get_update_mode", 1440326473,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Godot.Animation.UpdateMode'Enum_Val (Result);
   end Value_Track_Get_Update_Mode;

   Value_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Value_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time_Sec  : Long_Float;
      Backward  : Boolean := False) return Godot.Variant is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
      Backward_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Backward);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Value_Track_Interpolate_Bind, "Animation", "value_track_interpolate", 747269075,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Sec_Argument'Address,
         Backward_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Value_Track_Interpolate;

   Method_Track_Get_Name_Bind : Runtime.Method_Cache;

   function Method_Track_Get_Name
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Method_Track_Get_Name_Bind, "Animation", "method_track_get_name", 351665558,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Method_Track_Get_Name;

   Method_Track_Get_Params_Bind : Runtime.Method_Cache;

   function Method_Track_Get_Params
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.GArray is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Method_Track_Get_Params_Bind, "Animation", "method_track_get_params", 2345056839,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Method_Track_Get_Params;

   Bezier_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Bezier_Track_Insert_Key
     (Self       : Godot.Animation.Animation;
      Track_Idx  : Integer;
      Time       : Long_Float;
      Value      : Float;
      In_Handle  : Godot.Vector2 := Godot.Vector2'(0.0, 0.0);
      Out_Handle : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
      In_Handle_Argument : aliased constant Godot.Vector2 := In_Handle;
      Out_Handle_Argument : aliased constant Godot.Vector2 := Out_Handle;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Bezier_Track_Insert_Key_Bind, "Animation", "bezier_track_insert_key", 3656773645,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Value_Argument'Address, In_Handle_Argument'Address, Out_Handle_Argument'Address], Result'Address);
      return Integer (Result);
   end Bezier_Track_Insert_Key;

   Bezier_Track_Set_Key_Value_Bind : Runtime.Method_Cache;

   procedure Bezier_Track_Set_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Value     : Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Bezier_Track_Set_Key_Value_Bind, "Animation", "bezier_track_set_key_value", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Bezier_Track_Set_Key_Value;

   Bezier_Track_Set_Key_In_Handle_Bind : Runtime.Method_Cache;

   procedure Bezier_Track_Set_Key_In_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      In_Handle                 : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      In_Handle_Argument : aliased constant Godot.Vector2 := In_Handle;
      Balanced_Value_Time_Ratio_Argument : aliased constant Long_Float := Long_Float (Balanced_Value_Time_Ratio);
   begin
      Runtime.Call (Bezier_Track_Set_Key_In_Handle_Bind, "Animation", "bezier_track_set_key_in_handle", 1719223284,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         In_Handle_Argument'Address, Balanced_Value_Time_Ratio_Argument'Address], System.Null_Address);
   end Bezier_Track_Set_Key_In_Handle;

   Bezier_Track_Set_Key_Out_Handle_Bind : Runtime.Method_Cache;

   procedure Bezier_Track_Set_Key_Out_Handle
     (Self                      : Godot.Animation.Animation;
      Track_Idx                 : Integer;
      Key_Idx                   : Integer;
      Out_Handle                : Godot.Vector2;
      Balanced_Value_Time_Ratio : Float := 1.0) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Out_Handle_Argument : aliased constant Godot.Vector2 := Out_Handle;
      Balanced_Value_Time_Ratio_Argument : aliased constant Long_Float := Long_Float (Balanced_Value_Time_Ratio);
   begin
      Runtime.Call (Bezier_Track_Set_Key_Out_Handle_Bind, "Animation", "bezier_track_set_key_out_handle", 1719223284,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Out_Handle_Argument'Address, Balanced_Value_Time_Ratio_Argument'Address], System.Null_Address);
   end Bezier_Track_Set_Key_Out_Handle;

   Bezier_Track_Get_Key_Value_Bind : Runtime.Method_Cache;

   function Bezier_Track_Get_Key_Value
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Bezier_Track_Get_Key_Value_Bind, "Animation", "bezier_track_get_key_value", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Bezier_Track_Get_Key_Value;

   Bezier_Track_Get_Key_In_Handle_Bind : Runtime.Method_Cache;

   function Bezier_Track_Get_Key_In_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2 is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Bezier_Track_Get_Key_In_Handle_Bind, "Animation", "bezier_track_get_key_in_handle", 3016396712,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Result;
   end Bezier_Track_Get_Key_In_Handle;

   Bezier_Track_Get_Key_Out_Handle_Bind : Runtime.Method_Cache;

   function Bezier_Track_Get_Key_Out_Handle
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Vector2 is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Bezier_Track_Get_Key_Out_Handle_Bind, "Animation", "bezier_track_get_key_out_handle", 3016396712,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Result;
   end Bezier_Track_Get_Key_Out_Handle;

   Bezier_Track_Interpolate_Bind : Runtime.Method_Cache;

   function Bezier_Track_Interpolate
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Time      : Long_Float) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Bezier_Track_Interpolate_Bind, "Animation", "bezier_track_interpolate", 1900462983,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address], Result'Address);
      return Float (Result);
   end Bezier_Track_Interpolate;

   Audio_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Audio_Track_Insert_Key
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      Time         : Long_Float;
      Stream       : Godot.Resource.Resource'Class;
      Start_Offset : Float := 0.0;
      End_Offset   : Float := 0.0) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Start_Offset_Argument : aliased constant Long_Float := Long_Float (Start_Offset);
      End_Offset_Argument : aliased constant Long_Float := Long_Float (End_Offset);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Audio_Track_Insert_Key_Bind, "Animation", "audio_track_insert_key", 4021027286,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Stream_Argument'Address, Start_Offset_Argument'Address, End_Offset_Argument'Address], Result'Address);
      return Integer (Result);
   end Audio_Track_Insert_Key;

   Audio_Track_Set_Key_Stream_Bind : Runtime.Method_Cache;

   procedure Audio_Track_Set_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Stream    : Godot.Resource.Resource'Class) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
   begin
      Runtime.Call (Audio_Track_Set_Key_Stream_Bind, "Animation", "audio_track_set_key_stream", 3886397084,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Stream_Argument'Address], System.Null_Address);
   end Audio_Track_Set_Key_Stream;

   Audio_Track_Set_Key_Start_Offset_Bind : Runtime.Method_Cache;

   procedure Audio_Track_Set_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Audio_Track_Set_Key_Start_Offset_Bind, "Animation", "audio_track_set_key_start_offset",
         3506521499, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Audio_Track_Set_Key_Start_Offset;

   Audio_Track_Set_Key_End_Offset_Bind : Runtime.Method_Cache;

   procedure Audio_Track_Set_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer;
      Offset    : Float) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Audio_Track_Set_Key_End_Offset_Bind, "Animation", "audio_track_set_key_end_offset", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Audio_Track_Set_Key_End_Offset;

   Audio_Track_Get_Key_Stream_Bind : Runtime.Method_Cache;

   function Audio_Track_Get_Key_Stream
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.Resource.Resource'Class is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Audio_Track_Get_Key_Stream_Bind, "Animation", "audio_track_get_key_stream", 635277205,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Audio_Track_Get_Key_Stream;

   Audio_Track_Get_Key_Start_Offset_Bind : Runtime.Method_Cache;

   function Audio_Track_Get_Key_Start_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Audio_Track_Get_Key_Start_Offset_Bind, "Animation", "audio_track_get_key_start_offset",
         3085491603, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Audio_Track_Get_Key_Start_Offset;

   Audio_Track_Get_Key_End_Offset_Bind : Runtime.Method_Cache;

   function Audio_Track_Get_Key_End_Offset
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Float is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Audio_Track_Get_Key_End_Offset_Bind, "Animation", "audio_track_get_key_end_offset", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result'Address);
      return Float (Result);
   end Audio_Track_Get_Key_End_Offset;

   Audio_Track_Set_Use_Blend_Bind : Runtime.Method_Cache;

   procedure Audio_Track_Set_Use_Blend
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Enable    : Boolean) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Audio_Track_Set_Use_Blend_Bind, "Animation", "audio_track_set_use_blend", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Audio_Track_Set_Use_Blend;

   Audio_Track_Is_Use_Blend_Bind : Runtime.Method_Cache;

   function Audio_Track_Is_Use_Blend (Self : Godot.Animation.Animation; Track_Idx : Integer) return Boolean is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Audio_Track_Is_Use_Blend_Bind, "Animation", "audio_track_is_use_blend", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Audio_Track_Is_Use_Blend;

   Animation_Track_Insert_Key_Bind : Runtime.Method_Cache;

   function Animation_Track_Insert_Key
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Time            : Long_Float;
      Animation_Value : Godot.StringName) return Integer is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Animation_Track_Insert_Key_Bind, "Animation", "animation_track_insert_key", 158676774,
         Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Time_Argument'Address,
         Animation_Value.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Animation_Track_Insert_Key;

   Animation_Track_Set_Key_Animation_Bind : Runtime.Method_Cache;

   procedure Animation_Track_Set_Key_Animation
     (Self            : Godot.Animation.Animation;
      Track_Idx       : Integer;
      Key_Idx         : Integer;
      Animation_Value : Godot.StringName) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
   begin
      Runtime.Call (Animation_Track_Set_Key_Animation_Bind, "Animation", "animation_track_set_key_animation",
         117615382, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address,
         Animation_Value.Value.Native'Address], System.Null_Address);
   end Animation_Track_Set_Key_Animation;

   Animation_Track_Get_Key_Animation_Bind : Runtime.Method_Cache;

   function Animation_Track_Get_Key_Animation
     (Self      : Godot.Animation.Animation;
      Track_Idx : Integer;
      Key_Idx   : Integer) return Godot.StringName is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      Key_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Key_Idx);
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Animation_Track_Get_Key_Animation_Bind, "Animation", "animation_track_get_key_animation",
         351665558, Runtime.Not_Null (Godot.Handle (Self)), [Track_Idx_Argument'Address, Key_Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Animation_Track_Get_Key_Animation;

   Add_Marker_Bind : Runtime.Method_Cache;

   procedure Add_Marker
     (Self : Godot.Animation.Animation;
      Name : Godot.StringName;
      Time : Long_Float) is
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Add_Marker_Bind, "Animation", "add_marker", 4135858297, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Time_Argument'Address], System.Null_Address);
   end Add_Marker;

   Remove_Marker_Bind : Runtime.Method_Cache;

   procedure Remove_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName) is
   begin
      Runtime.Call (Remove_Marker_Bind, "Animation", "remove_marker", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Remove_Marker;

   Has_Marker_Bind : Runtime.Method_Cache;

   function Has_Marker (Self : Godot.Animation.Animation; Name : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Marker_Bind, "Animation", "has_marker", 2619796661, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Marker;

   Get_Marker_At_Time_Bind : Runtime.Method_Cache;

   function Get_Marker_At_Time (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName is
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Marker_At_Time_Bind, "Animation", "get_marker_at_time", 4079494655,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Marker_At_Time;

   Get_Next_Marker_Bind : Runtime.Method_Cache;

   function Get_Next_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName is
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Next_Marker_Bind, "Animation", "get_next_marker", 4079494655,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Next_Marker;

   Get_Prev_Marker_Bind : Runtime.Method_Cache;

   function Get_Prev_Marker (Self : Godot.Animation.Animation; Time : Long_Float) return Godot.StringName is
      Time_Argument : aliased constant Long_Float := Time;
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Prev_Marker_Bind, "Animation", "get_prev_marker", 4079494655,
         Runtime.Not_Null (Godot.Handle (Self)), [Time_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Prev_Marker;

   Get_Marker_Time_Bind : Runtime.Method_Cache;

   function Get_Marker_Time (Self : Godot.Animation.Animation; Name : Godot.StringName) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Marker_Time_Bind, "Animation", "get_marker_time", 2349060816,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result;
   end Get_Marker_Time;

   Get_Marker_Names_Bind : Runtime.Method_Cache;

   function Get_Marker_Names (Self : Godot.Animation.Animation) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Marker_Names_Bind, "Animation", "get_marker_names", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Marker_Names;

   Get_Marker_Color_Bind : Runtime.Method_Cache;

   function Get_Marker_Color (Self : Godot.Animation.Animation; Name : Godot.StringName) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Marker_Color_Bind, "Animation", "get_marker_color", 3742943038,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Result;
   end Get_Marker_Color;

   Set_Marker_Color_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Color
     (Self        : Godot.Animation.Animation;
      Name        : Godot.StringName;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Marker_Color_Bind, "Animation", "set_marker_color", 4260178595,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Set_Marker_Color;

   Set_Length_Bind : Runtime.Method_Cache;

   procedure Set_Length (Self : Godot.Animation.Animation; Time_Sec : Long_Float) is
      Time_Sec_Argument : aliased constant Long_Float := Time_Sec;
   begin
      Runtime.Call (Set_Length_Bind, "Animation", "set_length", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Time_Sec_Argument'Address], System.Null_Address);
   end Set_Length;

   Get_Length_Bind : Runtime.Method_Cache;

   function Get_Length (Self : Godot.Animation.Animation) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Length_Bind, "Animation", "get_length", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Length;

   Set_Loop_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Loop_Mode (Self : Godot.Animation.Animation; Loop_Mode : Godot.Animation.LoopMode) is
      Loop_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Animation.LoopMode'Enum_Rep (Loop_Mode);
   begin
      Runtime.Call (Set_Loop_Mode_Bind, "Animation", "set_loop_mode", 3155355575,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_Mode_Argument'Address], System.Null_Address);
   end Set_Loop_Mode;

   Get_Loop_Mode_Bind : Runtime.Method_Cache;

   function Get_Loop_Mode (Self : Godot.Animation.Animation) return Godot.Animation.LoopMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Loop_Mode_Bind, "Animation", "get_loop_mode", 1988889481,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Animation.LoopMode'Enum_Val (Result);
   end Get_Loop_Mode;

   Set_Step_Bind : Runtime.Method_Cache;

   procedure Set_Step (Self : Godot.Animation.Animation; Size_Sec : Float) is
      Size_Sec_Argument : aliased constant Long_Float := Long_Float (Size_Sec);
   begin
      Runtime.Call (Set_Step_Bind, "Animation", "set_step", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Sec_Argument'Address], System.Null_Address);
   end Set_Step;

   Get_Step_Bind : Runtime.Method_Cache;

   function Get_Step (Self : Godot.Animation.Animation) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Step_Bind, "Animation", "get_step", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Step;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.Animation.Animation) is
   begin
      Runtime.Call (Clear_Bind, "Animation", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Copy_Track_Bind : Runtime.Method_Cache;

   procedure Copy_Track
     (Self         : Godot.Animation.Animation;
      Track_Idx    : Integer;
      To_Animation : Godot.Animation.Animation'Class) is
      Track_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Track_Idx);
      To_Animation_Argument : aliased constant System.Address := Godot.Handle (To_Animation);
   begin
      Runtime.Call (Copy_Track_Bind, "Animation", "copy_track", 148001024, Runtime.Not_Null (Godot.Handle (Self)),
         [Track_Idx_Argument'Address, To_Animation_Argument'Address], System.Null_Address);
   end Copy_Track;

   Optimize_Bind : Runtime.Method_Cache;

   procedure Optimize
     (Self                 : Godot.Animation.Animation;
      Allowed_Velocity_Err : Float := 0.01;
      Allowed_Angular_Err  : Float := 0.01;
      Precision            : Integer := 3) is
      Allowed_Velocity_Err_Argument : aliased constant Long_Float := Long_Float (Allowed_Velocity_Err);
      Allowed_Angular_Err_Argument : aliased constant Long_Float := Long_Float (Allowed_Angular_Err);
      Precision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Precision);
   begin
      Runtime.Call (Optimize_Bind, "Animation", "optimize", 3303583852, Runtime.Not_Null (Godot.Handle (Self)),
         [Allowed_Velocity_Err_Argument'Address, Allowed_Angular_Err_Argument'Address, Precision_Argument'Address],
         System.Null_Address);
   end Optimize;

   Compress_Bind : Runtime.Method_Cache;

   procedure Compress
     (Self            : Godot.Animation.Animation;
      Page_Size       : Interfaces.Unsigned_32 := 8192;
      Fps             : Interfaces.Unsigned_32 := 120;
      Split_Tolerance : Float := 4.0) is
      Page_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Page_Size);
      Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fps);
      Split_Tolerance_Argument : aliased constant Long_Float := Long_Float (Split_Tolerance);
   begin
      Runtime.Call (Compress_Bind, "Animation", "compress", 3608408117, Runtime.Not_Null (Godot.Handle (Self)),
         [Page_Size_Argument'Address, Fps_Argument'Address, Split_Tolerance_Argument'Address], System.Null_Address);
   end Compress;

   Is_Capture_Included_Bind : Runtime.Method_Cache;

   function Is_Capture_Included (Self : Godot.Animation.Animation) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Capture_Included_Bind, "Animation", "is_capture_included", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Capture_Included;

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
         Class := Registry.New_Class (Name, "Animation", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Animation", Godot.Animation.Animation'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Animation;
