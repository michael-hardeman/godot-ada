--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Gradient;
with Godot.InputEvent;
with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.CPUParticles3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CPUParticles3D.CPUParticles3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CPUParticles3D'Class is
   begin
      return CPUParticles3D'Class (Runtime.Construct_Object ("CPUParticles3D", CPUParticles3D'Tag));
   end Create;

   Set_Emitting_Bind : Runtime.Method_Cache;

   procedure Set_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D; Emitting : Boolean) is
      Emitting_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Emitting);
   begin
      Runtime.Call (Set_Emitting_Bind, "CPUParticles3D", "set_emitting", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Emitting_Argument'Address], System.Null_Address);
   end Set_Emitting;

   Set_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Amount (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Amount_Bind, "CPUParticles3D", "set_amount", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Amount;

   Set_Lifetime_Bind : Runtime.Method_Cache;

   procedure Set_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float) is
      Secs_Argument : aliased constant Long_Float := Secs;
   begin
      Runtime.Call (Set_Lifetime_Bind, "CPUParticles3D", "set_lifetime", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_Lifetime;

   Set_One_Shot_Bind : Runtime.Method_Cache;

   procedure Set_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_One_Shot_Bind, "CPUParticles3D", "set_one_shot", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_One_Shot;

   Set_Pre_Process_Time_Bind : Runtime.Method_Cache;

   procedure Set_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D; Secs : Long_Float) is
      Secs_Argument : aliased constant Long_Float := Secs;
   begin
      Runtime.Call (Set_Pre_Process_Time_Bind, "CPUParticles3D", "set_pre_process_time", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Secs_Argument'Address], System.Null_Address);
   end Set_Pre_Process_Time;

   Set_Explosiveness_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Explosiveness_Ratio_Bind, "CPUParticles3D", "set_explosiveness_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Explosiveness_Ratio;

   Set_Randomness_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Randomness_Ratio_Bind, "CPUParticles3D", "set_randomness_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Randomness_Ratio;

   Set_Visibility_Aabb_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D; Aabb_Value : Godot.AABB) is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Set_Visibility_Aabb_Bind, "CPUParticles3D", "set_visibility_aabb", 259215842,
         Runtime.Not_Null (Godot.Handle (Self)), [Aabb_Value_Argument'Address], System.Null_Address);
   end Set_Visibility_Aabb;

   Set_Lifetime_Randomness_Bind : Runtime.Method_Cache;

   procedure Set_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D; Random : Long_Float) is
      Random_Argument : aliased constant Long_Float := Random;
   begin
      Runtime.Call (Set_Lifetime_Randomness_Bind, "CPUParticles3D", "set_lifetime_randomness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Random_Argument'Address], System.Null_Address);
   end Set_Lifetime_Randomness;

   Set_Use_Local_Coordinates_Bind : Runtime.Method_Cache;

   procedure Set_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Local_Coordinates_Bind, "CPUParticles3D", "set_use_local_coordinates", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Local_Coordinates;

   Set_Fixed_Fps_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D; Fps : Integer) is
      Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fps);
   begin
      Runtime.Call (Set_Fixed_Fps_Bind, "CPUParticles3D", "set_fixed_fps", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Fps_Argument'Address], System.Null_Address);
   end Set_Fixed_Fps;

   Set_Fractional_Delta_Bind : Runtime.Method_Cache;

   procedure Set_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Fractional_Delta_Bind, "CPUParticles3D", "set_fractional_delta", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Fractional_Delta;

   Set_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Scale : Long_Float) is
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Set_Speed_Scale_Bind, "CPUParticles3D", "set_speed_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Speed_Scale;

   Is_Emitting_Bind : Runtime.Method_Cache;

   function Is_Emitting (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emitting_Bind, "CPUParticles3D", "is_emitting", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emitting;

   Get_Amount_Bind : Runtime.Method_Cache;

   function Get_Amount (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Amount_Bind, "CPUParticles3D", "get_amount", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Amount;

   Get_Lifetime_Bind : Runtime.Method_Cache;

   function Get_Lifetime (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lifetime_Bind, "CPUParticles3D", "get_lifetime", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lifetime;

   Get_One_Shot_Bind : Runtime.Method_Cache;

   function Get_One_Shot (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_One_Shot_Bind, "CPUParticles3D", "get_one_shot", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_One_Shot;

   Get_Pre_Process_Time_Bind : Runtime.Method_Cache;

   function Get_Pre_Process_Time (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pre_Process_Time_Bind, "CPUParticles3D", "get_pre_process_time", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Pre_Process_Time;

   Get_Explosiveness_Ratio_Bind : Runtime.Method_Cache;

   function Get_Explosiveness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Explosiveness_Ratio_Bind, "CPUParticles3D", "get_explosiveness_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Explosiveness_Ratio;

   Get_Randomness_Ratio_Bind : Runtime.Method_Cache;

   function Get_Randomness_Ratio (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Randomness_Ratio_Bind, "CPUParticles3D", "get_randomness_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Randomness_Ratio;

   Get_Visibility_Aabb_Bind : Runtime.Method_Cache;

   function Get_Visibility_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Get_Visibility_Aabb_Bind, "CPUParticles3D", "get_visibility_aabb", 1068685055,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Visibility_Aabb;

   Get_Lifetime_Randomness_Bind : Runtime.Method_Cache;

   function Get_Lifetime_Randomness (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lifetime_Randomness_Bind, "CPUParticles3D", "get_lifetime_randomness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lifetime_Randomness;

   Get_Use_Local_Coordinates_Bind : Runtime.Method_Cache;

   function Get_Use_Local_Coordinates (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Local_Coordinates_Bind, "CPUParticles3D", "get_use_local_coordinates", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Local_Coordinates;

   Get_Fixed_Fps_Bind : Runtime.Method_Cache;

   function Get_Fixed_Fps (Self : Godot.CPUParticles3D.CPUParticles3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fixed_Fps_Bind, "CPUParticles3D", "get_fixed_fps", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fixed_Fps;

   Get_Fractional_Delta_Bind : Runtime.Method_Cache;

   function Get_Fractional_Delta (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Fractional_Delta_Bind, "CPUParticles3D", "get_fractional_delta", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Fractional_Delta;

   Get_Speed_Scale_Bind : Runtime.Method_Cache;

   function Get_Speed_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Speed_Scale_Bind, "CPUParticles3D", "get_speed_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Speed_Scale;

   Set_Draw_Order_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D; Order : Godot.CPUParticles3D.DrawOrder) is
      Order_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.DrawOrder'Enum_Rep (Order);
   begin
      Runtime.Call (Set_Draw_Order_Bind, "CPUParticles3D", "set_draw_order", 1427401774,
         Runtime.Not_Null (Godot.Handle (Self)), [Order_Argument'Address], System.Null_Address);
   end Set_Draw_Order;

   Get_Draw_Order_Bind : Runtime.Method_Cache;

   function Get_Draw_Order (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.DrawOrder is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Draw_Order_Bind, "CPUParticles3D", "get_draw_order", 1321900776,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CPUParticles3D.DrawOrder'Enum_Val (Result);
   end Get_Draw_Order;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D; Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Mesh_Bind, "CPUParticles3D", "set_mesh", 194775623, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "CPUParticles3D", "get_mesh", 1808005922, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Owned => True));
   end Get_Mesh;

   Set_Use_Fixed_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Use_Fixed_Seed : Boolean) is
      Use_Fixed_Seed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Fixed_Seed);
   begin
      Runtime.Call (Set_Use_Fixed_Seed_Bind, "CPUParticles3D", "set_use_fixed_seed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Fixed_Seed_Argument'Address], System.Null_Address);
   end Set_Use_Fixed_Seed;

   Get_Use_Fixed_Seed_Bind : Runtime.Method_Cache;

   function Get_Use_Fixed_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Fixed_Seed_Bind, "CPUParticles3D", "get_use_fixed_seed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Fixed_Seed;

   Set_Seed_Bind : Runtime.Method_Cache;

   procedure Set_Seed (Self : Godot.CPUParticles3D.CPUParticles3D; Seed : Interfaces.Unsigned_32) is
      Seed_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Seed);
   begin
      Runtime.Call (Set_Seed_Bind, "CPUParticles3D", "set_seed", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Seed_Argument'Address], System.Null_Address);
   end Set_Seed;

   Get_Seed_Bind : Runtime.Method_Cache;

   function Get_Seed (Self : Godot.CPUParticles3D.CPUParticles3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Seed_Bind, "CPUParticles3D", "get_seed", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Seed;

   Restart_Bind : Runtime.Method_Cache;

   procedure Restart (Self : Godot.CPUParticles3D.CPUParticles3D; Keep_Seed : Boolean := False) is
      Keep_Seed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Keep_Seed);
   begin
      Runtime.Call (Restart_Bind, "CPUParticles3D", "restart", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Keep_Seed_Argument'Address], System.Null_Address);
   end Restart;

   Request_Particles_Process_Bind : Runtime.Method_Cache;

   procedure Request_Particles_Process
     (Self                  : Godot.CPUParticles3D.CPUParticles3D;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0) is
      Process_Time_Argument : aliased constant Long_Float := Long_Float (Process_Time);
      Process_Time_Residual_Argument : aliased constant Long_Float := Long_Float (Process_Time_Residual);
   begin
      Runtime.Call (Request_Particles_Process_Bind, "CPUParticles3D", "request_particles_process", 66938510,
         Runtime.Not_Null (Godot.Handle (Self)), [Process_Time_Argument'Address,
         Process_Time_Residual_Argument'Address], System.Null_Address);
   end Request_Particles_Process;

   Capture_Aabb_Bind : Runtime.Method_Cache;

   function Capture_Aabb (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.AABB is
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Capture_Aabb_Bind, "CPUParticles3D", "capture_aabb", 1068685055,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Capture_Aabb;

   Set_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Direction (Self : Godot.CPUParticles3D.CPUParticles3D; Direction : Godot.Vector3) is
      Direction_Argument : aliased constant Godot.Vector3 := Direction;
   begin
      Runtime.Call (Set_Direction_Bind, "CPUParticles3D", "set_direction", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Direction;

   Get_Direction_Bind : Runtime.Method_Cache;

   function Get_Direction (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Direction_Bind, "CPUParticles3D", "get_direction", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Direction;

   Set_Spread_Bind : Runtime.Method_Cache;

   procedure Set_Spread (Self : Godot.CPUParticles3D.CPUParticles3D; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Spread_Bind, "CPUParticles3D", "set_spread", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Spread;

   Get_Spread_Bind : Runtime.Method_Cache;

   function Get_Spread (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Spread_Bind, "CPUParticles3D", "get_spread", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Spread;

   Set_Flatness_Bind : Runtime.Method_Cache;

   procedure Set_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Flatness_Bind, "CPUParticles3D", "set_flatness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Flatness;

   Get_Flatness_Bind : Runtime.Method_Cache;

   function Get_Flatness (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Flatness_Bind, "CPUParticles3D", "get_flatness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Flatness;

   Set_Param_Min_Bind : Runtime.Method_Cache;

   procedure Set_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float) is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Param_Min_Bind, "CPUParticles3D", "set_param_min", 557936109,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Param_Min;

   Get_Param_Min_Bind : Runtime.Method_Cache;

   function Get_Param_Min
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Param_Min_Bind, "CPUParticles3D", "get_param_min", 597646162,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Param_Min;

   Set_Param_Max_Bind : Runtime.Method_Cache;

   procedure Set_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter;
      Value : Float) is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Param_Max_Bind, "CPUParticles3D", "set_param_max", 557936109,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Param_Max;

   Get_Param_Max_Bind : Runtime.Method_Cache;

   function Get_Param_Max
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Float is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Param_Max_Bind, "CPUParticles3D", "get_param_max", 597646162,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Param_Max;

   Set_Param_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Param_Curve
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Param       : Godot.CPUParticles3D.Parameter;
      Curve_Value : Godot.Curve.Curve'Class) is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Param_Curve_Bind, "CPUParticles3D", "set_param_curve", 4044142537,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Curve_Value_Argument'Address],
         System.Null_Address);
   end Set_Param_Curve;

   Get_Param_Curve_Bind : Runtime.Method_Cache;

   function Get_Param_Curve
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Param : Godot.CPUParticles3D.Parameter) return Godot.Curve.Curve'Class is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.Parameter'Enum_Rep (Param);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Param_Curve_Bind, "CPUParticles3D", "get_param_curve", 4132790277,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Param_Curve;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.CPUParticles3D.CPUParticles3D; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "CPUParticles3D", "set_color", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "CPUParticles3D", "get_color", 3444240500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Color;

   Set_Color_Ramp_Bind : Runtime.Method_Cache;

   procedure Set_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D; Ramp : Godot.Gradient.Gradient'Class) is
      Ramp_Argument : aliased constant System.Address := Godot.Handle (Ramp);
   begin
      Runtime.Call (Set_Color_Ramp_Bind, "CPUParticles3D", "set_color_ramp", 2756054477,
         Runtime.Not_Null (Godot.Handle (Self)), [Ramp_Argument'Address], System.Null_Address);
   end Set_Color_Ramp;

   Get_Color_Ramp_Bind : Runtime.Method_Cache;

   function Get_Color_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Ramp_Bind, "CPUParticles3D", "get_color_ramp", 132272999,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Owned => True));
   end Get_Color_Ramp;

   Set_Color_Initial_Ramp_Bind : Runtime.Method_Cache;

   procedure Set_Color_Initial_Ramp
     (Self : Godot.CPUParticles3D.CPUParticles3D;
      Ramp : Godot.Gradient.Gradient'Class) is
      Ramp_Argument : aliased constant System.Address := Godot.Handle (Ramp);
   begin
      Runtime.Call (Set_Color_Initial_Ramp_Bind, "CPUParticles3D", "set_color_initial_ramp", 2756054477,
         Runtime.Not_Null (Godot.Handle (Self)), [Ramp_Argument'Address], System.Null_Address);
   end Set_Color_Initial_Ramp;

   Get_Color_Initial_Ramp_Bind : Runtime.Method_Cache;

   function Get_Color_Initial_Ramp (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Initial_Ramp_Bind, "CPUParticles3D", "get_color_initial_ramp", 132272999,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Owned => True));
   end Get_Color_Initial_Ramp;

   Set_Particle_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags;
      Enable        : Boolean) is
      Particle_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CPUParticles3D.ParticleFlags'Enum_Rep (Particle_Flag);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Particle_Flag_Bind, "CPUParticles3D", "set_particle_flag", 3515406498,
         Runtime.Not_Null (Godot.Handle (Self)), [Particle_Flag_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Particle_Flag;

   Get_Particle_Flag_Bind : Runtime.Method_Cache;

   function Get_Particle_Flag
     (Self          : Godot.CPUParticles3D.CPUParticles3D;
      Particle_Flag : Godot.CPUParticles3D.ParticleFlags) return Boolean is
      Particle_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CPUParticles3D.ParticleFlags'Enum_Rep (Particle_Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Particle_Flag_Bind, "CPUParticles3D", "get_particle_flag", 2845201987,
         Runtime.Not_Null (Godot.Handle (Self)), [Particle_Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Particle_Flag;

   Set_Emission_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Shape
     (Self  : Godot.CPUParticles3D.CPUParticles3D;
      Shape : Godot.CPUParticles3D.EmissionShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.CPUParticles3D.EmissionShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Set_Emission_Shape_Bind, "CPUParticles3D", "set_emission_shape", 491823814,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], System.Null_Address);
   end Set_Emission_Shape;

   Get_Emission_Shape_Bind : Runtime.Method_Cache;

   function Get_Emission_Shape (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.CPUParticles3D.EmissionShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Emission_Shape_Bind, "CPUParticles3D", "get_emission_shape", 2961454842,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CPUParticles3D.EmissionShape'Enum_Val (Result);
   end Get_Emission_Shape;

   Set_Emission_Sphere_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Emission_Sphere_Radius_Bind, "CPUParticles3D", "set_emission_sphere_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Sphere_Radius;

   Get_Emission_Sphere_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Sphere_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Sphere_Radius_Bind, "CPUParticles3D", "get_emission_sphere_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Sphere_Radius;

   Set_Emission_Box_Extents_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D; Extents : Godot.Vector3) is
      Extents_Argument : aliased constant Godot.Vector3 := Extents;
   begin
      Runtime.Call (Set_Emission_Box_Extents_Bind, "CPUParticles3D", "set_emission_box_extents", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Extents_Argument'Address], System.Null_Address);
   end Set_Emission_Box_Extents;

   Get_Emission_Box_Extents_Bind : Runtime.Method_Cache;

   function Get_Emission_Box_Extents (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Box_Extents_Bind, "CPUParticles3D", "get_emission_box_extents", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Box_Extents;

   Set_Emission_Points_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Set_Emission_Points_Bind, "CPUParticles3D", "set_emission_points", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Array_Value.Value.Native'Address], System.Null_Address);
   end Set_Emission_Points;

   Get_Emission_Points_Bind : Runtime.Method_Cache;

   function Get_Emission_Points (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Emission_Points_Bind, "CPUParticles3D", "get_emission_points", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Emission_Points;

   Set_Emission_Normals_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Normals
     (Self        : Godot.CPUParticles3D.CPUParticles3D;
      Array_Value : Godot.PackedVector3Array) is
   begin
      Runtime.Call (Set_Emission_Normals_Bind, "CPUParticles3D", "set_emission_normals", 334873810,
         Runtime.Not_Null (Godot.Handle (Self)), [Array_Value.Value.Native'Address], System.Null_Address);
   end Set_Emission_Normals;

   Get_Emission_Normals_Bind : Runtime.Method_Cache;

   function Get_Emission_Normals (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Emission_Normals_Bind, "CPUParticles3D", "get_emission_normals", 497664490,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Emission_Normals;

   Set_Emission_Colors_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D; Array_Value : Godot.PackedColorArray) is
   begin
      Runtime.Call (Set_Emission_Colors_Bind, "CPUParticles3D", "set_emission_colors", 3546319833,
         Runtime.Not_Null (Godot.Handle (Self)), [Array_Value.Value.Native'Address], System.Null_Address);
   end Set_Emission_Colors;

   Get_Emission_Colors_Bind : Runtime.Method_Cache;

   function Get_Emission_Colors (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.PackedColorArray is
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Get_Emission_Colors_Bind, "CPUParticles3D", "get_emission_colors", 1392750486,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Emission_Colors;

   Set_Emission_Ring_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D; Axis : Godot.Vector3) is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
   begin
      Runtime.Call (Set_Emission_Ring_Axis_Bind, "CPUParticles3D", "set_emission_ring_axis", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Axis_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Axis;

   Get_Emission_Ring_Axis_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Axis (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Ring_Axis_Bind, "CPUParticles3D", "get_emission_ring_axis", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Ring_Axis;

   Set_Emission_Ring_Height_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Emission_Ring_Height_Bind, "CPUParticles3D", "set_emission_ring_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Height;

   Get_Emission_Ring_Height_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Height (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Height_Bind, "CPUParticles3D", "get_emission_ring_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Height;

   Set_Emission_Ring_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Emission_Ring_Radius_Bind, "CPUParticles3D", "set_emission_ring_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Radius;

   Get_Emission_Ring_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Radius_Bind, "CPUParticles3D", "get_emission_ring_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Radius;

   Set_Emission_Ring_Inner_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D; Inner_Radius : Float) is
      Inner_Radius_Argument : aliased constant Long_Float := Long_Float (Inner_Radius);
   begin
      Runtime.Call (Set_Emission_Ring_Inner_Radius_Bind, "CPUParticles3D", "set_emission_ring_inner_radius",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Inner_Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Inner_Radius;

   Get_Emission_Ring_Inner_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Inner_Radius (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Inner_Radius_Bind, "CPUParticles3D", "get_emission_ring_inner_radius",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Inner_Radius;

   Set_Emission_Ring_Cone_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D; Cone_Angle : Float) is
      Cone_Angle_Argument : aliased constant Long_Float := Long_Float (Cone_Angle);
   begin
      Runtime.Call (Set_Emission_Ring_Cone_Angle_Bind, "CPUParticles3D", "set_emission_ring_cone_angle", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Cone_Angle_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Cone_Angle;

   Get_Emission_Ring_Cone_Angle_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Cone_Angle (Self : Godot.CPUParticles3D.CPUParticles3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Cone_Angle_Bind, "CPUParticles3D", "get_emission_ring_cone_angle", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Cone_Angle;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Bind, "CPUParticles3D", "get_gravity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity (Self : Godot.CPUParticles3D.CPUParticles3D; Accel_Vec : Godot.Vector3) is
      Accel_Vec_Argument : aliased constant Godot.Vector3 := Accel_Vec;
   begin
      Runtime.Call (Set_Gravity_Bind, "CPUParticles3D", "set_gravity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Accel_Vec_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Get_Split_Scale_Bind : Runtime.Method_Cache;

   function Get_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Split_Scale_Bind, "CPUParticles3D", "get_split_scale", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Split_Scale;

   Set_Split_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Split_Scale (Self : Godot.CPUParticles3D.CPUParticles3D; Split_Scale : Boolean) is
      Split_Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Split_Scale);
   begin
      Runtime.Call (Set_Split_Scale_Bind, "CPUParticles3D", "set_split_scale", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Split_Scale_Argument'Address], System.Null_Address);
   end Set_Split_Scale;

   Get_Scale_Curve_X_Bind : Runtime.Method_Cache;

   function Get_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scale_Curve_X_Bind, "CPUParticles3D", "get_scale_curve_x", 2460114913,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Scale_Curve_X;

   Set_Scale_Curve_X_Bind : Runtime.Method_Cache;

   procedure Set_Scale_Curve_X (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class) is
      Scale_Curve_Argument : aliased constant System.Address := Godot.Handle (Scale_Curve);
   begin
      Runtime.Call (Set_Scale_Curve_X_Bind, "CPUParticles3D", "set_scale_curve_x", 270443179,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Curve_Argument'Address], System.Null_Address);
   end Set_Scale_Curve_X;

   Get_Scale_Curve_Y_Bind : Runtime.Method_Cache;

   function Get_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scale_Curve_Y_Bind, "CPUParticles3D", "get_scale_curve_y", 2460114913,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Scale_Curve_Y;

   Set_Scale_Curve_Y_Bind : Runtime.Method_Cache;

   procedure Set_Scale_Curve_Y (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class) is
      Scale_Curve_Argument : aliased constant System.Address := Godot.Handle (Scale_Curve);
   begin
      Runtime.Call (Set_Scale_Curve_Y_Bind, "CPUParticles3D", "set_scale_curve_y", 270443179,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Curve_Argument'Address], System.Null_Address);
   end Set_Scale_Curve_Y;

   Get_Scale_Curve_Z_Bind : Runtime.Method_Cache;

   function Get_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scale_Curve_Z_Bind, "CPUParticles3D", "get_scale_curve_z", 2460114913,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Owned => True));
   end Get_Scale_Curve_Z;

   Set_Scale_Curve_Z_Bind : Runtime.Method_Cache;

   procedure Set_Scale_Curve_Z (Self : Godot.CPUParticles3D.CPUParticles3D; Scale_Curve : Godot.Curve.Curve'Class) is
      Scale_Curve_Argument : aliased constant System.Address := Godot.Handle (Scale_Curve);
   begin
      Runtime.Call (Set_Scale_Curve_Z_Bind, "CPUParticles3D", "set_scale_curve_z", 270443179,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Curve_Argument'Address], System.Null_Address);
   end Set_Scale_Curve_Z;

   Convert_From_Particles_Bind : Runtime.Method_Cache;

   procedure Convert_From_Particles (Self : Godot.CPUParticles3D.CPUParticles3D; Particles : Godot.Node.Node'Class) is
      Particles_Argument : aliased constant System.Address := Godot.Handle (Particles);
   begin
      Runtime.Call (Convert_From_Particles_Bind, "CPUParticles3D", "convert_from_particles", 1078189570,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], System.Null_Address);
   end Convert_From_Particles;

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
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.VisualInstance3D.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "CPUParticles3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("CPUParticles3D", Godot.CPUParticles3D.CPUParticles3D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CPUParticles3D;
