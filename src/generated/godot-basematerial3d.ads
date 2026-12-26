--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Material;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.BaseMaterial3D is

   type BaseMaterial3D is new Godot.Material.Material with null record;

   type TextureParam is
     (TEXTURE_ALBEDO,
      TEXTURE_METALLIC,
      TEXTURE_ROUGHNESS,
      TEXTURE_EMISSION,
      TEXTURE_NORMAL,
      TEXTURE_RIM,
      TEXTURE_CLEARCOAT,
      TEXTURE_FLOWMAP,
      TEXTURE_AMBIENT_OCCLUSION,
      TEXTURE_HEIGHTMAP,
      TEXTURE_SUBSURFACE_SCATTERING,
      TEXTURE_SUBSURFACE_TRANSMITTANCE,
      TEXTURE_BACKLIGHT,
      TEXTURE_REFRACTION,
      TEXTURE_DETAIL_MASK,
      TEXTURE_DETAIL_ALBEDO,
      TEXTURE_DETAIL_NORMAL,
      TEXTURE_ORM,
      TEXTURE_BENT_NORMAL,
      TEXTURE_MAX);
   for TextureParam use
     (TEXTURE_ALBEDO => 0,
      TEXTURE_METALLIC => 1,
      TEXTURE_ROUGHNESS => 2,
      TEXTURE_EMISSION => 3,
      TEXTURE_NORMAL => 4,
      TEXTURE_RIM => 5,
      TEXTURE_CLEARCOAT => 6,
      TEXTURE_FLOWMAP => 7,
      TEXTURE_AMBIENT_OCCLUSION => 8,
      TEXTURE_HEIGHTMAP => 9,
      TEXTURE_SUBSURFACE_SCATTERING => 10,
      TEXTURE_SUBSURFACE_TRANSMITTANCE => 11,
      TEXTURE_BACKLIGHT => 12,
      TEXTURE_REFRACTION => 13,
      TEXTURE_DETAIL_MASK => 14,
      TEXTURE_DETAIL_ALBEDO => 15,
      TEXTURE_DETAIL_NORMAL => 16,
      TEXTURE_ORM => 17,
      TEXTURE_BENT_NORMAL => 18,
      TEXTURE_MAX => 19);
   for TextureParam'Size use 64;

   type TextureFilter is
     (TEXTURE_FILTER_NEAREST,
      TEXTURE_FILTER_LINEAR,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC,
      TEXTURE_FILTER_MAX);
   for TextureFilter use
     (TEXTURE_FILTER_NEAREST => 0,
      TEXTURE_FILTER_LINEAR => 1,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS => 2,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS => 3,
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC => 4,
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC => 5,
      TEXTURE_FILTER_MAX => 6);
   for TextureFilter'Size use 64;

   type DetailUV is
     (DETAIL_UV_1,
      DETAIL_UV_2);
   for DetailUV use
     (DETAIL_UV_1 => 0,
      DETAIL_UV_2 => 1);
   for DetailUV'Size use 64;

   type Transparency is
     (TRANSPARENCY_DISABLED,
      TRANSPARENCY_ALPHA,
      TRANSPARENCY_ALPHA_SCISSOR,
      TRANSPARENCY_ALPHA_HASH,
      TRANSPARENCY_ALPHA_DEPTH_PRE_PASS,
      TRANSPARENCY_MAX);
   for Transparency use
     (TRANSPARENCY_DISABLED => 0,
      TRANSPARENCY_ALPHA => 1,
      TRANSPARENCY_ALPHA_SCISSOR => 2,
      TRANSPARENCY_ALPHA_HASH => 3,
      TRANSPARENCY_ALPHA_DEPTH_PRE_PASS => 4,
      TRANSPARENCY_MAX => 5);
   for Transparency'Size use 64;

   type ShadingMode is
     (SHADING_MODE_UNSHADED,
      SHADING_MODE_PER_PIXEL,
      SHADING_MODE_PER_VERTEX,
      SHADING_MODE_MAX);
   for ShadingMode use
     (SHADING_MODE_UNSHADED => 0,
      SHADING_MODE_PER_PIXEL => 1,
      SHADING_MODE_PER_VERTEX => 2,
      SHADING_MODE_MAX => 3);
   for ShadingMode'Size use 64;

   type Feature is
     (FEATURE_EMISSION,
      FEATURE_NORMAL_MAPPING,
      FEATURE_RIM,
      FEATURE_CLEARCOAT,
      FEATURE_ANISOTROPY,
      FEATURE_AMBIENT_OCCLUSION,
      FEATURE_HEIGHT_MAPPING,
      FEATURE_SUBSURFACE_SCATTERING,
      FEATURE_SUBSURFACE_TRANSMITTANCE,
      FEATURE_BACKLIGHT,
      FEATURE_REFRACTION,
      FEATURE_DETAIL,
      FEATURE_BENT_NORMAL_MAPPING,
      FEATURE_PARTICLES_ANIMATION,
      FEATURE_MAX);
   for Feature use
     (FEATURE_EMISSION => 0,
      FEATURE_NORMAL_MAPPING => 1,
      FEATURE_RIM => 2,
      FEATURE_CLEARCOAT => 3,
      FEATURE_ANISOTROPY => 4,
      FEATURE_AMBIENT_OCCLUSION => 5,
      FEATURE_HEIGHT_MAPPING => 6,
      FEATURE_SUBSURFACE_SCATTERING => 7,
      FEATURE_SUBSURFACE_TRANSMITTANCE => 8,
      FEATURE_BACKLIGHT => 9,
      FEATURE_REFRACTION => 10,
      FEATURE_DETAIL => 11,
      FEATURE_BENT_NORMAL_MAPPING => 12,
      FEATURE_PARTICLES_ANIMATION => 13,
      FEATURE_MAX => 14);
   for Feature'Size use 64;

   type BlendMode is
     (BLEND_MODE_MIX,
      BLEND_MODE_ADD,
      BLEND_MODE_SUB,
      BLEND_MODE_MUL,
      BLEND_MODE_PREMULT_ALPHA);
   for BlendMode use
     (BLEND_MODE_MIX => 0,
      BLEND_MODE_ADD => 1,
      BLEND_MODE_SUB => 2,
      BLEND_MODE_MUL => 3,
      BLEND_MODE_PREMULT_ALPHA => 4);
   for BlendMode'Size use 64;

   type AlphaAntiAliasing is
     (ALPHA_ANTIALIASING_OFF,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE_AND_TO_ONE);
   for AlphaAntiAliasing use
     (ALPHA_ANTIALIASING_OFF => 0,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE => 1,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE_AND_TO_ONE => 2);
   for AlphaAntiAliasing'Size use 64;

   type DepthDrawMode is
     (DEPTH_DRAW_OPAQUE_ONLY,
      DEPTH_DRAW_ALWAYS,
      DEPTH_DRAW_DISABLED);
   for DepthDrawMode use
     (DEPTH_DRAW_OPAQUE_ONLY => 0,
      DEPTH_DRAW_ALWAYS => 1,
      DEPTH_DRAW_DISABLED => 2);
   for DepthDrawMode'Size use 64;

   type DepthTest is
     (DEPTH_TEST_DEFAULT,
      DEPTH_TEST_INVERTED);
   for DepthTest use
     (DEPTH_TEST_DEFAULT => 0,
      DEPTH_TEST_INVERTED => 1);
   for DepthTest'Size use 64;

   type CullMode is
     (CULL_BACK,
      CULL_FRONT,
      CULL_DISABLED);
   for CullMode use
     (CULL_BACK => 0,
      CULL_FRONT => 1,
      CULL_DISABLED => 2);
   for CullMode'Size use 64;

   type Flags is
     (FLAG_DISABLE_DEPTH_TEST,
      FLAG_ALBEDO_FROM_VERTEX_COLOR,
      FLAG_SRGB_VERTEX_COLOR,
      FLAG_USE_POINT_SIZE,
      FLAG_FIXED_SIZE,
      FLAG_BILLBOARD_KEEP_SCALE,
      FLAG_UV1_USE_TRIPLANAR,
      FLAG_UV2_USE_TRIPLANAR,
      FLAG_UV1_USE_WORLD_TRIPLANAR,
      FLAG_UV2_USE_WORLD_TRIPLANAR,
      FLAG_AO_ON_UV2,
      FLAG_EMISSION_ON_UV2,
      FLAG_ALBEDO_TEXTURE_FORCE_SRGB,
      FLAG_DONT_RECEIVE_SHADOWS,
      FLAG_DISABLE_AMBIENT_LIGHT,
      FLAG_USE_SHADOW_TO_OPACITY,
      FLAG_USE_TEXTURE_REPEAT,
      FLAG_INVERT_HEIGHTMAP,
      FLAG_SUBSURFACE_MODE_SKIN,
      FLAG_PARTICLE_TRAILS_MODE,
      FLAG_ALBEDO_TEXTURE_MSDF,
      FLAG_DISABLE_FOG,
      FLAG_DISABLE_SPECULAR_OCCLUSION,
      FLAG_USE_Z_CLIP_SCALE,
      FLAG_USE_FOV_OVERRIDE,
      FLAG_MAX);
   for Flags use
     (FLAG_DISABLE_DEPTH_TEST => 0,
      FLAG_ALBEDO_FROM_VERTEX_COLOR => 1,
      FLAG_SRGB_VERTEX_COLOR => 2,
      FLAG_USE_POINT_SIZE => 3,
      FLAG_FIXED_SIZE => 4,
      FLAG_BILLBOARD_KEEP_SCALE => 5,
      FLAG_UV1_USE_TRIPLANAR => 6,
      FLAG_UV2_USE_TRIPLANAR => 7,
      FLAG_UV1_USE_WORLD_TRIPLANAR => 8,
      FLAG_UV2_USE_WORLD_TRIPLANAR => 9,
      FLAG_AO_ON_UV2 => 10,
      FLAG_EMISSION_ON_UV2 => 11,
      FLAG_ALBEDO_TEXTURE_FORCE_SRGB => 12,
      FLAG_DONT_RECEIVE_SHADOWS => 13,
      FLAG_DISABLE_AMBIENT_LIGHT => 14,
      FLAG_USE_SHADOW_TO_OPACITY => 15,
      FLAG_USE_TEXTURE_REPEAT => 16,
      FLAG_INVERT_HEIGHTMAP => 17,
      FLAG_SUBSURFACE_MODE_SKIN => 18,
      FLAG_PARTICLE_TRAILS_MODE => 19,
      FLAG_ALBEDO_TEXTURE_MSDF => 20,
      FLAG_DISABLE_FOG => 21,
      FLAG_DISABLE_SPECULAR_OCCLUSION => 22,
      FLAG_USE_Z_CLIP_SCALE => 23,
      FLAG_USE_FOV_OVERRIDE => 24,
      FLAG_MAX => 25);
   for Flags'Size use 64;

   type DiffuseMode is
     (DIFFUSE_BURLEY,
      DIFFUSE_LAMBERT,
      DIFFUSE_LAMBERT_WRAP,
      DIFFUSE_TOON);
   for DiffuseMode use
     (DIFFUSE_BURLEY => 0,
      DIFFUSE_LAMBERT => 1,
      DIFFUSE_LAMBERT_WRAP => 2,
      DIFFUSE_TOON => 3);
   for DiffuseMode'Size use 64;

   type SpecularMode is
     (SPECULAR_SCHLICK_GGX,
      SPECULAR_TOON,
      SPECULAR_DISABLED);
   for SpecularMode use
     (SPECULAR_SCHLICK_GGX => 0,
      SPECULAR_TOON => 1,
      SPECULAR_DISABLED => 2);
   for SpecularMode'Size use 64;

   type BillboardMode is
     (BILLBOARD_DISABLED,
      BILLBOARD_ENABLED,
      BILLBOARD_FIXED_Y,
      BILLBOARD_PARTICLES);
   for BillboardMode use
     (BILLBOARD_DISABLED => 0,
      BILLBOARD_ENABLED => 1,
      BILLBOARD_FIXED_Y => 2,
      BILLBOARD_PARTICLES => 3);
   for BillboardMode'Size use 64;

   type TextureChannel is
     (TEXTURE_CHANNEL_RED,
      TEXTURE_CHANNEL_GREEN,
      TEXTURE_CHANNEL_BLUE,
      TEXTURE_CHANNEL_ALPHA,
      TEXTURE_CHANNEL_GRAYSCALE);
   for TextureChannel use
     (TEXTURE_CHANNEL_RED => 0,
      TEXTURE_CHANNEL_GREEN => 1,
      TEXTURE_CHANNEL_BLUE => 2,
      TEXTURE_CHANNEL_ALPHA => 3,
      TEXTURE_CHANNEL_GRAYSCALE => 4);
   for TextureChannel'Size use 64;

   type EmissionOperator is
     (EMISSION_OP_ADD,
      EMISSION_OP_MULTIPLY);
   for EmissionOperator use
     (EMISSION_OP_ADD => 0,
      EMISSION_OP_MULTIPLY => 1);
   for EmissionOperator'Size use 64;

   type DistanceFadeMode is
     (DISTANCE_FADE_DISABLED,
      DISTANCE_FADE_PIXEL_ALPHA,
      DISTANCE_FADE_PIXEL_DITHER,
      DISTANCE_FADE_OBJECT_DITHER);
   for DistanceFadeMode use
     (DISTANCE_FADE_DISABLED => 0,
      DISTANCE_FADE_PIXEL_ALPHA => 1,
      DISTANCE_FADE_PIXEL_DITHER => 2,
      DISTANCE_FADE_OBJECT_DITHER => 3);
   for DistanceFadeMode'Size use 64;

   type StencilMode is
     (STENCIL_MODE_DISABLED,
      STENCIL_MODE_OUTLINE,
      STENCIL_MODE_XRAY,
      STENCIL_MODE_CUSTOM);
   for StencilMode use
     (STENCIL_MODE_DISABLED => 0,
      STENCIL_MODE_OUTLINE => 1,
      STENCIL_MODE_XRAY => 2,
      STENCIL_MODE_CUSTOM => 3);
   for StencilMode'Size use 64;

   type StencilFlags is
     (STENCIL_FLAG_READ,
      STENCIL_FLAG_WRITE,
      STENCIL_FLAG_WRITE_DEPTH_FAIL);
   for StencilFlags use
     (STENCIL_FLAG_READ => 1,
      STENCIL_FLAG_WRITE => 2,
      STENCIL_FLAG_WRITE_DEPTH_FAIL => 4);
   for StencilFlags'Size use 64;

   type StencilCompare is
     (STENCIL_COMPARE_ALWAYS,
      STENCIL_COMPARE_LESS,
      STENCIL_COMPARE_EQUAL,
      STENCIL_COMPARE_LESS_OR_EQUAL,
      STENCIL_COMPARE_GREATER,
      STENCIL_COMPARE_NOT_EQUAL,
      STENCIL_COMPARE_GREATER_OR_EQUAL);
   for StencilCompare use
     (STENCIL_COMPARE_ALWAYS => 0,
      STENCIL_COMPARE_LESS => 1,
      STENCIL_COMPARE_EQUAL => 2,
      STENCIL_COMPARE_LESS_OR_EQUAL => 3,
      STENCIL_COMPARE_GREATER => 4,
      STENCIL_COMPARE_NOT_EQUAL => 5,
      STENCIL_COMPARE_GREATER_OR_EQUAL => 6);
   for StencilCompare'Size use 64;

   procedure Set_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D; Albedo : Godot.Color);

   function Get_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   procedure Set_Transparency
     (Self               : Godot.BaseMaterial3D.BaseMaterial3D;
      Transparency_Value : Godot.BaseMaterial3D.Transparency);

   function Get_Transparency (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.Transparency;

   procedure Set_Alpha_Antialiasing
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   function Get_Alpha_Antialiasing
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D; Edge : Float);

   function Get_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Shading_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Shading_Mode : Godot.BaseMaterial3D.ShadingMode);

   function Get_Shading_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.ShadingMode;

   procedure Set_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D; Specular : Float);

   function Get_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D; Metallic : Float);

   function Get_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Roughness : Float);

   function Get_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission : Godot.Color);

   function Get_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   procedure Set_Emission_Energy_Multiplier
     (Self                       : Godot.BaseMaterial3D.BaseMaterial3D;
      Emission_Energy_Multiplier : Float);

   function Get_Emission_Energy_Multiplier (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission_Energy_Multiplier : Float);

   function Get_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Normal_Scale : Float);

   function Get_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim : Float);

   function Get_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim_Tint : Float);

   function Get_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat : Float);

   function Get_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat_Roughness : Float);

   function Get_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D; Anisotropy : Float);

   function Get_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Heightmap_Scale : Float);

   function Get_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D; Strength : Float);

   function Get_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Color_Value : Godot.Color);

   function Get_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   procedure Set_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth : Float);

   function Get_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D; Boost : Float);

   function Get_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D; Backlight : Godot.Color);

   function Get_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   procedure Set_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D; Refraction : Float);

   function Get_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Point_Size : Float);

   function Get_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D; Detail_Uv : Godot.BaseMaterial3D.DetailUV);

   function Get_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DetailUV;

   procedure Set_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Blend_Mode : Godot.BaseMaterial3D.BlendMode);

   function Get_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode;

   procedure Set_Depth_Draw_Mode
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Depth_Draw_Mode : Godot.BaseMaterial3D.DepthDrawMode);

   function Get_Depth_Draw_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthDrawMode;

   procedure Set_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth_Test : Godot.BaseMaterial3D.DepthTest);

   function Get_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthTest;

   procedure Set_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Cull_Mode : Godot.BaseMaterial3D.CullMode);

   function Get_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.CullMode;

   procedure Set_Diffuse_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Diffuse_Mode : Godot.BaseMaterial3D.DiffuseMode);

   function Get_Diffuse_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DiffuseMode;

   procedure Set_Specular_Mode
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Specular_Mode : Godot.BaseMaterial3D.SpecularMode);

   function Get_Specular_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.SpecularMode;

   procedure Set_Flag
     (Self   : Godot.BaseMaterial3D.BaseMaterial3D;
      Flag   : Godot.BaseMaterial3D.Flags;
      Enable : Boolean);

   function Get_Flag (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flag : Godot.BaseMaterial3D.Flags) return Boolean;

   procedure Set_Texture_Filter
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.TextureFilter);

   function Get_Texture_Filter (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureFilter;

   procedure Set_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature;
      Enable        : Boolean);

   function Get_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature) return Boolean;

   procedure Set_Texture
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Param   : Godot.BaseMaterial3D.TextureParam;
      Texture : Godot.Texture2D.Texture2D'Class);

   function Get_Texture
     (Self  : Godot.BaseMaterial3D.BaseMaterial3D;
      Param : Godot.BaseMaterial3D.TextureParam) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Detail_Blend_Mode
     (Self              : Godot.BaseMaterial3D.BaseMaterial3D;
      Detail_Blend_Mode : Godot.BaseMaterial3D.BlendMode);

   function Get_Detail_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode;

   procedure Set_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3);

   function Get_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   procedure Set_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3);

   function Get_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   procedure Set_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float);

   function Get_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3);

   function Get_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   procedure Set_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3);

   function Get_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   procedure Set_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float);

   function Get_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Billboard_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.BillboardMode);

   function Get_Billboard_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BillboardMode;

   procedure Set_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer);

   function Get_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer);

   function Get_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D; Loop_Value : Boolean);

   function Get_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Heightmap_Deep_Parallax (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean);

   function Is_Heightmap_Deep_Parallax_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer);

   function Get_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer);

   function Get_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean);

   function Get_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean);

   function Get_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float);

   function Get_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Emission_Operator
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Operator : Godot.BaseMaterial3D.EmissionOperator);

   function Get_Emission_Operator
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.EmissionOperator;

   procedure Set_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float);

   function Get_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float);

   function Get_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float);

   function Get_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean);

   function Is_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Metallic_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   function Get_Metallic_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   procedure Set_Roughness_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   function Get_Roughness_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   procedure Set_Ao_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   function Get_Ao_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   procedure Set_Refraction_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   function Get_Refraction_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   procedure Set_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enabled : Boolean);

   function Is_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   procedure Set_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   function Get_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D; Range_Value : Float);

   function Get_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Size : Float);

   function Get_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.DistanceFadeMode);

   function Get_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DistanceFadeMode;

   procedure Set_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   function Get_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   function Get_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float);

   function Get_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float);

   function Get_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   procedure Set_Stencil_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Mode : Godot.BaseMaterial3D.StencilMode);

   function Get_Stencil_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilMode;

   procedure Set_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Flags : Integer);

   function Get_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Stencil_Compare
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Compare : Godot.BaseMaterial3D.StencilCompare);

   function Get_Stencil_Compare
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilCompare;

   procedure Set_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Reference : Integer);

   function Get_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   procedure Set_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Color : Godot.Color);

   function Get_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   procedure Set_Stencil_Effect_Outline_Thickness
     (Self                      : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Outline_Thickness : Float);

   function Get_Stencil_Effect_Outline_Thickness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Make Extended, an Ada type derived from BaseMaterial3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BaseMaterial3D.BaseMaterial3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.BaseMaterial3D;
