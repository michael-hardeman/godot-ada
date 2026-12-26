--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Material;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Node;

package body Godot.GPUParticles2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GPUParticles2D.GPUParticles2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GPUParticles2D'Class is
   begin
      return GPUParticles2D'Class (Runtime.Construct_Object ("GPUParticles2D", GPUParticles2D'Tag));
   end Create;

   Set_Emitting_Bind : Runtime.Method_Cache;

   procedure Set_Emitting (Self : Godot.GPUParticles2D.GPUParticles2D; Emitting : Boolean) is
      Emitting_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Emitting);
   begin
      Runtime.Call (Set_Emitting_Bind, "GPUParticles2D", "set_emitting", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Emitting_Argument'Address], System.Null_Address);
   end Set_Emitting;

   Set_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Amount (Self : Godot.GPUParticles2D.GPUParticles2D; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Amount_Bind, "GPUParticles2D", "set_amount", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Amount;

   Set_Lifetime_Bind : Runtime.Method_Cache;

   procedure Set_Lifetime (Self : Godot.GPUParticles2D.GPUParticles2D; Secs : Long_Float) is
      Secs_Argument : aliased constant Long_Float := Secs;
   begin
      Runtime.Call (Set_Lifetime_Bind, "GPUParticles2D", "set_lifetime", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_Lifetime;

   Set_One_Shot_Bind : Runtime.Method_Cache;

   procedure Set_One_Shot (Self : Godot.GPUParticles2D.GPUParticles2D; Secs : Boolean) is
      Secs_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Secs);
   begin
      Runtime.Call (Set_One_Shot_Bind, "GPUParticles2D", "set_one_shot", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_One_Shot;

   Set_Pre_Process_Time_Bind : Runtime.Method_Cache;

   procedure Set_Pre_Process_Time (Self : Godot.GPUParticles2D.GPUParticles2D; Secs : Long_Float) is
      Secs_Argument : aliased constant Long_Float := Secs;
   begin
      Runtime.Call (Set_Pre_Process_Time_Bind, "GPUParticles2D", "set_pre_process_time", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_Pre_Process_Time;

   Set_Explosiveness_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Explosiveness_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Explosiveness_Ratio_Bind, "GPUParticles2D", "set_explosiveness_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Explosiveness_Ratio;

   Set_Randomness_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Randomness_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Randomness_Ratio_Bind, "GPUParticles2D", "set_randomness_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Randomness_Ratio;

   Set_Visibility_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Rect (Self : Godot.GPUParticles2D.GPUParticles2D; Visibility_Rect : Godot.Rect2) is
      Visibility_Rect_Argument : aliased constant Godot.Rect2 := Visibility_Rect;
   begin
      Runtime.Call (Set_Visibility_Rect_Bind, "GPUParticles2D", "set_visibility_rect", 2046264180,
         Runtime.Not_Null (Godot.Handle (Self)), [Visibility_Rect_Argument'Address], System.Null_Address);
   end Set_Visibility_Rect;

   Set_Use_Local_Coordinates_Bind : Runtime.Method_Cache;

   procedure Set_Use_Local_Coordinates (Self : Godot.GPUParticles2D.GPUParticles2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Local_Coordinates_Bind, "GPUParticles2D", "set_use_local_coordinates", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Local_Coordinates;

   Set_Fixed_Fps_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Fps (Self : Godot.GPUParticles2D.GPUParticles2D; Fps : Integer) is
      Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fps);
   begin
      Runtime.Call (Set_Fixed_Fps_Bind, "GPUParticles2D", "set_fixed_fps", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Fps_Argument'Address], System.Null_Address);
   end Set_Fixed_Fps;

   Set_Fractional_Delta_Bind : Runtime.Method_Cache;

   procedure Set_Fractional_Delta (Self : Godot.GPUParticles2D.GPUParticles2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Fractional_Delta_Bind, "GPUParticles2D", "set_fractional_delta", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Fractional_Delta;

   Set_Interpolate_Bind : Runtime.Method_Cache;

   procedure Set_Interpolate (Self : Godot.GPUParticles2D.GPUParticles2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Interpolate_Bind, "GPUParticles2D", "set_interpolate", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Interpolate;

   Set_Process_Material_Bind : Runtime.Method_Cache;

   procedure Set_Process_Material
     (Self           : Godot.GPUParticles2D.GPUParticles2D;
      Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Process_Material_Bind, "GPUParticles2D", "set_process_material", 2757459619,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Process_Material;

   Set_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Speed_Scale (Self : Godot.GPUParticles2D.GPUParticles2D; Scale : Long_Float) is
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Set_Speed_Scale_Bind, "GPUParticles2D", "set_speed_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Speed_Scale;

   Set_Collision_Base_Size_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Base_Size (Self : Godot.GPUParticles2D.GPUParticles2D; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Collision_Base_Size_Bind, "GPUParticles2D", "set_collision_base_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Collision_Base_Size;

   Set_Interp_To_End_Bind : Runtime.Method_Cache;

   procedure Set_Interp_To_End (Self : Godot.GPUParticles2D.GPUParticles2D; Interp : Float) is
      Interp_Argument : aliased constant Long_Float := Long_Float (Interp);
   begin
      Runtime.Call (Set_Interp_To_End_Bind, "GPUParticles2D", "set_interp_to_end", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Interp_Argument'Address], System.Null_Address);
   end Set_Interp_To_End;

   Request_Particles_Process_Bind : Runtime.Method_Cache;

   procedure Request_Particles_Process
     (Self                  : Godot.GPUParticles2D.GPUParticles2D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0) is
      Process_Time_Argument : aliased constant Long_Float := Long_Float (Process_Time);
      Process_Time_Residual_Argument : aliased constant Long_Float := Long_Float (Process_Time_Residual);
   begin
      Runtime.Call (Request_Particles_Process_Bind, "GPUParticles2D", "request_particles_process", 2019720106,
         Runtime.Not_Null (Godot.Handle (Self)), [Process_Time_Argument'Address,
         Process_Time_Residual_Argument'Address], System.Null_Address);
   end Request_Particles_Process;

   Is_Emitting_Bind : Runtime.Method_Cache;

   function Is_Emitting (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emitting_Bind, "GPUParticles2D", "is_emitting", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emitting;

   Get_Amount_Bind : Runtime.Method_Cache;

   function Get_Amount (Self : Godot.GPUParticles2D.GPUParticles2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Amount_Bind, "GPUParticles2D", "get_amount", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Amount;

   Get_Lifetime_Bind : Runtime.Method_Cache;

   function Get_Lifetime (Self : Godot.GPUParticles2D.GPUParticles2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lifetime_Bind, "GPUParticles2D", "get_lifetime", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lifetime;

   Get_One_Shot_Bind : Runtime.Method_Cache;

   function Get_One_Shot (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_One_Shot_Bind, "GPUParticles2D", "get_one_shot", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_One_Shot;

   Get_Pre_Process_Time_Bind : Runtime.Method_Cache;

   function Get_Pre_Process_Time (Self : Godot.GPUParticles2D.GPUParticles2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pre_Process_Time_Bind, "GPUParticles2D", "get_pre_process_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Pre_Process_Time;

   Get_Explosiveness_Ratio_Bind : Runtime.Method_Cache;

   function Get_Explosiveness_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Explosiveness_Ratio_Bind, "GPUParticles2D", "get_explosiveness_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Explosiveness_Ratio;

   Get_Randomness_Ratio_Bind : Runtime.Method_Cache;

   function Get_Randomness_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Randomness_Ratio_Bind, "GPUParticles2D", "get_randomness_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Randomness_Ratio;

   Get_Visibility_Rect_Bind : Runtime.Method_Cache;

   function Get_Visibility_Rect (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Visibility_Rect_Bind, "GPUParticles2D", "get_visibility_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Visibility_Rect;

   Get_Use_Local_Coordinates_Bind : Runtime.Method_Cache;

   function Get_Use_Local_Coordinates (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Local_Coordinates_Bind, "GPUParticles2D", "get_use_local_coordinates", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Local_Coordinates;

   Get_Fixed_Fps_Bind : Runtime.Method_Cache;

   function Get_Fixed_Fps (Self : Godot.GPUParticles2D.GPUParticles2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fixed_Fps_Bind, "GPUParticles2D", "get_fixed_fps", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fixed_Fps;

   Get_Fractional_Delta_Bind : Runtime.Method_Cache;

   function Get_Fractional_Delta (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Fractional_Delta_Bind, "GPUParticles2D", "get_fractional_delta", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Fractional_Delta;

   Get_Interpolate_Bind : Runtime.Method_Cache;

   function Get_Interpolate (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Interpolate_Bind, "GPUParticles2D", "get_interpolate", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Interpolate;

   Get_Process_Material_Bind : Runtime.Method_Cache;

   function Get_Process_Material (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Process_Material_Bind, "GPUParticles2D", "get_process_material", 5934680,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Process_Material;

   Get_Speed_Scale_Bind : Runtime.Method_Cache;

   function Get_Speed_Scale (Self : Godot.GPUParticles2D.GPUParticles2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Speed_Scale_Bind, "GPUParticles2D", "get_speed_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Speed_Scale;

   Get_Collision_Base_Size_Bind : Runtime.Method_Cache;

   function Get_Collision_Base_Size (Self : Godot.GPUParticles2D.GPUParticles2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Base_Size_Bind, "GPUParticles2D", "get_collision_base_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Base_Size;

   Get_Interp_To_End_Bind : Runtime.Method_Cache;

   function Get_Interp_To_End (Self : Godot.GPUParticles2D.GPUParticles2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Interp_To_End_Bind, "GPUParticles2D", "get_interp_to_end", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Interp_To_End;

   Set_Draw_Order_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Order (Self : Godot.GPUParticles2D.GPUParticles2D; Order : Godot.GPUParticles2D.DrawOrder) is
      Order_Argument : aliased constant Interfaces.Integer_64 := Godot.GPUParticles2D.DrawOrder'Enum_Rep (Order);
   begin
      Runtime.Call (Set_Draw_Order_Bind, "GPUParticles2D", "set_draw_order", 1939677959,
         Runtime.Not_Null (Godot.Handle (Self)), [Order_Argument'Address], System.Null_Address);
   end Set_Draw_Order;

   Get_Draw_Order_Bind : Runtime.Method_Cache;

   function Get_Draw_Order (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.GPUParticles2D.DrawOrder is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Draw_Order_Bind, "GPUParticles2D", "get_draw_order", 941479095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GPUParticles2D.DrawOrder'Enum_Val (Result);
   end Get_Draw_Order;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture (Self : Godot.GPUParticles2D.GPUParticles2D; Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "GPUParticles2D", "set_texture", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "GPUParticles2D", "get_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Texture;

   Capture_Rect_Bind : Runtime.Method_Cache;

   function Capture_Rect (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Capture_Rect_Bind, "GPUParticles2D", "capture_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Capture_Rect;

   Restart_Bind : Runtime.Method_Cache;

   procedure Restart (Self : Godot.GPUParticles2D.GPUParticles2D; Keep_Seed : Boolean := False) is
      Keep_Seed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Seed);
   begin
      Runtime.Call (Restart_Bind, "GPUParticles2D", "restart", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Keep_Seed_Argument'Address], System.Null_Address);
   end Restart;

   Set_Sub_Emitter_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter (Self : Godot.GPUParticles2D.GPUParticles2D; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Sub_Emitter_Bind, "GPUParticles2D", "set_sub_emitter", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Sub_Emitter;

   Get_Sub_Emitter_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter (Self : Godot.GPUParticles2D.GPUParticles2D) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Sub_Emitter_Bind, "GPUParticles2D", "get_sub_emitter", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sub_Emitter;

   Emit_Particle_Bind : Runtime.Method_Cache;

   procedure Emit_Particle
     (Self        : Godot.GPUParticles2D.GPUParticles2D;
      Xform       : Godot.Transform2D;
      Velocity    : Godot.Vector2;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Flags       : Interfaces.Unsigned_32) is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
      Velocity_Argument : aliased constant Godot.Vector2 := Velocity;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Custom_Argument : aliased constant Godot.Color := Custom;
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
   begin
      Runtime.Call (Emit_Particle_Bind, "GPUParticles2D", "emit_particle", 2179202058,
         Runtime.Not_Null (Godot.Handle (Self)), [Xform_Argument'Address, Velocity_Argument'Address,
         Color_Value_Argument'Address, Custom_Argument'Address, Flags_Argument'Address], System.Null_Address);
   end Emit_Particle;

   Set_Trail_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Trail_Enabled (Self : Godot.GPUParticles2D.GPUParticles2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Trail_Enabled_Bind, "GPUParticles2D", "set_trail_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Trail_Enabled;

   Set_Trail_Lifetime_Bind : Runtime.Method_Cache;

   procedure Set_Trail_Lifetime (Self : Godot.GPUParticles2D.GPUParticles2D; Secs : Long_Float) is
      Secs_Argument : aliased constant Long_Float := Secs;
   begin
      Runtime.Call (Set_Trail_Lifetime_Bind, "GPUParticles2D", "set_trail_lifetime", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_Trail_Lifetime;

   Is_Trail_Enabled_Bind : Runtime.Method_Cache;

   function Is_Trail_Enabled (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Trail_Enabled_Bind, "GPUParticles2D", "is_trail_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Trail_Enabled;

   Get_Trail_Lifetime_Bind : Runtime.Method_Cache;

   function Get_Trail_Lifetime (Self : Godot.GPUParticles2D.GPUParticles2D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Trail_Lifetime_Bind, "GPUParticles2D", "get_trail_lifetime", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Trail_Lifetime;

   Set_Trail_Sections_Bind : Runtime.Method_Cache;

   procedure Set_Trail_Sections (Self : Godot.GPUParticles2D.GPUParticles2D; Sections : Integer) is
      Sections_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sections);
   begin
      Runtime.Call (Set_Trail_Sections_Bind, "GPUParticles2D", "set_trail_sections", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Sections_Argument'Address], System.Null_Address);
   end Set_Trail_Sections;

   Get_Trail_Sections_Bind : Runtime.Method_Cache;

   function Get_Trail_Sections (Self : Godot.GPUParticles2D.GPUParticles2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Trail_Sections_Bind, "GPUParticles2D", "get_trail_sections", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Trail_Sections;

   Set_Trail_Section_Subdivisions_Bind : Runtime.Method_Cache;

   procedure Set_Trail_Section_Subdivisions (Self : Godot.GPUParticles2D.GPUParticles2D; Subdivisions : Integer) is
      Subdivisions_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Subdivisions);
   begin
      Runtime.Call (Set_Trail_Section_Subdivisions_Bind, "GPUParticles2D", "set_trail_section_subdivisions",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Subdivisions_Argument'Address], System.Null_Address);
   end Set_Trail_Section_Subdivisions;

   Get_Trail_Section_Subdivisions_Bind : Runtime.Method_Cache;

   function Get_Trail_Section_Subdivisions (Self : Godot.GPUParticles2D.GPUParticles2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Trail_Section_Subdivisions_Bind, "GPUParticles2D", "get_trail_section_subdivisions",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Trail_Section_Subdivisions;

   Convert_From_Particles_Bind : Runtime.Method_Cache;

   procedure Convert_From_Particles (Self : Godot.GPUParticles2D.GPUParticles2D; Particles : Godot.Node.Node'Class) is
      Particles_Argument : aliased constant System.Address := Godot.Handle (Particles);
   begin
      Runtime.Call (Convert_From_Particles_Bind, "GPUParticles2D", "convert_from_particles", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], System.Null_Address);
   end Convert_From_Particles;

   Set_Amount_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Amount_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Amount_Ratio_Bind, "GPUParticles2D", "set_amount_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Amount_Ratio;

   Get_Amount_Ratio_Bind : Runtime.Method_Cache;

   function Get_Amount_Ratio (Self : Godot.GPUParticles2D.GPUParticles2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Amount_Ratio_Bind, "GPUParticles2D", "get_amount_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Amount_Ratio;

   Set_Use_Fixed_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Use_Fixed_Seed (Self : Godot.GPUParticles2D.GPUParticles2D; Use_Fixed_Seed : Boolean) is
      Use_Fixed_Seed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Fixed_Seed);
   begin
      Runtime.Call (Set_Use_Fixed_Seed_Bind, "GPUParticles2D", "set_use_fixed_seed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Fixed_Seed_Argument'Address], System.Null_Address);
   end Set_Use_Fixed_Seed;

   Get_Use_Fixed_Seed_Bind : Runtime.Method_Cache;

   function Get_Use_Fixed_Seed (Self : Godot.GPUParticles2D.GPUParticles2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Fixed_Seed_Bind, "GPUParticles2D", "get_use_fixed_seed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Fixed_Seed;

   Set_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Seed (Self : Godot.GPUParticles2D.GPUParticles2D; Seed : Interfaces.Unsigned_32) is
      Seed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Seed);
   begin
      Runtime.Call (Set_Seed_Bind, "GPUParticles2D", "set_seed", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Seed_Argument'Address], System.Null_Address);
   end Set_Seed;

   Get_Seed_Bind : Runtime.Method_Cache;

   function Get_Seed (Self : Godot.GPUParticles2D.GPUParticles2D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Seed_Bind, "GPUParticles2D", "get_seed", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Seed;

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
         Class := Registry.New_Class (Name, "GPUParticles2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("GPUParticles2D", Godot.GPUParticles2D.GPUParticles2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.GPUParticles2D;
