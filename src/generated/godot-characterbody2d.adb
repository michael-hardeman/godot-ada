--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.KinematicCollision2D;
with Godot.Runtime;
with Godot.Viewport;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.CollisionObject2D;
with Godot.Virtuals.Node;

package body Godot.CharacterBody2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CharacterBody2D.CharacterBody2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CharacterBody2D'Class is
   begin
      return CharacterBody2D'Class (Runtime.Construct_Object ("CharacterBody2D", CharacterBody2D'Tag));
   end Create;

   Move_And_Slide_Bind : Runtime.Method_Cache;

   function Move_And_Slide (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Move_And_Slide_Bind, "CharacterBody2D", "move_and_slide", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Move_And_Slide;

   Apply_Floor_Snap_Bind : Runtime.Method_Cache;

   procedure Apply_Floor_Snap (Self : Godot.CharacterBody2D.CharacterBody2D) is
   begin
      Runtime.Call (Apply_Floor_Snap_Bind, "CharacterBody2D", "apply_floor_snap", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Apply_Floor_Snap;

   Set_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D; Velocity : Godot.Vector2) is
      Velocity_Argument : aliased constant Godot.Vector2 := Velocity;
   begin
      Runtime.Call (Set_Velocity_Bind, "CharacterBody2D", "set_velocity", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Velocity_Argument'Address], System.Null_Address);
   end Set_Velocity;

   Get_Velocity_Bind : Runtime.Method_Cache;

   function Get_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Velocity_Bind, "CharacterBody2D", "get_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Velocity;

   Set_Safe_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D; Margin : Float) is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Set_Safe_Margin_Bind, "CharacterBody2D", "set_safe_margin", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Margin_Argument'Address], System.Null_Address);
   end Set_Safe_Margin;

   Get_Safe_Margin_Bind : Runtime.Method_Cache;

   function Get_Safe_Margin (Self : Godot.CharacterBody2D.CharacterBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Safe_Margin_Bind, "CharacterBody2D", "get_safe_margin", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Safe_Margin;

   Is_Floor_Stop_On_Slope_Enabled_Bind : Runtime.Method_Cache;

   function Is_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Floor_Stop_On_Slope_Enabled_Bind, "CharacterBody2D", "is_floor_stop_on_slope_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Floor_Stop_On_Slope_Enabled;

   Set_Floor_Stop_On_Slope_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Floor_Stop_On_Slope_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Floor_Stop_On_Slope_Enabled_Bind, "CharacterBody2D", "set_floor_stop_on_slope_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Floor_Stop_On_Slope_Enabled;

   Set_Floor_Constant_Speed_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Floor_Constant_Speed_Enabled_Bind, "CharacterBody2D", "set_floor_constant_speed_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Floor_Constant_Speed_Enabled;

   Is_Floor_Constant_Speed_Enabled_Bind : Runtime.Method_Cache;

   function Is_Floor_Constant_Speed_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Floor_Constant_Speed_Enabled_Bind, "CharacterBody2D", "is_floor_constant_speed_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Floor_Constant_Speed_Enabled;

   Set_Floor_Block_On_Wall_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Floor_Block_On_Wall_Enabled_Bind, "CharacterBody2D", "set_floor_block_on_wall_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Floor_Block_On_Wall_Enabled;

   Is_Floor_Block_On_Wall_Enabled_Bind : Runtime.Method_Cache;

   function Is_Floor_Block_On_Wall_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Floor_Block_On_Wall_Enabled_Bind, "CharacterBody2D", "is_floor_block_on_wall_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Floor_Block_On_Wall_Enabled;

   Set_Slide_On_Ceiling_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Slide_On_Ceiling_Enabled_Bind, "CharacterBody2D", "set_slide_on_ceiling_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Slide_On_Ceiling_Enabled;

   Is_Slide_On_Ceiling_Enabled_Bind : Runtime.Method_Cache;

   function Is_Slide_On_Ceiling_Enabled (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Slide_On_Ceiling_Enabled_Bind, "CharacterBody2D", "is_slide_on_ceiling_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Slide_On_Ceiling_Enabled;

   Set_Platform_Floor_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Platform_Floor_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32) is
      Exclude_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Exclude_Layer);
   begin
      Runtime.Call (Set_Platform_Floor_Layers_Bind, "CharacterBody2D", "set_platform_floor_layers", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Exclude_Layer_Argument'Address], System.Null_Address);
   end Set_Platform_Floor_Layers;

   Get_Platform_Floor_Layers_Bind : Runtime.Method_Cache;

   function Get_Platform_Floor_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Platform_Floor_Layers_Bind, "CharacterBody2D", "get_platform_floor_layers", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Platform_Floor_Layers;

   Set_Platform_Wall_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Platform_Wall_Layers
     (Self          : Godot.CharacterBody2D.CharacterBody2D;
      Exclude_Layer : Interfaces.Unsigned_32) is
      Exclude_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Exclude_Layer);
   begin
      Runtime.Call (Set_Platform_Wall_Layers_Bind, "CharacterBody2D", "set_platform_wall_layers", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Exclude_Layer_Argument'Address], System.Null_Address);
   end Set_Platform_Wall_Layers;

   Get_Platform_Wall_Layers_Bind : Runtime.Method_Cache;

   function Get_Platform_Wall_Layers (Self : Godot.CharacterBody2D.CharacterBody2D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Platform_Wall_Layers_Bind, "CharacterBody2D", "get_platform_wall_layers", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Platform_Wall_Layers;

   Get_Max_Slides_Bind : Runtime.Method_Cache;

   function Get_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Slides_Bind, "CharacterBody2D", "get_max_slides", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Slides;

   Set_Max_Slides_Bind : Runtime.Method_Cache;

   procedure Set_Max_Slides (Self : Godot.CharacterBody2D.CharacterBody2D; Max_Slides : Integer) is
      Max_Slides_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Slides);
   begin
      Runtime.Call (Set_Max_Slides_Bind, "CharacterBody2D", "set_max_slides", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Slides_Argument'Address], System.Null_Address);
   end Set_Max_Slides;

   Get_Floor_Max_Angle_Bind : Runtime.Method_Cache;

   function Get_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Floor_Max_Angle_Bind, "CharacterBody2D", "get_floor_max_angle", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Floor_Max_Angle;

   Set_Floor_Max_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Floor_Max_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float) is
      Radians_Argument : aliased constant Long_Float := Long_Float (Radians);
   begin
      Runtime.Call (Set_Floor_Max_Angle_Bind, "CharacterBody2D", "set_floor_max_angle", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radians_Argument'Address], System.Null_Address);
   end Set_Floor_Max_Angle;

   Get_Floor_Snap_Length_Bind : Runtime.Method_Cache;

   function Get_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Floor_Snap_Length_Bind, "CharacterBody2D", "get_floor_snap_length", 191475506,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Floor_Snap_Length;

   Set_Floor_Snap_Length_Bind : Runtime.Method_Cache;

   procedure Set_Floor_Snap_Length (Self : Godot.CharacterBody2D.CharacterBody2D; Floor_Snap_Length : Float) is
      Floor_Snap_Length_Argument : aliased constant Long_Float := Long_Float (Floor_Snap_Length);
   begin
      Runtime.Call (Set_Floor_Snap_Length_Bind, "CharacterBody2D", "set_floor_snap_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Floor_Snap_Length_Argument'Address], System.Null_Address);
   end Set_Floor_Snap_Length;

   Get_Wall_Min_Slide_Angle_Bind : Runtime.Method_Cache;

   function Get_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Wall_Min_Slide_Angle_Bind, "CharacterBody2D", "get_wall_min_slide_angle", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Wall_Min_Slide_Angle;

   Set_Wall_Min_Slide_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Wall_Min_Slide_Angle (Self : Godot.CharacterBody2D.CharacterBody2D; Radians : Float) is
      Radians_Argument : aliased constant Long_Float := Long_Float (Radians);
   begin
      Runtime.Call (Set_Wall_Min_Slide_Angle_Bind, "CharacterBody2D", "set_wall_min_slide_angle", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radians_Argument'Address], System.Null_Address);
   end Set_Wall_Min_Slide_Angle;

   Get_Up_Direction_Bind : Runtime.Method_Cache;

   function Get_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Up_Direction_Bind, "CharacterBody2D", "get_up_direction", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Up_Direction;

   Set_Up_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Up_Direction (Self : Godot.CharacterBody2D.CharacterBody2D; Up_Direction : Godot.Vector2) is
      Up_Direction_Argument : aliased constant Godot.Vector2 := Up_Direction;
   begin
      Runtime.Call (Set_Up_Direction_Bind, "CharacterBody2D", "set_up_direction", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Up_Direction_Argument'Address], System.Null_Address);
   end Set_Up_Direction;

   Set_Motion_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D; Mode : Godot.CharacterBody2D.MotionMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.CharacterBody2D.MotionMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Motion_Mode_Bind, "CharacterBody2D", "set_motion_mode", 1224392233,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Motion_Mode;

   Get_Motion_Mode_Bind : Runtime.Method_Cache;

   function Get_Motion_Mode (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.MotionMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Motion_Mode_Bind, "CharacterBody2D", "get_motion_mode", 1160151236,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CharacterBody2D.MotionMode'Enum_Val (Result);
   end Get_Motion_Mode;

   Set_Platform_On_Leave_Bind : Runtime.Method_Cache;

   procedure Set_Platform_On_Leave
     (Self                    : Godot.CharacterBody2D.CharacterBody2D;
      On_Leave_Apply_Velocity : Godot.CharacterBody2D.PlatformOnLeave) is
      On_Leave_Apply_Velocity_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CharacterBody2D.PlatformOnLeave'Enum_Rep (On_Leave_Apply_Velocity);
   begin
      Runtime.Call (Set_Platform_On_Leave_Bind, "CharacterBody2D", "set_platform_on_leave", 2423324375,
         Runtime.Not_Null (Godot.Handle (Self)), [On_Leave_Apply_Velocity_Argument'Address], System.Null_Address);
   end Set_Platform_On_Leave;

   Get_Platform_On_Leave_Bind : Runtime.Method_Cache;

   function Get_Platform_On_Leave
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.CharacterBody2D.PlatformOnLeave is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Platform_On_Leave_Bind, "CharacterBody2D", "get_platform_on_leave", 4054324341,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CharacterBody2D.PlatformOnLeave'Enum_Val (Result);
   end Get_Platform_On_Leave;

   Is_On_Floor_Bind : Runtime.Method_Cache;

   function Is_On_Floor (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Floor_Bind, "CharacterBody2D", "is_on_floor", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Floor;

   Is_On_Floor_Only_Bind : Runtime.Method_Cache;

   function Is_On_Floor_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Floor_Only_Bind, "CharacterBody2D", "is_on_floor_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Floor_Only;

   Is_On_Ceiling_Bind : Runtime.Method_Cache;

   function Is_On_Ceiling (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Ceiling_Bind, "CharacterBody2D", "is_on_ceiling", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Ceiling;

   Is_On_Ceiling_Only_Bind : Runtime.Method_Cache;

   function Is_On_Ceiling_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Ceiling_Only_Bind, "CharacterBody2D", "is_on_ceiling_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Ceiling_Only;

   Is_On_Wall_Bind : Runtime.Method_Cache;

   function Is_On_Wall (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Wall_Bind, "CharacterBody2D", "is_on_wall", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Wall;

   Is_On_Wall_Only_Bind : Runtime.Method_Cache;

   function Is_On_Wall_Only (Self : Godot.CharacterBody2D.CharacterBody2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Wall_Only_Bind, "CharacterBody2D", "is_on_wall_only", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Wall_Only;

   Get_Floor_Normal_Bind : Runtime.Method_Cache;

   function Get_Floor_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Floor_Normal_Bind, "CharacterBody2D", "get_floor_normal", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Floor_Normal;

   Get_Wall_Normal_Bind : Runtime.Method_Cache;

   function Get_Wall_Normal (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Wall_Normal_Bind, "CharacterBody2D", "get_wall_normal", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Wall_Normal;

   Get_Last_Motion_Bind : Runtime.Method_Cache;

   function Get_Last_Motion (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Last_Motion_Bind, "CharacterBody2D", "get_last_motion", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Last_Motion;

   Get_Position_Delta_Bind : Runtime.Method_Cache;

   function Get_Position_Delta (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Position_Delta_Bind, "CharacterBody2D", "get_position_delta", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Position_Delta;

   Get_Real_Velocity_Bind : Runtime.Method_Cache;

   function Get_Real_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Real_Velocity_Bind, "CharacterBody2D", "get_real_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Real_Velocity;

   Get_Floor_Angle_Bind : Runtime.Method_Cache;

   function Get_Floor_Angle
     (Self         : Godot.CharacterBody2D.CharacterBody2D;
      Up_Direction : Godot.Vector2 := Godot.Vector2'(0.0, -1.0)) return Float is
      Up_Direction_Argument : aliased constant Godot.Vector2 := Up_Direction;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Floor_Angle_Bind, "CharacterBody2D", "get_floor_angle", 2841063350,
         Runtime.Not_Null (Godot.Handle (Self)), [Up_Direction_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Floor_Angle;

   Get_Platform_Velocity_Bind : Runtime.Method_Cache;

   function Get_Platform_Velocity (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Platform_Velocity_Bind, "CharacterBody2D", "get_platform_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Platform_Velocity;

   Get_Slide_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Slide_Collision_Count (Self : Godot.CharacterBody2D.CharacterBody2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Slide_Collision_Count_Bind, "CharacterBody2D", "get_slide_collision_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Slide_Collision_Count;

   Get_Slide_Collision_Bind : Runtime.Method_Cache;

   function Get_Slide_Collision
     (Self      : Godot.CharacterBody2D.CharacterBody2D;
      Slide_Idx : Integer) return Godot.KinematicCollision2D.KinematicCollision2D'Class is
      Slide_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Slide_Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Slide_Collision_Bind, "CharacterBody2D", "get_slide_collision", 860659811,
         Runtime.Not_Null (Godot.Handle (Self)), [Slide_Idx_Argument'Address], Result'Address);
      return Godot.KinematicCollision2D.KinematicCollision2D'Class (Runtime.Wrap (Result,
         Godot.KinematicCollision2D.KinematicCollision2D'Tag, Owned => True));
   end Get_Slide_Collision;

   Get_Last_Slide_Collision_Bind : Runtime.Method_Cache;

   function Get_Last_Slide_Collision
     (Self : Godot.CharacterBody2D.CharacterBody2D) return Godot.KinematicCollision2D.KinematicCollision2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Last_Slide_Collision_Bind, "CharacterBody2D", "get_last_slide_collision", 2161834755,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.KinematicCollision2D.KinematicCollision2D'Class (Runtime.Wrap (Result,
         Godot.KinematicCollision2D.KinematicCollision2D'Tag, Owned => True));
   end Get_Last_Slide_Collision;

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
      Input_Event_Callback :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := Input_Event;
      procedure Input_Event_Thunk
        is new Godot.Virtuals.CollisionObject2D.Input_Event
          (Extended, Input_Event_Callback);
      Mouse_Enter_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Enter;
      procedure Mouse_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Enter
          (Extended, Mouse_Enter_Callback);
      Mouse_Exit_Callback :
        access procedure
          (Self : in out Extended) := Mouse_Exit;
      procedure Mouse_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Exit
          (Extended, Mouse_Exit_Callback);
      Mouse_Shape_Enter_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Enter;
      procedure Mouse_Shape_Enter_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Enter
          (Extended, Mouse_Shape_Enter_Callback);
      Mouse_Shape_Exit_Callback :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := Mouse_Shape_Exit;
      procedure Mouse_Shape_Exit_Thunk
        is new Godot.Virtuals.CollisionObject2D.Mouse_Shape_Exit
          (Extended, Mouse_Shape_Exit_Callback);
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
         Class := Registry.New_Class (Name, "CharacterBody2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Input_Event /= null then
            Registry.Add_Virtual (Class, "_input_event", Input_Event_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_enter", Mouse_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_exit", Mouse_Exit_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Enter /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_enter", Mouse_Shape_Enter_Thunk'Unrestricted_Access);
         end if;
         if Mouse_Shape_Exit /= null then
            Registry.Add_Virtual (Class, "_mouse_shape_exit", Mouse_Shape_Exit_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CharacterBody2D", Godot.CharacterBody2D.CharacterBody2D'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.CharacterBody2D;
