--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraAttributes;
with Godot.InputEvent;
with Godot.LightmapGIData;
with Godot.Runtime;
with Godot.Sky;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.VisualInstance3D;

package body Godot.LightmapGI is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.LightmapGI.LightmapGI do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return LightmapGI'Class is
   begin
      return LightmapGI'Class (Runtime.Construct_Object ("LightmapGI", LightmapGI'Tag));
   end Create;

   Set_Light_Data_Bind : Runtime.Method_Cache;

   procedure Set_Light_Data (Self : Godot.LightmapGI.LightmapGI; Data : Godot.LightmapGIData.LightmapGIData'Class) is
      Data_Argument : aliased constant System.Address := Godot.Handle (Data);
   begin
      Runtime.Call (Set_Light_Data_Bind, "LightmapGI", "set_light_data", 1790597277,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Argument'Address], System.Null_Address);
   end Set_Light_Data;

   Get_Light_Data_Bind : Runtime.Method_Cache;

   function Get_Light_Data (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.LightmapGIData'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Light_Data_Bind, "LightmapGI", "get_light_data", 290354153,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LightmapGIData.LightmapGIData'Class (Runtime.Wrap (Result, Godot.LightmapGIData.LightmapGIData'Tag,
         Owned => True));
   end Get_Light_Data;

   Set_Bake_Quality_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Quality (Self : Godot.LightmapGI.LightmapGI; Bake_Quality : Godot.LightmapGI.BakeQuality) is
      Bake_Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LightmapGI.BakeQuality'Enum_Rep (Bake_Quality);
   begin
      Runtime.Call (Set_Bake_Quality_Bind, "LightmapGI", "set_bake_quality", 1192215803,
         Runtime.Not_Null (Godot.Handle (Self)), [Bake_Quality_Argument'Address], System.Null_Address);
   end Set_Bake_Quality;

   Get_Bake_Quality_Bind : Runtime.Method_Cache;

   function Get_Bake_Quality (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.BakeQuality is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bake_Quality_Bind, "LightmapGI", "get_bake_quality", 688832735,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LightmapGI.BakeQuality'Enum_Val (Result);
   end Get_Bake_Quality;

   Set_Bounces_Bind : Runtime.Method_Cache;

   procedure Set_Bounces (Self : Godot.LightmapGI.LightmapGI; Bounces : Integer) is
      Bounces_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bounces);
   begin
      Runtime.Call (Set_Bounces_Bind, "LightmapGI", "set_bounces", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Bounces_Argument'Address], System.Null_Address);
   end Set_Bounces;

   Get_Bounces_Bind : Runtime.Method_Cache;

   function Get_Bounces (Self : Godot.LightmapGI.LightmapGI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Bounces_Bind, "LightmapGI", "get_bounces", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Bounces;

   Set_Bounce_Indirect_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI; Bounce_Indirect_Energy : Float) is
      Bounce_Indirect_Energy_Argument : aliased constant Long_Float := Long_Float (Bounce_Indirect_Energy);
   begin
      Runtime.Call (Set_Bounce_Indirect_Energy_Bind, "LightmapGI", "set_bounce_indirect_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounce_Indirect_Energy_Argument'Address], System.Null_Address);
   end Set_Bounce_Indirect_Energy;

   Get_Bounce_Indirect_Energy_Bind : Runtime.Method_Cache;

   function Get_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bounce_Indirect_Energy_Bind, "LightmapGI", "get_bounce_indirect_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bounce_Indirect_Energy;

   Set_Generate_Probes_Bind : Runtime.Method_Cache;

   procedure Set_Generate_Probes (Self : Godot.LightmapGI.LightmapGI; Subdivision : Godot.LightmapGI.GenerateProbes) is
      Subdivision_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.LightmapGI.GenerateProbes'Enum_Rep (Subdivision);
   begin
      Runtime.Call (Set_Generate_Probes_Bind, "LightmapGI", "set_generate_probes", 549981046,
         Runtime.Not_Null (Godot.Handle (Self)), [Subdivision_Argument'Address], System.Null_Address);
   end Set_Generate_Probes;

   Get_Generate_Probes_Bind : Runtime.Method_Cache;

   function Get_Generate_Probes (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.GenerateProbes is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Generate_Probes_Bind, "LightmapGI", "get_generate_probes", 3930596226,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LightmapGI.GenerateProbes'Enum_Val (Result);
   end Get_Generate_Probes;

   Set_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Bias (Self : Godot.LightmapGI.LightmapGI; Bias : Float) is
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Set_Bias_Bind, "LightmapGI", "set_bias", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Bias_Argument'Address], System.Null_Address);
   end Set_Bias;

   Get_Bias_Bind : Runtime.Method_Cache;

   function Get_Bias (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bias_Bind, "LightmapGI", "get_bias", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bias;

   Set_Environment_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Environment_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGI.EnvironmentMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.LightmapGI.EnvironmentMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Environment_Mode_Bind, "LightmapGI", "set_environment_mode", 2282650285,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Environment_Mode;

   Get_Environment_Mode_Bind : Runtime.Method_Cache;

   function Get_Environment_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.EnvironmentMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Environment_Mode_Bind, "LightmapGI", "get_environment_mode", 4128646479,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LightmapGI.EnvironmentMode'Enum_Val (Result);
   end Get_Environment_Mode;

   Set_Environment_Custom_Sky_Bind : Runtime.Method_Cache;

   procedure Set_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI; Sky_Value : Godot.Sky.Sky'Class) is
      Sky_Value_Argument : aliased constant System.Address := Godot.Handle (Sky_Value);
   begin
      Runtime.Call (Set_Environment_Custom_Sky_Bind, "LightmapGI", "set_environment_custom_sky", 3336722921,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Value_Argument'Address], System.Null_Address);
   end Set_Environment_Custom_Sky;

   Get_Environment_Custom_Sky_Bind : Runtime.Method_Cache;

   function Get_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI) return Godot.Sky.Sky'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Environment_Custom_Sky_Bind, "LightmapGI", "get_environment_custom_sky", 1177136966,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Sky.Sky'Class (Runtime.Wrap (Result, Godot.Sky.Sky'Tag, Owned => True));
   end Get_Environment_Custom_Sky;

   Set_Environment_Custom_Color_Bind : Runtime.Method_Cache;

   procedure Set_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Environment_Custom_Color_Bind, "LightmapGI", "set_environment_custom_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Environment_Custom_Color;

   Get_Environment_Custom_Color_Bind : Runtime.Method_Cache;

   function Get_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Environment_Custom_Color_Bind, "LightmapGI", "get_environment_custom_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Environment_Custom_Color;

   Set_Environment_Custom_Energy_Bind : Runtime.Method_Cache;

   procedure Set_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI; Energy : Float) is
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Set_Environment_Custom_Energy_Bind, "LightmapGI", "set_environment_custom_energy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Energy_Argument'Address], System.Null_Address);
   end Set_Environment_Custom_Energy;

   Get_Environment_Custom_Energy_Bind : Runtime.Method_Cache;

   function Get_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Environment_Custom_Energy_Bind, "LightmapGI", "get_environment_custom_energy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Environment_Custom_Energy;

   Set_Texel_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Texel_Scale (Self : Godot.LightmapGI.LightmapGI; Texel_Scale : Float) is
      Texel_Scale_Argument : aliased constant Long_Float := Long_Float (Texel_Scale);
   begin
      Runtime.Call (Set_Texel_Scale_Bind, "LightmapGI", "set_texel_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Texel_Scale_Argument'Address], System.Null_Address);
   end Set_Texel_Scale;

   Get_Texel_Scale_Bind : Runtime.Method_Cache;

   function Get_Texel_Scale (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Texel_Scale_Bind, "LightmapGI", "get_texel_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Texel_Scale;

   Set_Max_Texture_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI; Max_Texture_Size : Integer) is
      Max_Texture_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Texture_Size);
   begin
      Runtime.Call (Set_Max_Texture_Size_Bind, "LightmapGI", "set_max_texture_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Texture_Size_Argument'Address], System.Null_Address);
   end Set_Max_Texture_Size;

   Get_Max_Texture_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Texture_Size_Bind, "LightmapGI", "get_max_texture_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Texture_Size;

   Set_Supersampling_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Supersampling_Enabled_Bind, "LightmapGI", "set_supersampling_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Supersampling_Enabled;

   Is_Supersampling_Enabled_Bind : Runtime.Method_Cache;

   function Is_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Supersampling_Enabled_Bind, "LightmapGI", "is_supersampling_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Supersampling_Enabled;

   Set_Supersampling_Factor_Bind : Runtime.Method_Cache;

   procedure Set_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI; Factor : Float) is
      Factor_Argument : aliased constant Long_Float := Long_Float (Factor);
   begin
      Runtime.Call (Set_Supersampling_Factor_Bind, "LightmapGI", "set_supersampling_factor", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Factor_Argument'Address], System.Null_Address);
   end Set_Supersampling_Factor;

   Get_Supersampling_Factor_Bind : Runtime.Method_Cache;

   function Get_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Supersampling_Factor_Bind, "LightmapGI", "get_supersampling_factor", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Supersampling_Factor;

   Set_Use_Denoiser_Bind : Runtime.Method_Cache;

   procedure Set_Use_Denoiser (Self : Godot.LightmapGI.LightmapGI; Use_Denoiser : Boolean) is
      Use_Denoiser_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Denoiser);
   begin
      Runtime.Call (Set_Use_Denoiser_Bind, "LightmapGI", "set_use_denoiser", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Denoiser_Argument'Address], System.Null_Address);
   end Set_Use_Denoiser;

   Is_Using_Denoiser_Bind : Runtime.Method_Cache;

   function Is_Using_Denoiser (Self : Godot.LightmapGI.LightmapGI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Denoiser_Bind, "LightmapGI", "is_using_denoiser", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Denoiser;

   Set_Denoiser_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI; Denoiser_Strength : Float) is
      Denoiser_Strength_Argument : aliased constant Long_Float := Long_Float (Denoiser_Strength);
   begin
      Runtime.Call (Set_Denoiser_Strength_Bind, "LightmapGI", "set_denoiser_strength", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Denoiser_Strength_Argument'Address], System.Null_Address);
   end Set_Denoiser_Strength;

   Get_Denoiser_Strength_Bind : Runtime.Method_Cache;

   function Get_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Denoiser_Strength_Bind, "LightmapGI", "get_denoiser_strength", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Denoiser_Strength;

   Set_Denoiser_Range_Bind : Runtime.Method_Cache;

   procedure Set_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI; Denoiser_Range : Integer) is
      Denoiser_Range_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Denoiser_Range);
   begin
      Runtime.Call (Set_Denoiser_Range_Bind, "LightmapGI", "set_denoiser_range", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Denoiser_Range_Argument'Address], System.Null_Address);
   end Set_Denoiser_Range;

   Get_Denoiser_Range_Bind : Runtime.Method_Cache;

   function Get_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Denoiser_Range_Bind, "LightmapGI", "get_denoiser_range", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Denoiser_Range;

   Set_Interior_Bind : Runtime.Method_Cache;

   procedure Set_Interior (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Interior_Bind, "LightmapGI", "set_interior", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Interior;

   Is_Interior_Bind : Runtime.Method_Cache;

   function Is_Interior (Self : Godot.LightmapGI.LightmapGI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Interior_Bind, "LightmapGI", "is_interior", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Interior;

   Set_Directional_Bind : Runtime.Method_Cache;

   procedure Set_Directional (Self : Godot.LightmapGI.LightmapGI; Directional : Boolean) is
      Directional_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Directional);
   begin
      Runtime.Call (Set_Directional_Bind, "LightmapGI", "set_directional", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Directional_Argument'Address], System.Null_Address);
   end Set_Directional;

   Is_Directional_Bind : Runtime.Method_Cache;

   function Is_Directional (Self : Godot.LightmapGI.LightmapGI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Directional_Bind, "LightmapGI", "is_directional", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Directional;

   Set_Shadowmask_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGIData.ShadowmaskMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.LightmapGIData.ShadowmaskMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Shadowmask_Mode_Bind, "LightmapGI", "set_shadowmask_mode", 3451066572,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Shadowmask_Mode;

   Get_Shadowmask_Mode_Bind : Runtime.Method_Cache;

   function Get_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.ShadowmaskMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Shadowmask_Mode_Bind, "LightmapGI", "get_shadowmask_mode", 785478560,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.LightmapGIData.ShadowmaskMode'Enum_Val (Result);
   end Get_Shadowmask_Mode;

   Set_Use_Texture_For_Bounces_Bind : Runtime.Method_Cache;

   procedure Set_Use_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI; Use_Texture_For_Bounces : Boolean) is
      Use_Texture_For_Bounces_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Use_Texture_For_Bounces);
   begin
      Runtime.Call (Set_Use_Texture_For_Bounces_Bind, "LightmapGI", "set_use_texture_for_bounces", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Texture_For_Bounces_Argument'Address], System.Null_Address);
   end Set_Use_Texture_For_Bounces;

   Is_Using_Texture_For_Bounces_Bind : Runtime.Method_Cache;

   function Is_Using_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Texture_For_Bounces_Bind, "LightmapGI", "is_using_texture_for_bounces", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Texture_For_Bounces;

   Set_Camera_Attributes_Bind : Runtime.Method_Cache;

   procedure Set_Camera_Attributes
     (Self              : Godot.LightmapGI.LightmapGI;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class) is
      Camera_Attributes_Argument : aliased constant System.Address := Godot.Handle (Camera_Attributes);
   begin
      Runtime.Call (Set_Camera_Attributes_Bind, "LightmapGI", "set_camera_attributes", 2817810567,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Attributes_Argument'Address], System.Null_Address);
   end Set_Camera_Attributes;

   Get_Camera_Attributes_Bind : Runtime.Method_Cache;

   function Get_Camera_Attributes
     (Self : Godot.LightmapGI.LightmapGI) return Godot.CameraAttributes.CameraAttributes'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Camera_Attributes_Bind, "LightmapGI", "get_camera_attributes", 3921283215,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CameraAttributes.CameraAttributes'Class (Runtime.Wrap (Result,
         Godot.CameraAttributes.CameraAttributes'Tag, Owned => True));
   end Get_Camera_Attributes;

   Set_Specular_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI; Specular_Intensity : Float) is
      Specular_Intensity_Argument : aliased constant Long_Float := Long_Float (Specular_Intensity);
   begin
      Runtime.Call (Set_Specular_Intensity_Bind, "LightmapGI", "set_specular_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Specular_Intensity_Argument'Address], System.Null_Address);
   end Set_Specular_Intensity;

   Get_Specular_Intensity_Bind : Runtime.Method_Cache;

   function Get_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Specular_Intensity_Bind, "LightmapGI", "get_specular_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Specular_Intensity;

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
         Class := Registry.New_Class (Name, "LightmapGI", New_Instance'Unrestricted_Access,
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("LightmapGI", Godot.LightmapGI.LightmapGI'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.LightmapGI;
