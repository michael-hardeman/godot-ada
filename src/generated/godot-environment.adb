--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Sky;
with Godot.Texture;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Environment is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Environment.Environment do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Environment'Class is
   begin
      return Environment'Class (Runtime.Construct_Object ("Environment", Environment'Tag));
   end Create;

   Set_Background_Bind : Runtime.Method_Cache;

   procedure Set_Background (Self : Godot.Environment.Environment; Mode : Godot.Environment.BGMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.BGMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Background_Bind, "Environment", "set_background", 4071623990,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Background;

   Get_Background_Bind : Runtime.Method_Cache;

   function Get_Background (Self : Godot.Environment.Environment) return Godot.Environment.BGMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Background_Bind, "Environment", "get_background", 1843210413,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.BGMode'Enum_Val (Result);
   end Get_Background;

   Set_Sky_Bind : Runtime.Method_Cache;

   procedure Set_Sky (Self : Godot.Environment.Environment; Sky_Value : Godot.Sky.Sky'Class) is
      Sky_Value_Argument : aliased constant System.Address := Godot.Handle (Sky_Value);
   begin
      Runtime.Call (Set_Sky_Bind, "Environment", "set_sky", 3336722921, Runtime.Not_Null (Godot.Handle (Self)),
         [Sky_Value_Argument'Address], System.Null_Address);
   end Set_Sky;

   Get_Sky_Bind : Runtime.Method_Cache;

   function Get_Sky (Self : Godot.Environment.Environment) return Godot.Sky.Sky'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Sky_Bind, "Environment", "get_sky", 1177136966, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Sky.Sky'Class (Runtime.Wrap (Result, Godot.Sky.Sky'Tag, Owned => True));
   end Get_Sky;

   Set_Sky_Custom_Fov_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Custom_Fov (Self : Godot.Environment.Environment; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Sky_Custom_Fov_Bind, "Environment", "set_sky_custom_fov", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Sky_Custom_Fov;

   Get_Sky_Custom_Fov_Bind : Runtime.Method_Cache;

   function Get_Sky_Custom_Fov (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sky_Custom_Fov_Bind, "Environment", "get_sky_custom_fov", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sky_Custom_Fov;

   Set_Sky_Rotation_Bind : Runtime.Method_Cache;

   procedure Set_Sky_Rotation (Self : Godot.Environment.Environment; Euler_Radians : Godot.Vector3) is
      Euler_Radians_Argument : aliased constant Godot.Vector3 := Euler_Radians;
   begin
      Runtime.Call (Set_Sky_Rotation_Bind, "Environment", "set_sky_rotation", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Euler_Radians_Argument'Address], System.Null_Address);
   end Set_Sky_Rotation;

   Get_Sky_Rotation_Bind : Runtime.Method_Cache;

   function Get_Sky_Rotation (Self : Godot.Environment.Environment) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Sky_Rotation_Bind, "Environment", "get_sky_rotation", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Sky_Rotation;

   Set_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Set_Bg_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Bg_Color_Bind, "Environment", "set_bg_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Bg_Color;

   Get_Bg_Color_Bind : Runtime.Method_Cache;

   function Get_Bg_Color (Self : Godot.Environment.Environment) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Bg_Color_Bind, "Environment", "get_bg_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bg_Color;

   Set_Bg_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Bg_Energy_Multiplier (Self : Godot.Environment.Environment; Energy : Float) is
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Set_Bg_Energy_Multiplier_Bind, "Environment", "set_bg_energy_multiplier", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Energy_Argument'Address], System.Null_Address);
   end Set_Bg_Energy_Multiplier;

   Get_Bg_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Bg_Energy_Multiplier (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bg_Energy_Multiplier_Bind, "Environment", "get_bg_energy_multiplier", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bg_Energy_Multiplier;

   Set_Bg_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Bg_Intensity (Self : Godot.Environment.Environment; Energy : Float) is
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Set_Bg_Intensity_Bind, "Environment", "set_bg_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Energy_Argument'Address], System.Null_Address);
   end Set_Bg_Intensity;

   Get_Bg_Intensity_Bind : Runtime.Method_Cache;

   function Get_Bg_Intensity (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bg_Intensity_Bind, "Environment", "get_bg_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bg_Intensity;

   Set_Canvas_Max_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Canvas_Max_Layer (Self : Godot.Environment.Environment; Layer : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Canvas_Max_Layer_Bind, "Environment", "set_canvas_max_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Set_Canvas_Max_Layer;

   Get_Canvas_Max_Layer_Bind : Runtime.Method_Cache;

   function Get_Canvas_Max_Layer (Self : Godot.Environment.Environment) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Canvas_Max_Layer_Bind, "Environment", "get_canvas_max_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Canvas_Max_Layer;

   Set_Camera_Feed_Id_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Feed_Id (Self : Godot.Environment.Environment; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Camera_Feed_Id_Bind, "Environment", "set_camera_feed_id", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Set_Camera_Feed_Id;

   Get_Camera_Feed_Id_Bind : Runtime.Method_Cache;

   function Get_Camera_Feed_Id (Self : Godot.Environment.Environment) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Camera_Feed_Id_Bind, "Environment", "get_camera_feed_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Camera_Feed_Id;

   Set_Ambient_Light_Color_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Light_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Ambient_Light_Color_Bind, "Environment", "set_ambient_light_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Ambient_Light_Color;

   Get_Ambient_Light_Color_Bind : Runtime.Method_Cache;

   function Get_Ambient_Light_Color (Self : Godot.Environment.Environment) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Ambient_Light_Color_Bind, "Environment", "get_ambient_light_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Ambient_Light_Color;

   Set_Ambient_Source_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Source (Self : Godot.Environment.Environment; Source : Godot.Environment.AmbientSource) is
      Source_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.AmbientSource'Enum_Rep (Source);
   begin
      Runtime.Call (Set_Ambient_Source_Bind, "Environment", "set_ambient_source", 2607780160,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Argument'Address], System.Null_Address);
   end Set_Ambient_Source;

   Get_Ambient_Source_Bind : Runtime.Method_Cache;

   function Get_Ambient_Source (Self : Godot.Environment.Environment) return Godot.Environment.AmbientSource is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ambient_Source_Bind, "Environment", "get_ambient_source", 67453933,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.AmbientSource'Enum_Val (Result);
   end Get_Ambient_Source;

   Set_Ambient_Light_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Light_Energy (Self : Godot.Environment.Environment; Energy : Float) is
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Set_Ambient_Light_Energy_Bind, "Environment", "set_ambient_light_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Energy_Argument'Address], System.Null_Address);
   end Set_Ambient_Light_Energy;

   Get_Ambient_Light_Energy_Bind : Runtime.Method_Cache;

   function Get_Ambient_Light_Energy (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ambient_Light_Energy_Bind, "Environment", "get_ambient_light_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ambient_Light_Energy;

   Set_Ambient_Light_Sky_Contribution_Bind : Runtime.Method_Cache;

   procedure Set_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Ambient_Light_Sky_Contribution_Bind, "Environment", "set_ambient_light_sky_contribution",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Ambient_Light_Sky_Contribution;

   Get_Ambient_Light_Sky_Contribution_Bind : Runtime.Method_Cache;

   function Get_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ambient_Light_Sky_Contribution_Bind, "Environment", "get_ambient_light_sky_contribution",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ambient_Light_Sky_Contribution;

   Set_Reflection_Source_Bind : Runtime.Method_Cache;

   procedure Set_Reflection_Source
     (Self   : Godot.Environment.Environment;
      Source : Godot.Environment.ReflectionSource) is
      Source_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.ReflectionSource'Enum_Rep (Source);
   begin
      Runtime.Call (Set_Reflection_Source_Bind, "Environment", "set_reflection_source", 299673197,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Argument'Address], System.Null_Address);
   end Set_Reflection_Source;

   Get_Reflection_Source_Bind : Runtime.Method_Cache;

   function Get_Reflection_Source (Self : Godot.Environment.Environment) return Godot.Environment.ReflectionSource is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Reflection_Source_Bind, "Environment", "get_reflection_source", 777700713,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.ReflectionSource'Enum_Val (Result);
   end Get_Reflection_Source;

   Set_Tonemapper_Bind : Runtime.Method_Cache;

   procedure Set_Tonemapper (Self : Godot.Environment.Environment; Mode : Godot.Environment.ToneMapper) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.ToneMapper'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Tonemapper_Bind, "Environment", "set_tonemapper", 1509116664,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Tonemapper;

   Get_Tonemapper_Bind : Runtime.Method_Cache;

   function Get_Tonemapper (Self : Godot.Environment.Environment) return Godot.Environment.ToneMapper is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tonemapper_Bind, "Environment", "get_tonemapper", 2908408137,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.ToneMapper'Enum_Val (Result);
   end Get_Tonemapper;

   Set_Tonemap_Exposure_Bind : Runtime.Method_Cache;

   procedure Set_Tonemap_Exposure (Self : Godot.Environment.Environment; Exposure : Float) is
      Exposure_Argument : aliased constant Long_Float := Long_Float (Exposure);
   begin
      Runtime.Call (Set_Tonemap_Exposure_Bind, "Environment", "set_tonemap_exposure", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Exposure_Argument'Address], System.Null_Address);
   end Set_Tonemap_Exposure;

   Get_Tonemap_Exposure_Bind : Runtime.Method_Cache;

   function Get_Tonemap_Exposure (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tonemap_Exposure_Bind, "Environment", "get_tonemap_exposure", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tonemap_Exposure;

   Set_Tonemap_White_Bind : Runtime.Method_Cache;

   procedure Set_Tonemap_White (Self : Godot.Environment.Environment; White : Float) is
      White_Argument : aliased constant Long_Float := Long_Float (White);
   begin
      Runtime.Call (Set_Tonemap_White_Bind, "Environment", "set_tonemap_white", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [White_Argument'Address], System.Null_Address);
   end Set_Tonemap_White;

   Get_Tonemap_White_Bind : Runtime.Method_Cache;

   function Get_Tonemap_White (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tonemap_White_Bind, "Environment", "get_tonemap_white", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tonemap_White;

   Set_Tonemap_Agx_White_Bind : Runtime.Method_Cache;

   procedure Set_Tonemap_Agx_White (Self : Godot.Environment.Environment; White : Float) is
      White_Argument : aliased constant Long_Float := Long_Float (White);
   begin
      Runtime.Call (Set_Tonemap_Agx_White_Bind, "Environment", "set_tonemap_agx_white", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [White_Argument'Address], System.Null_Address);
   end Set_Tonemap_Agx_White;

   Get_Tonemap_Agx_White_Bind : Runtime.Method_Cache;

   function Get_Tonemap_Agx_White (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tonemap_Agx_White_Bind, "Environment", "get_tonemap_agx_white", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tonemap_Agx_White;

   Set_Tonemap_Agx_Contrast_Bind : Runtime.Method_Cache;

   procedure Set_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment; Contrast : Float) is
      Contrast_Argument : aliased constant Long_Float := Long_Float (Contrast);
   begin
      Runtime.Call (Set_Tonemap_Agx_Contrast_Bind, "Environment", "set_tonemap_agx_contrast", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Contrast_Argument'Address], System.Null_Address);
   end Set_Tonemap_Agx_Contrast;

   Get_Tonemap_Agx_Contrast_Bind : Runtime.Method_Cache;

   function Get_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Tonemap_Agx_Contrast_Bind, "Environment", "get_tonemap_agx_contrast", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Tonemap_Agx_Contrast;

   Set_Ssr_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Ssr_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Ssr_Enabled_Bind, "Environment", "set_ssr_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Ssr_Enabled;

   Is_Ssr_Enabled_Bind : Runtime.Method_Cache;

   function Is_Ssr_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ssr_Enabled_Bind, "Environment", "is_ssr_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ssr_Enabled;

   Set_Ssr_Max_Steps_Bind : Runtime.Method_Cache;

   procedure Set_Ssr_Max_Steps (Self : Godot.Environment.Environment; Max_Steps : Integer) is
      Max_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Steps);
   begin
      Runtime.Call (Set_Ssr_Max_Steps_Bind, "Environment", "set_ssr_max_steps", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Steps_Argument'Address], System.Null_Address);
   end Set_Ssr_Max_Steps;

   Get_Ssr_Max_Steps_Bind : Runtime.Method_Cache;

   function Get_Ssr_Max_Steps (Self : Godot.Environment.Environment) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ssr_Max_Steps_Bind, "Environment", "get_ssr_max_steps", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Ssr_Max_Steps;

   Set_Ssr_Fade_In_Bind : Runtime.Method_Cache;

   procedure Set_Ssr_Fade_In (Self : Godot.Environment.Environment; Fade_In : Float) is
      Fade_In_Argument : aliased constant Long_Float := Long_Float (Fade_In);
   begin
      Runtime.Call (Set_Ssr_Fade_In_Bind, "Environment", "set_ssr_fade_in", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fade_In_Argument'Address], System.Null_Address);
   end Set_Ssr_Fade_In;

   Get_Ssr_Fade_In_Bind : Runtime.Method_Cache;

   function Get_Ssr_Fade_In (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssr_Fade_In_Bind, "Environment", "get_ssr_fade_in", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssr_Fade_In;

   Set_Ssr_Fade_Out_Bind : Runtime.Method_Cache;

   procedure Set_Ssr_Fade_Out (Self : Godot.Environment.Environment; Fade_Out : Float) is
      Fade_Out_Argument : aliased constant Long_Float := Long_Float (Fade_Out);
   begin
      Runtime.Call (Set_Ssr_Fade_Out_Bind, "Environment", "set_ssr_fade_out", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fade_Out_Argument'Address], System.Null_Address);
   end Set_Ssr_Fade_Out;

   Get_Ssr_Fade_Out_Bind : Runtime.Method_Cache;

   function Get_Ssr_Fade_Out (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssr_Fade_Out_Bind, "Environment", "get_ssr_fade_out", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssr_Fade_Out;

   Set_Ssr_Depth_Tolerance_Bind : Runtime.Method_Cache;

   procedure Set_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment; Depth_Tolerance : Float) is
      Depth_Tolerance_Argument : aliased constant Long_Float := Long_Float (Depth_Tolerance);
   begin
      Runtime.Call (Set_Ssr_Depth_Tolerance_Bind, "Environment", "set_ssr_depth_tolerance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Depth_Tolerance_Argument'Address], System.Null_Address);
   end Set_Ssr_Depth_Tolerance;

   Get_Ssr_Depth_Tolerance_Bind : Runtime.Method_Cache;

   function Get_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssr_Depth_Tolerance_Bind, "Environment", "get_ssr_depth_tolerance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssr_Depth_Tolerance;

   Set_Ssao_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Ssao_Enabled_Bind, "Environment", "set_ssao_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Ssao_Enabled;

   Is_Ssao_Enabled_Bind : Runtime.Method_Cache;

   function Is_Ssao_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ssao_Enabled_Bind, "Environment", "is_ssao_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ssao_Enabled;

   Set_Ssao_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Radius (Self : Godot.Environment.Environment; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Ssao_Radius_Bind, "Environment", "set_ssao_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Ssao_Radius;

   Get_Ssao_Radius_Bind : Runtime.Method_Cache;

   function Get_Ssao_Radius (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Radius_Bind, "Environment", "get_ssao_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Radius;

   Set_Ssao_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Intensity (Self : Godot.Environment.Environment; Intensity : Float) is
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Ssao_Intensity_Bind, "Environment", "set_ssao_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Intensity_Argument'Address], System.Null_Address);
   end Set_Ssao_Intensity;

   Get_Ssao_Intensity_Bind : Runtime.Method_Cache;

   function Get_Ssao_Intensity (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Intensity_Bind, "Environment", "get_ssao_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Intensity;

   Set_Ssao_Power_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Power (Self : Godot.Environment.Environment; Power : Float) is
      Power_Argument : aliased constant Long_Float := Long_Float (Power);
   begin
      Runtime.Call (Set_Ssao_Power_Bind, "Environment", "set_ssao_power", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Power_Argument'Address], System.Null_Address);
   end Set_Ssao_Power;

   Get_Ssao_Power_Bind : Runtime.Method_Cache;

   function Get_Ssao_Power (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Power_Bind, "Environment", "get_ssao_power", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Power;

   Set_Ssao_Detail_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Detail (Self : Godot.Environment.Environment; Detail : Float) is
      Detail_Argument : aliased constant Long_Float := Long_Float (Detail);
   begin
      Runtime.Call (Set_Ssao_Detail_Bind, "Environment", "set_ssao_detail", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Argument'Address], System.Null_Address);
   end Set_Ssao_Detail;

   Get_Ssao_Detail_Bind : Runtime.Method_Cache;

   function Get_Ssao_Detail (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Detail_Bind, "Environment", "get_ssao_detail", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Detail;

   Set_Ssao_Horizon_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Horizon (Self : Godot.Environment.Environment; Horizon : Float) is
      Horizon_Argument : aliased constant Long_Float := Long_Float (Horizon);
   begin
      Runtime.Call (Set_Ssao_Horizon_Bind, "Environment", "set_ssao_horizon", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Horizon_Argument'Address], System.Null_Address);
   end Set_Ssao_Horizon;

   Get_Ssao_Horizon_Bind : Runtime.Method_Cache;

   function Get_Ssao_Horizon (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Horizon_Bind, "Environment", "get_ssao_horizon", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Horizon;

   Set_Ssao_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float) is
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
   begin
      Runtime.Call (Set_Ssao_Sharpness_Bind, "Environment", "set_ssao_sharpness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sharpness_Argument'Address], System.Null_Address);
   end Set_Ssao_Sharpness;

   Get_Ssao_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Ssao_Sharpness (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Sharpness_Bind, "Environment", "get_ssao_sharpness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Sharpness;

   Set_Ssao_Direct_Light_Affect_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Ssao_Direct_Light_Affect_Bind, "Environment", "set_ssao_direct_light_affect", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Ssao_Direct_Light_Affect;

   Get_Ssao_Direct_Light_Affect_Bind : Runtime.Method_Cache;

   function Get_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Direct_Light_Affect_Bind, "Environment", "get_ssao_direct_light_affect", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Direct_Light_Affect;

   Set_Ssao_Ao_Channel_Affect_Bind : Runtime.Method_Cache;

   procedure Set_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Ssao_Ao_Channel_Affect_Bind, "Environment", "set_ssao_ao_channel_affect", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Ssao_Ao_Channel_Affect;

   Get_Ssao_Ao_Channel_Affect_Bind : Runtime.Method_Cache;

   function Get_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssao_Ao_Channel_Affect_Bind, "Environment", "get_ssao_ao_channel_affect", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssao_Ao_Channel_Affect;

   Set_Ssil_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Ssil_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Ssil_Enabled_Bind, "Environment", "set_ssil_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Ssil_Enabled;

   Is_Ssil_Enabled_Bind : Runtime.Method_Cache;

   function Is_Ssil_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ssil_Enabled_Bind, "Environment", "is_ssil_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ssil_Enabled;

   Set_Ssil_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Ssil_Radius (Self : Godot.Environment.Environment; Radius : Float) is
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Ssil_Radius_Bind, "Environment", "set_ssil_radius", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Radius_Argument'Address], System.Null_Address);
   end Set_Ssil_Radius;

   Get_Ssil_Radius_Bind : Runtime.Method_Cache;

   function Get_Ssil_Radius (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssil_Radius_Bind, "Environment", "get_ssil_radius", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssil_Radius;

   Set_Ssil_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Ssil_Intensity (Self : Godot.Environment.Environment; Intensity : Float) is
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Ssil_Intensity_Bind, "Environment", "set_ssil_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Intensity_Argument'Address], System.Null_Address);
   end Set_Ssil_Intensity;

   Get_Ssil_Intensity_Bind : Runtime.Method_Cache;

   function Get_Ssil_Intensity (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssil_Intensity_Bind, "Environment", "get_ssil_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssil_Intensity;

   Set_Ssil_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Ssil_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float) is
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
   begin
      Runtime.Call (Set_Ssil_Sharpness_Bind, "Environment", "set_ssil_sharpness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sharpness_Argument'Address], System.Null_Address);
   end Set_Ssil_Sharpness;

   Get_Ssil_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Ssil_Sharpness (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssil_Sharpness_Bind, "Environment", "get_ssil_sharpness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssil_Sharpness;

   Set_Ssil_Normal_Rejection_Bind : Runtime.Method_Cache;

   procedure Set_Ssil_Normal_Rejection (Self : Godot.Environment.Environment; Normal_Rejection : Float) is
      Normal_Rejection_Argument : aliased constant Long_Float := Long_Float (Normal_Rejection);
   begin
      Runtime.Call (Set_Ssil_Normal_Rejection_Bind, "Environment", "set_ssil_normal_rejection", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Rejection_Argument'Address], System.Null_Address);
   end Set_Ssil_Normal_Rejection;

   Get_Ssil_Normal_Rejection_Bind : Runtime.Method_Cache;

   function Get_Ssil_Normal_Rejection (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ssil_Normal_Rejection_Bind, "Environment", "get_ssil_normal_rejection", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ssil_Normal_Rejection;

   Set_Sdfgi_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Sdfgi_Enabled_Bind, "Environment", "set_sdfgi_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Enabled;

   Is_Sdfgi_Enabled_Bind : Runtime.Method_Cache;

   function Is_Sdfgi_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sdfgi_Enabled_Bind, "Environment", "is_sdfgi_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sdfgi_Enabled;

   Set_Sdfgi_Cascades_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Cascades (Self : Godot.Environment.Environment; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Sdfgi_Cascades_Bind, "Environment", "set_sdfgi_cascades", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Cascades;

   Get_Sdfgi_Cascades_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Cascades (Self : Godot.Environment.Environment) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sdfgi_Cascades_Bind, "Environment", "get_sdfgi_cascades", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sdfgi_Cascades;

   Set_Sdfgi_Min_Cell_Size_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Sdfgi_Min_Cell_Size_Bind, "Environment", "set_sdfgi_min_cell_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Min_Cell_Size;

   Get_Sdfgi_Min_Cell_Size_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Min_Cell_Size_Bind, "Environment", "get_sdfgi_min_cell_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Min_Cell_Size;

   Set_Sdfgi_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Max_Distance (Self : Godot.Environment.Environment; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Sdfgi_Max_Distance_Bind, "Environment", "set_sdfgi_max_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Max_Distance;

   Get_Sdfgi_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Max_Distance (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Max_Distance_Bind, "Environment", "get_sdfgi_max_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Max_Distance;

   Set_Sdfgi_Cascade_0_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Sdfgi_Cascade_0_Distance_Bind, "Environment", "set_sdfgi_cascade0_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Cascade_0_Distance;

   Get_Sdfgi_Cascade_0_Distance_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Cascade_0_Distance_Bind, "Environment", "get_sdfgi_cascade0_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Cascade_0_Distance;

   Set_Sdfgi_Y_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Y_Scale (Self : Godot.Environment.Environment; Scale : Godot.Environment.SDFGIYScale) is
      Scale_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.SDFGIYScale'Enum_Rep (Scale);
   begin
      Runtime.Call (Set_Sdfgi_Y_Scale_Bind, "Environment", "set_sdfgi_y_scale", 3608608372,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Y_Scale;

   Get_Sdfgi_Y_Scale_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Y_Scale (Self : Godot.Environment.Environment) return Godot.Environment.SDFGIYScale is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sdfgi_Y_Scale_Bind, "Environment", "get_sdfgi_y_scale", 2568002245,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.SDFGIYScale'Enum_Val (Result);
   end Get_Sdfgi_Y_Scale;

   Set_Sdfgi_Use_Occlusion_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Use_Occlusion (Self : Godot.Environment.Environment; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Sdfgi_Use_Occlusion_Bind, "Environment", "set_sdfgi_use_occlusion", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Use_Occlusion;

   Is_Sdfgi_Using_Occlusion_Bind : Runtime.Method_Cache;

   function Is_Sdfgi_Using_Occlusion (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sdfgi_Using_Occlusion_Bind, "Environment", "is_sdfgi_using_occlusion", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sdfgi_Using_Occlusion;

   Set_Sdfgi_Bounce_Feedback_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Sdfgi_Bounce_Feedback_Bind, "Environment", "set_sdfgi_bounce_feedback", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Bounce_Feedback;

   Get_Sdfgi_Bounce_Feedback_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Bounce_Feedback_Bind, "Environment", "get_sdfgi_bounce_feedback", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Bounce_Feedback;

   Set_Sdfgi_Read_Sky_Light_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Read_Sky_Light (Self : Godot.Environment.Environment; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Sdfgi_Read_Sky_Light_Bind, "Environment", "set_sdfgi_read_sky_light", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Read_Sky_Light;

   Is_Sdfgi_Reading_Sky_Light_Bind : Runtime.Method_Cache;

   function Is_Sdfgi_Reading_Sky_Light (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Sdfgi_Reading_Sky_Light_Bind, "Environment", "is_sdfgi_reading_sky_light", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Sdfgi_Reading_Sky_Light;

   Set_Sdfgi_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Energy (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Sdfgi_Energy_Bind, "Environment", "set_sdfgi_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Energy;

   Get_Sdfgi_Energy_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Energy (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Energy_Bind, "Environment", "get_sdfgi_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Energy;

   Set_Sdfgi_Normal_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Sdfgi_Normal_Bias_Bind, "Environment", "set_sdfgi_normal_bias", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Bias_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Normal_Bias;

   Get_Sdfgi_Normal_Bias_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Normal_Bias_Bind, "Environment", "get_sdfgi_normal_bias", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Normal_Bias;

   Set_Sdfgi_Probe_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Sdfgi_Probe_Bias_Bind, "Environment", "set_sdfgi_probe_bias", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Bias_Argument'Address], System.Null_Address);
   end Set_Sdfgi_Probe_Bias;

   Get_Sdfgi_Probe_Bias_Bind : Runtime.Method_Cache;

   function Get_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Sdfgi_Probe_Bias_Bind, "Environment", "get_sdfgi_probe_bias", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Sdfgi_Probe_Bias;

   Set_Glow_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Glow_Enabled_Bind, "Environment", "set_glow_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Glow_Enabled;

   Is_Glow_Enabled_Bind : Runtime.Method_Cache;

   function Is_Glow_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Glow_Enabled_Bind, "Environment", "is_glow_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Glow_Enabled;

   Set_Glow_Level_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Level
     (Self      : Godot.Environment.Environment;
      Idx       : Integer;
      Intensity : Float) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Glow_Level_Bind, "Environment", "set_glow_level", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Intensity_Argument'Address],
         System.Null_Address);
   end Set_Glow_Level;

   Get_Glow_Level_Bind : Runtime.Method_Cache;

   function Get_Glow_Level (Self : Godot.Environment.Environment; Idx : Integer) return Float is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Level_Bind, "Environment", "get_glow_level", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Glow_Level;

   Set_Glow_Normalized_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Normalized (Self : Godot.Environment.Environment; Normalize : Boolean) is
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
   begin
      Runtime.Call (Set_Glow_Normalized_Bind, "Environment", "set_glow_normalized", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Normalize_Argument'Address], System.Null_Address);
   end Set_Glow_Normalized;

   Is_Glow_Normalized_Bind : Runtime.Method_Cache;

   function Is_Glow_Normalized (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Glow_Normalized_Bind, "Environment", "is_glow_normalized", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Glow_Normalized;

   Set_Glow_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Intensity (Self : Godot.Environment.Environment; Intensity : Float) is
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Set_Glow_Intensity_Bind, "Environment", "set_glow_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Intensity_Argument'Address], System.Null_Address);
   end Set_Glow_Intensity;

   Get_Glow_Intensity_Bind : Runtime.Method_Cache;

   function Get_Glow_Intensity (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Intensity_Bind, "Environment", "get_glow_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Intensity;

   Set_Glow_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Strength (Self : Godot.Environment.Environment; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Glow_Strength_Bind, "Environment", "set_glow_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Glow_Strength;

   Get_Glow_Strength_Bind : Runtime.Method_Cache;

   function Get_Glow_Strength (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Strength_Bind, "Environment", "get_glow_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Strength;

   Set_Glow_Mix_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Mix (Self : Godot.Environment.Environment; Mix : Float) is
      Mix_Argument : aliased constant Long_Float := Long_Float (Mix);
   begin
      Runtime.Call (Set_Glow_Mix_Bind, "Environment", "set_glow_mix", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Mix_Argument'Address], System.Null_Address);
   end Set_Glow_Mix;

   Get_Glow_Mix_Bind : Runtime.Method_Cache;

   function Get_Glow_Mix (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Mix_Bind, "Environment", "get_glow_mix", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Mix;

   Set_Glow_Bloom_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Bloom (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Glow_Bloom_Bind, "Environment", "set_glow_bloom", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Glow_Bloom;

   Get_Glow_Bloom_Bind : Runtime.Method_Cache;

   function Get_Glow_Bloom (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Bloom_Bind, "Environment", "get_glow_bloom", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Bloom;

   Set_Glow_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Blend_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.GlowBlendMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.GlowBlendMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Glow_Blend_Mode_Bind, "Environment", "set_glow_blend_mode", 2561587761,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Glow_Blend_Mode;

   Get_Glow_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Glow_Blend_Mode (Self : Godot.Environment.Environment) return Godot.Environment.GlowBlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Glow_Blend_Mode_Bind, "Environment", "get_glow_blend_mode", 1529667332,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.GlowBlendMode'Enum_Val (Result);
   end Get_Glow_Blend_Mode;

   Set_Glow_Hdr_Bleed_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Glow_Hdr_Bleed_Threshold_Bind, "Environment", "set_glow_hdr_bleed_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Glow_Hdr_Bleed_Threshold;

   Get_Glow_Hdr_Bleed_Threshold_Bind : Runtime.Method_Cache;

   function Get_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Hdr_Bleed_Threshold_Bind, "Environment", "get_glow_hdr_bleed_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Hdr_Bleed_Threshold;

   Set_Glow_Hdr_Bleed_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Glow_Hdr_Bleed_Scale_Bind, "Environment", "set_glow_hdr_bleed_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Glow_Hdr_Bleed_Scale;

   Get_Glow_Hdr_Bleed_Scale_Bind : Runtime.Method_Cache;

   function Get_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Hdr_Bleed_Scale_Bind, "Environment", "get_glow_hdr_bleed_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Hdr_Bleed_Scale;

   Set_Glow_Hdr_Luminance_Cap_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Glow_Hdr_Luminance_Cap_Bind, "Environment", "set_glow_hdr_luminance_cap", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Glow_Hdr_Luminance_Cap;

   Get_Glow_Hdr_Luminance_Cap_Bind : Runtime.Method_Cache;

   function Get_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Hdr_Luminance_Cap_Bind, "Environment", "get_glow_hdr_luminance_cap", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Hdr_Luminance_Cap;

   Set_Glow_Map_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Map_Strength (Self : Godot.Environment.Environment; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Glow_Map_Strength_Bind, "Environment", "set_glow_map_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Glow_Map_Strength;

   Get_Glow_Map_Strength_Bind : Runtime.Method_Cache;

   function Get_Glow_Map_Strength (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Glow_Map_Strength_Bind, "Environment", "get_glow_map_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Glow_Map_Strength;

   Set_Glow_Map_Bind : Runtime.Method_Cache;

   procedure Set_Glow_Map (Self : Godot.Environment.Environment; Mode : Godot.Texture.Texture'Class) is
      Mode_Argument : aliased constant System.Address := Godot.Handle (Mode);
   begin
      Runtime.Call (Set_Glow_Map_Bind, "Environment", "set_glow_map", 1790811099,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Glow_Map;

   Get_Glow_Map_Bind : Runtime.Method_Cache;

   function Get_Glow_Map (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Glow_Map_Bind, "Environment", "get_glow_map", 4037048985,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture.Texture'Class (Runtime.Wrap (Result, Godot.Texture.Texture'Tag, Owned => True));
   end Get_Glow_Map;

   Set_Fog_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Fog_Enabled_Bind, "Environment", "set_fog_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Fog_Enabled;

   Is_Fog_Enabled_Bind : Runtime.Method_Cache;

   function Is_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fog_Enabled_Bind, "Environment", "is_fog_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fog_Enabled;

   Set_Fog_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.FogMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Environment.FogMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Fog_Mode_Bind, "Environment", "set_fog_mode", 3059806579,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Fog_Mode;

   Get_Fog_Mode_Bind : Runtime.Method_Cache;

   function Get_Fog_Mode (Self : Godot.Environment.Environment) return Godot.Environment.FogMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fog_Mode_Bind, "Environment", "get_fog_mode", 2456062483,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Environment.FogMode'Enum_Val (Result);
   end Get_Fog_Mode;

   Set_Fog_Light_Color_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Light_Color (Self : Godot.Environment.Environment; Light_Color : Godot.Color) is
      Light_Color_Argument : aliased constant Godot.Color := Light_Color;
   begin
      Runtime.Call (Set_Fog_Light_Color_Bind, "Environment", "set_fog_light_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Color_Argument'Address], System.Null_Address);
   end Set_Fog_Light_Color;

   Get_Fog_Light_Color_Bind : Runtime.Method_Cache;

   function Get_Fog_Light_Color (Self : Godot.Environment.Environment) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Fog_Light_Color_Bind, "Environment", "get_fog_light_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Fog_Light_Color;

   Set_Fog_Light_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Light_Energy (Self : Godot.Environment.Environment; Light_Energy : Float) is
      Light_Energy_Argument : aliased constant Long_Float := Long_Float (Light_Energy);
   begin
      Runtime.Call (Set_Fog_Light_Energy_Bind, "Environment", "set_fog_light_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Energy_Argument'Address], System.Null_Address);
   end Set_Fog_Light_Energy;

   Get_Fog_Light_Energy_Bind : Runtime.Method_Cache;

   function Get_Fog_Light_Energy (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Light_Energy_Bind, "Environment", "get_fog_light_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Light_Energy;

   Set_Fog_Sun_Scatter_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Sun_Scatter (Self : Godot.Environment.Environment; Sun_Scatter : Float) is
      Sun_Scatter_Argument : aliased constant Long_Float := Long_Float (Sun_Scatter);
   begin
      Runtime.Call (Set_Fog_Sun_Scatter_Bind, "Environment", "set_fog_sun_scatter", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sun_Scatter_Argument'Address], System.Null_Address);
   end Set_Fog_Sun_Scatter;

   Get_Fog_Sun_Scatter_Bind : Runtime.Method_Cache;

   function Get_Fog_Sun_Scatter (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Sun_Scatter_Bind, "Environment", "get_fog_sun_scatter", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Sun_Scatter;

   Set_Fog_Density_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Density (Self : Godot.Environment.Environment; Density : Float) is
      Density_Argument : aliased constant Long_Float := Long_Float (Density);
   begin
      Runtime.Call (Set_Fog_Density_Bind, "Environment", "set_fog_density", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Density_Argument'Address], System.Null_Address);
   end Set_Fog_Density;

   Get_Fog_Density_Bind : Runtime.Method_Cache;

   function Get_Fog_Density (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Density_Bind, "Environment", "get_fog_density", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Density;

   Set_Fog_Height_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Height (Self : Godot.Environment.Environment; Height : Float) is
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Set_Fog_Height_Bind, "Environment", "set_fog_height", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Fog_Height;

   Get_Fog_Height_Bind : Runtime.Method_Cache;

   function Get_Fog_Height (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Height_Bind, "Environment", "get_fog_height", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Height;

   Set_Fog_Height_Density_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Height_Density (Self : Godot.Environment.Environment; Height_Density : Float) is
      Height_Density_Argument : aliased constant Long_Float := Long_Float (Height_Density);
   begin
      Runtime.Call (Set_Fog_Height_Density_Bind, "Environment", "set_fog_height_density", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Density_Argument'Address], System.Null_Address);
   end Set_Fog_Height_Density;

   Get_Fog_Height_Density_Bind : Runtime.Method_Cache;

   function Get_Fog_Height_Density (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Height_Density_Bind, "Environment", "get_fog_height_density", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Height_Density;

   Set_Fog_Aerial_Perspective_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Aerial_Perspective (Self : Godot.Environment.Environment; Aerial_Perspective : Float) is
      Aerial_Perspective_Argument : aliased constant Long_Float := Long_Float (Aerial_Perspective);
   begin
      Runtime.Call (Set_Fog_Aerial_Perspective_Bind, "Environment", "set_fog_aerial_perspective", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Aerial_Perspective_Argument'Address], System.Null_Address);
   end Set_Fog_Aerial_Perspective;

   Get_Fog_Aerial_Perspective_Bind : Runtime.Method_Cache;

   function Get_Fog_Aerial_Perspective (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Aerial_Perspective_Bind, "Environment", "get_fog_aerial_perspective", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Aerial_Perspective;

   Set_Fog_Sky_Affect_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float) is
      Sky_Affect_Argument : aliased constant Long_Float := Long_Float (Sky_Affect);
   begin
      Runtime.Call (Set_Fog_Sky_Affect_Bind, "Environment", "set_fog_sky_affect", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Affect_Argument'Address], System.Null_Address);
   end Set_Fog_Sky_Affect;

   Get_Fog_Sky_Affect_Bind : Runtime.Method_Cache;

   function Get_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Sky_Affect_Bind, "Environment", "get_fog_sky_affect", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Sky_Affect;

   Set_Fog_Depth_Curve_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Depth_Curve (Self : Godot.Environment.Environment; Curve : Float) is
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
   begin
      Runtime.Call (Set_Fog_Depth_Curve_Bind, "Environment", "set_fog_depth_curve", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Argument'Address], System.Null_Address);
   end Set_Fog_Depth_Curve;

   Get_Fog_Depth_Curve_Bind : Runtime.Method_Cache;

   function Get_Fog_Depth_Curve (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Depth_Curve_Bind, "Environment", "get_fog_depth_curve", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Depth_Curve;

   Set_Fog_Depth_Begin_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Depth_Begin (Self : Godot.Environment.Environment; Begin_Value : Float) is
      Begin_Value_Argument : aliased constant Long_Float := Long_Float (Begin_Value);
   begin
      Runtime.Call (Set_Fog_Depth_Begin_Bind, "Environment", "set_fog_depth_begin", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Begin_Value_Argument'Address], System.Null_Address);
   end Set_Fog_Depth_Begin;

   Get_Fog_Depth_Begin_Bind : Runtime.Method_Cache;

   function Get_Fog_Depth_Begin (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Depth_Begin_Bind, "Environment", "get_fog_depth_begin", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Depth_Begin;

   Set_Fog_Depth_End_Bind : Runtime.Method_Cache;

   procedure Set_Fog_Depth_End (Self : Godot.Environment.Environment; End_Value : Float) is
      End_Value_Argument : aliased constant Long_Float := Long_Float (End_Value);
   begin
      Runtime.Call (Set_Fog_Depth_End_Bind, "Environment", "set_fog_depth_end", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [End_Value_Argument'Address], System.Null_Address);
   end Set_Fog_Depth_End;

   Get_Fog_Depth_End_Bind : Runtime.Method_Cache;

   function Get_Fog_Depth_End (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fog_Depth_End_Bind, "Environment", "get_fog_depth_end", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fog_Depth_End;

   Set_Volumetric_Fog_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Volumetric_Fog_Enabled_Bind, "Environment", "set_volumetric_fog_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Enabled;

   Is_Volumetric_Fog_Enabled_Bind : Runtime.Method_Cache;

   function Is_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Volumetric_Fog_Enabled_Bind, "Environment", "is_volumetric_fog_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Volumetric_Fog_Enabled;

   Set_Volumetric_Fog_Emission_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Emission (Self : Godot.Environment.Environment; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Volumetric_Fog_Emission_Bind, "Environment", "set_volumetric_fog_emission", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Emission;

   Get_Volumetric_Fog_Emission_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Emission (Self : Godot.Environment.Environment) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Volumetric_Fog_Emission_Bind, "Environment", "get_volumetric_fog_emission", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Volumetric_Fog_Emission;

   Set_Volumetric_Fog_Albedo_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Volumetric_Fog_Albedo_Bind, "Environment", "set_volumetric_fog_albedo", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Albedo;

   Get_Volumetric_Fog_Albedo_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Volumetric_Fog_Albedo_Bind, "Environment", "get_volumetric_fog_albedo", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Volumetric_Fog_Albedo;

   Set_Volumetric_Fog_Density_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Density (Self : Godot.Environment.Environment; Density : Float) is
      Density_Argument : aliased constant Long_Float := Long_Float (Density);
   begin
      Runtime.Call (Set_Volumetric_Fog_Density_Bind, "Environment", "set_volumetric_fog_density", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Density_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Density;

   Get_Volumetric_Fog_Density_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Density (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Density_Bind, "Environment", "get_volumetric_fog_density", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Density;

   Set_Volumetric_Fog_Emission_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment; Begin_Value : Float) is
      Begin_Value_Argument : aliased constant Long_Float := Long_Float (Begin_Value);
   begin
      Runtime.Call (Set_Volumetric_Fog_Emission_Energy_Bind, "Environment", "set_volumetric_fog_emission_energy",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Begin_Value_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Emission_Energy;

   Get_Volumetric_Fog_Emission_Energy_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Emission_Energy_Bind, "Environment", "get_volumetric_fog_emission_energy",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Emission_Energy;

   Set_Volumetric_Fog_Anisotropy_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment; Anisotropy : Float) is
      Anisotropy_Argument : aliased constant Long_Float := Long_Float (Anisotropy);
   begin
      Runtime.Call (Set_Volumetric_Fog_Anisotropy_Bind, "Environment", "set_volumetric_fog_anisotropy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Anisotropy_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Anisotropy;

   Get_Volumetric_Fog_Anisotropy_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Anisotropy_Bind, "Environment", "get_volumetric_fog_anisotropy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Anisotropy;

   Set_Volumetric_Fog_Length_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Length (Self : Godot.Environment.Environment; Length : Float) is
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Set_Volumetric_Fog_Length_Bind, "Environment", "set_volumetric_fog_length", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Length_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Length;

   Get_Volumetric_Fog_Length_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Length (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Length_Bind, "Environment", "get_volumetric_fog_length", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Length;

   Set_Volumetric_Fog_Detail_Spread_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment; Detail_Spread : Float) is
      Detail_Spread_Argument : aliased constant Long_Float := Long_Float (Detail_Spread);
   begin
      Runtime.Call (Set_Volumetric_Fog_Detail_Spread_Bind, "Environment", "set_volumetric_fog_detail_spread",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Detail_Spread_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Detail_Spread;

   Get_Volumetric_Fog_Detail_Spread_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Detail_Spread_Bind, "Environment", "get_volumetric_fog_detail_spread",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Detail_Spread;

   Set_Volumetric_Fog_Gi_Inject_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment; Gi_Inject : Float) is
      Gi_Inject_Argument : aliased constant Long_Float := Long_Float (Gi_Inject);
   begin
      Runtime.Call (Set_Volumetric_Fog_Gi_Inject_Bind, "Environment", "set_volumetric_fog_gi_inject", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Gi_Inject_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Gi_Inject;

   Get_Volumetric_Fog_Gi_Inject_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Gi_Inject_Bind, "Environment", "get_volumetric_fog_gi_inject", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Gi_Inject;

   Set_Volumetric_Fog_Ambient_Inject_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment; Enabled : Float) is
      Enabled_Argument : aliased constant Long_Float := Long_Float (Enabled);
   begin
      Runtime.Call (Set_Volumetric_Fog_Ambient_Inject_Bind, "Environment", "set_volumetric_fog_ambient_inject",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Ambient_Inject;

   Get_Volumetric_Fog_Ambient_Inject_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Ambient_Inject_Bind, "Environment", "get_volumetric_fog_ambient_inject",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Ambient_Inject;

   Set_Volumetric_Fog_Sky_Affect_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float) is
      Sky_Affect_Argument : aliased constant Long_Float := Long_Float (Sky_Affect);
   begin
      Runtime.Call (Set_Volumetric_Fog_Sky_Affect_Bind, "Environment", "set_volumetric_fog_sky_affect", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Affect_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Sky_Affect;

   Get_Volumetric_Fog_Sky_Affect_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Sky_Affect_Bind, "Environment", "get_volumetric_fog_sky_affect", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Sky_Affect;

   Set_Volumetric_Fog_Temporal_Reprojection_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Temporal_Reprojection_Enabled
     (Self    : Godot.Environment.Environment;
      Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Volumetric_Fog_Temporal_Reprojection_Enabled_Bind, "Environment",
         "set_volumetric_fog_temporal_reprojection_enabled", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enabled_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Temporal_Reprojection_Enabled;

   Is_Volumetric_Fog_Temporal_Reprojection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Volumetric_Fog_Temporal_Reprojection_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Volumetric_Fog_Temporal_Reprojection_Enabled_Bind, "Environment",
         "is_volumetric_fog_temporal_reprojection_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Volumetric_Fog_Temporal_Reprojection_Enabled;

   Set_Volumetric_Fog_Temporal_Reprojection_Amount_Bind : Runtime.Method_Cache;

   procedure Set_Volumetric_Fog_Temporal_Reprojection_Amount
     (Self                         : Godot.Environment.Environment;
      Temporal_Reprojection_Amount : Float) is
      Temporal_Reprojection_Amount_Argument : aliased constant Long_Float := Long_Float (Temporal_Reprojection_Amount);
   begin
      Runtime.Call (Set_Volumetric_Fog_Temporal_Reprojection_Amount_Bind, "Environment",
         "set_volumetric_fog_temporal_reprojection_amount", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Temporal_Reprojection_Amount_Argument'Address], System.Null_Address);
   end Set_Volumetric_Fog_Temporal_Reprojection_Amount;

   Get_Volumetric_Fog_Temporal_Reprojection_Amount_Bind : Runtime.Method_Cache;

   function Get_Volumetric_Fog_Temporal_Reprojection_Amount (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Volumetric_Fog_Temporal_Reprojection_Amount_Bind, "Environment",
         "get_volumetric_fog_temporal_reprojection_amount", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Volumetric_Fog_Temporal_Reprojection_Amount;

   Set_Adjustment_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Adjustment_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Adjustment_Enabled_Bind, "Environment", "set_adjustment_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Adjustment_Enabled;

   Is_Adjustment_Enabled_Bind : Runtime.Method_Cache;

   function Is_Adjustment_Enabled (Self : Godot.Environment.Environment) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Adjustment_Enabled_Bind, "Environment", "is_adjustment_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Adjustment_Enabled;

   Set_Adjustment_Brightness_Bind : Runtime.Method_Cache;

   procedure Set_Adjustment_Brightness (Self : Godot.Environment.Environment; Brightness : Float) is
      Brightness_Argument : aliased constant Long_Float := Long_Float (Brightness);
   begin
      Runtime.Call (Set_Adjustment_Brightness_Bind, "Environment", "set_adjustment_brightness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Brightness_Argument'Address], System.Null_Address);
   end Set_Adjustment_Brightness;

   Get_Adjustment_Brightness_Bind : Runtime.Method_Cache;

   function Get_Adjustment_Brightness (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Adjustment_Brightness_Bind, "Environment", "get_adjustment_brightness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Adjustment_Brightness;

   Set_Adjustment_Contrast_Bind : Runtime.Method_Cache;

   procedure Set_Adjustment_Contrast (Self : Godot.Environment.Environment; Contrast : Float) is
      Contrast_Argument : aliased constant Long_Float := Long_Float (Contrast);
   begin
      Runtime.Call (Set_Adjustment_Contrast_Bind, "Environment", "set_adjustment_contrast", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Contrast_Argument'Address], System.Null_Address);
   end Set_Adjustment_Contrast;

   Get_Adjustment_Contrast_Bind : Runtime.Method_Cache;

   function Get_Adjustment_Contrast (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Adjustment_Contrast_Bind, "Environment", "get_adjustment_contrast", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Adjustment_Contrast;

   Set_Adjustment_Saturation_Bind : Runtime.Method_Cache;

   procedure Set_Adjustment_Saturation (Self : Godot.Environment.Environment; Saturation : Float) is
      Saturation_Argument : aliased constant Long_Float := Long_Float (Saturation);
   begin
      Runtime.Call (Set_Adjustment_Saturation_Bind, "Environment", "set_adjustment_saturation", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Saturation_Argument'Address], System.Null_Address);
   end Set_Adjustment_Saturation;

   Get_Adjustment_Saturation_Bind : Runtime.Method_Cache;

   function Get_Adjustment_Saturation (Self : Godot.Environment.Environment) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Adjustment_Saturation_Bind, "Environment", "get_adjustment_saturation", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Adjustment_Saturation;

   Set_Adjustment_Color_Correction_Bind : Runtime.Method_Cache;

   procedure Set_Adjustment_Color_Correction
     (Self             : Godot.Environment.Environment;
      Color_Correction : Godot.Texture.Texture'Class) is
      Color_Correction_Argument : aliased constant System.Address := Godot.Handle (Color_Correction);
   begin
      Runtime.Call (Set_Adjustment_Color_Correction_Bind, "Environment", "set_adjustment_color_correction",
         1790811099, Runtime.Not_Null (Godot.Handle (Self)), [Color_Correction_Argument'Address], System.Null_Address);
   end Set_Adjustment_Color_Correction;

   Get_Adjustment_Color_Correction_Bind : Runtime.Method_Cache;

   function Get_Adjustment_Color_Correction (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Adjustment_Color_Correction_Bind, "Environment", "get_adjustment_color_correction",
         4037048985, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture.Texture'Class (Runtime.Wrap (Result, Godot.Texture.Texture'Tag, Owned => True));
   end Get_Adjustment_Color_Correction;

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
         Class := Registry.New_Class (Name, "Environment", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Environment", Godot.Environment.Environment'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Environment;
