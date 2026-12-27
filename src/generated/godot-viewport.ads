--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioListener2D;
limited with Godot.AudioListener3D;
limited with Godot.Camera2D;
limited with Godot.Camera3D;
limited with Godot.Control;
limited with Godot.InputEvent;
limited with Godot.Texture2D;
limited with Godot.ViewportTexture;
limited with Godot.World2D;
limited with Godot.World3D;

package Godot.Viewport is

   --  Abstract base class for viewports. Encapsulates drawing and interaction with a game world.
   --
   --  A Viewport creates a different view into the screen, or a sub-view inside another viewport. Child 2D nodes
   --  will display on it, and child Camera3D 3D nodes will render on it too.
   --  Optionally, a viewport can have its own 2D or 3D world, so it doesn't share what it draws with other
   --  viewports.
   --  Viewports can also choose to be audio listeners, so they generate positional audio depending on a 2D or 3D
   --  camera child of it.
   --  Also, viewports can be assigned to different screens in case the devices have multiple screens.
   --  Finally, viewports can also behave as render targets, in which case they will not be visible unless the
   --  associated texture is used to draw.
   type Viewport is new Godot.Node.Node with null record;

   type PositionalShadowAtlasQuadrantSubdiv is
      --  This quadrant will not be used.
     (SHADOW_ATLAS_QUADRANT_SUBDIV_DISABLED,
      --  This quadrant will only be used by one shadow map.
      SHADOW_ATLAS_QUADRANT_SUBDIV_1,
      --  This quadrant will be split in 4 and used by up to 4 shadow maps.
      SHADOW_ATLAS_QUADRANT_SUBDIV_4,
      --  This quadrant will be split 16 ways and used by up to 16 shadow maps.
      SHADOW_ATLAS_QUADRANT_SUBDIV_16,
      --  This quadrant will be split 64 ways and used by up to 64 shadow maps.
      SHADOW_ATLAS_QUADRANT_SUBDIV_64,
      --  This quadrant will be split 256 ways and used by up to 256 shadow maps. Unless the
      --  positional_shadow_atlas_size is very high, the shadows in this quadrant will be very low resolution.
      SHADOW_ATLAS_QUADRANT_SUBDIV_256,
      --  This quadrant will be split 1024 ways and used by up to 1024 shadow maps. Unless the
      --  positional_shadow_atlas_size is very high, the shadows in this quadrant will be very low resolution.
      SHADOW_ATLAS_QUADRANT_SUBDIV_1024,
      --  Represents the size of the PositionalShadowAtlasQuadrantSubdiv enum.
      SHADOW_ATLAS_QUADRANT_SUBDIV_MAX);
   for PositionalShadowAtlasQuadrantSubdiv use
     (SHADOW_ATLAS_QUADRANT_SUBDIV_DISABLED => 0,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1 => 1,
      SHADOW_ATLAS_QUADRANT_SUBDIV_4 => 2,
      SHADOW_ATLAS_QUADRANT_SUBDIV_16 => 3,
      SHADOW_ATLAS_QUADRANT_SUBDIV_64 => 4,
      SHADOW_ATLAS_QUADRANT_SUBDIV_256 => 5,
      SHADOW_ATLAS_QUADRANT_SUBDIV_1024 => 6,
      SHADOW_ATLAS_QUADRANT_SUBDIV_MAX => 7);
   for PositionalShadowAtlasQuadrantSubdiv'Size use 64;

   type Scaling3DMode is
      --  Use bilinear scaling for the viewport's 3D buffer. The amount of scaling can be set using
      --  scaling_3d_scale. Values less than 1.0 will result in undersampling while values greater than 1.0
      --  will result in supersampling. A value of 1.0 disables scaling.
     (SCALING_3D_MODE_BILINEAR,
      --  Use AMD FidelityFX Super Resolution 1.0 upscaling for the viewport's 3D buffer. The amount of
      --  scaling can be set using scaling_3d_scale. Values less than 1.0 will result in the viewport being
      --  upscaled using FSR. Values greater than 1.0 are not supported and bilinear downsampling will be used
      --  instead. A value of 1.0 disables scaling.
      SCALING_3D_MODE_FSR,
      --  Use AMD FidelityFX Super Resolution 2.2 upscaling for the viewport's 3D buffer. The amount of
      --  scaling can be set using Viewport.scaling_3d_scale. Values less than 1.0 will result in the viewport
      --  being upscaled using FSR2. Values greater than 1.0 are not supported and bilinear downsampling will
      --  be used instead. A value of 1.0 will use FSR2 at native resolution as a TAA solution.
      SCALING_3D_MODE_FSR2,
      --  Use the MetalFX spatial upscaler
      --  (https://developer.apple.com/documentation/metalfx/mtlfxspatialscaler#overview) for the viewport's
      --  3D buffer.
      --  The amount of scaling can be set using scaling_3d_scale.
      --  Values less than 1.0 will result in the viewport being upscaled using MetalFX. Values greater than
      --  1.0 are not supported and bilinear downsampling will be used instead. A value of 1.0 disables
      --  scaling.
      --  More information: MetalFX (https://developer.apple.com/documentation/metalfx).
      --  Note: Only supported when the Metal rendering driver is in use, which limits this scaling mode to
      --  macOS and iOS.
      SCALING_3D_MODE_METALFX_SPATIAL,
      --  Use the MetalFX temporal upscaler
      --  (https://developer.apple.com/documentation/metalfx/mtlfxtemporalscaler#overview) for the viewport's
      --  3D buffer.
      --  The amount of scaling can be set using scaling_3d_scale. To determine the minimum input scale, use
      --  the RenderingDevice.Limit_Get method with RenderingDevice.LIMIT_METALFX_TEMPORAL_SCALER_MIN_SCALE.
      --  Values less than 1.0 will result in the viewport being upscaled using MetalFX. Values greater than
      --  1.0 are not supported and bilinear downsampling will be used instead. A value of 1.0 will use
      --  MetalFX at native resolution as a TAA solution.
      --  More information: MetalFX (https://developer.apple.com/documentation/metalfx).
      --  Note: Only supported when the Metal rendering driver is in use, which limits this scaling mode to
      --  macOS and iOS.
      SCALING_3D_MODE_METALFX_TEMPORAL,
      --  Use nearest-neighbor filtering for the viewport's 3D buffer. This looks crisper than
      --  SCALING_3D_MODE_BILINEAR and has no additional rendering cost. The amount of scaling can be set
      --  using scaling_3d_scale. Values greater than 1.0 are not supported and bilinear downsampling will be
      --  used instead. A value of 1.0 disables scaling.
      --  Note: When using the Nearest scaling mode, to avoid uneven pixel scaling, it's highly recommended to
      --  use a value equal to an integer divisor with a dividend of 1. For example, it's best to use a scale
      --  of 0.5 (1/2), 0.3333 (1/3), 0.25 (1/4), 0.2 (1/5), and so on.
      SCALING_3D_MODE_NEAREST,
      --  Represents the size of the Scaling3DMode enum.
      SCALING_3D_MODE_MAX);
   for Scaling3DMode use
     (SCALING_3D_MODE_BILINEAR => 0,
      SCALING_3D_MODE_FSR => 1,
      SCALING_3D_MODE_FSR2 => 2,
      SCALING_3D_MODE_METALFX_SPATIAL => 3,
      SCALING_3D_MODE_METALFX_TEMPORAL => 4,
      SCALING_3D_MODE_NEAREST => 5,
      SCALING_3D_MODE_MAX => 6);
   for Scaling3DMode'Size use 64;

   type MSAA is
      --  Multisample antialiasing mode disabled. This is the default value, and is also the fastest setting.
     (MSAA_DISABLED,
      --  Use 2x Multisample Antialiasing. This has a moderate performance cost. It helps reduce aliasing
      --  noticeably, but 4x MSAA still looks substantially better.
      MSAA_2X,
      --  Use 4x Multisample Antialiasing. This has a significant performance cost, and is generally a good
      --  compromise between performance and quality.
      MSAA_4X,
      --  Use 8x Multisample Antialiasing. This has a very high performance cost. The difference between 4x
      --  and 8x MSAA may not always be visible in real gameplay conditions. Likely unsupported on low-end and
      --  older hardware.
      MSAA_8X,
      --  Represents the size of the MSAA enum.
      MSAA_MAX);
   for MSAA use
     (MSAA_DISABLED => 0,
      MSAA_2X => 1,
      MSAA_4X => 2,
      MSAA_8X => 3,
      MSAA_MAX => 4);
   for MSAA'Size use 64;

   type AnisotropicFiltering is
      --  Anisotropic filtering is disabled.
     (ANISOTROPY_DISABLED,
      --  Use 2x anisotropic filtering.
      ANISOTROPY_2X,
      --  Use 4x anisotropic filtering. This is the default value.
      ANISOTROPY_4X,
      --  Use 8x anisotropic filtering.
      ANISOTROPY_8X,
      --  Use 16x anisotropic filtering.
      ANISOTROPY_16X,
      --  Represents the size of the AnisotropicFiltering enum.
      ANISOTROPY_MAX);
   for AnisotropicFiltering use
     (ANISOTROPY_DISABLED => 0,
      ANISOTROPY_2X => 1,
      ANISOTROPY_4X => 2,
      ANISOTROPY_8X => 3,
      ANISOTROPY_16X => 4,
      ANISOTROPY_MAX => 5);
   for AnisotropicFiltering'Size use 64;

   type ScreenSpaceAA is
      --  Do not perform any antialiasing in the full screen post-process.
     (SCREEN_SPACE_AA_DISABLED,
      --  Use fast approximate antialiasing. FXAA is a popular screen-space antialiasing method, which is fast
      --  but will make the image look blurry, especially at lower resolutions. It can still work relatively
      --  well at large resolutions such as 1440p and 4K.
      SCREEN_SPACE_AA_FXAA,
      --  Use subpixel morphological antialiasing. SMAA may produce clearer results than FXAA, but at a
      --  slightly higher performance cost.
      SCREEN_SPACE_AA_SMAA,
      --  Represents the size of the ScreenSpaceAA enum.
      SCREEN_SPACE_AA_MAX);
   for ScreenSpaceAA use
     (SCREEN_SPACE_AA_DISABLED => 0,
      SCREEN_SPACE_AA_FXAA => 1,
      SCREEN_SPACE_AA_SMAA => 2,
      SCREEN_SPACE_AA_MAX => 3);
   for ScreenSpaceAA'Size use 64;

   type RenderInfo is
      --  Amount of objects in frame.
     (RENDER_INFO_OBJECTS_IN_FRAME,
      --  Amount of vertices in frame.
      RENDER_INFO_PRIMITIVES_IN_FRAME,
      --  Amount of draw calls in frame.
      RENDER_INFO_DRAW_CALLS_IN_FRAME,
      --  Represents the size of the RenderInfo enum.
      RENDER_INFO_MAX);
   for RenderInfo use
     (RENDER_INFO_OBJECTS_IN_FRAME => 0,
      RENDER_INFO_PRIMITIVES_IN_FRAME => 1,
      RENDER_INFO_DRAW_CALLS_IN_FRAME => 2,
      RENDER_INFO_MAX => 3);
   for RenderInfo'Size use 64;

   type RenderInfoType is
      --  Visible render pass (excluding shadows).
     (RENDER_INFO_TYPE_VISIBLE,
      --  Shadow render pass. Objects will be rendered several times depending on the number of amounts of
      --  lights with shadows and the number of directional shadow splits.
      RENDER_INFO_TYPE_SHADOW,
      --  Canvas item rendering. This includes all 2D rendering.
      RENDER_INFO_TYPE_CANVAS,
      --  Represents the size of the RenderInfoType enum.
      RENDER_INFO_TYPE_MAX);
   for RenderInfoType use
     (RENDER_INFO_TYPE_VISIBLE => 0,
      RENDER_INFO_TYPE_SHADOW => 1,
      RENDER_INFO_TYPE_CANVAS => 2,
      RENDER_INFO_TYPE_MAX => 3);
   for RenderInfoType'Size use 64;

   type DebugDraw is
      --  Objects are displayed normally.
     (DEBUG_DRAW_DISABLED,
      --  Objects are displayed without light information.
      DEBUG_DRAW_UNSHADED,
      --  Objects are displayed without textures and only with lighting information.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      DEBUG_DRAW_LIGHTING,
      --  Objects are displayed semi-transparent with additive blending so you can see where they are drawing
      --  over top of one another. A higher overdraw means you are wasting performance on drawing pixels that
      --  are being hidden behind others.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      DEBUG_DRAW_OVERDRAW,
      --  Objects are displayed as wireframe models.
      --  Note: RenderingServer.Set_Debug_Generate_Wireframes must be called before loading any meshes for
      --  wireframes to be visible when using the Compatibility renderer.
      --  Note: In the Compatibility renderer, backfaces are always visible when using wireframe rendering. In
      --  the Forward+ and Mobile renderers, wireframes follow the material's backface culling properties
      --  instead.
      DEBUG_DRAW_WIREFRAME,
      --  Objects are displayed without lighting information and their textures replaced by normal mapping.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_NORMAL_BUFFER,
      --  Objects are displayed with only the albedo value from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_VOXEL_GI_ALBEDO,
      --  Objects are displayed with only the lighting value from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_VOXEL_GI_LIGHTING,
      --  Objects are displayed with only the emission color from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_VOXEL_GI_EMISSION,
      --  Draws the shadow atlas that stores shadows from OmniLight3Ds and SpotLight3Ds in the upper left
      --  quadrant of the Viewport.
      DEBUG_DRAW_SHADOW_ATLAS,
      --  Draws the shadow atlas that stores shadows from DirectionalLight3Ds in the upper left quadrant of
      --  the Viewport.
      DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS,
      --  Draws the scene luminance buffer (if available) in the upper left quadrant of the Viewport.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      DEBUG_DRAW_SCENE_LUMINANCE,
      --  Draws the screen-space ambient occlusion texture instead of the scene so that you can clearly see
      --  how it is affecting objects. In order for this display mode to work, you must have
      --  Environment.ssao_enabled set in your WorldEnvironment.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_SSAO,
      --  Draws the screen-space indirect lighting texture instead of the scene so that you can clearly see
      --  how it is affecting objects. In order for this display mode to work, you must have
      --  Environment.ssil_enabled set in your WorldEnvironment.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_SSIL,
      --  Colors each PSSM split for the DirectionalLight3Ds in the scene a different color so you can see
      --  where the splits are. In order (from closest to furthest from the camera), they are colored red,
      --  green, blue, and yellow.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      DEBUG_DRAW_PSSM_SPLITS,
      --  Draws the decal atlas used by Decals and light projector textures in the upper left quadrant of the
      --  Viewport.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      DEBUG_DRAW_DECAL_ATLAS,
      --  Draws the cascades used to render signed distance field global illumination (SDFGI).
      --  Does nothing if the current environment's Environment.sdfgi_enabled is false.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_SDFGI,
      --  Draws the probes used for signed distance field global illumination (SDFGI).
      --  When in the editor, left-clicking a probe will display additional bright dots that show its
      --  occlusion information. A white dot means the light is not occluded at all at the dot's position,
      --  while a red dot means the light is fully occluded. Intermediate values are possible.
      --  Does nothing if the current environment's Environment.sdfgi_enabled is false.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_SDFGI_PROBES,
      --  Draws the buffer used for global illumination from VoxelGI or SDFGI. Requires VoxelGI (at least one
      --  visible baked VoxelGI node) or SDFGI (Environment.sdfgi_enabled) to be enabled to have a visible
      --  effect.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_GI_BUFFER,
      --  Draws all of the objects at their highest polycount regardless of their distance from the camera. No
      --  low level of detail (LOD) is applied.
      DEBUG_DRAW_DISABLE_LOD,
      --  Draws the cluster used by OmniLight3D nodes to optimize light rendering.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_CLUSTER_OMNI_LIGHTS,
      --  Draws the cluster used by SpotLight3D nodes to optimize light rendering.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_CLUSTER_SPOT_LIGHTS,
      --  Draws the cluster used by Decal nodes to optimize decal rendering.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_CLUSTER_DECALS,
      --  Draws the cluster used by ReflectionProbe nodes to optimize reflection probes.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_CLUSTER_REFLECTION_PROBES,
      --  Draws the buffer used for occlusion culling.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      DEBUG_DRAW_OCCLUDERS,
      --  Draws vector lines over the viewport to indicate the movement of pixels between frames.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_MOTION_VECTORS,
      --  Draws the internal resolution buffer of the scene in linear colorspace before tonemapping or
      --  post-processing is applied.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      DEBUG_DRAW_INTERNAL_BUFFER,
      --  Draws the cluster used by AreaLight3D nodes to optimize light rendering.
      --  Note: Only supported when using the Forward+ rendering method.
      DEBUG_DRAW_CLUSTER_AREA_LIGHTS,
      --  Draws the atlas used by AreaLight3D nodes in the upper left quadrant of the Viewport.
      --  Note: Only supported when using the Forward+ or Mobile rendering method.
      DEBUG_DRAW_AREA_LIGHT_ATLAS);
   for DebugDraw use
     (DEBUG_DRAW_DISABLED => 0,
      DEBUG_DRAW_UNSHADED => 1,
      DEBUG_DRAW_LIGHTING => 2,
      DEBUG_DRAW_OVERDRAW => 3,
      DEBUG_DRAW_WIREFRAME => 4,
      DEBUG_DRAW_NORMAL_BUFFER => 5,
      DEBUG_DRAW_VOXEL_GI_ALBEDO => 6,
      DEBUG_DRAW_VOXEL_GI_LIGHTING => 7,
      DEBUG_DRAW_VOXEL_GI_EMISSION => 8,
      DEBUG_DRAW_SHADOW_ATLAS => 9,
      DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS => 10,
      DEBUG_DRAW_SCENE_LUMINANCE => 11,
      DEBUG_DRAW_SSAO => 12,
      DEBUG_DRAW_SSIL => 13,
      DEBUG_DRAW_PSSM_SPLITS => 14,
      DEBUG_DRAW_DECAL_ATLAS => 15,
      DEBUG_DRAW_SDFGI => 16,
      DEBUG_DRAW_SDFGI_PROBES => 17,
      DEBUG_DRAW_GI_BUFFER => 18,
      DEBUG_DRAW_DISABLE_LOD => 19,
      DEBUG_DRAW_CLUSTER_OMNI_LIGHTS => 20,
      DEBUG_DRAW_CLUSTER_SPOT_LIGHTS => 21,
      DEBUG_DRAW_CLUSTER_DECALS => 22,
      DEBUG_DRAW_CLUSTER_REFLECTION_PROBES => 23,
      DEBUG_DRAW_OCCLUDERS => 24,
      DEBUG_DRAW_MOTION_VECTORS => 25,
      DEBUG_DRAW_INTERNAL_BUFFER => 26,
      DEBUG_DRAW_CLUSTER_AREA_LIGHTS => 27,
      DEBUG_DRAW_AREA_LIGHT_ATLAS => 28);
   for DebugDraw'Size use 64;

   type DefaultCanvasItemTextureFilter is
      --  The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
     (DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST,
      --  The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR,
      --  The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look smooth from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      --  The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look pixelated from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      --  The Viewport will inherit the filter from its parent CanvasItem or Viewport.
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE,
      --  Represents the size of the DefaultCanvasItemTextureFilter enum.
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX);
   for DefaultCanvasItemTextureFilter use
     (DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST => 0,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR => 1,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS => 2,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS => 3,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_PARENT_NODE => 4,
      DEFAULT_CANVAS_ITEM_TEXTURE_FILTER_MAX => 5);
   for DefaultCanvasItemTextureFilter'Size use 64;

   type DefaultCanvasItemTextureRepeat is
      --  Disables textures repeating. Instead, when reading UVs outside the 0-1 range, the value will be
      --  clamped to the edge of the texture, resulting in a stretched out look at the borders of the texture.
     (DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_DISABLED,
      --  Enables the texture to repeat when UV coordinates are outside the 0-1 range. If using one of the
      --  linear filtering modes, this can result in artifacts at the edges of a texture when the sampler
      --  filters across the edges of the texture.
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_ENABLED,
      --  Flip the texture when repeating so that the edge lines up instead of abruptly changing.
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MIRROR,
      --  The Viewport will inherit the repeat mode from its parent CanvasItem or Viewport.
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_PARENT_NODE,
      --  Represents the size of the DefaultCanvasItemTextureRepeat enum.
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MAX);
   for DefaultCanvasItemTextureRepeat use
     (DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_DISABLED => 0,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_ENABLED => 1,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MIRROR => 2,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_PARENT_NODE => 3,
      DEFAULT_CANVAS_ITEM_TEXTURE_REPEAT_MAX => 4);
   for DefaultCanvasItemTextureRepeat'Size use 64;

   type SDFOversize is
      --  The signed distance field only covers the viewport's own rectangle.
     (SDF_OVERSIZE_100_PERCENT,
      --  The signed distance field is expanded to cover 20% of the viewport's size around the borders.
      SDF_OVERSIZE_120_PERCENT,
      --  The signed distance field is expanded to cover 50% of the viewport's size around the borders.
      SDF_OVERSIZE_150_PERCENT,
      --  The signed distance field is expanded to cover 100% (double) of the viewport's size around the
      --  borders.
      SDF_OVERSIZE_200_PERCENT,
      --  Represents the size of the SDFOversize enum.
      SDF_OVERSIZE_MAX);
   for SDFOversize use
     (SDF_OVERSIZE_100_PERCENT => 0,
      SDF_OVERSIZE_120_PERCENT => 1,
      SDF_OVERSIZE_150_PERCENT => 2,
      SDF_OVERSIZE_200_PERCENT => 3,
      SDF_OVERSIZE_MAX => 4);
   for SDFOversize'Size use 64;

   type SDFScale is
      --  The signed distance field is rendered at full resolution.
     (SDF_SCALE_100_PERCENT,
      --  The signed distance field is rendered at half the resolution of this viewport.
      SDF_SCALE_50_PERCENT,
      --  The signed distance field is rendered at a quarter the resolution of this viewport.
      SDF_SCALE_25_PERCENT,
      --  Represents the size of the SDFScale enum.
      SDF_SCALE_MAX);
   for SDFScale use
     (SDF_SCALE_100_PERCENT => 0,
      SDF_SCALE_50_PERCENT => 1,
      SDF_SCALE_25_PERCENT => 2,
      SDF_SCALE_MAX => 3);
   for SDFScale'Size use 64;

   type VRSMode is
      --  Variable Rate Shading is disabled.
     (VRS_DISABLED,
      --  Variable Rate Shading uses a texture. Note, for stereoscopic use a texture atlas with a texture for
      --  each view.
      VRS_TEXTURE,
      --  Variable Rate Shading's texture is supplied by the primary XRInterface.
      VRS_XR,
      --  Represents the size of the VRSMode enum.
      VRS_MAX);
   for VRSMode use
     (VRS_DISABLED => 0,
      VRS_TEXTURE => 1,
      VRS_XR => 2,
      VRS_MAX => 3);
   for VRSMode'Size use 64;

   type VRSUpdateMode is
      --  The input texture for variable rate shading will not be processed.
     (VRS_UPDATE_DISABLED,
      --  The input texture for variable rate shading will be processed once.
      VRS_UPDATE_ONCE,
      --  The input texture for variable rate shading will be processed each frame.
      VRS_UPDATE_ALWAYS,
      --  Represents the size of the VRSUpdateMode enum.
      VRS_UPDATE_MAX);
   for VRSUpdateMode use
     (VRS_UPDATE_DISABLED => 0,
      VRS_UPDATE_ONCE => 1,
      VRS_UPDATE_ALWAYS => 2,
      VRS_UPDATE_MAX => 3);
   for VRSUpdateMode'Size use 64;

   --  The custom World2D which can be used as 2D environment source.
   procedure Set_World_2d (Self : Godot.Viewport.Viewport; World_2d : Godot.World2D.World2D'Class);

   --  The custom World2D which can be used as 2D environment source.
   function Get_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class;

   --  Returns the first valid World2D for this viewport, searching the world_2d property of itself and any
   --  Viewport ancestor.
   function Find_World_2d (Self : Godot.Viewport.Viewport) return Godot.World2D.World2D'Class;

   --  The canvas transform of the viewport, useful for changing the on-screen positions of all child
   --  CanvasItems. This is relative to the global canvas transform of the viewport.
   procedure Set_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D);

   --  The canvas transform of the viewport, useful for changing the on-screen positions of all child
   --  CanvasItems. This is relative to the global canvas transform of the viewport.
   function Get_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   --  The global canvas transform of the viewport. The canvas transform is relative to this.
   procedure Set_Global_Canvas_Transform (Self : Godot.Viewport.Viewport; Xform : Godot.Transform2D);

   --  The global canvas transform of the viewport. The canvas transform is relative to this.
   function Get_Global_Canvas_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   --  Returns the automatically computed 2D stretch transform, taking the Viewport's stretch settings into
   --  account. The final value is multiplied by Window.content_scale_factor, but only for the root viewport. If
   --  this method is called on a SubViewport (e.g., in a scene tree with SubViewportContainer and SubViewport),
   --  the scale factor of the root window will not be applied. Using Transform2D.Get_Scale on the returned
   --  value, this can be used to compensate for scaling when zooming a Camera2D node, or to scale down a
   --  TextureRect to be pixel-perfect regardless of the automatically computed scale factor.
   --  Note: Due to how pixel scaling works, the returned transform's X and Y scale may differ slightly, even
   --  when Window.content_scale_aspect is set to a mode that preserves the pixels' aspect ratio. If
   --  Window.content_scale_aspect is Window.CONTENT_SCALE_ASPECT_IGNORE, the X and Y scale may differ
   --  significantly.
   function Get_Stretch_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   --  Returns the transform from the viewport's coordinate system to the embedder's coordinate system.
   function Get_Final_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   --  Returns the transform from the Viewport's coordinates to the screen coordinates of the containing window
   --  manager window.
   function Get_Screen_Transform (Self : Godot.Viewport.Viewport) return Godot.Transform2D;

   --  Returns the visible rectangle in global screen coordinates.
   function Get_Visible_Rect (Self : Godot.Viewport.Viewport) return Godot.Rect2;

   --  If true, the viewport should render its background as transparent.
   --  Note: Due to technical limitations, certain rendering features are disabled when a viewport has a
   --  transparent background. This currently applies to screen-space reflections, subsurface scattering, and
   --  depth of field.
   procedure Set_Transparent_Background (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the viewport should render its background as transparent.
   --  Note: Due to technical limitations, certain rendering features are disabled when a viewport has a
   --  transparent background. This currently applies to screen-space reflections, subsurface scattering, and
   --  depth of field.
   function Has_Transparent_Background (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, 2D rendering will use a high dynamic range (HDR) RGBA16 format framebuffer. Additionally, 2D
   --  rendering will be performed on linear values and will be converted using the appropriate transfer function
   --  immediately before blitting to the screen (if the Viewport is attached to the screen).
   --  Practically speaking, this means that the end result of the Viewport will not be clamped to the 0-1 range
   --  and can be used in 3D rendering without color encoding adjustments. This allows 2D rendering to take
   --  advantage of effects requiring high dynamic range (e.g. 2D glow) as well as substantially improves the
   --  appearance of effects requiring highly detailed gradients.
   procedure Set_Use_Hdr_2d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, 2D rendering will use a high dynamic range (HDR) RGBA16 format framebuffer. Additionally, 2D
   --  rendering will be performed on linear values and will be converted using the appropriate transfer function
   --  immediately before blitting to the screen (if the Viewport is attached to the screen).
   --  Practically speaking, this means that the end result of the Viewport will not be clamped to the 0-1 range
   --  and can be used in 3D rendering without color encoding adjustments. This allows 2D rendering to take
   --  advantage of effects requiring high dynamic range (e.g. 2D glow) as well as substantially improves the
   --  appearance of effects requiring highly detailed gradients.
   function Is_Using_Hdr_2d (Self : Godot.Viewport.Viewport) return Boolean;

   --  The multisample antialiasing mode for 2D/Canvas rendering. A higher number results in smoother edges at
   --  the cost of significantly worse performance. A value of Viewport.MSAA_2X or Viewport.MSAA_4X is best
   --  unless targeting very high-end systems. This has no effect on shader-induced aliasing or texture aliasing.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/msaa_2d and RenderingServer.Viewport_Set_Msaa_2d.
   procedure Set_Msaa_2d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA);

   --  The multisample antialiasing mode for 2D/Canvas rendering. A higher number results in smoother edges at
   --  the cost of significantly worse performance. A value of Viewport.MSAA_2X or Viewport.MSAA_4X is best
   --  unless targeting very high-end systems. This has no effect on shader-induced aliasing or texture aliasing.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/msaa_2d and RenderingServer.Viewport_Set_Msaa_2d.
   function Get_Msaa_2d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA;

   --  The multisample antialiasing mode for 3D rendering. A higher number results in smoother edges at the cost
   --  of significantly worse performance. A value of Viewport.MSAA_2X or Viewport.MSAA_4X is best unless
   --  targeting very high-end systems. See also bilinear scaling 3D scaling_3d_mode for supersampling, which
   --  provides higher quality but is much more expensive. This has no effect on shader-induced aliasing or
   --  texture aliasing.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/msaa_3d and RenderingServer.Viewport_Set_Msaa_3d.
   procedure Set_Msaa_3d (Self : Godot.Viewport.Viewport; Msaa_Value : Godot.Viewport.MSAA);

   --  The multisample antialiasing mode for 3D rendering. A higher number results in smoother edges at the cost
   --  of significantly worse performance. A value of Viewport.MSAA_2X or Viewport.MSAA_4X is best unless
   --  targeting very high-end systems. See also bilinear scaling 3D scaling_3d_mode for supersampling, which
   --  provides higher quality but is much more expensive. This has no effect on shader-induced aliasing or
   --  texture aliasing.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/msaa_3d and RenderingServer.Viewport_Set_Msaa_3d.
   function Get_Msaa_3d (Self : Godot.Viewport.Viewport) return Godot.Viewport.MSAA;

   --  Sets the screen-space antialiasing method used. Screen-space antialiasing works by selectively blurring
   --  edges in a post-process shader. It differs from MSAA which takes multiple coverage samples while rendering
   --  objects. Screen-space AA methods are typically faster than MSAA and will smooth out specular aliasing, but
   --  tend to make scenes appear blurry.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa and
   --  RenderingServer.Viewport_Set_Screen_Space_Aa.
   procedure Set_Screen_Space_Aa (Self : Godot.Viewport.Viewport; Screen_Space_Aa : Godot.Viewport.ScreenSpaceAA);

   --  Sets the screen-space antialiasing method used. Screen-space antialiasing works by selectively blurring
   --  edges in a post-process shader. It differs from MSAA which takes multiple coverage samples while rendering
   --  objects. Screen-space AA methods are typically faster than MSAA and will smooth out specular aliasing, but
   --  tend to make scenes appear blurry.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa and
   --  RenderingServer.Viewport_Set_Screen_Space_Aa.
   function Get_Screen_Space_Aa (Self : Godot.Viewport.Viewport) return Godot.Viewport.ScreenSpaceAA;

   --  Enables temporal antialiasing for this viewport. TAA works by jittering the camera and accumulating the
   --  images of the last rendered frames, motion vector rendering is used to account for camera and object
   --  motion.
   --  Note: The implementation is not complete yet, some visual instances such as particles and skinned meshes
   --  may show artifacts.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/use_taa and RenderingServer.Viewport_Set_Use_Taa.
   procedure Set_Use_Taa (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  Enables temporal antialiasing for this viewport. TAA works by jittering the camera and accumulating the
   --  images of the last rendered frames, motion vector rendering is used to account for camera and object
   --  motion.
   --  Note: The implementation is not complete yet, some visual instances such as particles and skinned meshes
   --  may show artifacts.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/use_taa and RenderingServer.Viewport_Set_Use_Taa.
   function Is_Using_Taa (Self : Godot.Viewport.Viewport) return Boolean;

   --  When using the Mobile or Forward+ renderers, set use_debanding to enable or disable the debanding feature
   --  of this Viewport. If use_hdr_2d is false, 2D rendering is not affected by debanding unless the
   --  Environment.background_mode is Environment.BG_CANVAS. If use_hdr_2d is true, debanding will only be
   --  applied if this is the root Viewport and will affect all 2D and 3D rendering, including canvas items.
   --  use_debanding has no effect when using the Compatibility rendering method. The Mobile renderer can also
   --  use material debanding, which can be set with RenderingServer.Material_Set_Use_Debanding or configured
   --  with ProjectSettings.rendering/anti_aliasing/quality/use_debanding.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/use_debanding,
   --  RenderingServer.Material_Set_Use_Debanding, and RenderingServer.Viewport_Set_Use_Debanding.
   procedure Set_Use_Debanding (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  When using the Mobile or Forward+ renderers, set use_debanding to enable or disable the debanding feature
   --  of this Viewport. If use_hdr_2d is false, 2D rendering is not affected by debanding unless the
   --  Environment.background_mode is Environment.BG_CANVAS. If use_hdr_2d is true, debanding will only be
   --  applied if this is the root Viewport and will affect all 2D and 3D rendering, including canvas items.
   --  use_debanding has no effect when using the Compatibility rendering method. The Mobile renderer can also
   --  use material debanding, which can be set with RenderingServer.Material_Set_Use_Debanding or configured
   --  with ProjectSettings.rendering/anti_aliasing/quality/use_debanding.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/use_debanding,
   --  RenderingServer.Material_Set_Use_Debanding, and RenderingServer.Viewport_Set_Use_Debanding.
   function Is_Using_Debanding (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, OccluderInstance3D nodes will be usable for occlusion culling in 3D for this viewport. For the
   --  root viewport, ProjectSettings.rendering/occlusion_culling/use_occlusion_culling must be set to true
   --  instead.
   --  Note: Enabling occlusion culling has a cost on the CPU. Only enable occlusion culling if you actually plan
   --  to use it, and think whether your scene can actually benefit from occlusion culling. Large, open scenes
   --  with few or no objects blocking the view will generally not benefit much from occlusion culling. Large
   --  open scenes generally benefit more from mesh LOD and visibility ranges
   --  (GeometryInstance3D.visibility_range_begin and GeometryInstance3D.visibility_range_end) compared to
   --  occlusion culling.
   --  Note: Due to memory constraints, occlusion culling is not supported by default in Web export templates. It
   --  can be enabled by compiling custom Web export templates with module_raycast_enabled=yes.
   procedure Set_Use_Occlusion_Culling (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, OccluderInstance3D nodes will be usable for occlusion culling in 3D for this viewport. For the
   --  root viewport, ProjectSettings.rendering/occlusion_culling/use_occlusion_culling must be set to true
   --  instead.
   --  Note: Enabling occlusion culling has a cost on the CPU. Only enable occlusion culling if you actually plan
   --  to use it, and think whether your scene can actually benefit from occlusion culling. Large, open scenes
   --  with few or no objects blocking the view will generally not benefit much from occlusion culling. Large
   --  open scenes generally benefit more from mesh LOD and visibility ranges
   --  (GeometryInstance3D.visibility_range_begin and GeometryInstance3D.visibility_range_end) compared to
   --  occlusion culling.
   --  Note: Due to memory constraints, occlusion culling is not supported by default in Web export templates. It
   --  can be enabled by compiling custom Web export templates with module_raycast_enabled=yes.
   function Is_Using_Occlusion_Culling (Self : Godot.Viewport.Viewport) return Boolean;

   --  The overlay mode for test rendered geometry in debug purposes.
   procedure Set_Debug_Draw (Self : Godot.Viewport.Viewport; Debug_Draw : Godot.Viewport.DebugDraw);

   --  The overlay mode for test rendered geometry in debug purposes.
   function Get_Debug_Draw (Self : Godot.Viewport.Viewport) return Godot.Viewport.DebugDraw;

   --  If true and one of the following conditions are true: SubViewport.size_2d_override_stretch and
   --  SubViewport.size_2d_override are set, Window.content_scale_factor is set and scaling is enabled,
   --  oversampling_override is set, font and DPITexture oversampling are enabled.
   procedure Set_Use_Oversampling (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true and one of the following conditions are true: SubViewport.size_2d_override_stretch and
   --  SubViewport.size_2d_override are set, Window.content_scale_factor is set and scaling is enabled,
   --  oversampling_override is set, font and DPITexture oversampling are enabled.
   function Is_Using_Oversampling (Self : Godot.Viewport.Viewport) return Boolean;

   --  If greater than zero, this value is used as the font oversampling factor, otherwise oversampling is equal
   --  to viewport scale.
   procedure Set_Oversampling_Override (Self : Godot.Viewport.Viewport; Oversampling : Float);

   --  If greater than zero, this value is used as the font oversampling factor, otherwise oversampling is equal
   --  to viewport scale.
   function Get_Oversampling_Override (Self : Godot.Viewport.Viewport) return Float;

   --  Returns viewport oversampling factor.
   function Get_Oversampling (Self : Godot.Viewport.Viewport) return Float;

   --  Returns rendering statistics of the given type.
   function Get_Render_Info
     (Self       : Godot.Viewport.Viewport;
      Type_Value : Godot.Viewport.RenderInfoType;
      Info       : Godot.Viewport.RenderInfo) return Integer;

   --  Returns the viewport's texture.
   --  Note: When trying to store the current texture (e.g. in a file), it might be completely black or outdated
   --  if used too early, especially when used in e.g. Node.Ready. To make sure the texture you get is correct,
   --  you can await RenderingServer.frame_post_draw signal.
   --
   --    func _ready():
   --        await RenderingServer.frame_post_draw
   --        $Viewport.get_texture().get_image().save_png("user://Screenshot.png")
   --
   --  Note: When use_hdr_2d is true the returned texture will be an HDR image using linear encoding.
   function Get_Texture (Self : Godot.Viewport.Viewport) return Godot.ViewportTexture.ViewportTexture'Class;

   --  If true, the objects rendered by viewport become subjects of mouse picking process.
   --  Note: The number of CanvasItems pickable by a single input is limited to 64 and they are selected in a
   --  non-deterministic order. The number of pickable 3D objects is not limited.
   procedure Set_Physics_Object_Picking (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the objects rendered by viewport become subjects of mouse picking process.
   --  Note: The number of CanvasItems pickable by a single input is limited to 64 and they are selected in a
   --  non-deterministic order. The number of pickable 3D objects is not limited.
   function Get_Physics_Object_Picking (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, objects receive mouse picking events sorted primarily by their CanvasItem.z_index and secondarily
   --  by their position in the scene tree. If false, the order is non-deterministic.
   --  Note: This setting is disabled by default because of its potential expensive computational cost.
   --  Note: Sorting happens after selecting the pickable objects. If surpassing the maximum of 64 CanvasItems
   --  pickable by a single input, it is not guaranteed that the object with the highest CanvasItem.z_index
   --  receives the picking event.
   procedure Set_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, objects receive mouse picking events sorted primarily by their CanvasItem.z_index and secondarily
   --  by their position in the scene tree. If false, the order is non-deterministic.
   --  Note: This setting is disabled by default because of its potential expensive computational cost.
   --  Note: Sorting happens after selecting the pickable objects. If surpassing the maximum of 64 CanvasItems
   --  pickable by a single input, it is not guaranteed that the object with the highest CanvasItem.z_index
   --  receives the picking event.
   function Get_Physics_Object_Picking_Sort (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, the input_event signal will only be sent to one physics object in the mouse picking process. If
   --  you want to get the top object only, you must also enable physics_object_picking_sort.
   --  If false, an input_event signal will be sent to all physics objects in the mouse picking process.
   --  This applies to CanvasItem picking only.
   procedure Set_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the input_event signal will only be sent to one physics object in the mouse picking process. If
   --  you want to get the top object only, you must also enable physics_object_picking_sort.
   --  If false, an input_event signal will be sent to all physics objects in the mouse picking process.
   --  This applies to CanvasItem picking only.
   function Get_Physics_Object_Picking_First_Only (Self : Godot.Viewport.Viewport) return Boolean;

   --  Returns the viewport's RID from the RenderingServer.
   function Get_Viewport_Rid (Self : Godot.Viewport.Viewport) return Godot.RID;

   --  Helper method which calls the set_text() method on the currently focused Control, provided that it is
   --  defined (e.g. if the focused Control is Button or LineEdit).
   procedure Push_Text_Input (Self : Godot.Viewport.Viewport; Text : Godot.GString);

   --  Triggers the given Event in this Viewport. This can be used to pass an InputEvent between viewports, or to
   --  locally apply inputs that were sent over the network or saved to a file.
   --  If In_Local_Coords is false, the event's position is in the embedder's coordinates and will be converted
   --  to viewport coordinates. If In_Local_Coords is true, the event's position is in viewport coordinates.
   --  While this method serves a similar purpose as Input.Parse_Input_Event, it does not remap the specified
   --  Event based on project settings like ProjectSettings.input_devices/pointing/emulate_touch_from_mouse.
   --  Calling this method will propagate calls to child nodes for following methods in the given order:
   --  - Node.Input
   --  - Control.Gui_Input for Control nodes
   --  - Node.Shortcut_Input
   --  - Node.Unhandled_Key_Input
   --  - Node.Unhandled_Input
   --  If an earlier method marks the input as handled via Set_Input_As_Handled, any later method in this list
   --  will not be called.
   --  If none of the methods handle the event and physics_object_picking is true, the event is used for physics
   --  object picking.
   procedure Push_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False);

   --  Triggers the given Event in this Viewport. This can be used to pass an InputEvent between viewports, or to
   --  locally apply inputs that were sent over the network or saved to a file.
   --  If In_Local_Coords is false, the event's position is in the embedder's coordinates and will be converted
   --  to viewport coordinates. If In_Local_Coords is true, the event's position is in viewport coordinates.
   --  Calling this method will propagate calls to child nodes for following methods in the given order:
   --  - Node.Shortcut_Input
   --  - Node.Unhandled_Key_Input
   --  - Node.Unhandled_Input
   --  If an earlier method marks the input as handled via Set_Input_As_Handled, any later method in this list
   --  will not be called.
   --  If none of the methods handle the event and physics_object_picking is true, the event is used for physics
   --  object picking.
   --  Note: This method doesn't propagate input events to embedded Windows or SubViewports.
   procedure Push_Unhandled_Input
     (Self            : Godot.Viewport.Viewport;
      Event           : Godot.InputEvent.InputEvent'Class;
      In_Local_Coords : Boolean := False);

   --  Inform the Viewport that the mouse has entered its area. Use this function before sending an
   --  InputEventMouseButton or InputEventMouseMotion to the Viewport with Viewport.Push_Input. See also
   --  Notify_Mouse_Exited.
   --  Note: In most cases, it is not necessary to call this function because SubViewport nodes that are children
   --  of SubViewportContainer are notified automatically. This is only necessary when interacting with viewports
   --  in non-default ways, for example as textures in TextureRect or with an Area3D that forwards input events.
   procedure Notify_Mouse_Entered (Self : Godot.Viewport.Viewport);

   --  Inform the Viewport that the mouse has left its area. Use this function when the node that displays the
   --  viewport notices the mouse has left the area of the displayed viewport. See also Notify_Mouse_Entered.
   --  Note: In most cases, it is not necessary to call this function because SubViewport nodes that are children
   --  of SubViewportContainer are notified automatically. This is only necessary when interacting with viewports
   --  in non-default ways, for example as textures in TextureRect or with an Area3D that forwards input events.
   procedure Notify_Mouse_Exited (Self : Godot.Viewport.Viewport);

   --  Returns the mouse's position in this Viewport using the coordinate system of this Viewport.
   function Get_Mouse_Position (Self : Godot.Viewport.Viewport) return Godot.Vector2;

   --  Moves the mouse pointer to the specified position in this Viewport using the coordinate system of this
   --  Viewport.
   --  Note: Warp_Mouse is only supported on Windows, macOS and Linux. It has no effect on Android, iOS and Web.
   procedure Warp_Mouse (Self : Godot.Viewport.Viewport; Position : Godot.Vector2);

   --  Force instantly updating the display based on the current mouse cursor position. This includes updating
   --  the mouse cursor shape and sending necessary Control.mouse_entered, CollisionObject2D.mouse_entered,
   --  CollisionObject3D.mouse_entered and Window.mouse_entered signals and their respective mouse_exited
   --  counterparts.
   procedure Update_Mouse_Cursor_State (Self : Godot.Viewport.Viewport);

   --  Cancels the drag operation that was previously started through Control.Get_Drag_Data or forced with
   --  Control.Force_Drag.
   procedure Gui_Cancel_Drag (Self : Godot.Viewport.Viewport);

   --  Returns the drag data from the GUI, that was previously returned by Control.Get_Drag_Data.
   function Gui_Get_Drag_Data (Self : Godot.Viewport.Viewport) return Godot.Variant;

   --  Returns the human-readable description of the drag data, used for assistive apps.
   function Gui_Get_Drag_Description (Self : Godot.Viewport.Viewport) return Godot.GString;

   --  Sets the human-readable description of the drag data to Description, used for assistive apps.
   procedure Gui_Set_Drag_Description (Self : Godot.Viewport.Viewport; Description : Godot.GString);

   --  Returns true if a drag operation is currently ongoing and where the drop action could happen in this
   --  viewport.
   --  Alternative to Node.NOTIFICATION_DRAG_BEGIN and Node.NOTIFICATION_DRAG_END when you prefer polling the
   --  value.
   function Gui_Is_Dragging (Self : Godot.Viewport.Viewport) return Boolean;

   --  Returns true if the drag operation is successful.
   function Gui_Is_Drag_Successful (Self : Godot.Viewport.Viewport) return Boolean;

   --  Removes the focus from the currently focused Control within this viewport. If no Control has the focus,
   --  does nothing.
   procedure Gui_Release_Focus (Self : Godot.Viewport.Viewport);

   --  Returns the currently focused Control within this viewport. If no Control is focused, returns null.
   function Gui_Get_Focus_Owner (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class;

   --  Returns the Control that the mouse is currently hovering over in this viewport. If no Control has the
   --  cursor, returns null.
   --  Typically the leaf Control node or deepest level of the subtree which claims hover. This is very useful
   --  when used together with Node.Is_Ancestor_Of to find if the mouse is within a control tree.
   function Gui_Get_Hovered_Control (Self : Godot.Viewport.Viewport) return Godot.Control.Control'Class;

   --  If true, the viewport will not receive input events.
   procedure Set_Disable_Input (Self : Godot.Viewport.Viewport; Disable : Boolean);

   --  If true, the viewport will not receive input events.
   function Is_Input_Disabled (Self : Godot.Viewport.Viewport) return Boolean;

   --  The shadow atlas's resolution (used for omni and spot lights). The final value is rounded up to the
   --  nearest power of 2.
   --  Note: If this is set to 0, no positional shadows will be visible at all. This can improve performance
   --  significantly on low-end systems by reducing both the CPU and GPU load (as fewer draw calls are needed to
   --  draw the scene without shadows).
   procedure Set_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport; Size : Integer);

   --  The shadow atlas's resolution (used for omni and spot lights). The final value is rounded up to the
   --  nearest power of 2.
   --  Note: If this is set to 0, no positional shadows will be visible at all. This can improve performance
   --  significantly on low-end systems by reducing both the CPU and GPU load (as fewer draw calls are needed to
   --  draw the scene without shadows).
   function Get_Positional_Shadow_Atlas_Size (Self : Godot.Viewport.Viewport) return Integer;

   --  Use 16 bits for the omni/spot shadow depth map. Enabling this results in shadows having less precision and
   --  may result in shadow acne, but can lead to performance improvements on some devices.
   procedure Set_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  Use 16 bits for the omni/spot shadow depth map. Enabling this results in shadows having less precision and
   --  may result in shadow acne, but can lead to performance improvements on some devices.
   function Get_Positional_Shadow_Atlas_16_Bits (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, the GUI controls on the viewport will lay pixel perfectly.
   procedure Set_Snap_Controls_To_Pixels (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   --  If true, the GUI controls on the viewport will lay pixel perfectly.
   function Is_Snap_Controls_To_Pixels_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, CanvasItem nodes will internally snap to full pixels. Their position can still be sub-pixel, but
   --  the decimals will not have effect. This can lead to a crisper appearance at the cost of less smooth
   --  movement, especially when Camera2D smoothing is enabled.
   procedure Set_Snap_2d_Transforms_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   --  If true, CanvasItem nodes will internally snap to full pixels. Their position can still be sub-pixel, but
   --  the decimals will not have effect. This can lead to a crisper appearance at the cost of less smooth
   --  movement, especially when Camera2D smoothing is enabled.
   function Is_Snap_2d_Transforms_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, vertices of CanvasItem nodes will snap to full pixels. Only affects the final vertex positions,
   --  not the transforms. This can lead to a crisper appearance at the cost of less smooth movement, especially
   --  when Camera2D smoothing is enabled.
   procedure Set_Snap_2d_Vertices_To_Pixel (Self : Godot.Viewport.Viewport; Enabled : Boolean);

   --  If true, vertices of CanvasItem nodes will snap to full pixels. Only affects the final vertex positions,
   --  not the transforms. This can lead to a crisper appearance at the cost of less smooth movement, especially
   --  when Camera2D smoothing is enabled.
   function Is_Snap_2d_Vertices_To_Pixel_Enabled (Self : Godot.Viewport.Viewport) return Boolean;

   --  Sets the number of subdivisions to use in the specified quadrant. A higher number of subdivisions allows
   --  you to have more shadows in the scene at once, but reduces the quality of the shadows. A good practice is
   --  to have quadrants with a varying number of subdivisions and to have as few subdivisions as possible.
   procedure Set_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer;
      Subdiv   : Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv);

   --  Returns the positional shadow atlas quadrant subdivision of the specified quadrant.
   function Get_Positional_Shadow_Atlas_Quadrant_Subdiv
     (Self     : Godot.Viewport.Viewport;
      Quadrant : Integer) return Godot.Viewport.PositionalShadowAtlasQuadrantSubdiv;

   --  Stops the input from propagating further up the SceneTree.
   --  Note: This does not affect the methods in Input, only the way events are propagated.
   procedure Set_Input_As_Handled (Self : Godot.Viewport.Viewport);

   --  Returns whether the current InputEvent has been handled. Input events are not handled until
   --  Set_Input_As_Handled has been called during the lifetime of an InputEvent.
   --  This is usually done as part of input handling methods like Node.Input, Control.Gui_Input or others, as
   --  well as in corresponding signal handlers.
   --  If handle_input_locally is set to false, this method will try finding the first parent viewport that is
   --  set to handle input locally, and return its value for Is_Input_Handled instead.
   function Is_Input_Handled (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, this viewport will mark incoming input events as handled by itself. If false, this is instead
   --  done by the first parent viewport that is set to handle input locally.
   --  A SubViewportContainer will automatically set this property to false for the Viewport contained inside of
   --  it.
   --  See also Set_Input_As_Handled and Is_Input_Handled.
   procedure Set_Handle_Input_Locally (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, this viewport will mark incoming input events as handled by itself. If false, this is instead
   --  done by the first parent viewport that is set to handle input locally.
   --  A SubViewportContainer will automatically set this property to false for the Viewport contained inside of
   --  it.
   --  See also Set_Input_As_Handled and Is_Input_Handled.
   function Is_Handling_Input_Locally (Self : Godot.Viewport.Viewport) return Boolean;

   --  The default filter mode used by CanvasItem nodes in this viewport.
   procedure Set_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureFilter);

   --  The default filter mode used by CanvasItem nodes in this viewport.
   function Get_Default_Canvas_Item_Texture_Filter
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureFilter;

   --  If true, sub-windows (popups and dialogs) will be embedded inside application window as control-like
   --  nodes. If false, they will appear as separate windows handled by the operating system.
   procedure Set_Embedding_Subwindows (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, sub-windows (popups and dialogs) will be embedded inside application window as control-like
   --  nodes. If false, they will appear as separate windows handled by the operating system.
   function Is_Embedding_Subwindows (Self : Godot.Viewport.Viewport) return Boolean;

   --  Returns a list of the visible embedded Windows inside the viewport.
   --  Note: Windows inside other viewports will not be listed.
   --  Godot types: the result is Array[Window].
   function Get_Embedded_Subwindows (Self : Godot.Viewport.Viewport) return Godot.GArray;

   --  The minimum distance the mouse cursor must move while pressed before a drag operation begins.
   procedure Set_Drag_Threshold (Self : Godot.Viewport.Viewport; Threshold : Integer);

   --  The minimum distance the mouse cursor must move while pressed before a drag operation begins.
   function Get_Drag_Threshold (Self : Godot.Viewport.Viewport) return Integer;

   --  The rendering layers in which this Viewport renders CanvasItem nodes.
   --  Note: A CanvasItem does not inherit its parents' visibility layers. See CanvasItem.visibility_layer's
   --  description for details.
   procedure Set_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport; Mask : Interfaces.Unsigned_32);

   --  The rendering layers in which this Viewport renders CanvasItem nodes.
   --  Note: A CanvasItem does not inherit its parents' visibility layers. See CanvasItem.visibility_layer's
   --  description for details.
   function Get_Canvas_Cull_Mask (Self : Godot.Viewport.Viewport) return Interfaces.Unsigned_32;

   --  Set/clear individual bits on the rendering layer mask. This simplifies editing this Viewport's layers.
   procedure Set_Canvas_Cull_Mask_Bit
     (Self   : Godot.Viewport.Viewport;
      Layer  : Interfaces.Unsigned_32;
      Enable : Boolean);

   --  Returns an individual bit on the rendering layer mask.
   function Get_Canvas_Cull_Mask_Bit (Self : Godot.Viewport.Viewport; Layer : Interfaces.Unsigned_32) return Boolean;

   --  The default repeat mode used by CanvasItem nodes in this viewport.
   procedure Set_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport;
      Mode : Godot.Viewport.DefaultCanvasItemTextureRepeat);

   --  The default repeat mode used by CanvasItem nodes in this viewport.
   function Get_Default_Canvas_Item_Texture_Repeat
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.DefaultCanvasItemTextureRepeat;

   --  Controls how much of the original viewport's size should be covered by the 2D signed distance field. This
   --  SDF can be sampled in CanvasItem shaders and is also used for GPUParticles2D collision. Higher values
   --  allow portions of occluders located outside the viewport to still be taken into account in the generated
   --  signed distance field, at the cost of performance. If you notice particles falling through
   --  LightOccluder2Ds as the occluders leave the viewport, increase this setting.
   --  The percentage is added on each axis and on both sides. For example, with the default
   --  SDF_OVERSIZE_120_PERCENT, the signed distance field will cover 20% of the viewport's size outside the
   --  viewport on each side (top, right, bottom, left).
   procedure Set_Sdf_Oversize (Self : Godot.Viewport.Viewport; Oversize : Godot.Viewport.SDFOversize);

   --  Controls how much of the original viewport's size should be covered by the 2D signed distance field. This
   --  SDF can be sampled in CanvasItem shaders and is also used for GPUParticles2D collision. Higher values
   --  allow portions of occluders located outside the viewport to still be taken into account in the generated
   --  signed distance field, at the cost of performance. If you notice particles falling through
   --  LightOccluder2Ds as the occluders leave the viewport, increase this setting.
   --  The percentage is added on each axis and on both sides. For example, with the default
   --  SDF_OVERSIZE_120_PERCENT, the signed distance field will cover 20% of the viewport's size outside the
   --  viewport on each side (top, right, bottom, left).
   function Get_Sdf_Oversize (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFOversize;

   --  The resolution scale to use for the 2D signed distance field. Higher values lead to a more precise and
   --  more stable signed distance field as the camera moves, at the cost of performance.
   procedure Set_Sdf_Scale (Self : Godot.Viewport.Viewport; Scale : Godot.Viewport.SDFScale);

   --  The resolution scale to use for the 2D signed distance field. Higher values lead to a more precise and
   --  more stable signed distance field as the camera moves, at the cost of performance.
   function Get_Sdf_Scale (Self : Godot.Viewport.Viewport) return Godot.Viewport.SDFScale;

   --  The automatic LOD bias to use for meshes rendered within the Viewport (this is analogous to
   --  ReflectionProbe.mesh_lod_threshold). Higher values will use less detailed versions of meshes that have LOD
   --  variations generated. If set to 0.0, automatic LOD is disabled. Increase mesh_lod_threshold to improve
   --  performance at the cost of geometry detail.
   --  To control this property on the root viewport, set the
   --  ProjectSettings.rendering/mesh_lod/lod_change/threshold_pixels project setting.
   --  Note: Depending on the mesh's attributes (vertex colors, blend shapes, ...), a mesh may have fewer levels
   --  of LOD generated to avoid visible distortion of the mesh once it is affected by vertex colors or blend
   --  shapes. Meshes with a very low vertex count will also not have any LODs generated, which means this
   --  setting will not affect them at all. In general, this setting makes the largest impact on static meshes
   --  with a high vertex count.
   --  Note: mesh_lod_threshold does not affect GeometryInstance3D visibility ranges (also known as "manual" LOD
   --  or hierarchical LOD).
   procedure Set_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport; Pixels : Float);

   --  The automatic LOD bias to use for meshes rendered within the Viewport (this is analogous to
   --  ReflectionProbe.mesh_lod_threshold). Higher values will use less detailed versions of meshes that have LOD
   --  variations generated. If set to 0.0, automatic LOD is disabled. Increase mesh_lod_threshold to improve
   --  performance at the cost of geometry detail.
   --  To control this property on the root viewport, set the
   --  ProjectSettings.rendering/mesh_lod/lod_change/threshold_pixels project setting.
   --  Note: Depending on the mesh's attributes (vertex colors, blend shapes, ...), a mesh may have fewer levels
   --  of LOD generated to avoid visible distortion of the mesh once it is affected by vertex colors or blend
   --  shapes. Meshes with a very low vertex count will also not have any LODs generated, which means this
   --  setting will not affect them at all. In general, this setting makes the largest impact on static meshes
   --  with a high vertex count.
   --  Note: mesh_lod_threshold does not affect GeometryInstance3D visibility ranges (also known as "manual" LOD
   --  or hierarchical LOD).
   function Get_Mesh_Lod_Threshold (Self : Godot.Viewport.Viewport) return Float;

   --  If true, the viewport will process 2D audio streams.
   procedure Set_As_Audio_Listener_2d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the viewport will process 2D audio streams.
   function Is_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Boolean;

   --  Returns the currently active 2D audio listener. Returns null if there are no active 2D audio listeners, in
   --  which case the active 2D camera will be treated as listener.
   function Get_Audio_Listener_2d (Self : Godot.Viewport.Viewport) return Godot.AudioListener2D.AudioListener2D'Class;

   --  Returns the currently active 2D camera. Returns null if there are no active cameras.
   --  Note: If called while the Camera Override system is active in editor, this will return the internally
   --  managed override camera. It is therefore advised to avoid caching the return value, or to check that the
   --  cached value is still a valid instance and is the current camera before use. See
   --  @GlobalScope.Is_Instance_Valid and Camera2D.Is_Current.
   function Get_Camera_2d (Self : Godot.Viewport.Viewport) return Godot.Camera2D.Camera2D'Class;

   --  The custom World3D which can be used as 3D environment source.
   procedure Set_World_3d (Self : Godot.Viewport.Viewport; World_3d : Godot.World3D.World3D'Class);

   --  The custom World3D which can be used as 3D environment source.
   function Get_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class;

   --  Returns the first valid World3D for this viewport, searching the world_3d property of itself and any
   --  Viewport ancestor.
   function Find_World_3d (Self : Godot.Viewport.Viewport) return Godot.World3D.World3D'Class;

   --  If true, the viewport will use a unique copy of the World3D defined in world_3d.
   procedure Set_Use_Own_World_3d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the viewport will use a unique copy of the World3D defined in world_3d.
   function Is_Using_Own_World_3d (Self : Godot.Viewport.Viewport) return Boolean;

   --  Returns the currently active 3D audio listener. Returns null if there are no active 3D audio listeners, in
   --  which case the active 3D camera will be treated as listener.
   function Get_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Godot.AudioListener3D.AudioListener3D'Class;

   --  Returns the currently active 3D camera. Returns null if there are no active cameras.
   --  Note: If called while the Camera Override system is active in editor, this will return the internally
   --  managed override camera. It is therefore advised to avoid caching the return value, or to check that the
   --  cached value is a valid instance and is the current camera before use. See @GlobalScope.Is_Instance_Valid
   --  and Camera3D.current.
   function Get_Camera_3d (Self : Godot.Viewport.Viewport) return Godot.Camera3D.Camera3D'Class;

   --  If true, the viewport will process 3D audio streams.
   procedure Set_As_Audio_Listener_3d (Self : Godot.Viewport.Viewport; Enable : Boolean);

   --  If true, the viewport will process 3D audio streams.
   function Is_Audio_Listener_3d (Self : Godot.Viewport.Viewport) return Boolean;

   --  Disable 3D rendering (but keep 2D rendering).
   procedure Set_Disable_3d (Self : Godot.Viewport.Viewport; Disable : Boolean);

   --  Disable 3D rendering (but keep 2D rendering).
   function Is_3d_Disabled (Self : Godot.Viewport.Viewport) return Boolean;

   --  If true, the viewport will use the primary XR interface to render XR output. When applicable this can
   --  result in a stereoscopic image and the resulting render being output to a headset.
   procedure Set_Use_Xr (Self : Godot.Viewport.Viewport; Use_Value : Boolean);

   --  If true, the viewport will use the primary XR interface to render XR output. When applicable this can
   --  result in a stereoscopic image and the resulting render being output to a headset.
   function Is_Using_Xr (Self : Godot.Viewport.Viewport) return Boolean;

   --  Sets scaling 3D mode. Bilinear scaling renders at different resolution to either undersample or
   --  supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an upscaling technology
   --  that produces high quality images at fast framerates by using a spatially aware upscaling algorithm. FSR
   --  is slightly more expensive than bilinear, but it produces significantly higher image quality. FSR should
   --  be used where possible.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/mode project
   --  setting.
   procedure Set_Scaling_3d_Mode (Self : Godot.Viewport.Viewport; Scaling_3d_Mode : Godot.Viewport.Scaling3DMode);

   --  Sets scaling 3D mode. Bilinear scaling renders at different resolution to either undersample or
   --  supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an upscaling technology
   --  that produces high quality images at fast framerates by using a spatially aware upscaling algorithm. FSR
   --  is slightly more expensive than bilinear, but it produces significantly higher image quality. FSR should
   --  be used where possible.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/mode project
   --  setting.
   function Get_Scaling_3d_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.Scaling3DMode;

   --  Scales the 3D render buffer based on the viewport size uses an image filter specified in
   --  ProjectSettings.rendering/scaling_3d/mode to scale the output image to the full viewport size. Values
   --  lower than 1.0 can be used to speed up 3D rendering at the cost of quality (undersampling). Values greater
   --  than 1.0 are only valid for bilinear mode and can be used to improve 3D rendering quality at a high
   --  performance cost (supersampling). See also ProjectSettings.rendering/anti_aliasing/quality/msaa_3d for
   --  multi-sample antialiasing, which is significantly cheaper but only smooths the edges of polygons.
   --  When using FSR upscaling, AMD recommends exposing the following values as preset options to users "Ultra
   --  Quality: 0.77", "Quality: 0.67", "Balanced: 0.59", "Performance: 0.5" instead of exposing the entire
   --  scale.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/scale project
   --  setting.
   procedure Set_Scaling_3d_Scale (Self : Godot.Viewport.Viewport; Scale : Float);

   --  Scales the 3D render buffer based on the viewport size uses an image filter specified in
   --  ProjectSettings.rendering/scaling_3d/mode to scale the output image to the full viewport size. Values
   --  lower than 1.0 can be used to speed up 3D rendering at the cost of quality (undersampling). Values greater
   --  than 1.0 are only valid for bilinear mode and can be used to improve 3D rendering quality at a high
   --  performance cost (supersampling). See also ProjectSettings.rendering/anti_aliasing/quality/msaa_3d for
   --  multi-sample antialiasing, which is significantly cheaper but only smooths the edges of polygons.
   --  When using FSR upscaling, AMD recommends exposing the following values as preset options to users "Ultra
   --  Quality: 0.77", "Quality: 0.67", "Balanced: 0.59", "Performance: 0.5" instead of exposing the entire
   --  scale.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/scale project
   --  setting.
   function Get_Scaling_3d_Scale (Self : Godot.Viewport.Viewport) return Float;

   --  Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with
   --  every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible
   --  difference.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/fsr_sharpness
   --  project setting.
   procedure Set_Fsr_Sharpness (Self : Godot.Viewport.Viewport; Fsr_Sharpness : Float);

   --  Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with
   --  every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible
   --  difference.
   --  To control this property on the root viewport, set the ProjectSettings.rendering/scaling_3d/fsr_sharpness
   --  project setting.
   function Get_Fsr_Sharpness (Self : Godot.Viewport.Viewport) return Float;

   --  Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD
   --  bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while
   --  positive values make mipmapped textures blurrier (even when up close).
   --  Enabling temporal antialiasing (use_taa) will automatically apply a -0.5 offset to this value, while
   --  enabling FXAA (screen_space_aa) will automatically apply a -0.25 offset to this value. If both TAA and
   --  FXAA are enabled at the same time, an offset of -0.75 is applied to this value.
   --  To control this property on the root viewport, set the
   --  ProjectSettings.rendering/textures/default_filters/texture_mipmap_bias project setting.
   --  Note: If scaling_3d_scale is lower than 1.0 (exclusive), texture_mipmap_bias is used to adjust the
   --  automatic mipmap bias which is calculated internally based on the scale factor. The formula for this is
   --  log2(scaling_3d_scale) + mipmap_bias.
   --  Note: This property is only supported in the Forward+ and Mobile renderers, not Compatibility. In
   --  Compatibility, this property is always treated as if it was set to 0.0.
   procedure Set_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport; Texture_Mipmap_Bias : Float);

   --  Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD
   --  bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while
   --  positive values make mipmapped textures blurrier (even when up close).
   --  Enabling temporal antialiasing (use_taa) will automatically apply a -0.5 offset to this value, while
   --  enabling FXAA (screen_space_aa) will automatically apply a -0.25 offset to this value. If both TAA and
   --  FXAA are enabled at the same time, an offset of -0.75 is applied to this value.
   --  To control this property on the root viewport, set the
   --  ProjectSettings.rendering/textures/default_filters/texture_mipmap_bias project setting.
   --  Note: If scaling_3d_scale is lower than 1.0 (exclusive), texture_mipmap_bias is used to adjust the
   --  automatic mipmap bias which is calculated internally based on the scale factor. The formula for this is
   --  log2(scaling_3d_scale) + mipmap_bias.
   --  Note: This property is only supported in the Forward+ and Mobile renderers, not Compatibility. In
   --  Compatibility, this property is always treated as if it was set to 0.0.
   function Get_Texture_Mipmap_Bias (Self : Godot.Viewport.Viewport) return Float;

   --  Sets the maximum number of samples to take when using anisotropic filtering on textures (as a power of
   --  two). A higher sample count will result in sharper textures at oblique angles, but is more expensive to
   --  compute. A value of 0 forcibly disables anisotropic filtering, even on materials where it is enabled.
   --  The anisotropic filtering level also affects decals and light projectors if they are configured to use
   --  anisotropic filtering. See ProjectSettings.rendering/textures/decals/filter and
   --  ProjectSettings.rendering/textures/light_projectors/filter.
   --  Note: In 3D, for this setting to have an effect, set BaseMaterial3D.texture_filter to
   --  BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC or
   --  BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC on materials.
   --  Note: In 2D, for this setting to have an effect, set CanvasItem.texture_filter to
   --  CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC or
   --  CanvasItem.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC on the CanvasItem node displaying the texture
   --  (or in CanvasTexture). However, anisotropic filtering is rarely useful in 2D, so only enable it for
   --  textures in 2D if it makes a meaningful visual difference.
   procedure Set_Anisotropic_Filtering_Level
     (Self                        : Godot.Viewport.Viewport;
      Anisotropic_Filtering_Level : Godot.Viewport.AnisotropicFiltering);

   --  Sets the maximum number of samples to take when using anisotropic filtering on textures (as a power of
   --  two). A higher sample count will result in sharper textures at oblique angles, but is more expensive to
   --  compute. A value of 0 forcibly disables anisotropic filtering, even on materials where it is enabled.
   --  The anisotropic filtering level also affects decals and light projectors if they are configured to use
   --  anisotropic filtering. See ProjectSettings.rendering/textures/decals/filter and
   --  ProjectSettings.rendering/textures/light_projectors/filter.
   --  Note: In 3D, for this setting to have an effect, set BaseMaterial3D.texture_filter to
   --  BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC or
   --  BaseMaterial3D.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC on materials.
   --  Note: In 2D, for this setting to have an effect, set CanvasItem.texture_filter to
   --  CanvasItem.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC or
   --  CanvasItem.TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC on the CanvasItem node displaying the texture
   --  (or in CanvasTexture). However, anisotropic filtering is rarely useful in 2D, so only enable it for
   --  textures in 2D if it makes a meaningful visual difference.
   function Get_Anisotropic_Filtering_Level
     (Self : Godot.Viewport.Viewport) return Godot.Viewport.AnisotropicFiltering;

   --  The Variable Rate Shading (VRS) mode that is used for this viewport. Note, if hardware does not support
   --  VRS this property is ignored.
   procedure Set_Vrs_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSMode);

   --  The Variable Rate Shading (VRS) mode that is used for this viewport. Note, if hardware does not support
   --  VRS this property is ignored.
   function Get_Vrs_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSMode;

   --  Sets the update mode for Variable Rate Shading (VRS) for the viewport. VRS requires the input texture to
   --  be converted to the format usable by the VRS method supported by the hardware. The update mode defines how
   --  often this happens. If the GPU does not support VRS, or VRS is not enabled, this property is ignored.
   procedure Set_Vrs_Update_Mode (Self : Godot.Viewport.Viewport; Mode : Godot.Viewport.VRSUpdateMode);

   --  Sets the update mode for Variable Rate Shading (VRS) for the viewport. VRS requires the input texture to
   --  be converted to the format usable by the VRS method supported by the hardware. The update mode defines how
   --  often this happens. If the GPU does not support VRS, or VRS is not enabled, this property is ignored.
   function Get_Vrs_Update_Mode (Self : Godot.Viewport.Viewport) return Godot.Viewport.VRSUpdateMode;

   --  Texture to use when vrs_mode is set to Viewport.VRS_TEXTURE.
   --  The texture must use a lossless compression format so that colors can be matched precisely. The following
   --  VRS densities are mapped to various colors, with brighter colors representing a lower level of shading
   --  precision:
   --
   --    - 1x1 = rgb(0, 0, 0)     - #000000
   --    - 1x2 = rgb(0, 85, 0)    - #005500
   --    - 2x1 = rgb(85, 0, 0)    - #550000
   --    - 2x2 = rgb(85, 85, 0)   - #555500
   --    - 2x4 = rgb(85, 170, 0)  - #55aa00
   --    - 4x2 = rgb(170, 85, 0)  - #aa5500
   --    - 4x4 = rgb(170, 170, 0) - #aaaa00
   --    - 4x8 = rgb(170, 255, 0) - #aaff00 - Not supported on most hardware
   --    - 8x4 = rgb(255, 170, 0) - #ffaa00 - Not supported on most hardware
   --    - 8x8 = rgb(255, 255, 0) - #ffff00 - Not supported on most hardware
   procedure Set_Vrs_Texture (Self : Godot.Viewport.Viewport; Texture : Godot.Texture2D.Texture2D'Class);

   --  Texture to use when vrs_mode is set to Viewport.VRS_TEXTURE.
   --  The texture must use a lossless compression format so that colors can be matched precisely. The following
   --  VRS densities are mapped to various colors, with brighter colors representing a lower level of shading
   --  precision:
   --
   --    - 1x1 = rgb(0, 0, 0)     - #000000
   --    - 1x2 = rgb(0, 85, 0)    - #005500
   --    - 2x1 = rgb(85, 0, 0)    - #550000
   --    - 2x2 = rgb(85, 85, 0)   - #555500
   --    - 2x4 = rgb(85, 170, 0)  - #55aa00
   --    - 4x2 = rgb(170, 85, 0)  - #aa5500
   --    - 4x4 = rgb(170, 170, 0) - #aaaa00
   --    - 4x8 = rgb(170, 255, 0) - #aaff00 - Not supported on most hardware
   --    - 8x4 = rgb(255, 170, 0) - #ffaa00 - Not supported on most hardware
   --    - 8x8 = rgb(255, 255, 0) - #ffff00 - Not supported on most hardware
   function Get_Vrs_Texture (Self : Godot.Viewport.Viewport) return Godot.Texture2D.Texture2D'Class;

   --  Make Extended, an Ada type derived from Viewport, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Viewport.Viewport with private;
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
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "Viewport", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Viewport;
