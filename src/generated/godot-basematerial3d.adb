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

package body Godot.BaseMaterial3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.BaseMaterial3D.BaseMaterial3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Albedo_Bind : Runtime.Method_Cache;

   procedure Set_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D; Albedo : Godot.Color) is
      Albedo_Argument : aliased constant Godot.Color := Albedo;
   begin
      Runtime.Call (Set_Albedo_Bind, "BaseMaterial3D", "set_albedo", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Albedo_Argument'Address], System.Null_Address);
   end Set_Albedo;

   Get_Albedo_Bind : Runtime.Method_Cache;

   function Get_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Albedo_Bind, "BaseMaterial3D", "get_albedo", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Albedo;

   Set_Transparency_Bind : Runtime.Method_Cache;

   procedure Set_Transparency
     (Self               : Godot.BaseMaterial3D.BaseMaterial3D;
      Transparency_Value : Godot.BaseMaterial3D.Transparency) is
      Transparency_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.Transparency'Enum_Rep (Transparency_Value);
   begin
      Runtime.Call (Set_Transparency_Bind, "BaseMaterial3D", "set_transparency", 3435651667,
         Runtime.Not_Null (Godot.Handle (Self)), [Transparency_Value_Argument'Address], System.Null_Address);
   end Set_Transparency;

   Get_Transparency_Bind : Runtime.Method_Cache;

   function Get_Transparency (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.Transparency is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transparency_Bind, "BaseMaterial3D", "get_transparency", 990903061,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.Transparency'Enum_Val (Result);
   end Get_Transparency;

   Set_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing) is
      Alpha_Aa_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Rep (Alpha_Aa);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Bind, "BaseMaterial3D", "set_alpha_antialiasing", 3212649852,
         Runtime.Not_Null (Godot.Handle (Self)), [Alpha_Aa_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing;

   Get_Alpha_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.AlphaAntiAliasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Bind, "BaseMaterial3D", "get_alpha_antialiasing", 2889939400,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.AlphaAntiAliasing'Enum_Val (Result);
   end Get_Alpha_Antialiasing;

   Set_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D; Edge : Float) is
      Edge_Argument : aliased constant Long_Float := Long_Float (Edge);
   begin
      Runtime.Call (Set_Alpha_Antialiasing_Edge_Bind, "BaseMaterial3D", "set_alpha_antialiasing_edge", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Edge_Argument'Address], System.Null_Address);
   end Set_Alpha_Antialiasing_Edge;

   Get_Alpha_Antialiasing_Edge_Bind : Runtime.Method_Cache;

   function Get_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Antialiasing_Edge_Bind, "BaseMaterial3D", "get_alpha_antialiasing_edge", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Antialiasing_Edge;

   Set_Shading_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Shading_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Shading_Mode : Godot.BaseMaterial3D.ShadingMode) is
      Shading_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.ShadingMode'Enum_Rep (Shading_Mode);
   begin
      Runtime.Call (Set_Shading_Mode_Bind, "BaseMaterial3D", "set_shading_mode", 3368750322,
         Runtime.Not_Null (Godot.Handle (Self)), [Shading_Mode_Argument'Address], System.Null_Address);
   end Set_Shading_Mode;

   Get_Shading_Mode_Bind : Runtime.Method_Cache;

   function Get_Shading_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.ShadingMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Shading_Mode_Bind, "BaseMaterial3D", "get_shading_mode", 2132070559,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.ShadingMode'Enum_Val (Result);
   end Get_Shading_Mode;

   Set_Specular_Bind : Runtime.Method_Cache;

   procedure Set_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D; Specular : Float) is
      Specular_Argument : aliased constant Long_Float := Long_Float (Specular);
   begin
      Runtime.Call (Set_Specular_Bind, "BaseMaterial3D", "set_specular", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Specular_Argument'Address], System.Null_Address);
   end Set_Specular;

   Get_Specular_Bind : Runtime.Method_Cache;

   function Get_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Specular_Bind, "BaseMaterial3D", "get_specular", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Specular;

   Set_Metallic_Bind : Runtime.Method_Cache;

   procedure Set_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D; Metallic : Float) is
      Metallic_Argument : aliased constant Long_Float := Long_Float (Metallic);
   begin
      Runtime.Call (Set_Metallic_Bind, "BaseMaterial3D", "set_metallic", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Metallic_Argument'Address], System.Null_Address);
   end Set_Metallic;

   Get_Metallic_Bind : Runtime.Method_Cache;

   function Get_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Metallic_Bind, "BaseMaterial3D", "get_metallic", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Metallic;

   Set_Roughness_Bind : Runtime.Method_Cache;

   procedure Set_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Roughness : Float) is
      Roughness_Argument : aliased constant Long_Float := Long_Float (Roughness);
   begin
      Runtime.Call (Set_Roughness_Bind, "BaseMaterial3D", "set_roughness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Roughness_Argument'Address], System.Null_Address);
   end Set_Roughness;

   Get_Roughness_Bind : Runtime.Method_Cache;

   function Get_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Roughness_Bind, "BaseMaterial3D", "get_roughness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Roughness;

   Set_Emission_Bind : Runtime.Method_Cache;

   procedure Set_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission : Godot.Color) is
      Emission_Argument : aliased constant Godot.Color := Emission;
   begin
      Runtime.Call (Set_Emission_Bind, "BaseMaterial3D", "set_emission", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Emission_Argument'Address], System.Null_Address);
   end Set_Emission;

   Get_Emission_Bind : Runtime.Method_Cache;

   function Get_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Emission_Bind, "BaseMaterial3D", "get_emission", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Emission;

   Set_Emission_Energy_Multiplier_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Energy_Multiplier
     (Self                       : Godot.BaseMaterial3D.BaseMaterial3D;
      Emission_Energy_Multiplier : Float) is
      Emission_Energy_Multiplier_Argument : aliased constant Long_Float := Long_Float (Emission_Energy_Multiplier);
   begin
      Runtime.Call (Set_Emission_Energy_Multiplier_Bind, "BaseMaterial3D", "set_emission_energy_multiplier",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Emission_Energy_Multiplier_Argument'Address],
         System.Null_Address);
   end Set_Emission_Energy_Multiplier;

   Get_Emission_Energy_Multiplier_Bind : Runtime.Method_Cache;

   function Get_Emission_Energy_Multiplier (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Energy_Multiplier_Bind, "BaseMaterial3D", "get_emission_energy_multiplier",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Energy_Multiplier;

   Set_Emission_Intensity_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission_Energy_Multiplier : Float) is
      Emission_Energy_Multiplier_Argument : aliased constant Long_Float := Long_Float (Emission_Energy_Multiplier);
   begin
      Runtime.Call (Set_Emission_Intensity_Bind, "BaseMaterial3D", "set_emission_intensity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Emission_Energy_Multiplier_Argument'Address], System.Null_Address);
   end Set_Emission_Intensity;

   Get_Emission_Intensity_Bind : Runtime.Method_Cache;

   function Get_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Emission_Intensity_Bind, "BaseMaterial3D", "get_emission_intensity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Emission_Intensity;

   Set_Normal_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Normal_Scale : Float) is
      Normal_Scale_Argument : aliased constant Long_Float := Long_Float (Normal_Scale);
   begin
      Runtime.Call (Set_Normal_Scale_Bind, "BaseMaterial3D", "set_normal_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Normal_Scale_Argument'Address], System.Null_Address);
   end Set_Normal_Scale;

   Get_Normal_Scale_Bind : Runtime.Method_Cache;

   function Get_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Normal_Scale_Bind, "BaseMaterial3D", "get_normal_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Normal_Scale;

   Set_Rim_Bind : Runtime.Method_Cache;

   procedure Set_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim : Float) is
      Rim_Argument : aliased constant Long_Float := Long_Float (Rim);
   begin
      Runtime.Call (Set_Rim_Bind, "BaseMaterial3D", "set_rim", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Rim_Argument'Address], System.Null_Address);
   end Set_Rim;

   Get_Rim_Bind : Runtime.Method_Cache;

   function Get_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rim_Bind, "BaseMaterial3D", "get_rim", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rim;

   Set_Rim_Tint_Bind : Runtime.Method_Cache;

   procedure Set_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim_Tint : Float) is
      Rim_Tint_Argument : aliased constant Long_Float := Long_Float (Rim_Tint);
   begin
      Runtime.Call (Set_Rim_Tint_Bind, "BaseMaterial3D", "set_rim_tint", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Rim_Tint_Argument'Address], System.Null_Address);
   end Set_Rim_Tint;

   Get_Rim_Tint_Bind : Runtime.Method_Cache;

   function Get_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Rim_Tint_Bind, "BaseMaterial3D", "get_rim_tint", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Rim_Tint;

   Set_Clearcoat_Bind : Runtime.Method_Cache;

   procedure Set_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat : Float) is
      Clearcoat_Argument : aliased constant Long_Float := Long_Float (Clearcoat);
   begin
      Runtime.Call (Set_Clearcoat_Bind, "BaseMaterial3D", "set_clearcoat", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Clearcoat_Argument'Address], System.Null_Address);
   end Set_Clearcoat;

   Get_Clearcoat_Bind : Runtime.Method_Cache;

   function Get_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Clearcoat_Bind, "BaseMaterial3D", "get_clearcoat", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Clearcoat;

   Set_Clearcoat_Roughness_Bind : Runtime.Method_Cache;

   procedure Set_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat_Roughness : Float) is
      Clearcoat_Roughness_Argument : aliased constant Long_Float := Long_Float (Clearcoat_Roughness);
   begin
      Runtime.Call (Set_Clearcoat_Roughness_Bind, "BaseMaterial3D", "set_clearcoat_roughness", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Clearcoat_Roughness_Argument'Address], System.Null_Address);
   end Set_Clearcoat_Roughness;

   Get_Clearcoat_Roughness_Bind : Runtime.Method_Cache;

   function Get_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Clearcoat_Roughness_Bind, "BaseMaterial3D", "get_clearcoat_roughness", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Clearcoat_Roughness;

   Set_Anisotropy_Bind : Runtime.Method_Cache;

   procedure Set_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D; Anisotropy : Float) is
      Anisotropy_Argument : aliased constant Long_Float := Long_Float (Anisotropy);
   begin
      Runtime.Call (Set_Anisotropy_Bind, "BaseMaterial3D", "set_anisotropy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Anisotropy_Argument'Address], System.Null_Address);
   end Set_Anisotropy;

   Get_Anisotropy_Bind : Runtime.Method_Cache;

   function Get_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Anisotropy_Bind, "BaseMaterial3D", "get_anisotropy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Anisotropy;

   Set_Heightmap_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Heightmap_Scale : Float) is
      Heightmap_Scale_Argument : aliased constant Long_Float := Long_Float (Heightmap_Scale);
   begin
      Runtime.Call (Set_Heightmap_Scale_Bind, "BaseMaterial3D", "set_heightmap_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Heightmap_Scale_Argument'Address], System.Null_Address);
   end Set_Heightmap_Scale;

   Get_Heightmap_Scale_Bind : Runtime.Method_Cache;

   function Get_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Heightmap_Scale_Bind, "BaseMaterial3D", "get_heightmap_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Heightmap_Scale;

   Set_Subsurface_Scattering_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D; Strength : Float) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Subsurface_Scattering_Strength_Bind, "BaseMaterial3D", "set_subsurface_scattering_strength",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Strength_Argument'Address], System.Null_Address);
   end Set_Subsurface_Scattering_Strength;

   Get_Subsurface_Scattering_Strength_Bind : Runtime.Method_Cache;

   function Get_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Subsurface_Scattering_Strength_Bind, "BaseMaterial3D", "get_subsurface_scattering_strength",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Subsurface_Scattering_Strength;

   Set_Transmittance_Color_Bind : Runtime.Method_Cache;

   procedure Set_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Transmittance_Color_Bind, "BaseMaterial3D", "set_transmittance_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Transmittance_Color;

   Get_Transmittance_Color_Bind : Runtime.Method_Cache;

   function Get_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Transmittance_Color_Bind, "BaseMaterial3D", "get_transmittance_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transmittance_Color;

   Set_Transmittance_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth : Float) is
      Depth_Argument : aliased constant Long_Float := Long_Float (Depth);
   begin
      Runtime.Call (Set_Transmittance_Depth_Bind, "BaseMaterial3D", "set_transmittance_depth", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Depth_Argument'Address], System.Null_Address);
   end Set_Transmittance_Depth;

   Get_Transmittance_Depth_Bind : Runtime.Method_Cache;

   function Get_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Transmittance_Depth_Bind, "BaseMaterial3D", "get_transmittance_depth", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Transmittance_Depth;

   Set_Transmittance_Boost_Bind : Runtime.Method_Cache;

   procedure Set_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D; Boost : Float) is
      Boost_Argument : aliased constant Long_Float := Long_Float (Boost);
   begin
      Runtime.Call (Set_Transmittance_Boost_Bind, "BaseMaterial3D", "set_transmittance_boost", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Boost_Argument'Address], System.Null_Address);
   end Set_Transmittance_Boost;

   Get_Transmittance_Boost_Bind : Runtime.Method_Cache;

   function Get_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Transmittance_Boost_Bind, "BaseMaterial3D", "get_transmittance_boost", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Transmittance_Boost;

   Set_Backlight_Bind : Runtime.Method_Cache;

   procedure Set_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D; Backlight : Godot.Color) is
      Backlight_Argument : aliased constant Godot.Color := Backlight;
   begin
      Runtime.Call (Set_Backlight_Bind, "BaseMaterial3D", "set_backlight", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Backlight_Argument'Address], System.Null_Address);
   end Set_Backlight;

   Get_Backlight_Bind : Runtime.Method_Cache;

   function Get_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Backlight_Bind, "BaseMaterial3D", "get_backlight", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Backlight;

   Set_Refraction_Bind : Runtime.Method_Cache;

   procedure Set_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D; Refraction : Float) is
      Refraction_Argument : aliased constant Long_Float := Long_Float (Refraction);
   begin
      Runtime.Call (Set_Refraction_Bind, "BaseMaterial3D", "set_refraction", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Refraction_Argument'Address], System.Null_Address);
   end Set_Refraction;

   Get_Refraction_Bind : Runtime.Method_Cache;

   function Get_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Refraction_Bind, "BaseMaterial3D", "get_refraction", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Refraction;

   Set_Point_Size_Bind : Runtime.Method_Cache;

   procedure Set_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Point_Size : Float) is
      Point_Size_Argument : aliased constant Long_Float := Long_Float (Point_Size);
   begin
      Runtime.Call (Set_Point_Size_Bind, "BaseMaterial3D", "set_point_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Point_Size_Argument'Address], System.Null_Address);
   end Set_Point_Size;

   Get_Point_Size_Bind : Runtime.Method_Cache;

   function Get_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Point_Size_Bind, "BaseMaterial3D", "get_point_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Point_Size;

   Set_Detail_Uv_Bind : Runtime.Method_Cache;

   procedure Set_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D; Detail_Uv : Godot.BaseMaterial3D.DetailUV) is
      Detail_Uv_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.DetailUV'Enum_Rep (Detail_Uv);
   begin
      Runtime.Call (Set_Detail_Uv_Bind, "BaseMaterial3D", "set_detail_uv", 456801921,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Uv_Argument'Address], System.Null_Address);
   end Set_Detail_Uv;

   Get_Detail_Uv_Bind : Runtime.Method_Cache;

   function Get_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DetailUV is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Detail_Uv_Bind, "BaseMaterial3D", "get_detail_uv", 2306920512,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.DetailUV'Enum_Val (Result);
   end Get_Detail_Uv;

   Set_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Blend_Mode : Godot.BaseMaterial3D.BlendMode) is
      Blend_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.BlendMode'Enum_Rep (Blend_Mode);
   begin
      Runtime.Call (Set_Blend_Mode_Bind, "BaseMaterial3D", "set_blend_mode", 2830186259,
         Runtime.Not_Null (Godot.Handle (Self)), [Blend_Mode_Argument'Address], System.Null_Address);
   end Set_Blend_Mode;

   Get_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blend_Mode_Bind, "BaseMaterial3D", "get_blend_mode", 4022690962,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.BlendMode'Enum_Val (Result);
   end Get_Blend_Mode;

   Set_Depth_Draw_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Draw_Mode
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Depth_Draw_Mode : Godot.BaseMaterial3D.DepthDrawMode) is
      Depth_Draw_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.DepthDrawMode'Enum_Rep (Depth_Draw_Mode);
   begin
      Runtime.Call (Set_Depth_Draw_Mode_Bind, "BaseMaterial3D", "set_depth_draw_mode", 1456584748,
         Runtime.Not_Null (Godot.Handle (Self)), [Depth_Draw_Mode_Argument'Address], System.Null_Address);
   end Set_Depth_Draw_Mode;

   Get_Depth_Draw_Mode_Bind : Runtime.Method_Cache;

   function Get_Depth_Draw_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthDrawMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Draw_Mode_Bind, "BaseMaterial3D", "get_depth_draw_mode", 2578197639,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.DepthDrawMode'Enum_Val (Result);
   end Get_Depth_Draw_Mode;

   Set_Depth_Test_Bind : Runtime.Method_Cache;

   procedure Set_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth_Test : Godot.BaseMaterial3D.DepthTest) is
      Depth_Test_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.DepthTest'Enum_Rep (Depth_Test);
   begin
      Runtime.Call (Set_Depth_Test_Bind, "BaseMaterial3D", "set_depth_test", 3918692338,
         Runtime.Not_Null (Godot.Handle (Self)), [Depth_Test_Argument'Address], System.Null_Address);
   end Set_Depth_Test;

   Get_Depth_Test_Bind : Runtime.Method_Cache;

   function Get_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthTest is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Depth_Test_Bind, "BaseMaterial3D", "get_depth_test", 3434785811,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.DepthTest'Enum_Val (Result);
   end Get_Depth_Test;

   Set_Cull_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Cull_Mode : Godot.BaseMaterial3D.CullMode) is
      Cull_Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.CullMode'Enum_Rep (Cull_Mode);
   begin
      Runtime.Call (Set_Cull_Mode_Bind, "BaseMaterial3D", "set_cull_mode", 2338909218,
         Runtime.Not_Null (Godot.Handle (Self)), [Cull_Mode_Argument'Address], System.Null_Address);
   end Set_Cull_Mode;

   Get_Cull_Mode_Bind : Runtime.Method_Cache;

   function Get_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.CullMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cull_Mode_Bind, "BaseMaterial3D", "get_cull_mode", 1941499586,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.CullMode'Enum_Val (Result);
   end Get_Cull_Mode;

   Set_Diffuse_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Diffuse_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Diffuse_Mode : Godot.BaseMaterial3D.DiffuseMode) is
      Diffuse_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.DiffuseMode'Enum_Rep (Diffuse_Mode);
   begin
      Runtime.Call (Set_Diffuse_Mode_Bind, "BaseMaterial3D", "set_diffuse_mode", 1045299638,
         Runtime.Not_Null (Godot.Handle (Self)), [Diffuse_Mode_Argument'Address], System.Null_Address);
   end Set_Diffuse_Mode;

   Get_Diffuse_Mode_Bind : Runtime.Method_Cache;

   function Get_Diffuse_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DiffuseMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Diffuse_Mode_Bind, "BaseMaterial3D", "get_diffuse_mode", 3973617136,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.DiffuseMode'Enum_Val (Result);
   end Get_Diffuse_Mode;

   Set_Specular_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Specular_Mode
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Specular_Mode : Godot.BaseMaterial3D.SpecularMode) is
      Specular_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.SpecularMode'Enum_Rep (Specular_Mode);
   begin
      Runtime.Call (Set_Specular_Mode_Bind, "BaseMaterial3D", "set_specular_mode", 584737147,
         Runtime.Not_Null (Godot.Handle (Self)), [Specular_Mode_Argument'Address], System.Null_Address);
   end Set_Specular_Mode;

   Get_Specular_Mode_Bind : Runtime.Method_Cache;

   function Get_Specular_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.SpecularMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Specular_Mode_Bind, "BaseMaterial3D", "get_specular_mode", 2569953298,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.SpecularMode'Enum_Val (Result);
   end Get_Specular_Mode;

   Set_Flag_Bind : Runtime.Method_Cache;

   procedure Set_Flag
     (Self   : Godot.BaseMaterial3D.BaseMaterial3D;
      Flag   : Godot.BaseMaterial3D.Flags;
      Enable : Boolean) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.Flags'Enum_Rep (Flag);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Flag_Bind, "BaseMaterial3D", "set_flag", 3070159527, Runtime.Not_Null (Godot.Handle (Self)),
         [Flag_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Flag;

   Get_Flag_Bind : Runtime.Method_Cache;

   function Get_Flag (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flag : Godot.BaseMaterial3D.Flags) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.Flags'Enum_Rep (Flag);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Flag_Bind, "BaseMaterial3D", "get_flag", 1286410065, Runtime.Not_Null (Godot.Handle (Self)),
         [Flag_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Flag;

   Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Filter
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.TextureFilter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.TextureFilter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Filter_Bind, "BaseMaterial3D", "set_texture_filter", 22904437,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Filter;

   Get_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Texture_Filter (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Filter_Bind, "BaseMaterial3D", "get_texture_filter", 3289213076,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureFilter'Enum_Val (Result);
   end Get_Texture_Filter;

   Set_Feature_Bind : Runtime.Method_Cache;

   procedure Set_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature;
      Enable        : Boolean) is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.Feature'Enum_Rep (Feature_Value);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Feature_Bind, "BaseMaterial3D", "set_feature", 2819288693,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature_Value_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Feature;

   Get_Feature_Bind : Runtime.Method_Cache;

   function Get_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Feature_Bind, "BaseMaterial3D", "get_feature", 1965241794,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Feature;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Param   : Godot.BaseMaterial3D.TextureParam;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.TextureParam'Enum_Rep (Param);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "BaseMaterial3D", "set_texture", 464208135,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture
     (Self  : Godot.BaseMaterial3D.BaseMaterial3D;
      Param : Godot.BaseMaterial3D.TextureParam) return Godot.Texture2D.Texture2D'Class is
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.TextureParam'Enum_Rep (Param);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "BaseMaterial3D", "get_texture", 329605813,
         Runtime.Not_Null (Godot.Handle (Self)), [Param_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Texture;

   Set_Detail_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Detail_Blend_Mode
     (Self              : Godot.BaseMaterial3D.BaseMaterial3D;
      Detail_Blend_Mode : Godot.BaseMaterial3D.BlendMode) is
      Detail_Blend_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.BlendMode'Enum_Rep (Detail_Blend_Mode);
   begin
      Runtime.Call (Set_Detail_Blend_Mode_Bind, "BaseMaterial3D", "set_detail_blend_mode", 2830186259,
         Runtime.Not_Null (Godot.Handle (Self)), [Detail_Blend_Mode_Argument'Address], System.Null_Address);
   end Set_Detail_Blend_Mode;

   Get_Detail_Blend_Mode_Bind : Runtime.Method_Cache;

   function Get_Detail_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Detail_Blend_Mode_Bind, "BaseMaterial3D", "get_detail_blend_mode", 4022690962,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.BlendMode'Enum_Val (Result);
   end Get_Detail_Blend_Mode;

   Set_Uv_1_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Uv_1_Scale_Bind, "BaseMaterial3D", "set_uv1_scale", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Uv_1_Scale;

   Get_Uv_1_Scale_Bind : Runtime.Method_Cache;

   function Get_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Uv_1_Scale_Bind, "BaseMaterial3D", "get_uv1_scale", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uv_1_Scale;

   Set_Uv_1_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Set_Uv_1_Offset_Bind, "BaseMaterial3D", "set_uv1_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Uv_1_Offset;

   Get_Uv_1_Offset_Bind : Runtime.Method_Cache;

   function Get_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Uv_1_Offset_Bind, "BaseMaterial3D", "get_uv1_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uv_1_Offset;

   Set_Uv_1_Triplanar_Blend_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float) is
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
   begin
      Runtime.Call (Set_Uv_1_Triplanar_Blend_Sharpness_Bind, "BaseMaterial3D", "set_uv1_triplanar_blend_sharpness",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Sharpness_Argument'Address], System.Null_Address);
   end Set_Uv_1_Triplanar_Blend_Sharpness;

   Get_Uv_1_Triplanar_Blend_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Uv_1_Triplanar_Blend_Sharpness_Bind, "BaseMaterial3D", "get_uv1_triplanar_blend_sharpness",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Uv_1_Triplanar_Blend_Sharpness;

   Set_Uv_2_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3) is
      Scale_Argument : aliased constant Godot.Vector3 := Scale;
   begin
      Runtime.Call (Set_Uv_2_Scale_Bind, "BaseMaterial3D", "set_uv2_scale", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Uv_2_Scale;

   Get_Uv_2_Scale_Bind : Runtime.Method_Cache;

   function Get_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Uv_2_Scale_Bind, "BaseMaterial3D", "get_uv2_scale", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uv_2_Scale;

   Set_Uv_2_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3) is
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Set_Uv_2_Offset_Bind, "BaseMaterial3D", "set_uv2_offset", 3460891852,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Uv_2_Offset;

   Get_Uv_2_Offset_Bind : Runtime.Method_Cache;

   function Get_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Uv_2_Offset_Bind, "BaseMaterial3D", "get_uv2_offset", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Uv_2_Offset;

   Set_Uv_2_Triplanar_Blend_Sharpness_Bind : Runtime.Method_Cache;

   procedure Set_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float) is
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
   begin
      Runtime.Call (Set_Uv_2_Triplanar_Blend_Sharpness_Bind, "BaseMaterial3D", "set_uv2_triplanar_blend_sharpness",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Sharpness_Argument'Address], System.Null_Address);
   end Set_Uv_2_Triplanar_Blend_Sharpness;

   Get_Uv_2_Triplanar_Blend_Sharpness_Bind : Runtime.Method_Cache;

   function Get_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Uv_2_Triplanar_Blend_Sharpness_Bind, "BaseMaterial3D", "get_uv2_triplanar_blend_sharpness",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Uv_2_Triplanar_Blend_Sharpness;

   Set_Billboard_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Billboard_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.BillboardMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.BillboardMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Billboard_Mode_Bind, "BaseMaterial3D", "set_billboard_mode", 4202036497,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Billboard_Mode;

   Get_Billboard_Mode_Bind : Runtime.Method_Cache;

   function Get_Billboard_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BillboardMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Billboard_Mode_Bind, "BaseMaterial3D", "get_billboard_mode", 1283840139,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.BillboardMode'Enum_Val (Result);
   end Get_Billboard_Mode;

   Set_Particles_Anim_H_Frames_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer) is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
   begin
      Runtime.Call (Set_Particles_Anim_H_Frames_Bind, "BaseMaterial3D", "set_particles_anim_h_frames", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Frames_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_H_Frames;

   Get_Particles_Anim_H_Frames_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_H_Frames_Bind, "BaseMaterial3D", "get_particles_anim_h_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Particles_Anim_H_Frames;

   Set_Particles_Anim_V_Frames_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer) is
      Frames_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Frames);
   begin
      Runtime.Call (Set_Particles_Anim_V_Frames_Bind, "BaseMaterial3D", "set_particles_anim_v_frames", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Frames_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_V_Frames;

   Get_Particles_Anim_V_Frames_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_V_Frames_Bind, "BaseMaterial3D", "get_particles_anim_v_frames", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Particles_Anim_V_Frames;

   Set_Particles_Anim_Loop_Bind : Runtime.Method_Cache;

   procedure Set_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D; Loop_Value : Boolean) is
      Loop_Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Loop_Value);
   begin
      Runtime.Call (Set_Particles_Anim_Loop_Bind, "BaseMaterial3D", "set_particles_anim_loop", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Loop_Value_Argument'Address], System.Null_Address);
   end Set_Particles_Anim_Loop;

   Get_Particles_Anim_Loop_Bind : Runtime.Method_Cache;

   function Get_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Particles_Anim_Loop_Bind, "BaseMaterial3D", "get_particles_anim_loop", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Particles_Anim_Loop;

   Set_Heightmap_Deep_Parallax_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Deep_Parallax (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Heightmap_Deep_Parallax_Bind, "BaseMaterial3D", "set_heightmap_deep_parallax", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Heightmap_Deep_Parallax;

   Is_Heightmap_Deep_Parallax_Enabled_Bind : Runtime.Method_Cache;

   function Is_Heightmap_Deep_Parallax_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Heightmap_Deep_Parallax_Enabled_Bind, "BaseMaterial3D", "is_heightmap_deep_parallax_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Heightmap_Deep_Parallax_Enabled;

   Set_Heightmap_Deep_Parallax_Min_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Heightmap_Deep_Parallax_Min_Layers_Bind, "BaseMaterial3D",
         "set_heightmap_deep_parallax_min_layers", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address], System.Null_Address);
   end Set_Heightmap_Deep_Parallax_Min_Layers;

   Get_Heightmap_Deep_Parallax_Min_Layers_Bind : Runtime.Method_Cache;

   function Get_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Heightmap_Deep_Parallax_Min_Layers_Bind, "BaseMaterial3D",
         "get_heightmap_deep_parallax_min_layers", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Heightmap_Deep_Parallax_Min_Layers;

   Set_Heightmap_Deep_Parallax_Max_Layers_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Heightmap_Deep_Parallax_Max_Layers_Bind, "BaseMaterial3D",
         "set_heightmap_deep_parallax_max_layers", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Layer_Argument'Address], System.Null_Address);
   end Set_Heightmap_Deep_Parallax_Max_Layers;

   Get_Heightmap_Deep_Parallax_Max_Layers_Bind : Runtime.Method_Cache;

   function Get_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Heightmap_Deep_Parallax_Max_Layers_Bind, "BaseMaterial3D",
         "get_heightmap_deep_parallax_max_layers", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Heightmap_Deep_Parallax_Max_Layers;

   Set_Heightmap_Deep_Parallax_Flip_Tangent_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean) is
      Flip_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip);
   begin
      Runtime.Call (Set_Heightmap_Deep_Parallax_Flip_Tangent_Bind, "BaseMaterial3D",
         "set_heightmap_deep_parallax_flip_tangent", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Flip_Argument'Address], System.Null_Address);
   end Set_Heightmap_Deep_Parallax_Flip_Tangent;

   Get_Heightmap_Deep_Parallax_Flip_Tangent_Bind : Runtime.Method_Cache;

   function Get_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Heightmap_Deep_Parallax_Flip_Tangent_Bind, "BaseMaterial3D",
         "get_heightmap_deep_parallax_flip_tangent", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Heightmap_Deep_Parallax_Flip_Tangent;

   Set_Heightmap_Deep_Parallax_Flip_Binormal_Bind : Runtime.Method_Cache;

   procedure Set_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean) is
      Flip_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Flip);
   begin
      Runtime.Call (Set_Heightmap_Deep_Parallax_Flip_Binormal_Bind, "BaseMaterial3D",
         "set_heightmap_deep_parallax_flip_binormal", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Flip_Argument'Address], System.Null_Address);
   end Set_Heightmap_Deep_Parallax_Flip_Binormal;

   Get_Heightmap_Deep_Parallax_Flip_Binormal_Bind : Runtime.Method_Cache;

   function Get_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Heightmap_Deep_Parallax_Flip_Binormal_Bind, "BaseMaterial3D",
         "get_heightmap_deep_parallax_flip_binormal", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Heightmap_Deep_Parallax_Flip_Binormal;

   Set_Grow_Bind : Runtime.Method_Cache;

   procedure Set_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Grow_Bind, "BaseMaterial3D", "set_grow", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Grow;

   Get_Grow_Bind : Runtime.Method_Cache;

   function Get_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Grow_Bind, "BaseMaterial3D", "get_grow", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Grow;

   Set_Emission_Operator_Bind : Runtime.Method_Cache;

   procedure Set_Emission_Operator
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Operator : Godot.BaseMaterial3D.EmissionOperator) is
      Operator_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.EmissionOperator'Enum_Rep (Operator);
   begin
      Runtime.Call (Set_Emission_Operator_Bind, "BaseMaterial3D", "set_emission_operator", 3825128922,
         Runtime.Not_Null (Godot.Handle (Self)), [Operator_Argument'Address], System.Null_Address);
   end Set_Emission_Operator;

   Get_Emission_Operator_Bind : Runtime.Method_Cache;

   function Get_Emission_Operator
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.EmissionOperator is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Emission_Operator_Bind, "BaseMaterial3D", "get_emission_operator", 974205018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.EmissionOperator'Enum_Val (Result);
   end Get_Emission_Operator;

   Set_Ao_Light_Affect_Bind : Runtime.Method_Cache;

   procedure Set_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float) is
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Set_Ao_Light_Affect_Bind, "BaseMaterial3D", "set_ao_light_affect", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Ao_Light_Affect;

   Get_Ao_Light_Affect_Bind : Runtime.Method_Cache;

   function Get_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Ao_Light_Affect_Bind, "BaseMaterial3D", "get_ao_light_affect", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Ao_Light_Affect;

   Set_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Scissor_Threshold_Bind, "BaseMaterial3D", "set_alpha_scissor_threshold", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Scissor_Threshold;

   Get_Alpha_Scissor_Threshold_Bind : Runtime.Method_Cache;

   function Get_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Scissor_Threshold_Bind, "BaseMaterial3D", "get_alpha_scissor_threshold", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Scissor_Threshold;

   Set_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float) is
      Threshold_Argument : aliased constant Long_Float := Long_Float (Threshold);
   begin
      Runtime.Call (Set_Alpha_Hash_Scale_Bind, "BaseMaterial3D", "set_alpha_hash_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Threshold_Argument'Address], System.Null_Address);
   end Set_Alpha_Hash_Scale;

   Get_Alpha_Hash_Scale_Bind : Runtime.Method_Cache;

   function Get_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Alpha_Hash_Scale_Bind, "BaseMaterial3D", "get_alpha_hash_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Alpha_Hash_Scale;

   Set_Grow_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Grow_Enabled_Bind, "BaseMaterial3D", "set_grow_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Grow_Enabled;

   Is_Grow_Enabled_Bind : Runtime.Method_Cache;

   function Is_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Grow_Enabled_Bind, "BaseMaterial3D", "is_grow_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Grow_Enabled;

   Set_Metallic_Texture_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Metallic_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel) is
      Channel_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.TextureChannel'Enum_Rep (Channel);
   begin
      Runtime.Call (Set_Metallic_Texture_Channel_Bind, "BaseMaterial3D", "set_metallic_texture_channel", 744167988,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Metallic_Texture_Channel;

   Get_Metallic_Texture_Channel_Bind : Runtime.Method_Cache;

   function Get_Metallic_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Metallic_Texture_Channel_Bind, "BaseMaterial3D", "get_metallic_texture_channel", 568133867,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureChannel'Enum_Val (Result);
   end Get_Metallic_Texture_Channel;

   Set_Roughness_Texture_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Roughness_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel) is
      Channel_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.TextureChannel'Enum_Rep (Channel);
   begin
      Runtime.Call (Set_Roughness_Texture_Channel_Bind, "BaseMaterial3D", "set_roughness_texture_channel", 744167988,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Roughness_Texture_Channel;

   Get_Roughness_Texture_Channel_Bind : Runtime.Method_Cache;

   function Get_Roughness_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Roughness_Texture_Channel_Bind, "BaseMaterial3D", "get_roughness_texture_channel", 568133867,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureChannel'Enum_Val (Result);
   end Get_Roughness_Texture_Channel;

   Set_Ao_Texture_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Ao_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel) is
      Channel_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.TextureChannel'Enum_Rep (Channel);
   begin
      Runtime.Call (Set_Ao_Texture_Channel_Bind, "BaseMaterial3D", "set_ao_texture_channel", 744167988,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Ao_Texture_Channel;

   Get_Ao_Texture_Channel_Bind : Runtime.Method_Cache;

   function Get_Ao_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ao_Texture_Channel_Bind, "BaseMaterial3D", "get_ao_texture_channel", 568133867,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureChannel'Enum_Val (Result);
   end Get_Ao_Texture_Channel;

   Set_Refraction_Texture_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Refraction_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel) is
      Channel_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.TextureChannel'Enum_Rep (Channel);
   begin
      Runtime.Call (Set_Refraction_Texture_Channel_Bind, "BaseMaterial3D", "set_refraction_texture_channel",
         744167988, Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Refraction_Texture_Channel;

   Get_Refraction_Texture_Channel_Bind : Runtime.Method_Cache;

   function Get_Refraction_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Refraction_Texture_Channel_Bind, "BaseMaterial3D", "get_refraction_texture_channel",
         568133867, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.TextureChannel'Enum_Val (Result);
   end Get_Refraction_Texture_Channel;

   Set_Proximity_Fade_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Proximity_Fade_Enabled_Bind, "BaseMaterial3D", "set_proximity_fade_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Proximity_Fade_Enabled;

   Is_Proximity_Fade_Enabled_Bind : Runtime.Method_Cache;

   function Is_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Proximity_Fade_Enabled_Bind, "BaseMaterial3D", "is_proximity_fade_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Proximity_Fade_Enabled;

   Set_Proximity_Fade_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Proximity_Fade_Distance_Bind, "BaseMaterial3D", "set_proximity_fade_distance", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Proximity_Fade_Distance;

   Get_Proximity_Fade_Distance_Bind : Runtime.Method_Cache;

   function Get_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Proximity_Fade_Distance_Bind, "BaseMaterial3D", "get_proximity_fade_distance", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Proximity_Fade_Distance;

   Set_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D; Range_Value : Float) is
      Range_Value_Argument : aliased constant Long_Float := Long_Float (Range_Value);
   begin
      Runtime.Call (Set_Msdf_Pixel_Range_Bind, "BaseMaterial3D", "set_msdf_pixel_range", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Range_Value_Argument'Address], System.Null_Address);
   end Set_Msdf_Pixel_Range;

   Get_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   function Get_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Msdf_Pixel_Range_Bind, "BaseMaterial3D", "get_msdf_pixel_range", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Msdf_Pixel_Range;

   Set_Msdf_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Msdf_Outline_Size_Bind, "BaseMaterial3D", "set_msdf_outline_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Msdf_Outline_Size;

   Get_Msdf_Outline_Size_Bind : Runtime.Method_Cache;

   function Get_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Msdf_Outline_Size_Bind, "BaseMaterial3D", "get_msdf_outline_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Msdf_Outline_Size;

   Set_Distance_Fade_Bind : Runtime.Method_Cache;

   procedure Set_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.DistanceFadeMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.BaseMaterial3D.DistanceFadeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Distance_Fade_Bind, "BaseMaterial3D", "set_distance_fade", 1379478617,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Distance_Fade;

   Get_Distance_Fade_Bind : Runtime.Method_Cache;

   function Get_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DistanceFadeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Distance_Fade_Bind, "BaseMaterial3D", "get_distance_fade", 2694575734,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.DistanceFadeMode'Enum_Val (Result);
   end Get_Distance_Fade;

   Set_Distance_Fade_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Distance_Fade_Max_Distance_Bind, "BaseMaterial3D", "set_distance_fade_max_distance",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Distance_Fade_Max_Distance;

   Get_Distance_Fade_Max_Distance_Bind : Runtime.Method_Cache;

   function Get_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Distance_Fade_Max_Distance_Bind, "BaseMaterial3D", "get_distance_fade_max_distance",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Distance_Fade_Max_Distance;

   Set_Distance_Fade_Min_Distance_Bind : Runtime.Method_Cache;

   procedure Set_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float) is
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Set_Distance_Fade_Min_Distance_Bind, "BaseMaterial3D", "set_distance_fade_min_distance",
         373806689, Runtime.Not_Null (Godot.Handle (Self)), [Distance_Argument'Address], System.Null_Address);
   end Set_Distance_Fade_Min_Distance;

   Get_Distance_Fade_Min_Distance_Bind : Runtime.Method_Cache;

   function Get_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Distance_Fade_Min_Distance_Bind, "BaseMaterial3D", "get_distance_fade_min_distance",
         1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Distance_Fade_Min_Distance;

   Set_Z_Clip_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Z_Clip_Scale_Bind, "BaseMaterial3D", "set_z_clip_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Z_Clip_Scale;

   Get_Z_Clip_Scale_Bind : Runtime.Method_Cache;

   function Get_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Z_Clip_Scale_Bind, "BaseMaterial3D", "get_z_clip_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Z_Clip_Scale;

   Set_Fov_Override_Bind : Runtime.Method_Cache;

   procedure Set_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Fov_Override_Bind, "BaseMaterial3D", "set_fov_override", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Fov_Override;

   Get_Fov_Override_Bind : Runtime.Method_Cache;

   function Get_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fov_Override_Bind, "BaseMaterial3D", "get_fov_override", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fov_Override;

   Set_Stencil_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Mode : Godot.BaseMaterial3D.StencilMode) is
      Stencil_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.StencilMode'Enum_Rep (Stencil_Mode);
   begin
      Runtime.Call (Set_Stencil_Mode_Bind, "BaseMaterial3D", "set_stencil_mode", 2272367200,
         Runtime.Not_Null (Godot.Handle (Self)), [Stencil_Mode_Argument'Address], System.Null_Address);
   end Set_Stencil_Mode;

   Get_Stencil_Mode_Bind : Runtime.Method_Cache;

   function Get_Stencil_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stencil_Mode_Bind, "BaseMaterial3D", "get_stencil_mode", 2908443456,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.StencilMode'Enum_Val (Result);
   end Get_Stencil_Mode;

   Set_Stencil_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Flags : Integer) is
      Stencil_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stencil_Flags);
   begin
      Runtime.Call (Set_Stencil_Flags_Bind, "BaseMaterial3D", "set_stencil_flags", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Stencil_Flags_Argument'Address], System.Null_Address);
   end Set_Stencil_Flags;

   Get_Stencil_Flags_Bind : Runtime.Method_Cache;

   function Get_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stencil_Flags_Bind, "BaseMaterial3D", "get_stencil_flags", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Stencil_Flags;

   Set_Stencil_Compare_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Compare
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Compare : Godot.BaseMaterial3D.StencilCompare) is
      Stencil_Compare_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.BaseMaterial3D.StencilCompare'Enum_Rep (Stencil_Compare);
   begin
      Runtime.Call (Set_Stencil_Compare_Bind, "BaseMaterial3D", "set_stencil_compare", 3741726481,
         Runtime.Not_Null (Godot.Handle (Self)), [Stencil_Compare_Argument'Address], System.Null_Address);
   end Set_Stencil_Compare;

   Get_Stencil_Compare_Bind : Runtime.Method_Cache;

   function Get_Stencil_Compare
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilCompare is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stencil_Compare_Bind, "BaseMaterial3D", "get_stencil_compare", 2824600492,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.BaseMaterial3D.StencilCompare'Enum_Val (Result);
   end Get_Stencil_Compare;

   Set_Stencil_Reference_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Reference : Integer) is
      Stencil_Reference_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stencil_Reference);
   begin
      Runtime.Call (Set_Stencil_Reference_Bind, "BaseMaterial3D", "set_stencil_reference", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Stencil_Reference_Argument'Address], System.Null_Address);
   end Set_Stencil_Reference;

   Get_Stencil_Reference_Bind : Runtime.Method_Cache;

   function Get_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Stencil_Reference_Bind, "BaseMaterial3D", "get_stencil_reference", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Stencil_Reference;

   Set_Stencil_Effect_Color_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Color : Godot.Color) is
      Stencil_Color_Argument : aliased constant Godot.Color := Stencil_Color;
   begin
      Runtime.Call (Set_Stencil_Effect_Color_Bind, "BaseMaterial3D", "set_stencil_effect_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Stencil_Color_Argument'Address], System.Null_Address);
   end Set_Stencil_Effect_Color;

   Get_Stencil_Effect_Color_Bind : Runtime.Method_Cache;

   function Get_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Stencil_Effect_Color_Bind, "BaseMaterial3D", "get_stencil_effect_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Stencil_Effect_Color;

   Set_Stencil_Effect_Outline_Thickness_Bind : Runtime.Method_Cache;

   procedure Set_Stencil_Effect_Outline_Thickness
     (Self                      : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Outline_Thickness : Float) is
      Stencil_Outline_Thickness_Argument : aliased constant Long_Float := Long_Float (Stencil_Outline_Thickness);
   begin
      Runtime.Call (Set_Stencil_Effect_Outline_Thickness_Bind, "BaseMaterial3D",
         "set_stencil_effect_outline_thickness", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Stencil_Outline_Thickness_Argument'Address], System.Null_Address);
   end Set_Stencil_Effect_Outline_Thickness;

   Get_Stencil_Effect_Outline_Thickness_Bind : Runtime.Method_Cache;

   function Get_Stencil_Effect_Outline_Thickness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Stencil_Effect_Outline_Thickness_Bind, "BaseMaterial3D",
         "get_stencil_effect_outline_thickness", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Stencil_Effect_Outline_Thickness;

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
         Class := Registry.New_Class (Name, "BaseMaterial3D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("BaseMaterial3D", Godot.BaseMaterial3D.BaseMaterial3D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.BaseMaterial3D;
