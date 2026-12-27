--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Material;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Shader;
limited with Godot.Texture2D;

package Godot.BaseMaterial3D is

   --  Abstract base class for defining the 3D rendering properties of meshes.
   --
   --  This class serves as a default material with a wide variety of rendering features and properties without
   --  the need to write shader code. See the tutorial below for details.
   type BaseMaterial3D is new Godot.Material.Material with null record;

   type TextureParam is
      --  Texture specifying per-pixel color.
     (TEXTURE_ALBEDO,
      --  Texture specifying per-pixel metallic value.
      TEXTURE_METALLIC,
      --  Texture specifying per-pixel roughness value.
      TEXTURE_ROUGHNESS,
      --  Texture specifying per-pixel emission color.
      TEXTURE_EMISSION,
      --  Texture specifying per-pixel normal vector.
      TEXTURE_NORMAL,
      --  Texture specifying per-pixel rim value.
      TEXTURE_RIM,
      --  Texture specifying per-pixel clearcoat value.
      TEXTURE_CLEARCOAT,
      --  Texture specifying per-pixel flowmap direction for use with anisotropy.
      TEXTURE_FLOWMAP,
      --  Texture specifying per-pixel ambient occlusion value.
      TEXTURE_AMBIENT_OCCLUSION,
      --  Texture specifying per-pixel height.
      TEXTURE_HEIGHTMAP,
      --  Texture specifying per-pixel subsurface scattering.
      TEXTURE_SUBSURFACE_SCATTERING,
      --  Texture specifying per-pixel transmittance for subsurface scattering.
      TEXTURE_SUBSURFACE_TRANSMITTANCE,
      --  Texture specifying per-pixel backlight color.
      TEXTURE_BACKLIGHT,
      --  Texture specifying per-pixel refraction strength.
      TEXTURE_REFRACTION,
      --  Texture specifying per-pixel detail mask blending value.
      TEXTURE_DETAIL_MASK,
      --  Texture specifying per-pixel detail color.
      TEXTURE_DETAIL_ALBEDO,
      --  Texture specifying per-pixel detail normal.
      TEXTURE_DETAIL_NORMAL,
      --  Texture holding ambient occlusion, roughness, and metallic.
      TEXTURE_ORM,
      --  Texture specifying per-pixel bent normal vector.
      TEXTURE_BENT_NORMAL,
      --  Represents the size of the TextureParam enum.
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
      --  The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
     (TEXTURE_FILTER_NEAREST,
      --  The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      TEXTURE_FILTER_LINEAR,
      --  The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look pixelated from up close, and smooth from a distance.
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      --  The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look smooth from up close, and smooth from a distance.
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      --  The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest
      --  mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is true)
      --  based on the angle between the surface and the camera view. This makes the texture look pixelated
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC,
      --  The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the
      --  nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is
      --  true) based on the angle between the surface and the camera view. This makes the texture look smooth
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC,
      --  Represents the size of the TextureFilter enum.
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
      --  Use UV with the detail texture.
     (DETAIL_UV_1,
      --  Use UV2 with the detail texture.
      DETAIL_UV_2);
   for DetailUV use
     (DETAIL_UV_1 => 0,
      DETAIL_UV_2 => 1);
   for DetailUV'Size use 64;

   type Transparency is
      --  The material will not use transparency. This is the fastest to render.
     (TRANSPARENCY_DISABLED,
      --  The material will use the texture's alpha values for transparency. This is the slowest to render,
      --  and disables shadow casting.
      TRANSPARENCY_ALPHA,
      --  The material will cut off all values below a threshold, the rest will remain opaque. The opaque
      --  portions will be rendered in the depth prepass. This is faster to render than alpha blending, but
      --  slower than opaque rendering. This also supports casting shadows. For textures using this mode see
      --  the Preserve Alpha Test Coverage option in the texture import settings to improve distant rendering
      --  and popping.
      TRANSPARENCY_ALPHA_SCISSOR,
      --  The material will cut off all values below a spatially-deterministic threshold, the rest will remain
      --  opaque. This is faster to render than alpha blending, but slower than opaque rendering. This also
      --  supports casting shadows. Alpha hashing is suited for hair rendering.
      TRANSPARENCY_ALPHA_HASH,
      --  The material will use the texture's alpha value for transparency, but will discard fragments with an
      --  alpha of less than 0.99 during the depth prepass and fragments with an alpha less than 0.1 during
      --  the shadow pass. This also supports casting shadows.
      TRANSPARENCY_ALPHA_DEPTH_PRE_PASS,
      --  Represents the size of the Transparency enum.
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
      --  The object will not receive shadows. This is the fastest to render, but it disables all interactions
      --  with lights.
     (SHADING_MODE_UNSHADED,
      --  The object will be shaded per pixel. Useful for realistic shading effects.
      SHADING_MODE_PER_PIXEL,
      --  The object will be shaded per vertex. Useful when you want cheaper shaders and do not care about
      --  visual quality.
      SHADING_MODE_PER_VERTEX,
      --  Represents the size of the ShadingMode enum.
      SHADING_MODE_MAX);
   for ShadingMode use
     (SHADING_MODE_UNSHADED => 0,
      SHADING_MODE_PER_PIXEL => 1,
      SHADING_MODE_PER_VERTEX => 2,
      SHADING_MODE_MAX => 3);
   for ShadingMode'Size use 64;

   type Feature is
      --  Constant for setting emission_enabled.
     (FEATURE_EMISSION,
      --  Constant for setting normal_enabled.
      FEATURE_NORMAL_MAPPING,
      --  Constant for setting rim_enabled.
      FEATURE_RIM,
      --  Constant for setting clearcoat_enabled.
      FEATURE_CLEARCOAT,
      --  Constant for setting anisotropy_enabled.
      FEATURE_ANISOTROPY,
      --  Constant for setting ao_enabled.
      FEATURE_AMBIENT_OCCLUSION,
      --  Constant for setting heightmap_enabled.
      FEATURE_HEIGHT_MAPPING,
      --  Constant for setting subsurf_scatter_enabled.
      FEATURE_SUBSURFACE_SCATTERING,
      --  Constant for setting subsurf_scatter_transmittance_enabled.
      FEATURE_SUBSURFACE_TRANSMITTANCE,
      --  Constant for setting backlight_enabled.
      FEATURE_BACKLIGHT,
      --  Constant for setting refraction_enabled.
      FEATURE_REFRACTION,
      --  Constant for setting detail_enabled.
      FEATURE_DETAIL,
      --  Constant for setting bent_normal_enabled.
      FEATURE_BENT_NORMAL_MAPPING,
      --  Constant for setting particles_anim_enabled.
      FEATURE_PARTICLES_ANIMATION,
      --  Represents the size of the Feature enum.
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
      --  Default blend mode. The color of the object is blended over the background based on the object's
      --  alpha value.
     (BLEND_MODE_MIX,
      --  The color of the object is added to the background.
      BLEND_MODE_ADD,
      --  The color of the object is subtracted from the background.
      BLEND_MODE_SUB,
      --  The color of the object is multiplied by the background.
      BLEND_MODE_MUL,
      --  The color of the object is added to the background and the alpha channel is used to mask out the
      --  background. This is effectively a hybrid of the blend mix and add modes, useful for effects like
      --  fire where you want the flame to add but the smoke to mix. By default, this works with unshaded
      --  materials using premultiplied textures. For shaded materials, use the PREMUL_ALPHA_FACTOR built-in
      --  so that lighting can be modulated as well.
      BLEND_MODE_PREMULT_ALPHA);
   for BlendMode use
     (BLEND_MODE_MIX => 0,
      BLEND_MODE_ADD => 1,
      BLEND_MODE_SUB => 2,
      BLEND_MODE_MUL => 3,
      BLEND_MODE_PREMULT_ALPHA => 4);
   for BlendMode'Size use 64;

   type AlphaAntiAliasing is
      --  Disables Alpha AntiAliasing for the material.
     (ALPHA_ANTIALIASING_OFF,
      --  Enables AlphaToCoverage. Alpha values in the material are passed to the AntiAliasing sample mask.
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE,
      --  Enables AlphaToCoverage and forces all non-zero alpha values to 1. Alpha values in the material are
      --  passed to the AntiAliasing sample mask.
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE_AND_TO_ONE);
   for AlphaAntiAliasing use
     (ALPHA_ANTIALIASING_OFF => 0,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE => 1,
      ALPHA_ANTIALIASING_ALPHA_TO_COVERAGE_AND_TO_ONE => 2);
   for AlphaAntiAliasing'Size use 64;

   type DepthDrawMode is
      --  Default depth draw mode. Depth is drawn only for opaque objects during the opaque prepass (if any)
      --  and during the opaque pass.
     (DEPTH_DRAW_OPAQUE_ONLY,
      --  Objects will write to depth during the opaque and the transparent passes. Transparent objects that
      --  are close to the camera may obscure other transparent objects behind them.
      --  Note: This does not influence whether transparent objects are included in the depth prepass or not.
      --  For that, see Transparency.
      DEPTH_DRAW_ALWAYS,
      --  Objects will not write their depth to the depth buffer, even during the depth prepass (if enabled).
      DEPTH_DRAW_DISABLED);
   for DepthDrawMode use
     (DEPTH_DRAW_OPAQUE_ONLY => 0,
      DEPTH_DRAW_ALWAYS => 1,
      DEPTH_DRAW_DISABLED => 2);
   for DepthDrawMode'Size use 64;

   type DepthTest is
      --  Depth test will discard the pixel if it is behind other pixels.
     (DEPTH_TEST_DEFAULT,
      --  Depth test will discard the pixel if it is in front of other pixels. Useful for stencil effects.
      DEPTH_TEST_INVERTED);
   for DepthTest use
     (DEPTH_TEST_DEFAULT => 0,
      DEPTH_TEST_INVERTED => 1);
   for DepthTest'Size use 64;

   type CullMode is
      --  Default cull mode. The back of the object is culled when not visible. Back face triangles will be
      --  culled when facing the camera. This results in only the front side of triangles being drawn. For
      --  closed-surface meshes, this means that only the exterior of the mesh will be visible.
     (CULL_BACK,
      --  Front face triangles will be culled when facing the camera. This results in only the back side of
      --  triangles being drawn. For closed-surface meshes, this means that the interior of the mesh will be
      --  drawn instead of the exterior.
      CULL_FRONT,
      --  No face culling is performed; both the front face and back face will be visible.
      CULL_DISABLED);
   for CullMode use
     (CULL_BACK => 0,
      CULL_FRONT => 1,
      CULL_DISABLED => 2);
   for CullMode'Size use 64;

   type Flags is
      --  Disables the depth test, so this object is drawn on top of all others drawn before it. This puts the
      --  object in the transparent draw pass where it is sorted based on distance to camera. Objects drawn
      --  after it in the draw order may cover it. This also disables writing to depth.
     (FLAG_DISABLE_DEPTH_TEST,
      --  Set ALBEDO to the per-vertex color specified in the mesh.
      FLAG_ALBEDO_FROM_VERTEX_COLOR,
      --  Vertex colors are considered to be stored in nonlinear sRGB encoding and are converted to linear
      --  encoding during rendering. See also vertex_color_is_srgb.
      --  Note: Only effective when using the Forward+ and Mobile rendering methods.
      FLAG_SRGB_VERTEX_COLOR,
      --  Uses point size to alter the size of primitive points. Also changes the albedo texture lookup to use
      --  POINT_COORD instead of UV.
      FLAG_USE_POINT_SIZE,
      --  Object is scaled by depth so that it always appears the same size on screen.
      FLAG_FIXED_SIZE,
      --  Shader will keep the scale set for the mesh. Otherwise the scale is lost when billboarding. Only
      --  applies when billboard_mode is BILLBOARD_ENABLED.
      FLAG_BILLBOARD_KEEP_SCALE,
      --  Use triplanar texture lookup for all texture lookups that would normally use UV.
      FLAG_UV1_USE_TRIPLANAR,
      --  Use triplanar texture lookup for all texture lookups that would normally use UV2.
      FLAG_UV2_USE_TRIPLANAR,
      --  Use triplanar texture lookup for all texture lookups that would normally use UV.
      FLAG_UV1_USE_WORLD_TRIPLANAR,
      --  Use triplanar texture lookup for all texture lookups that would normally use UV2.
      FLAG_UV2_USE_WORLD_TRIPLANAR,
      --  Use UV2 coordinates to look up from the ao_texture.
      FLAG_AO_ON_UV2,
      --  Use UV2 coordinates to look up from the emission_texture.
      FLAG_EMISSION_ON_UV2,
      --  Forces the shader to convert albedo from nonlinear sRGB encoding to linear encoding. See also
      --  albedo_texture_force_srgb.
      FLAG_ALBEDO_TEXTURE_FORCE_SRGB,
      --  Disables receiving shadows from other objects.
      FLAG_DONT_RECEIVE_SHADOWS,
      --  Disables receiving ambient light.
      FLAG_DISABLE_AMBIENT_LIGHT,
      --  Enables the shadow to opacity feature.
      FLAG_USE_SHADOW_TO_OPACITY,
      --  Enables the texture to repeat when UV coordinates are outside the 0-1 range. If using one of the
      --  linear filtering modes, this can result in artifacts at the edges of a texture when the sampler
      --  filters across the edges of the texture.
      FLAG_USE_TEXTURE_REPEAT,
      --  Invert values read from a depth texture to convert them to height values (heightmap).
      FLAG_INVERT_HEIGHTMAP,
      --  Enables the skin mode for subsurface scattering which is used to improve the look of subsurface
      --  scattering when used for human skin.
      FLAG_SUBSURFACE_MODE_SKIN,
      --  Enables parts of the shader required for GPUParticles3D trails to function. This also requires using
      --  a mesh with appropriate skinning, such as RibbonTrailMesh or TubeTrailMesh. Enabling this feature
      --  outside of materials used in GPUParticles3D meshes will break material rendering.
      FLAG_PARTICLE_TRAILS_MODE,
      --  Enables multichannel signed distance field rendering shader.
      FLAG_ALBEDO_TEXTURE_MSDF,
      --  Disables receiving depth-based or volumetric fog.
      FLAG_DISABLE_FOG,
      --  Disables specular occlusion.
      FLAG_DISABLE_SPECULAR_OCCLUSION,
      --  Enables using z_clip_scale.
      FLAG_USE_Z_CLIP_SCALE,
      --  Enables using fov_override.
      FLAG_USE_FOV_OVERRIDE,
      --  Represents the size of the Flags enum.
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
      --  Default diffuse scattering algorithm.
     (DIFFUSE_BURLEY,
      --  Diffuse scattering ignores roughness.
      DIFFUSE_LAMBERT,
      --  Extends Lambert to cover more than 90 degrees when roughness increases.
      DIFFUSE_LAMBERT_WRAP,
      --  Uses a hard cut for lighting, with smoothing affected by roughness.
      DIFFUSE_TOON);
   for DiffuseMode use
     (DIFFUSE_BURLEY => 0,
      DIFFUSE_LAMBERT => 1,
      DIFFUSE_LAMBERT_WRAP => 2,
      DIFFUSE_TOON => 3);
   for DiffuseMode'Size use 64;

   type SpecularMode is
      --  Default specular blob.
      --  Note: Forward+ uses multiscattering for more accurate reflections, although the impact of
      --  multiscattering is more noticeable on rough metallic surfaces than on smooth, non-metallic surfaces.
      --  Note: Mobile and Compatibility don't perform multiscattering for performance reasons. Instead, they
      --  perform single scattering, which means rough metallic surfaces may look slightly darker than
      --  intended.
     (SPECULAR_SCHLICK_GGX,
      --  Toon blob which changes size based on roughness.
      SPECULAR_TOON,
      --  No specular blob. This is slightly faster to render than other specular modes.
      SPECULAR_DISABLED);
   for SpecularMode use
     (SPECULAR_SCHLICK_GGX => 0,
      SPECULAR_TOON => 1,
      SPECULAR_DISABLED => 2);
   for SpecularMode'Size use 64;

   type BillboardMode is
      --  Billboard mode is disabled.
     (BILLBOARD_DISABLED,
      --  The object's Z axis will always face the camera.
      BILLBOARD_ENABLED,
      --  The object's X axis will always face the camera.
      BILLBOARD_FIXED_Y,
      --  Used for particle systems when assigned to GPUParticles3D and CPUParticles3D nodes (flipbook
      --  animation). Enables particles_anim_* properties.
      --  The ParticleProcessMaterial.anim_speed_min or CPUParticles3D.anim_speed_min should also be set to a
      --  value bigger than zero for the animation to play.
      --  For animations without bilboarding, see particles_anim_enabled.
      BILLBOARD_PARTICLES);
   for BillboardMode use
     (BILLBOARD_DISABLED => 0,
      BILLBOARD_ENABLED => 1,
      BILLBOARD_FIXED_Y => 2,
      BILLBOARD_PARTICLES => 3);
   for BillboardMode'Size use 64;

   type TextureChannel is
      --  Used to read from the red channel of a texture.
     (TEXTURE_CHANNEL_RED,
      --  Used to read from the green channel of a texture.
      TEXTURE_CHANNEL_GREEN,
      --  Used to read from the blue channel of a texture.
      TEXTURE_CHANNEL_BLUE,
      --  Used to read from the alpha channel of a texture.
      TEXTURE_CHANNEL_ALPHA,
      --  Used to read from the linear (non-perceptual) average of the red, green and blue channels of a
      --  texture.
      TEXTURE_CHANNEL_GRAYSCALE);
   for TextureChannel use
     (TEXTURE_CHANNEL_RED => 0,
      TEXTURE_CHANNEL_GREEN => 1,
      TEXTURE_CHANNEL_BLUE => 2,
      TEXTURE_CHANNEL_ALPHA => 3,
      TEXTURE_CHANNEL_GRAYSCALE => 4);
   for TextureChannel'Size use 64;

   type EmissionOperator is
      --  Adds the emission color to the color from the emission texture.
     (EMISSION_OP_ADD,
      --  Multiplies the emission color by the color from the emission texture.
      EMISSION_OP_MULTIPLY);
   for EmissionOperator use
     (EMISSION_OP_ADD => 0,
      EMISSION_OP_MULTIPLY => 1);
   for EmissionOperator'Size use 64;

   type DistanceFadeMode is
      --  Do not use distance fade.
     (DISTANCE_FADE_DISABLED,
      --  Smoothly fades the object out based on each pixel's distance from the camera using the alpha
      --  channel.
      DISTANCE_FADE_PIXEL_ALPHA,
      --  Smoothly fades the object out based on each pixel's distance from the camera using a dithering
      --  approach. Dithering discards pixels based on a set pattern to smoothly fade without enabling
      --  transparency. On certain hardware, this can be faster than DISTANCE_FADE_PIXEL_ALPHA.
      DISTANCE_FADE_PIXEL_DITHER,
      --  Smoothly fades the object out based on the object's distance from the camera using a dithering
      --  approach. Dithering discards pixels based on a set pattern to smoothly fade without enabling
      --  transparency. On certain hardware, this can be faster than DISTANCE_FADE_PIXEL_ALPHA and
      --  DISTANCE_FADE_PIXEL_DITHER.
      DISTANCE_FADE_OBJECT_DITHER);
   for DistanceFadeMode use
     (DISTANCE_FADE_DISABLED => 0,
      DISTANCE_FADE_PIXEL_ALPHA => 1,
      DISTANCE_FADE_PIXEL_DITHER => 2,
      DISTANCE_FADE_OBJECT_DITHER => 3);
   for DistanceFadeMode'Size use 64;

   type StencilMode is
      --  Disables stencil operations.
     (STENCIL_MODE_DISABLED,
      --  Stencil preset which applies an outline to the object.
      --  Note: Requires a Material.next_pass material which will be automatically applied. Any manual changes
      --  made to Material.next_pass will be lost when the stencil properties are modified or the scene is
      --  reloaded. To safely apply a Material.next_pass material on a material that uses stencil presets, use
      --  GeometryInstance3D.material_overlay instead.
      STENCIL_MODE_OUTLINE,
      --  Stencil preset which shows a silhouette of the object behind walls.
      --  Note: Requires a Material.next_pass material which will be automatically applied. Any manual changes
      --  made to Material.next_pass will be lost when the stencil properties are modified or the scene is
      --  reloaded. To safely apply a Material.next_pass material on a material that uses stencil presets, use
      --  GeometryInstance3D.material_overlay instead.
      STENCIL_MODE_XRAY,
      --  Enables stencil operations without a preset.
      STENCIL_MODE_CUSTOM);
   for StencilMode use
     (STENCIL_MODE_DISABLED => 0,
      STENCIL_MODE_OUTLINE => 1,
      STENCIL_MODE_XRAY => 2,
      STENCIL_MODE_CUSTOM => 3);
   for StencilMode'Size use 64;

   type StencilFlags is
      --  The material will only be rendered where it passes a stencil comparison with existing stencil buffer
      --  values.
     (STENCIL_FLAG_READ,
      --  The material will write the reference value to the stencil buffer where it passes the depth test.
      STENCIL_FLAG_WRITE,
      --  The material will write the reference value to the stencil buffer where it fails the depth test.
      STENCIL_FLAG_WRITE_DEPTH_FAIL);
   for StencilFlags use
     (STENCIL_FLAG_READ => 1,
      STENCIL_FLAG_WRITE => 2,
      STENCIL_FLAG_WRITE_DEPTH_FAIL => 4);
   for StencilFlags'Size use 64;

   type StencilCompare is
      --  Always passes the stencil test.
     (STENCIL_COMPARE_ALWAYS,
      --  Passes the stencil test when the reference value is less than the existing stencil value.
      STENCIL_COMPARE_LESS,
      --  Passes the stencil test when the reference value is equal to the existing stencil value.
      STENCIL_COMPARE_EQUAL,
      --  Passes the stencil test when the reference value is less than or equal to the existing stencil
      --  value.
      STENCIL_COMPARE_LESS_OR_EQUAL,
      --  Passes the stencil test when the reference value is greater than the existing stencil value.
      STENCIL_COMPARE_GREATER,
      --  Passes the stencil test when the reference value is not equal to the existing stencil value.
      STENCIL_COMPARE_NOT_EQUAL,
      --  Passes the stencil test when the reference value is greater than or equal to the existing stencil
      --  value.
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

   --  The material's base color.
   --  Note: If detail_enabled is true and a detail_albedo texture is specified, albedo_color will not modulate
   --  the detail texture. This can be used to color partial areas of a material by not specifying an albedo
   --  texture and using a transparent detail_albedo texture instead.
   procedure Set_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D; Albedo : Godot.Color);

   --  The material's base color.
   --  Note: If detail_enabled is true and a detail_albedo texture is specified, albedo_color will not modulate
   --  the detail texture. This can be used to color partial areas of a material by not specifying an albedo
   --  texture and using a transparent detail_albedo texture instead.
   function Get_Albedo (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   --  The material's transparency mode. Some transparency modes will disable shadow casting. Any transparency
   --  mode other than TRANSPARENCY_DISABLED has a greater performance impact compared to opaque rendering. See
   --  also blend_mode.
   procedure Set_Transparency
     (Self               : Godot.BaseMaterial3D.BaseMaterial3D;
      Transparency_Value : Godot.BaseMaterial3D.Transparency);

   --  The material's transparency mode. Some transparency modes will disable shadow casting. Any transparency
   --  mode other than TRANSPARENCY_DISABLED has a greater performance impact compared to opaque rendering. See
   --  also blend_mode.
   function Get_Transparency (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.Transparency;

   --  The type of alpha antialiasing to apply.
   procedure Set_Alpha_Antialiasing
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Alpha_Aa : Godot.BaseMaterial3D.AlphaAntiAliasing);

   --  The type of alpha antialiasing to apply.
   function Get_Alpha_Antialiasing
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.AlphaAntiAliasing;

   --  Threshold at which antialiasing will be applied on the alpha channel.
   procedure Set_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D; Edge : Float);

   --  Threshold at which antialiasing will be applied on the alpha channel.
   function Get_Alpha_Antialiasing_Edge (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Sets whether the shading takes place, per-pixel, per-vertex or unshaded. Per-vertex lighting is faster,
   --  making it the best choice for mobile applications, however it looks considerably worse than per-pixel.
   --  Unshaded rendering is the fastest, but disables all interactions with lights.
   procedure Set_Shading_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Shading_Mode : Godot.BaseMaterial3D.ShadingMode);

   --  Sets whether the shading takes place, per-pixel, per-vertex or unshaded. Per-vertex lighting is faster,
   --  making it the best choice for mobile applications, however it looks considerably worse than per-pixel.
   --  Unshaded rendering is the fastest, but disables all interactions with lights.
   function Get_Shading_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.ShadingMode;

   --  Adjusts the strength of specular reflections. Specular reflections are composed of scene reflections and
   --  the specular lobe which is the bright spot that is reflected from light sources. When set to 0.0, no
   --  specular reflections will be visible. This differs from the SPECULAR_DISABLED SpecularMode as
   --  SPECULAR_DISABLED only applies to the specular lobe from the light source.
   --  Note: Unlike metallic, this is not energy-conserving, so it should be left at 0.5 in most cases. See also
   --  roughness.
   procedure Set_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D; Specular : Float);

   --  Adjusts the strength of specular reflections. Specular reflections are composed of scene reflections and
   --  the specular lobe which is the bright spot that is reflected from light sources. When set to 0.0, no
   --  specular reflections will be visible. This differs from the SPECULAR_DISABLED SpecularMode as
   --  SPECULAR_DISABLED only applies to the specular lobe from the light source.
   --  Note: Unlike metallic, this is not energy-conserving, so it should be left at 0.5 in most cases. See also
   --  roughness.
   function Get_Specular (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  A high value makes the material appear more like a metal. Non-metals use their albedo as the diffuse color
   --  and add diffuse to the specular reflection. With non-metals, the reflection appears on top of the albedo
   --  color. Metals use their albedo as a multiplier to the specular reflection and set the diffuse color to
   --  black resulting in a tinted reflection. Materials work better when fully metal or fully non-metal, values
   --  between 0 and 1 should only be used for blending between metal and non-metal sections. To alter the amount
   --  of reflection use roughness.
   procedure Set_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D; Metallic : Float);

   --  A high value makes the material appear more like a metal. Non-metals use their albedo as the diffuse color
   --  and add diffuse to the specular reflection. With non-metals, the reflection appears on top of the albedo
   --  color. Metals use their albedo as a multiplier to the specular reflection and set the diffuse color to
   --  black resulting in a tinted reflection. Materials work better when fully metal or fully non-metal, values
   --  between 0 and 1 should only be used for blending between metal and non-metal sections. To alter the amount
   --  of reflection use roughness.
   function Get_Metallic (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Surface reflection. A value of 0 represents a perfect mirror while a value of 1 completely blurs the
   --  reflection. See also metallic.
   procedure Set_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Roughness : Float);

   --  Surface reflection. A value of 0 represents a perfect mirror while a value of 1 completely blurs the
   --  reflection. See also metallic.
   function Get_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The emitted light's color. See emission_enabled.
   procedure Set_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission : Godot.Color);

   --  The emitted light's color. See emission_enabled.
   function Get_Emission (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   --  Multiplier for emitted light. See emission_enabled.
   procedure Set_Emission_Energy_Multiplier
     (Self                       : Godot.BaseMaterial3D.BaseMaterial3D;
      Emission_Energy_Multiplier : Float);

   --  Multiplier for emitted light. See emission_enabled.
   function Get_Emission_Energy_Multiplier (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Luminance of emitted light, measured in nits (candela per square meter). Only available when
   --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled. The default is roughly
   --  equivalent to an indoor lightbulb.
   procedure Set_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D; Emission_Energy_Multiplier : Float);

   --  Luminance of emitted light, measured in nits (candela per square meter). Only available when
   --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled. The default is roughly
   --  equivalent to an indoor lightbulb.
   function Get_Emission_Intensity (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The strength of the normal map's effect.
   procedure Set_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Normal_Scale : Float);

   --  The strength of the normal map's effect.
   function Get_Normal_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Sets the strength of the rim lighting effect.
   procedure Set_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim : Float);

   --  Sets the strength of the rim lighting effect.
   function Get_Rim (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The amount of to blend light and albedo color when rendering rim effect. If 0 the light color is used,
   --  while 1 means albedo color is used. An intermediate value generally works best.
   procedure Set_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D; Rim_Tint : Float);

   --  The amount of to blend light and albedo color when rendering rim effect. If 0 the light color is used,
   --  while 1 means albedo color is used. An intermediate value generally works best.
   function Get_Rim_Tint (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Sets the strength of the clearcoat effect. Setting to 0 looks the same as disabling the clearcoat effect.
   procedure Set_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat : Float);

   --  Sets the strength of the clearcoat effect. Setting to 0 looks the same as disabling the clearcoat effect.
   function Get_Clearcoat (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Sets the roughness of the clearcoat pass. A higher value results in a rougher clearcoat while a lower
   --  value results in a smoother clearcoat.
   procedure Set_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Clearcoat_Roughness : Float);

   --  Sets the roughness of the clearcoat pass. A higher value results in a rougher clearcoat while a lower
   --  value results in a smoother clearcoat.
   function Get_Clearcoat_Roughness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The strength of the anisotropy effect. This is multiplied by anisotropy_flowmap's alpha channel if a
   --  texture is defined there and the texture contains an alpha channel.
   procedure Set_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D; Anisotropy : Float);

   --  The strength of the anisotropy effect. This is multiplied by anisotropy_flowmap's alpha channel if a
   --  texture is defined there and the texture contains an alpha channel.
   function Get_Anisotropy (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The heightmap scale to use for the parallax effect (see heightmap_enabled). The default value is tuned so
   --  that the highest point (value = 255) appears to be 5 cm higher than the lowest point (value = 0). Higher
   --  values result in a deeper appearance, but may result in artifacts appearing when looking at the material
   --  from oblique angles, especially when the camera moves. Negative values can be used to invert the parallax
   --  effect, but this is different from inverting the texture using heightmap_flip_texture as the material will
   --  also appear to be "closer" to the camera. In most cases, heightmap_scale should be kept to a positive
   --  value.
   --  Note: If the height map effect looks strange regardless of this value, try adjusting
   --  heightmap_flip_binormal and heightmap_flip_tangent. See also heightmap_texture for recommendations on
   --  authoring heightmap textures, as the way the heightmap texture is authored affects how heightmap_scale
   --  behaves.
   procedure Set_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Heightmap_Scale : Float);

   --  The heightmap scale to use for the parallax effect (see heightmap_enabled). The default value is tuned so
   --  that the highest point (value = 255) appears to be 5 cm higher than the lowest point (value = 0). Higher
   --  values result in a deeper appearance, but may result in artifacts appearing when looking at the material
   --  from oblique angles, especially when the camera moves. Negative values can be used to invert the parallax
   --  effect, but this is different from inverting the texture using heightmap_flip_texture as the material will
   --  also appear to be "closer" to the camera. In most cases, heightmap_scale should be kept to a positive
   --  value.
   --  Note: If the height map effect looks strange regardless of this value, try adjusting
   --  heightmap_flip_binormal and heightmap_flip_tangent. See also heightmap_texture for recommendations on
   --  authoring heightmap textures, as the way the heightmap texture is authored affects how heightmap_scale
   --  behaves.
   function Get_Heightmap_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The strength of the subsurface scattering effect. The depth of the effect is also controlled by
   --  ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_scale, which is set
   --  globally.
   procedure Set_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D; Strength : Float);

   --  The strength of the subsurface scattering effect. The depth of the effect is also controlled by
   --  ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_scale, which is set
   --  globally.
   function Get_Subsurface_Scattering_Strength (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The color to multiply the subsurface scattering transmittance effect with. Ignored if
   --  subsurf_scatter_skin_mode is true.
   procedure Set_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Color_Value : Godot.Color);

   --  The color to multiply the subsurface scattering transmittance effect with. Ignored if
   --  subsurf_scatter_skin_mode is true.
   function Get_Transmittance_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   --  The depth of the subsurface scattering transmittance effect.
   procedure Set_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth : Float);

   --  The depth of the subsurface scattering transmittance effect.
   function Get_Transmittance_Depth (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The intensity of the subsurface scattering transmittance effect.
   procedure Set_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D; Boost : Float);

   --  The intensity of the subsurface scattering transmittance effect.
   function Get_Transmittance_Boost (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The color used by the backlight effect. Represents the light passing through an object.
   procedure Set_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D; Backlight : Godot.Color);

   --  The color used by the backlight effect. Represents the light passing through an object.
   function Get_Backlight (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   --  The strength of the refraction effect.
   procedure Set_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D; Refraction : Float);

   --  The strength of the refraction effect.
   function Get_Refraction (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The point size in pixels. See use_point_size.
   procedure Set_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Point_Size : Float);

   --  The point size in pixels. See use_point_size.
   function Get_Point_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Specifies whether to use UV or UV2 for the detail layer.
   procedure Set_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D; Detail_Uv : Godot.BaseMaterial3D.DetailUV);

   --  Specifies whether to use UV or UV2 for the detail layer.
   function Get_Detail_Uv (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DetailUV;

   --  The material's blend mode.
   --  Note: Values other than Mix force the object into the transparent pipeline.
   procedure Set_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Blend_Mode : Godot.BaseMaterial3D.BlendMode);

   --  The material's blend mode.
   --  Note: Values other than Mix force the object into the transparent pipeline.
   function Get_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode;

   --  Determines when depth rendering takes place. See also transparency.
   procedure Set_Depth_Draw_Mode
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Depth_Draw_Mode : Godot.BaseMaterial3D.DepthDrawMode);

   --  Determines when depth rendering takes place. See also transparency.
   function Get_Depth_Draw_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthDrawMode;

   --  Determines which comparison operator is used when testing depth.
   --  Note: Changing depth_test to a non-default value only has a visible effect when used on a transparent
   --  material, or a material that has depth_draw_mode set to DEPTH_DRAW_DISABLED.
   procedure Set_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D; Depth_Test : Godot.BaseMaterial3D.DepthTest);

   --  Determines which comparison operator is used when testing depth.
   --  Note: Changing depth_test to a non-default value only has a visible effect when used on a transparent
   --  material, or a material that has depth_draw_mode set to DEPTH_DRAW_DISABLED.
   function Get_Depth_Test (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DepthTest;

   --  Determines which side of the triangle to cull depending on whether the triangle faces towards or away from
   --  the camera.
   procedure Set_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D; Cull_Mode : Godot.BaseMaterial3D.CullMode);

   --  Determines which side of the triangle to cull depending on whether the triangle faces towards or away from
   --  the camera.
   function Get_Cull_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.CullMode;

   --  The algorithm used for diffuse light scattering.
   procedure Set_Diffuse_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Diffuse_Mode : Godot.BaseMaterial3D.DiffuseMode);

   --  The algorithm used for diffuse light scattering.
   function Get_Diffuse_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DiffuseMode;

   --  The method for rendering the specular blob.
   --  Note: specular_mode only applies to the specular blob. It does not affect specular reflections from the
   --  sky, screen-space reflections, VoxelGI, SDFGI or ReflectionProbes. To disable reflections from these
   --  sources as well, set metallic_specular to 0.0 instead.
   procedure Set_Specular_Mode
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Specular_Mode : Godot.BaseMaterial3D.SpecularMode);

   --  The method for rendering the specular blob.
   --  Note: specular_mode only applies to the specular blob. It does not affect specular reflections from the
   --  sky, screen-space reflections, VoxelGI, SDFGI or ReflectionProbes. To disable reflections from these
   --  sources as well, set metallic_specular to 0.0 instead.
   function Get_Specular_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.SpecularMode;

   --  If Enable is true, enables the specified Flag. Flags are optional behavior that can be turned on and off.
   --  Only one flag can be enabled at a time with this function, the flag enumerators cannot be bit-masked
   --  together to enable or disable multiple flags at once. Flags can also be enabled by setting their
   --  corresponding property to true.
   procedure Set_Flag
     (Self   : Godot.BaseMaterial3D.BaseMaterial3D;
      Flag   : Godot.BaseMaterial3D.Flags;
      Enable : Boolean);

   --  Returns true if the specified Flag is enabled.
   function Get_Flag (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flag : Godot.BaseMaterial3D.Flags) return Boolean;

   --  Filter flags for the texture.
   --  Note: heightmap_texture is always sampled with linear filtering, even if nearest-neighbor filtering is
   --  selected here. This is to ensure the heightmap effect looks as intended. If you need sharper height
   --  transitions between pixels, resize the heightmap texture in an image editor with nearest-neighbor
   --  filtering.
   procedure Set_Texture_Filter
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.TextureFilter);

   --  Filter flags for the texture.
   --  Note: heightmap_texture is always sampled with linear filtering, even if nearest-neighbor filtering is
   --  selected here. This is to ensure the heightmap effect looks as intended. If you need sharper height
   --  transitions between pixels, resize the heightmap texture in an image editor with nearest-neighbor
   --  filtering.
   function Get_Texture_Filter (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureFilter;

   --  If Enable is true, enables the specified Feature. Many features that are available in BaseMaterial3D need
   --  to be enabled before use. This way, the cost for using the feature is only incurred when specified.
   --  Features can also be enabled by setting their corresponding property to true.
   procedure Set_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature;
      Enable        : Boolean);

   --  Returns true if the specified Feature is enabled.
   function Get_Feature
     (Self          : Godot.BaseMaterial3D.BaseMaterial3D;
      Feature_Value : Godot.BaseMaterial3D.Feature) return Boolean;

   --  Sets the texture for the slot specified by Param.
   procedure Set_Texture
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Param   : Godot.BaseMaterial3D.TextureParam;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the Texture2D associated with the specified texture Param.
   function Get_Texture
     (Self  : Godot.BaseMaterial3D.BaseMaterial3D;
      Param : Godot.BaseMaterial3D.TextureParam) return Godot.Texture2D.Texture2D'Class;

   --  Specifies how the detail_albedo should blend with the current ALBEDO.
   procedure Set_Detail_Blend_Mode
     (Self              : Godot.BaseMaterial3D.BaseMaterial3D;
      Detail_Blend_Mode : Godot.BaseMaterial3D.BlendMode);

   --  Specifies how the detail_albedo should blend with the current ALBEDO.
   function Get_Detail_Blend_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BlendMode;

   --  How much to scale the UV coordinates. This is multiplied by UV in the vertex function. The Z component is
   --  used when uv1_triplanar is enabled, but it is not used anywhere else.
   procedure Set_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3);

   --  How much to scale the UV coordinates. This is multiplied by UV in the vertex function. The Z component is
   --  used when uv1_triplanar is enabled, but it is not used anywhere else.
   function Get_Uv_1_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   --  How much to offset the UV coordinates. This amount will be added to UV in the vertex function. This can be
   --  used to offset a texture. The Z component is used when uv1_triplanar is enabled, but it is not used
   --  anywhere else.
   procedure Set_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3);

   --  How much to offset the UV coordinates. This amount will be added to UV in the vertex function. This can be
   --  used to offset a texture. The Z component is used when uv1_triplanar is enabled, but it is not used
   --  anywhere else.
   function Get_Uv_1_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   --  A lower number blends the texture more softly while a higher number blends the texture more sharply.
   --  Note: uv1_triplanar_sharpness is clamped between 0.0 and 150.0 (inclusive) as values outside that range
   --  can look broken depending on the mesh.
   procedure Set_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float);

   --  A lower number blends the texture more softly while a higher number blends the texture more sharply.
   --  Note: uv1_triplanar_sharpness is clamped between 0.0 and 150.0 (inclusive) as values outside that range
   --  can look broken depending on the mesh.
   function Get_Uv_1_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  How much to scale the UV2 coordinates. This is multiplied by UV2 in the vertex function. The Z component
   --  is used when uv2_triplanar is enabled, but it is not used anywhere else.
   procedure Set_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Godot.Vector3);

   --  How much to scale the UV2 coordinates. This is multiplied by UV2 in the vertex function. The Z component
   --  is used when uv2_triplanar is enabled, but it is not used anywhere else.
   function Get_Uv_2_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   --  How much to offset the UV2 coordinates. This amount will be added to UV2 in the vertex function. This can
   --  be used to offset a texture. The Z component is used when uv2_triplanar is enabled, but it is not used
   --  anywhere else.
   procedure Set_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D; Offset : Godot.Vector3);

   --  How much to offset the UV2 coordinates. This amount will be added to UV2 in the vertex function. This can
   --  be used to offset a texture. The Z component is used when uv2_triplanar is enabled, but it is not used
   --  anywhere else.
   function Get_Uv_2_Offset (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Vector3;

   --  A lower number blends the texture more softly while a higher number blends the texture more sharply.
   --  Note: uv2_triplanar_sharpness is clamped between 0.0 and 150.0 (inclusive) as values outside that range
   --  can look broken depending on the mesh.
   procedure Set_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D; Sharpness : Float);

   --  A lower number blends the texture more softly while a higher number blends the texture more sharply.
   --  Note: uv2_triplanar_sharpness is clamped between 0.0 and 150.0 (inclusive) as values outside that range
   --  can look broken depending on the mesh.
   function Get_Uv_2_Triplanar_Blend_Sharpness (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Controls how the object faces the camera.
   --  Note: Billboard mode is not suitable for VR because the left-right vector of the camera is not horizontal
   --  when the screen is attached to your head instead of on the table. See GitHub issue #41567
   --  (https://github.com/godotengine/godot/issues/41567) for details.
   procedure Set_Billboard_Mode
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.BillboardMode);

   --  Controls how the object faces the camera.
   --  Note: Billboard mode is not suitable for VR because the left-right vector of the camera is not horizontal
   --  when the screen is attached to your head instead of on the table. See GitHub issue #41567
   --  (https://github.com/godotengine/godot/issues/41567) for details.
   function Get_Billboard_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.BillboardMode;

   --  The number of horizontal frames in the particle sprite sheet.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   procedure Set_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer);

   --  The number of horizontal frames in the particle sprite sheet.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   function Get_Particles_Anim_H_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  The number of vertical frames in the particle sprite sheet.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   procedure Set_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D; Frames : Integer);

   --  The number of vertical frames in the particle sprite sheet.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   function Get_Particles_Anim_V_Frames (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  If true, particle animations are looped.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   procedure Set_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D; Loop_Value : Boolean);

   --  If true, particle animations are looped.
   --  Only enabled when particles_anim_enabled is true or billboard_mode is set to BILLBOARD_PARTICLES.
   function Get_Particles_Anim_Loop (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  If true, uses parallax occlusion mapping to represent depth in the material instead of simple offset
   --  mapping (see heightmap_enabled). This results in a more convincing depth effect, but is much more
   --  expensive on the GPU. Only enable this on materials where it makes a significant visual difference.
   procedure Set_Heightmap_Deep_Parallax (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean);

   --  If true, uses parallax occlusion mapping to represent depth in the material instead of simple offset
   --  mapping (see heightmap_enabled). This results in a more convincing depth effect, but is much more
   --  expensive on the GPU. Only enable this on materials where it makes a significant visual difference.
   function Is_Heightmap_Deep_Parallax_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  The number of layers to use for parallax occlusion mapping when the camera is far away from the material.
   --  Higher values result in a more convincing depth effect, especially in materials that have steep height
   --  changes. Higher values have a significant cost on the GPU, so it should only be increased on materials
   --  where it makes a significant visual difference.
   --  Note: Only effective if heightmap_deep_parallax is true.
   procedure Set_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer);

   --  The number of layers to use for parallax occlusion mapping when the camera is far away from the material.
   --  Higher values result in a more convincing depth effect, especially in materials that have steep height
   --  changes. Higher values have a significant cost on the GPU, so it should only be increased on materials
   --  where it makes a significant visual difference.
   --  Note: Only effective if heightmap_deep_parallax is true.
   function Get_Heightmap_Deep_Parallax_Min_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  The number of layers to use for parallax occlusion mapping when the camera is up close to the material.
   --  Higher values result in a more convincing depth effect, especially in materials that have steep height
   --  changes. Higher values have a significant cost on the GPU, so it should only be increased on materials
   --  where it makes a significant visual difference.
   --  Note: Only effective if heightmap_deep_parallax is true.
   procedure Set_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D; Layer : Integer);

   --  The number of layers to use for parallax occlusion mapping when the camera is up close to the material.
   --  Higher values result in a more convincing depth effect, especially in materials that have steep height
   --  changes. Higher values have a significant cost on the GPU, so it should only be increased on materials
   --  where it makes a significant visual difference.
   --  Note: Only effective if heightmap_deep_parallax is true.
   function Get_Heightmap_Deep_Parallax_Max_Layers (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  If true, flips the mesh's tangent vectors when interpreting the height map. If the heightmap effect looks
   --  strange when the camera moves (even with a reasonable heightmap_scale), try setting this to true.
   procedure Set_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean);

   --  If true, flips the mesh's tangent vectors when interpreting the height map. If the heightmap effect looks
   --  strange when the camera moves (even with a reasonable heightmap_scale), try setting this to true.
   function Get_Heightmap_Deep_Parallax_Flip_Tangent (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  If true, flips the mesh's binormal vectors when interpreting the height map. If the heightmap effect looks
   --  strange when the camera moves (even with a reasonable heightmap_scale), try setting this to true.
   procedure Set_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D; Flip : Boolean);

   --  If true, flips the mesh's binormal vectors when interpreting the height map. If the heightmap effect looks
   --  strange when the camera moves (even with a reasonable heightmap_scale), try setting this to true.
   function Get_Heightmap_Deep_Parallax_Flip_Binormal (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  Grows object vertices in the direction of their normals. Only effective if grow is true.
   procedure Set_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float);

   --  Grows object vertices in the direction of their normals. Only effective if grow is true.
   function Get_Grow (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Sets how emission interacts with emission_texture. Can either add or multiply.
   procedure Set_Emission_Operator
     (Self     : Godot.BaseMaterial3D.BaseMaterial3D;
      Operator : Godot.BaseMaterial3D.EmissionOperator);

   --  Sets how emission interacts with emission_texture. Can either add or multiply.
   function Get_Emission_Operator
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.EmissionOperator;

   --  Amount that ambient occlusion affects lighting from lights. If 0, ambient occlusion only affects ambient
   --  light. If 1, ambient occlusion affects lights just as much as it affects ambient light. This can be used
   --  to impact the strength of the ambient occlusion effect, but typically looks unrealistic.
   procedure Set_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D; Amount : Float);

   --  Amount that ambient occlusion affects lighting from lights. If 0, ambient occlusion only affects ambient
   --  light. If 1, ambient occlusion affects lights just as much as it affects ambient light. This can be used
   --  to impact the strength of the ambient occlusion effect, but typically looks unrealistic.
   function Get_Ao_Light_Affect (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Threshold at which the alpha scissor will discard values. Higher values will result in more pixels being
   --  discarded. If the material becomes too opaque at a distance, try increasing alpha_scissor_threshold. If
   --  the material disappears at a distance, try decreasing alpha_scissor_threshold.
   procedure Set_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float);

   --  Threshold at which the alpha scissor will discard values. Higher values will result in more pixels being
   --  discarded. If the material becomes too opaque at a distance, try increasing alpha_scissor_threshold. If
   --  the material disappears at a distance, try decreasing alpha_scissor_threshold.
   function Get_Alpha_Scissor_Threshold (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   procedure Set_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Threshold : Float);

   --  The hashing scale for Alpha Hash. Recommended values between 0 and 2.
   function Get_Alpha_Hash_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  If true, enables the vertex grow setting. This can be used to create mesh-based outlines using a second
   --  material pass and its cull_mode set to CULL_FRONT. See also grow_amount.
   --  Note: Vertex growth cannot create new vertices, which means that visible gaps may occur in sharp corners.
   --  This can be alleviated by designing the mesh to use smooth normals exclusively using face weighted normals
   --  (http://wiki.polycount.com/wiki/Face_weighted_normals) in the 3D authoring software. In this case, grow
   --  will be able to join every outline together, just like in the original mesh.
   procedure Set_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enable : Boolean);

   --  If true, enables the vertex grow setting. This can be used to create mesh-based outlines using a second
   --  material pass and its cull_mode set to CULL_FRONT. See also grow_amount.
   --  Note: Vertex growth cannot create new vertices, which means that visible gaps may occur in sharp corners.
   --  This can be alleviated by designing the mesh to use smooth normals exclusively using face weighted normals
   --  (http://wiki.polycount.com/wiki/Face_weighted_normals) in the 3D authoring software. In this case, grow
   --  will be able to join every outline together, just like in the original mesh.
   function Is_Grow_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  Specifies the channel of the metallic_texture in which the metallic information is stored. This is useful
   --  when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   procedure Set_Metallic_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   --  Specifies the channel of the metallic_texture in which the metallic information is stored. This is useful
   --  when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   function Get_Metallic_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   --  Specifies the channel of the roughness_texture in which the roughness information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   procedure Set_Roughness_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   --  Specifies the channel of the roughness_texture in which the roughness information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   function Get_Roughness_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   --  Specifies the channel of the ao_texture in which the ambient occlusion information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   procedure Set_Ao_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   --  Specifies the channel of the ao_texture in which the ambient occlusion information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  metallic in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   function Get_Ao_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   --  Specifies the channel of the refraction_texture in which the refraction information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  refraction in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   procedure Set_Refraction_Texture_Channel
     (Self    : Godot.BaseMaterial3D.BaseMaterial3D;
      Channel : Godot.BaseMaterial3D.TextureChannel);

   --  Specifies the channel of the refraction_texture in which the refraction information is stored. This is
   --  useful when you store the information for multiple effects in a single texture. For example if you stored
   --  refraction in the red channel, roughness in the blue, and ambient occlusion in the green you could reduce
   --  the number of textures you use.
   function Get_Refraction_Texture_Channel
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.TextureChannel;

   --  If true, the proximity fade effect is enabled. The proximity fade effect fades out each pixel based on its
   --  distance to another object.
   procedure Set_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D; Enabled : Boolean);

   --  If true, the proximity fade effect is enabled. The proximity fade effect fades out each pixel based on its
   --  distance to another object.
   function Is_Proximity_Fade_Enabled (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Boolean;

   --  Distance over which the fade effect takes place. The larger the distance the longer it takes for an object
   --  to fade.
   procedure Set_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   --  Distance over which the fade effect takes place. The larger the distance the longer it takes for an object
   --  to fade.
   function Get_Proximity_Fade_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The width of the range around the shape between the minimum and maximum representable signed distance.
   procedure Set_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D; Range_Value : Float);

   --  The width of the range around the shape between the minimum and maximum representable signed distance.
   function Get_Msdf_Pixel_Range (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The width of the shape outline.
   procedure Set_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D; Size : Float);

   --  The width of the shape outline.
   function Get_Msdf_Outline_Size (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Specifies which type of fade to use. Can be any of the DistanceFadeModes.
   procedure Set_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D;
      Mode : Godot.BaseMaterial3D.DistanceFadeMode);

   --  Specifies which type of fade to use. Can be any of the DistanceFadeModes.
   function Get_Distance_Fade
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.DistanceFadeMode;

   --  Distance at which the object appears fully opaque.
   --  Note: If distance_fade_max_distance is less than distance_fade_min_distance, the behavior will be
   --  reversed. The object will start to fade away at distance_fade_max_distance and will fully disappear once
   --  it reaches distance_fade_min_distance.
   procedure Set_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   --  Distance at which the object appears fully opaque.
   --  Note: If distance_fade_max_distance is less than distance_fade_min_distance, the behavior will be
   --  reversed. The object will start to fade away at distance_fade_max_distance and will fully disappear once
   --  it reaches distance_fade_min_distance.
   function Get_Distance_Fade_Max_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Distance at which the object starts to become visible. If the object is less than this distance away, it
   --  will be invisible.
   --  Note: If distance_fade_min_distance is greater than distance_fade_max_distance, the behavior will be
   --  reversed. The object will start to fade away at distance_fade_max_distance and will fully disappear once
   --  it reaches distance_fade_min_distance.
   procedure Set_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D; Distance : Float);

   --  Distance at which the object starts to become visible. If the object is less than this distance away, it
   --  will be invisible.
   --  Note: If distance_fade_min_distance is greater than distance_fade_max_distance, the behavior will be
   --  reversed. The object will start to fade away at distance_fade_max_distance and will fully disappear once
   --  it reaches distance_fade_min_distance.
   function Get_Distance_Fade_Min_Distance (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Scales the object being rendered towards the camera to avoid clipping into things like walls. This is
   --  intended to be used for objects that are fixed with respect to the camera like player arms, tools, etc.
   --  Lighting and shadows will continue to work correctly when this setting is adjusted, but screen-space
   --  effects like SSAO and SSR may break with lower scales. Therefore, try to keep this setting as close to 1.0
   --  as possible.
   procedure Set_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float);

   --  Scales the object being rendered towards the camera to avoid clipping into things like walls. This is
   --  intended to be used for objects that are fixed with respect to the camera like player arms, tools, etc.
   --  Lighting and shadows will continue to work correctly when this setting is adjusted, but screen-space
   --  effects like SSAO and SSR may break with lower scales. Therefore, try to keep this setting as close to 1.0
   --  as possible.
   function Get_Z_Clip_Scale (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  Overrides the Camera3D's field of view angle (in degrees).
   --  Note: This behaves as if the field of view is set on a Camera3D with Camera3D.keep_aspect set to
   --  Camera3D.KEEP_HEIGHT. Additionally, it may not look correct on a non-perspective camera where the field of
   --  view setting is ignored.
   procedure Set_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D; Scale : Float);

   --  Overrides the Camera3D's field of view angle (in degrees).
   --  Note: This behaves as if the field of view is set on a Camera3D with Camera3D.keep_aspect set to
   --  Camera3D.KEEP_HEIGHT. Additionally, it may not look correct on a non-perspective camera where the field of
   --  view setting is ignored.
   function Get_Fov_Override (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Float;

   --  The stencil effect mode.
   procedure Set_Stencil_Mode
     (Self         : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Mode : Godot.BaseMaterial3D.StencilMode);

   --  The stencil effect mode.
   function Get_Stencil_Mode (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilMode;

   --  The flags dictating how the stencil operation behaves.
   procedure Set_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Flags : Integer);

   --  The flags dictating how the stencil operation behaves.
   function Get_Stencil_Flags (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  The comparison operator to use for stencil masking operations.
   procedure Set_Stencil_Compare
     (Self            : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Compare : Godot.BaseMaterial3D.StencilCompare);

   --  The comparison operator to use for stencil masking operations.
   function Get_Stencil_Compare
     (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.BaseMaterial3D.StencilCompare;

   --  The stencil reference value (0-255). Typically a power of 2.
   procedure Set_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Reference : Integer);

   --  The stencil reference value (0-255). Typically a power of 2.
   function Get_Stencil_Reference (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Integer;

   --  The primary color of the stencil effect.
   procedure Set_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D; Stencil_Color : Godot.Color);

   --  The primary color of the stencil effect.
   function Get_Stencil_Effect_Color (Self : Godot.BaseMaterial3D.BaseMaterial3D) return Godot.Color;

   --  The outline thickness for STENCIL_MODE_OUTLINE.
   procedure Set_Stencil_Effect_Outline_Thickness
     (Self                      : Godot.BaseMaterial3D.BaseMaterial3D;
      Stencil_Outline_Thickness : Float);

   --  The outline thickness for STENCIL_MODE_OUTLINE.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. Used to access the RID of the Material's Shader. (Godot's _get_shader_rid;
      --  in full: Godot.Material.Extension)
      Get_Shader_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  by various editor tools. (Godot's _get_shader_mode; in full: Godot.Material.Extension)
      Get_Shader_Mode :
        access function
          (Self : in out Extended)
          return Godot.Shader.Mode := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if next_pass should be shown in the editor or not. (Godot's _can_do_next_pass; in full:
      --  Godot.Material.Extension)
      Can_Do_Next_Pass :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Only exposed for the purpose of overriding. You cannot call this function directly. Used internally
      --  to determine if render_priority should be shown in the editor or not. (Godot's
      --  _can_use_render_priority; in full: Godot.Material.Extension)
      Can_Use_Render_Priority :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "BaseMaterial3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.BaseMaterial3D;
