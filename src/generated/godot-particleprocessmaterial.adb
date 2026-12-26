--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Shader;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Material;
with Godot.Virtuals.Resource;

package body Godot.ParticleProcessMaterial is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ParticleProcessMaterial.ParticleProcessMaterial do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ParticleProcessMaterial'Class is
   begin
      return ParticleProcessMaterial'Class (Runtime.Construct_Object ("ParticleProcessMaterial",
        ParticleProcessMaterial'Tag));
   end Create;

   Set_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Godot.Vector3) is
      Degrees_Argument : aliased constant Godot.Vector3 := Degrees;
   begin
      Runtime.Call (Set_Direction_Bind, "ParticleProcessMaterial", "set_direction", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Direction;

   Get_Direction_Bind : Runtime.Method_Cache;

   function Get_Direction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Direction_Bind, "ParticleProcessMaterial", "get_direction", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Direction;

   Set_Inherit_Velocity_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Inherit_Velocity_Ratio
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ratio : Long_Float) is
      Ratio_Argument : aliased constant Long_Float := Ratio;
   begin
      Runtime.Call (Set_Inherit_Velocity_Ratio_Bind, "ParticleProcessMaterial", "set_inherit_velocity_ratio",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Inherit_Velocity_Ratio;

   Get_Inherit_Velocity_Ratio_Bind : Runtime.Method_Cache;

   function Get_Inherit_Velocity_Ratio
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Inherit_Velocity_Ratio_Bind, "ParticleProcessMaterial", "get_inherit_velocity_ratio",
         191475506, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Inherit_Velocity_Ratio;

   Set_Spread_Bind : Runtime.Method_Cache;

   procedure Set_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Degrees : Float) is
      Degrees_Argument : aliased constant Long_Float := Long_Float (Degrees);
   begin
      Runtime.Call (Set_Spread_Bind, "ParticleProcessMaterial", "set_spread", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Degrees_Argument'Address], System.Null_Address);
   end Set_Spread;

   Get_Spread_Bind : Runtime.Method_Cache;

   function Get_Spread (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Spread_Bind, "ParticleProcessMaterial", "get_spread", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Spread;

   Set_Flatness_Bind : Runtime.Method_Cache;

   procedure Set_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Flatness_Bind, "ParticleProcessMaterial", "set_flatness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Flatness;

   Get_Flatness_Bind : Runtime.Method_Cache;

   function Get_Flatness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Flatness_Bind, "ParticleProcessMaterial", "get_flatness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Flatness;

   Set_Param_Bind : Runtime.Method_Cache;

   procedure Set_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Godot.Vector2) is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Value_Argument : aliased constant Godot.Vector2 := Value;
   begin
      Runtime.Call (Set_Param_Bind, "ParticleProcessMaterial", "set_param", 676779352,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Param;

   Get_Param_Bind : Runtime.Method_Cache;

   function Get_Param
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Vector2 is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Param_Bind, "ParticleProcessMaterial", "get_param", 2623708480,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Result;
   end Get_Param;

   Set_Param_Min_Bind : Runtime.Method_Cache;

   procedure Set_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float) is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Param_Min_Bind, "ParticleProcessMaterial", "set_param_min", 2295964248,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Param_Min;

   Get_Param_Min_Bind : Runtime.Method_Cache;

   function Get_Param_Min
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Param_Min_Bind, "ParticleProcessMaterial", "get_param_min", 3903786503,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Param_Min;

   Set_Param_Max_Bind : Runtime.Method_Cache;

   procedure Set_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter;
      Value : Float) is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Param_Max_Bind, "ParticleProcessMaterial", "set_param_max", 2295964248,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Param_Max;

   Get_Param_Max_Bind : Runtime.Method_Cache;

   function Get_Param_Max
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Float is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Param_Max_Bind, "ParticleProcessMaterial", "get_param_max", 3903786503,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Param_Max;

   Set_Param_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Param_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param   : Godot.ParticleProcessMaterial.Parameter;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Param_Texture_Bind, "ParticleProcessMaterial", "set_param_texture", 526976089,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Set_Param_Texture;

   Get_Param_Texture_Bind : Runtime.Method_Cache;

   function Get_Param_Texture
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Param : Godot.ParticleProcessMaterial.Parameter) return Godot.Texture2D.Texture2D'Class is
      Param_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.Parameter'Enum_Rep (Param);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Param_Texture_Bind, "ParticleProcessMaterial", "get_param_texture", 3489372978,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Param_Texture;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "ParticleProcessMaterial", "set_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "ParticleProcessMaterial", "get_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Color;

   Set_Use_Scale_3d_Bind : Runtime.Method_Cache;

   procedure Set_Use_Scale_3d
     (Self           : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Scale_3d : Boolean) is
      Using_Scale_3d_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Using_Scale_3d);
   begin
      Runtime.Call (Set_Use_Scale_3d_Bind, "ParticleProcessMaterial", "set_use_scale_3d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Using_Scale_3d_Argument'Address], System.Null_Address);
   end Set_Use_Scale_3d;

   Is_Using_Scale_3d_Bind : Runtime.Method_Cache;

   function Is_Using_Scale_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Scale_3d_Bind, "ParticleProcessMaterial", "is_using_scale_3d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Scale_3d;

   Set_Scale_3d_Min_Bind : Runtime.Method_Cache;

   procedure Set_Scale_3d_Min
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Min : Godot.Vector3) is
      Scale_3d_Min_Argument : aliased constant Godot.Vector3 := Scale_3d_Min;
   begin
      Runtime.Call (Set_Scale_3d_Min_Bind, "ParticleProcessMaterial", "set_scale_3d_min", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_3d_Min_Argument'Address], System.Null_Address);
   end Set_Scale_3d_Min;

   Get_Scale_3d_Min_Bind : Runtime.Method_Cache;

   function Get_Scale_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Scale_3d_Min_Bind, "ParticleProcessMaterial", "get_scale_3d_min", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale_3d_Min;

   Set_Scale_3d_Max_Bind : Runtime.Method_Cache;

   procedure Set_Scale_3d_Max
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Scale_3d_Max : Godot.Vector3) is
      Scale_3d_Max_Argument : aliased constant Godot.Vector3 := Scale_3d_Max;
   begin
      Runtime.Call (Set_Scale_3d_Max_Bind, "ParticleProcessMaterial", "set_scale_3d_max", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_3d_Max_Argument'Address], System.Null_Address);
   end Set_Scale_3d_Max;

   Get_Scale_3d_Max_Bind : Runtime.Method_Cache;

   function Get_Scale_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Scale_3d_Max_Bind, "ParticleProcessMaterial", "get_scale_3d_max", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scale_3d_Max;

   Set_Use_Rotation_3d_Bind : Runtime.Method_Cache;

   procedure Set_Use_Rotation_3d
     (Self              : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Using_Rotation_3d : Boolean) is
      Using_Rotation_3d_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Using_Rotation_3d);
   begin
      Runtime.Call (Set_Use_Rotation_3d_Bind, "ParticleProcessMaterial", "set_use_rotation_3d", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Using_Rotation_3d_Argument'Address], System.Null_Address);
   end Set_Use_Rotation_3d;

   Is_Using_Rotation_3d_Bind : Runtime.Method_Cache;

   function Is_Using_Rotation_3d (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Rotation_3d_Bind, "ParticleProcessMaterial", "is_using_rotation_3d", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Rotation_3d;

   Set_Rotation_3d_Min_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_3d_Min
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Min : Godot.Vector3) is
      Rotation_3d_Min_Argument : aliased constant Godot.Vector3 := Rotation_3d_Min;
   begin
      Runtime.Call (Set_Rotation_3d_Min_Bind, "ParticleProcessMaterial", "set_rotation_3d_min", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Rotation_3d_Min_Argument'Address], System.Null_Address);
   end Set_Rotation_3d_Min;

   Get_Rotation_3d_Min_Bind : Runtime.Method_Cache;

   function Get_Rotation_3d_Min (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_3d_Min_Bind, "ParticleProcessMaterial", "get_rotation_3d_min", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_3d_Min;

   Set_Rotation_3d_Max_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_3d_Max
     (Self            : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_3d_Max : Godot.Vector3) is
      Rotation_3d_Max_Argument : aliased constant Godot.Vector3 := Rotation_3d_Max;
   begin
      Runtime.Call (Set_Rotation_3d_Max_Bind, "ParticleProcessMaterial", "set_rotation_3d_max", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Rotation_3d_Max_Argument'Address], System.Null_Address);
   end Set_Rotation_3d_Max;

   Get_Rotation_3d_Max_Bind : Runtime.Method_Cache;

   function Get_Rotation_3d_Max (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_3d_Max_Bind, "ParticleProcessMaterial", "get_rotation_3d_max", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_3d_Max;

   Set_Color_Ramp_Bind : Runtime.Method_Cache;

   procedure Set_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class) is
      Ramp_Argument : aliased constant System.Address := Godot.Handle (Ramp);
   begin
      Runtime.Call (Set_Color_Ramp_Bind, "ParticleProcessMaterial", "set_color_ramp", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Ramp_Argument'Address], System.Null_Address);
   end Set_Color_Ramp;

   Get_Color_Ramp_Bind : Runtime.Method_Cache;

   function Get_Color_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Ramp_Bind, "ParticleProcessMaterial", "get_color_ramp", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Color_Ramp;

   Set_Alpha_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class) is
      Curve_Argument : aliased constant System.Address := Godot.Handle (Curve);
   begin
      Runtime.Call (Set_Alpha_Curve_Bind, "ParticleProcessMaterial", "set_alpha_curve", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Alpha_Curve;

   Get_Alpha_Curve_Bind : Runtime.Method_Cache;

   function Get_Alpha_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Alpha_Curve_Bind, "ParticleProcessMaterial", "get_alpha_curve", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Alpha_Curve;

   Set_Emission_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class) is
      Curve_Argument : aliased constant System.Address := Godot.Handle (Curve);
   begin
      Runtime.Call (Set_Emission_Curve_Bind, "ParticleProcessMaterial", "set_emission_curve", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Emission_Curve;

   Get_Emission_Curve_Bind : Runtime.Method_Cache;

   function Get_Emission_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Emission_Curve_Bind, "ParticleProcessMaterial", "get_emission_curve", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Emission_Curve;

   Set_Color_Initial_Ramp_Bind : Runtime.Method_Cache;

   procedure Set_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Ramp : Godot.Texture2D.Texture2D'Class) is
      Ramp_Argument : aliased constant System.Address := Godot.Handle (Ramp);
   begin
      Runtime.Call (Set_Color_Initial_Ramp_Bind, "ParticleProcessMaterial", "set_color_initial_ramp", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Ramp_Argument'Address], System.Null_Address);
   end Set_Color_Initial_Ramp;

   Get_Color_Initial_Ramp_Bind : Runtime.Method_Cache;

   function Get_Color_Initial_Ramp
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Initial_Ramp_Bind, "ParticleProcessMaterial", "get_color_initial_ramp", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Color_Initial_Ramp;

   Set_Velocity_Limit_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Limit_Curve
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Curve : Godot.Texture2D.Texture2D'Class) is
      Curve_Argument : aliased constant System.Address := Godot.Handle (Curve);
   begin
      Runtime.Call (Set_Velocity_Limit_Curve_Bind, "ParticleProcessMaterial", "set_velocity_limit_curve", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Velocity_Limit_Curve;

   Get_Velocity_Limit_Curve_Bind : Runtime.Method_Cache;

   function Get_Velocity_Limit_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Velocity_Limit_Curve_Bind, "ParticleProcessMaterial", "get_velocity_limit_curve", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Velocity_Limit_Curve;

   Set_Particle_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags;
      Enable        : Boolean) is
      Particle_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.ParticleFlags'Enum_Rep (Particle_Flag);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Particle_Flag_Bind, "ParticleProcessMaterial", "set_particle_flag", 1711815571,
         Runtime.Not_Null (Godot.Handle (Self)), [Particle_Flag_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Particle_Flag;

   Get_Particle_Flag_Bind : Runtime.Method_Cache;

   function Get_Particle_Flag
     (Self          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Particle_Flag : Godot.ParticleProcessMaterial.ParticleFlags) return Boolean is
      Particle_Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.ParticleFlags'Enum_Rep (Particle_Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Particle_Flag_Bind, "ParticleProcessMaterial", "get_particle_flag", 3895316907,
         Runtime.Not_Null (Godot.Handle (Self)), [Particle_Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Particle_Flag;

   Set_Velocity_Pivot_Bind : Runtime.Method_Cache;

   procedure Set_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Pivot : Godot.Vector3) is
      Pivot_Argument : aliased constant Godot.Vector3 := Pivot;
   begin
      Runtime.Call (Set_Velocity_Pivot_Bind, "ParticleProcessMaterial", "set_velocity_pivot", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Pivot_Argument'Address], System.Null_Address);
   end Set_Velocity_Pivot;

   Get_Velocity_Pivot_Bind : Runtime.Method_Cache;

   function Get_Velocity_Pivot (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Velocity_Pivot_Bind, "ParticleProcessMaterial", "get_velocity_pivot", 3783033775,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Velocity_Pivot;

   Set_Emission_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Shape
     (Self  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Shape : Godot.ParticleProcessMaterial.EmissionShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.EmissionShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Set_Emission_Shape_Bind, "ParticleProcessMaterial", "set_emission_shape", 461501442,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], System.Null_Address);
   end Set_Emission_Shape;

   Get_Emission_Shape_Bind : Runtime.Method_Cache;

   function Get_Emission_Shape
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.EmissionShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Emission_Shape_Bind, "ParticleProcessMaterial", "get_emission_shape", 3719733018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ParticleProcessMaterial.EmissionShape'Enum_Val (Result);
   end Get_Emission_Shape;

   Set_Emission_Sphere_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Sphere_Radius
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Emission_Sphere_Radius_Bind, "ParticleProcessMaterial", "set_emission_sphere_radius",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Sphere_Radius;

   Get_Emission_Sphere_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Sphere_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Sphere_Radius_Bind, "ParticleProcessMaterial", "get_emission_sphere_radius",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Sphere_Radius;

   Set_Emission_Box_Extents_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Box_Extents
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Extents : Godot.Vector3) is
      Extents_Argument : aliased constant Godot.Vector3 := Extents;
   begin
      Runtime.Call (Set_Emission_Box_Extents_Bind, "ParticleProcessMaterial", "set_emission_box_extents", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Extents_Argument'Address], System.Null_Address);
   end Set_Emission_Box_Extents;

   Get_Emission_Box_Extents_Bind : Runtime.Method_Cache;

   function Get_Emission_Box_Extents
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Box_Extents_Bind, "ParticleProcessMaterial", "get_emission_box_extents", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Box_Extents;

   Set_Emission_Point_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Point_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Emission_Point_Texture_Bind, "ParticleProcessMaterial", "set_emission_point_texture",
         4051416890, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Emission_Point_Texture;

   Get_Emission_Point_Texture_Bind : Runtime.Method_Cache;

   function Get_Emission_Point_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Emission_Point_Texture_Bind, "ParticleProcessMaterial", "get_emission_point_texture",
         3635182373, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Emission_Point_Texture;

   Set_Emission_Normal_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Normal_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Emission_Normal_Texture_Bind, "ParticleProcessMaterial", "set_emission_normal_texture",
         4051416890, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Emission_Normal_Texture;

   Get_Emission_Normal_Texture_Bind : Runtime.Method_Cache;

   function Get_Emission_Normal_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Emission_Normal_Texture_Bind, "ParticleProcessMaterial", "get_emission_normal_texture",
         3635182373, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Emission_Normal_Texture;

   Set_Emission_Color_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Color_Texture
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Emission_Color_Texture_Bind, "ParticleProcessMaterial", "set_emission_color_texture",
         4051416890, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Emission_Color_Texture;

   Get_Emission_Color_Texture_Bind : Runtime.Method_Cache;

   function Get_Emission_Color_Texture
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Emission_Color_Texture_Bind, "ParticleProcessMaterial", "get_emission_color_texture",
         3635182373, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Emission_Color_Texture;

   Set_Emission_Point_Count_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Point_Count
     (Self        : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Point_Count : Integer) is
      Point_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Count);
   begin
      Runtime.Call (Set_Emission_Point_Count_Bind, "ParticleProcessMaterial", "set_emission_point_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Count_Argument'Address], System.Null_Address);
   end Set_Emission_Point_Count;

   Get_Emission_Point_Count_Bind : Runtime.Method_Cache;

   function Get_Emission_Point_Count (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Emission_Point_Count_Bind, "ParticleProcessMaterial", "get_emission_point_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Emission_Point_Count;

   Set_Emission_Ring_Axis_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Axis : Godot.Vector3) is
      Axis_Argument : aliased constant Godot.Vector3 := Axis;
   begin
      Runtime.Call (Set_Emission_Ring_Axis_Bind, "ParticleProcessMaterial", "set_emission_ring_axis", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Axis_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Axis;

   Get_Emission_Ring_Axis_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Axis
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Ring_Axis_Bind, "ParticleProcessMaterial", "get_emission_ring_axis", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Ring_Axis;

   Set_Emission_Ring_Height_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Emission_Ring_Height_Bind, "ParticleProcessMaterial", "set_emission_ring_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Height;

   Get_Emission_Ring_Height_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Height (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Height_Bind, "ParticleProcessMaterial", "get_emission_ring_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Height;

   Set_Emission_Ring_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Emission_Ring_Radius_Bind, "ParticleProcessMaterial", "set_emission_ring_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Radius;

   Get_Emission_Ring_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Radius (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Radius_Bind, "ParticleProcessMaterial", "get_emission_ring_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Radius;

   Set_Emission_Ring_Inner_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Inner_Radius
     (Self         : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Inner_Radius : Float) is
      Inner_Radius_Argument : aliased constant Long_Float := Long_Float (Inner_Radius);
   begin
      Runtime.Call (Set_Emission_Ring_Inner_Radius_Bind, "ParticleProcessMaterial", "set_emission_ring_inner_radius",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Inner_Radius_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Inner_Radius;

   Get_Emission_Ring_Inner_Radius_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Inner_Radius
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Inner_Radius_Bind, "ParticleProcessMaterial", "get_emission_ring_inner_radius",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Inner_Radius;

   Set_Emission_Ring_Cone_Angle_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Ring_Cone_Angle
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Cone_Angle : Float) is
      Cone_Angle_Argument : aliased constant Long_Float := Long_Float (Cone_Angle);
   begin
      Runtime.Call (Set_Emission_Ring_Cone_Angle_Bind, "ParticleProcessMaterial", "set_emission_ring_cone_angle",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Cone_Angle_Argument'Address], System.Null_Address);
   end Set_Emission_Ring_Cone_Angle;

   Get_Emission_Ring_Cone_Angle_Bind : Runtime.Method_Cache;

   function Get_Emission_Ring_Cone_Angle (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Ring_Cone_Angle_Bind, "ParticleProcessMaterial", "get_emission_ring_cone_angle",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Ring_Cone_Angle;

   Set_Emission_Shape_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Shape_Offset
     (Self                  : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Offset : Godot.Vector3) is
      Emission_Shape_Offset_Argument : aliased constant Godot.Vector3 := Emission_Shape_Offset;
   begin
      Runtime.Call (Set_Emission_Shape_Offset_Bind, "ParticleProcessMaterial", "set_emission_shape_offset",
         3460891852, Runtime.Not_Null (Godot.Handle (Self)), [Emission_Shape_Offset_Argument'Address],
         System.Null_Address);
   end Set_Emission_Shape_Offset;

   Get_Emission_Shape_Offset_Bind : Runtime.Method_Cache;

   function Get_Emission_Shape_Offset
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Shape_Offset_Bind, "ParticleProcessMaterial", "get_emission_shape_offset",
         3360562783, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Shape_Offset;

   Set_Emission_Shape_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Shape_Scale
     (Self                 : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Emission_Shape_Scale : Godot.Vector3) is
      Emission_Shape_Scale_Argument : aliased constant Godot.Vector3 := Emission_Shape_Scale;
   begin
      Runtime.Call (Set_Emission_Shape_Scale_Bind, "ParticleProcessMaterial", "set_emission_shape_scale", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Emission_Shape_Scale_Argument'Address], System.Null_Address);
   end Set_Emission_Shape_Scale;

   Get_Emission_Shape_Scale_Bind : Runtime.Method_Cache;

   function Get_Emission_Shape_Scale
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Emission_Shape_Scale_Bind, "ParticleProcessMaterial", "get_emission_shape_scale", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission_Shape_Scale;

   Get_Turbulence_Enabled_Bind : Runtime.Method_Cache;

   function Get_Turbulence_Enabled (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Turbulence_Enabled_Bind, "ParticleProcessMaterial", "get_turbulence_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Turbulence_Enabled;

   Set_Turbulence_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Turbulence_Enabled
     (Self               : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Enabled : Boolean) is
      Turbulence_Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Turbulence_Enabled);
   begin
      Runtime.Call (Set_Turbulence_Enabled_Bind, "ParticleProcessMaterial", "set_turbulence_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Turbulence_Enabled_Argument'Address], System.Null_Address);
   end Set_Turbulence_Enabled;

   Get_Turbulence_Noise_Strength_Bind : Runtime.Method_Cache;

   function Get_Turbulence_Noise_Strength (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Turbulence_Noise_Strength_Bind, "ParticleProcessMaterial", "get_turbulence_noise_strength",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Turbulence_Noise_Strength;

   Set_Turbulence_Noise_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Turbulence_Noise_Strength
     (Self                      : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Strength : Float) is
      Turbulence_Noise_Strength_Argument : aliased constant Long_Float := Long_Float (Turbulence_Noise_Strength);
   begin
      Runtime.Call (Set_Turbulence_Noise_Strength_Bind, "ParticleProcessMaterial", "set_turbulence_noise_strength",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Turbulence_Noise_Strength_Argument'Address],
         System.Null_Address);
   end Set_Turbulence_Noise_Strength;

   Get_Turbulence_Noise_Scale_Bind : Runtime.Method_Cache;

   function Get_Turbulence_Noise_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Turbulence_Noise_Scale_Bind, "ParticleProcessMaterial", "get_turbulence_noise_scale",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Turbulence_Noise_Scale;

   Set_Turbulence_Noise_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Turbulence_Noise_Scale
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Scale : Float) is
      Turbulence_Noise_Scale_Argument : aliased constant Long_Float := Long_Float (Turbulence_Noise_Scale);
   begin
      Runtime.Call (Set_Turbulence_Noise_Scale_Bind, "ParticleProcessMaterial", "set_turbulence_noise_scale",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Turbulence_Noise_Scale_Argument'Address],
         System.Null_Address);
   end Set_Turbulence_Noise_Scale;

   Get_Turbulence_Noise_Speed_Random_Bind : Runtime.Method_Cache;

   function Get_Turbulence_Noise_Speed_Random
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Turbulence_Noise_Speed_Random_Bind, "ParticleProcessMaterial",
         "get_turbulence_noise_speed_random", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Turbulence_Noise_Speed_Random;

   Set_Turbulence_Noise_Speed_Random_Bind : Runtime.Method_Cache;

   procedure Set_Turbulence_Noise_Speed_Random
     (Self                          : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed_Random : Float) is
      Turbulence_Noise_Speed_Random_Argument : aliased constant Long_Float :=
        Long_Float (Turbulence_Noise_Speed_Random);
   begin
      Runtime.Call (Set_Turbulence_Noise_Speed_Random_Bind, "ParticleProcessMaterial",
         "set_turbulence_noise_speed_random", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Turbulence_Noise_Speed_Random_Argument'Address], System.Null_Address);
   end Set_Turbulence_Noise_Speed_Random;

   Get_Turbulence_Noise_Speed_Bind : Runtime.Method_Cache;

   function Get_Turbulence_Noise_Speed
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Turbulence_Noise_Speed_Bind, "ParticleProcessMaterial", "get_turbulence_noise_speed",
         3360562783, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Turbulence_Noise_Speed;

   Set_Turbulence_Noise_Speed_Bind : Runtime.Method_Cache;

   procedure Set_Turbulence_Noise_Speed
     (Self                   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Turbulence_Noise_Speed : Godot.Vector3) is
      Turbulence_Noise_Speed_Argument : aliased constant Godot.Vector3 := Turbulence_Noise_Speed;
   begin
      Runtime.Call (Set_Turbulence_Noise_Speed_Bind, "ParticleProcessMaterial", "set_turbulence_noise_speed",
         3460891852, Runtime.Not_Null (Godot.Handle (Self)), [Turbulence_Noise_Speed_Argument'Address],
         System.Null_Address);
   end Set_Turbulence_Noise_Speed;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Bind, "ParticleProcessMaterial", "get_gravity", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gravity;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Accel_Vec : Godot.Vector3) is
      Accel_Vec_Argument : aliased constant Godot.Vector3 := Accel_Vec;
   begin
      Runtime.Call (Set_Gravity_Bind, "ParticleProcessMaterial", "set_gravity", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Accel_Vec_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Set_Lifetime_Randomness_Bind : Runtime.Method_Cache;

   procedure Set_Lifetime_Randomness
     (Self       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Randomness : Long_Float) is
      Randomness_Argument : aliased constant Long_Float := Randomness;
   begin
      Runtime.Call (Set_Lifetime_Randomness_Bind, "ParticleProcessMaterial", "set_lifetime_randomness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Randomness_Argument'Address], System.Null_Address);
   end Set_Lifetime_Randomness;

   Get_Lifetime_Randomness_Bind : Runtime.Method_Cache;

   function Get_Lifetime_Randomness (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lifetime_Randomness_Bind, "ParticleProcessMaterial", "get_lifetime_randomness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Lifetime_Randomness;

   Get_Sub_Emitter_Mode_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.SubEmitterMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sub_Emitter_Mode_Bind, "ParticleProcessMaterial", "get_sub_emitter_mode", 2399052877,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ParticleProcessMaterial.SubEmitterMode'Enum_Val (Result);
   end Get_Sub_Emitter_Mode;

   Set_Sub_Emitter_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.SubEmitterMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.SubEmitterMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Sub_Emitter_Mode_Bind, "ParticleProcessMaterial", "set_sub_emitter_mode", 2161806672,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Mode;

   Get_Sub_Emitter_Frequency_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sub_Emitter_Frequency_Bind, "ParticleProcessMaterial", "get_sub_emitter_frequency",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Sub_Emitter_Frequency;

   Set_Sub_Emitter_Frequency_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Frequency
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Hz   : Long_Float) is
      Hz_Argument : aliased constant Long_Float := Hz;
   begin
      Runtime.Call (Set_Sub_Emitter_Frequency_Bind, "ParticleProcessMaterial", "set_sub_emitter_frequency", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Hz_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Frequency;

   Get_Sub_Emitter_Amount_At_End_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Amount_At_End
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sub_Emitter_Amount_At_End_Bind, "ParticleProcessMaterial", "get_sub_emitter_amount_at_end",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sub_Emitter_Amount_At_End;

   Set_Sub_Emitter_Amount_At_End_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Amount_At_End
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Sub_Emitter_Amount_At_End_Bind, "ParticleProcessMaterial", "set_sub_emitter_amount_at_end",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Amount_At_End;

   Get_Sub_Emitter_Amount_At_Collision_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Amount_At_Collision
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sub_Emitter_Amount_At_Collision_Bind, "ParticleProcessMaterial",
         "get_sub_emitter_amount_at_collision", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sub_Emitter_Amount_At_Collision;

   Set_Sub_Emitter_Amount_At_Collision_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Amount_At_Collision
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Sub_Emitter_Amount_At_Collision_Bind, "ParticleProcessMaterial",
         "set_sub_emitter_amount_at_collision", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Amount_At_Collision;

   Get_Sub_Emitter_Amount_At_Start_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Amount_At_Start
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sub_Emitter_Amount_At_Start_Bind, "ParticleProcessMaterial",
         "get_sub_emitter_amount_at_start", 3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Get_Sub_Emitter_Amount_At_Start;

   Set_Sub_Emitter_Amount_At_Start_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Amount_At_Start
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Sub_Emitter_Amount_At_Start_Bind, "ParticleProcessMaterial",
         "set_sub_emitter_amount_at_start", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Amount_At_Start;

   Get_Sub_Emitter_Keep_Velocity_Bind : Runtime.Method_Cache;

   function Get_Sub_Emitter_Keep_Velocity
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Sub_Emitter_Keep_Velocity_Bind, "ParticleProcessMaterial", "get_sub_emitter_keep_velocity",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Sub_Emitter_Keep_Velocity;

   Set_Sub_Emitter_Keep_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Sub_Emitter_Keep_Velocity
     (Self   : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Sub_Emitter_Keep_Velocity_Bind, "ParticleProcessMaterial", "set_sub_emitter_keep_velocity",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Sub_Emitter_Keep_Velocity;

   Set_Attractor_Interaction_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Attractor_Interaction_Enabled
     (Self    : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Attractor_Interaction_Enabled_Bind, "ParticleProcessMaterial",
         "set_attractor_interaction_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Attractor_Interaction_Enabled;

   Is_Attractor_Interaction_Enabled_Bind : Runtime.Method_Cache;

   function Is_Attractor_Interaction_Enabled
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Attractor_Interaction_Enabled_Bind, "ParticleProcessMaterial",
         "is_attractor_interaction_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Attractor_Interaction_Enabled;

   Set_Collision_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Mode : Godot.ParticleProcessMaterial.CollisionMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ParticleProcessMaterial.CollisionMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Collision_Mode_Bind, "ParticleProcessMaterial", "set_collision_mode", 653804659,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Collision_Mode;

   Get_Collision_Mode_Bind : Runtime.Method_Cache;

   function Get_Collision_Mode
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial)
     return Godot.ParticleProcessMaterial.CollisionMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mode_Bind, "ParticleProcessMaterial", "get_collision_mode", 139371864,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ParticleProcessMaterial.CollisionMode'Enum_Val (Result);
   end Get_Collision_Mode;

   Set_Collision_Use_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Use_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Radius : Boolean) is
      Radius_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Radius);
   begin
      Runtime.Call (Set_Collision_Use_Scale_Bind, "ParticleProcessMaterial", "set_collision_use_scale", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Collision_Use_Scale;

   Is_Collision_Using_Scale_Bind : Runtime.Method_Cache;

   function Is_Collision_Using_Scale (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collision_Using_Scale_Bind, "ParticleProcessMaterial", "is_collision_using_scale", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collision_Using_Scale;

   Set_Collision_Friction_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Friction : Float) is
      Friction_Argument : aliased constant Long_Float := Long_Float (Friction);
   begin
      Runtime.Call (Set_Collision_Friction_Bind, "ParticleProcessMaterial", "set_collision_friction", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Friction_Argument'Address], System.Null_Address);
   end Set_Collision_Friction;

   Get_Collision_Friction_Bind : Runtime.Method_Cache;

   function Get_Collision_Friction (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Friction_Bind, "ParticleProcessMaterial", "get_collision_friction", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Friction;

   Set_Collision_Bounce_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial; Bounce : Float) is
      Bounce_Argument : aliased constant Long_Float := Long_Float (Bounce);
   begin
      Runtime.Call (Set_Collision_Bounce_Bind, "ParticleProcessMaterial", "set_collision_bounce", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounce_Argument'Address], System.Null_Address);
   end Set_Collision_Bounce;

   Get_Collision_Bounce_Bind : Runtime.Method_Cache;

   function Get_Collision_Bounce (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Collision_Bounce_Bind, "ParticleProcessMaterial", "get_collision_bounce", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Collision_Bounce;

   Set_Using_Rotation_Velocity_3d_Bind : Runtime.Method_Cache;

   procedure Set_Using_Rotation_Velocity_3d
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Use_Rotation_Velocity_3d : Boolean) is
      Use_Rotation_Velocity_3d_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Use_Rotation_Velocity_3d);
   begin
      Runtime.Call (Set_Using_Rotation_Velocity_3d_Bind, "ParticleProcessMaterial", "set_using_rotation_velocity_3d",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Use_Rotation_Velocity_3d_Argument'Address],
         System.Null_Address);
   end Set_Using_Rotation_Velocity_3d;

   Is_Using_Rotation_Velocity_3d_Bind : Runtime.Method_Cache;

   function Is_Using_Rotation_Velocity_3d
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Rotation_Velocity_3d_Bind, "ParticleProcessMaterial", "is_using_rotation_velocity_3d",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Rotation_Velocity_3d;

   Set_Rotation_Velocity_3d_Max_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Velocity_3d_Max
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Max : Godot.Vector3) is
      Rotation_Velocity_3d_Max_Argument : aliased constant Godot.Vector3 := Rotation_Velocity_3d_Max;
   begin
      Runtime.Call (Set_Rotation_Velocity_3d_Max_Bind, "ParticleProcessMaterial", "set_rotation_velocity_3d_max",
         3460891852, Runtime.Not_Null (Godot.Handle (Self)), [Rotation_Velocity_3d_Max_Argument'Address],
         System.Null_Address);
   end Set_Rotation_Velocity_3d_Max;

   Get_Rotation_Velocity_3d_Max_Bind : Runtime.Method_Cache;

   function Get_Rotation_Velocity_3d_Max
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_Velocity_3d_Max_Bind, "ParticleProcessMaterial", "get_rotation_velocity_3d_max",
         3360562783, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_Velocity_3d_Max;

   Set_Rotation_Velocity_3d_Min_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Velocity_3d_Min
     (Self                     : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Min : Godot.Vector3) is
      Rotation_Velocity_3d_Min_Argument : aliased constant Godot.Vector3 := Rotation_Velocity_3d_Min;
   begin
      Runtime.Call (Set_Rotation_Velocity_3d_Min_Bind, "ParticleProcessMaterial", "set_rotation_velocity_3d_min",
         3460891852, Runtime.Not_Null (Godot.Handle (Self)), [Rotation_Velocity_3d_Min_Argument'Address],
         System.Null_Address);
   end Set_Rotation_Velocity_3d_Min;

   Get_Rotation_Velocity_3d_Min_Bind : Runtime.Method_Cache;

   function Get_Rotation_Velocity_3d_Min
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Rotation_Velocity_3d_Min_Bind, "ParticleProcessMaterial", "get_rotation_velocity_3d_min",
         3360562783, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Rotation_Velocity_3d_Min;

   Set_Rotation_Velocity_3d_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Rotation_Velocity_3d_Curve
     (Self                       : Godot.ParticleProcessMaterial.ParticleProcessMaterial;
      Rotation_Velocity_3d_Curve : Godot.Texture2D.Texture2D'Class) is
      Rotation_Velocity_3d_Curve_Argument : aliased constant System.Address :=
        Godot.Handle (Rotation_Velocity_3d_Curve);
   begin
      Runtime.Call (Set_Rotation_Velocity_3d_Curve_Bind, "ParticleProcessMaterial", "set_rotation_velocity_3d_curve",
         4051416890, Runtime.Not_Null (Godot.Handle (Self)), [Rotation_Velocity_3d_Curve_Argument'Address],
         System.Null_Address);
   end Set_Rotation_Velocity_3d_Curve;

   Get_Rotation_Velocity_3d_Curve_Bind : Runtime.Method_Cache;

   function Get_Rotation_Velocity_3d_Curve
     (Self : Godot.ParticleProcessMaterial.ParticleProcessMaterial) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Rotation_Velocity_3d_Curve_Bind, "ParticleProcessMaterial", "get_rotation_velocity_3d_curve",
         3635182373, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Rotation_Velocity_3d_Curve;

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
      Get_Shader_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Shader_Rid;
      procedure Get_Shader_Rid_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Rid
          (Extended, Get_Shader_Rid_Callback);
      Get_Shader_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := Get_Shader_Mode;
      procedure Get_Shader_Mode_Thunk
        is new Godot.Virtuals.Material.Get_Shader_Mode
          (Extended, Get_Shader_Mode_Callback);
      Can_Do_Next_Pass_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Do_Next_Pass;
      procedure Can_Do_Next_Pass_Thunk
        is new Godot.Virtuals.Material.Can_Do_Next_Pass
          (Extended, Can_Do_Next_Pass_Callback);
      Can_Use_Render_Priority_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Can_Use_Render_Priority;
      procedure Can_Use_Render_Priority_Thunk
        is new Godot.Virtuals.Material.Can_Use_Render_Priority
          (Extended, Can_Use_Render_Priority_Callback);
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
         Class := Registry.New_Class (Name, "ParticleProcessMaterial", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Shader_Rid /= null then
            Registry.Add_Virtual (Class, "_get_shader_rid", Get_Shader_Rid_Thunk'Unrestricted_Access);
         end if;
         if Get_Shader_Mode /= null then
            Registry.Add_Virtual (Class, "_get_shader_mode", Get_Shader_Mode_Thunk'Unrestricted_Access);
         end if;
         if Can_Do_Next_Pass /= null then
            Registry.Add_Virtual (Class, "_can_do_next_pass", Can_Do_Next_Pass_Thunk'Unrestricted_Access);
         end if;
         if Can_Use_Render_Priority /= null then
            Registry.Add_Virtual (Class, "_can_use_render_priority", Can_Use_Render_Priority_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("ParticleProcessMaterial", Godot.ParticleProcessMaterial.ParticleProcessMaterial'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ParticleProcessMaterial;
