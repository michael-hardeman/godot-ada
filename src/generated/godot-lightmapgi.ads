--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
with Godot.VisualInstance3D;
limited with Godot.CameraAttributes;
limited with Godot.InputEvent;
limited with Godot.LightmapGIData;
limited with Godot.Sky;

package Godot.LightmapGI is

   --  Computes and stores baked lightmaps for fast global illumination.
   --
   --  The LightmapGI node is used to compute and store baked lightmaps. Lightmaps are used to provide
   --  high-quality indirect lighting with very little light leaking. LightmapGI can also provide rough
   --  reflections using spherical harmonics if directional is enabled. Dynamic objects can receive indirect
   --  lighting thanks to light probes, which can be automatically placed by setting generate_probes_subdiv to a
   --  value other than GENERATE_PROBES_DISABLED. Additional lightmap probes can also be added by creating
   --  LightmapProbe nodes. The downside is that lightmaps are fully static and cannot be baked in an exported
   --  project. Baking a LightmapGI node is also slower compared to VoxelGI.
   --  Procedural generation: Lightmap baking functionality is only available in the editor. This means
   --  LightmapGI is not suited to procedurally generated or user-built levels. For procedurally generated or
   --  user-built levels, use VoxelGI or SDFGI instead (see Environment.sdfgi_enabled).
   --  Performance: LightmapGI provides the best possible run-time performance for global illumination. It is
   --  suitable for low-end hardware including integrated graphics and mobile devices.
   --  Note: Due to how lightmaps work, most properties only have a visible effect once lightmaps are baked
   --  again.
   --  Note: Lightmap baking on CSGShape3Ds and PrimitiveMeshes is not supported, as these cannot store UV2 data
   --  required for baking.
   --  Note: If no custom lightmappers are installed, LightmapGI can only be baked from devices that support the
   --  Forward+ or Mobile renderers.
   --  Note: The LightmapGI node only bakes light data for child nodes of its parent. Nodes further up the
   --  hierarchy of the scene will not be baked.
   type LightmapGI is new Godot.VisualInstance3D.VisualInstance3D with null record;

   type BakeQuality is
      --  Low bake quality (fastest bake times). The quality of this preset can be adjusted by changing
      --  ProjectSettings.rendering/lightmapping/bake_quality/low_quality_ray_count and
      --  ProjectSettings.rendering/lightmapping/bake_quality/low_quality_probe_ray_count.
     (BAKE_QUALITY_LOW,
      --  Medium bake quality (fast bake times). The quality of this preset can be adjusted by changing
      --  ProjectSettings.rendering/lightmapping/bake_quality/medium_quality_ray_count and
      --  ProjectSettings.rendering/lightmapping/bake_quality/medium_quality_probe_ray_count.
      BAKE_QUALITY_MEDIUM,
      --  High bake quality (slow bake times). The quality of this preset can be adjusted by changing
      --  ProjectSettings.rendering/lightmapping/bake_quality/high_quality_ray_count and
      --  ProjectSettings.rendering/lightmapping/bake_quality/high_quality_probe_ray_count.
      BAKE_QUALITY_HIGH,
      --  Highest bake quality (slowest bake times). The quality of this preset can be adjusted by changing
      --  ProjectSettings.rendering/lightmapping/bake_quality/ultra_quality_ray_count and
      --  ProjectSettings.rendering/lightmapping/bake_quality/ultra_quality_probe_ray_count.
      BAKE_QUALITY_ULTRA);
   for BakeQuality use
     (BAKE_QUALITY_LOW => 0,
      BAKE_QUALITY_MEDIUM => 1,
      BAKE_QUALITY_HIGH => 2,
      BAKE_QUALITY_ULTRA => 3);
   for BakeQuality'Size use 64;

   type GenerateProbes is
      --  Don't generate additional lightmap probes for lighting dynamic objects. Probes will still be
      --  generated on each corner of the LightmapGI's bounds (8 probes total), so that interpolation works
      --  correctly when using additional LightmapProbe nodes.
     (GENERATE_PROBES_DISABLED,
      --  Lowest level of subdivision (fastest bake times, smallest file sizes).
      GENERATE_PROBES_SUBDIV_4,
      --  Low level of subdivision (fast bake times, small file sizes).
      GENERATE_PROBES_SUBDIV_8,
      --  High level of subdivision (slow bake times, large file sizes).
      GENERATE_PROBES_SUBDIV_16,
      --  Highest level of subdivision (slowest bake times, largest file sizes).
      GENERATE_PROBES_SUBDIV_32);
   for GenerateProbes use
     (GENERATE_PROBES_DISABLED => 0,
      GENERATE_PROBES_SUBDIV_4 => 1,
      GENERATE_PROBES_SUBDIV_8 => 2,
      GENERATE_PROBES_SUBDIV_16 => 3,
      GENERATE_PROBES_SUBDIV_32 => 4);
   for GenerateProbes'Size use 64;

   type BakeError is
      --  Lightmap baking was successful.
     (BAKE_ERROR_OK,
      --  Lightmap baking failed because the root node for the edited scene could not be accessed.
      BAKE_ERROR_NO_SCENE_ROOT,
      --  Lightmap baking failed as the lightmap data resource is embedded in a foreign resource.
      BAKE_ERROR_FOREIGN_DATA,
      --  Lightmap baking failed as there is no lightmapper available in this Godot build.
      BAKE_ERROR_NO_LIGHTMAPPER,
      --  Lightmap baking failed as the LightmapGIData save path isn't configured in the resource.
      BAKE_ERROR_NO_SAVE_PATH,
      --  Lightmap baking failed as there are no meshes whose GeometryInstance3D.gi_mode is
      --  GeometryInstance3D.GI_MODE_STATIC and with valid UV2 mapping in the current scene. You may need to
      --  select 3D scenes in the Import dock and change their global illumination mode accordingly.
      BAKE_ERROR_NO_MESHES,
      --  Lightmap baking failed as the lightmapper failed to analyze some of the meshes marked as static for
      --  baking.
      BAKE_ERROR_MESHES_INVALID,
      --  Lightmap baking failed as the resulting image couldn't be saved or imported by Godot after it was
      --  saved.
      BAKE_ERROR_CANT_CREATE_IMAGE,
      --  The user aborted the lightmap baking operation (typically by clicking the Cancel button in the
      --  progress dialog).
      BAKE_ERROR_USER_ABORTED,
      --  Lightmap baking failed as the maximum texture size is too small to fit some of the meshes marked for
      --  baking.
      BAKE_ERROR_TEXTURE_SIZE_TOO_SMALL,
      --  Lightmap baking failed as the lightmap is too small.
      BAKE_ERROR_LIGHTMAP_TOO_SMALL,
      --  Lightmap baking failed as the lightmap was unable to fit into an atlas.
      BAKE_ERROR_ATLAS_TOO_SMALL,
      --  Lightmap baking failed as the baking process requires a texture larger than the maximum texture size
      --  supported by the rendering device. This can happen when supersampling is enabled with a high
      --  supersampling_factor.
      BAKE_ERROR_TEXTURE_EXCEEDS_DEVICE_LIMIT);
   for BakeError use
     (BAKE_ERROR_OK => 0,
      BAKE_ERROR_NO_SCENE_ROOT => 1,
      BAKE_ERROR_FOREIGN_DATA => 2,
      BAKE_ERROR_NO_LIGHTMAPPER => 3,
      BAKE_ERROR_NO_SAVE_PATH => 4,
      BAKE_ERROR_NO_MESHES => 5,
      BAKE_ERROR_MESHES_INVALID => 6,
      BAKE_ERROR_CANT_CREATE_IMAGE => 7,
      BAKE_ERROR_USER_ABORTED => 8,
      BAKE_ERROR_TEXTURE_SIZE_TOO_SMALL => 9,
      BAKE_ERROR_LIGHTMAP_TOO_SMALL => 10,
      BAKE_ERROR_ATLAS_TOO_SMALL => 11,
      BAKE_ERROR_TEXTURE_EXCEEDS_DEVICE_LIMIT => 12);
   for BakeError'Size use 64;

   type EnvironmentMode is
      --  Ignore environment lighting when baking lightmaps.
     (ENVIRONMENT_MODE_DISABLED,
      --  Use the scene's environment lighting when baking lightmaps.
      --  Note: If baking lightmaps in a scene with no WorldEnvironment node, this will act like
      --  ENVIRONMENT_MODE_DISABLED. The editor's preview sky and sun is not taken into account by LightmapGI
      --  when baking lightmaps.
      ENVIRONMENT_MODE_SCENE,
      --  Use environment_custom_sky as a source of environment lighting when baking lightmaps.
      ENVIRONMENT_MODE_CUSTOM_SKY,
      --  Use environment_custom_color multiplied by environment_custom_energy as a constant source of
      --  environment lighting when baking lightmaps.
      ENVIRONMENT_MODE_CUSTOM_COLOR);
   for EnvironmentMode use
     (ENVIRONMENT_MODE_DISABLED => 0,
      ENVIRONMENT_MODE_SCENE => 1,
      ENVIRONMENT_MODE_CUSTOM_SKY => 2,
      ENVIRONMENT_MODE_CUSTOM_COLOR => 3);
   for EnvironmentMode'Size use 64;

   --  A new LightmapGI, like LightmapGI.new () in GDScript.
   function Create return LightmapGI'Class;

   --  The LightmapGIData associated to this LightmapGI node. This resource is automatically created after
   --  baking, and is not meant to be created manually.
   procedure Set_Light_Data (Self : Godot.LightmapGI.LightmapGI; Data : Godot.LightmapGIData.LightmapGIData'Class);

   --  The LightmapGIData associated to this LightmapGI node. This resource is automatically created after
   --  baking, and is not meant to be created manually.
   function Get_Light_Data (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.LightmapGIData'Class;

   --  The quality preset to use when baking lightmaps. This affects bake times, but output file sizes remain
   --  mostly identical across quality levels.
   --  To further speed up bake times, decrease bounces, disable use_denoiser and/or decrease texel_scale.
   --  To further increase quality, enable supersampling and/or increase texel_scale.
   procedure Set_Bake_Quality (Self : Godot.LightmapGI.LightmapGI; Bake_Quality : Godot.LightmapGI.BakeQuality);

   --  The quality preset to use when baking lightmaps. This affects bake times, but output file sizes remain
   --  mostly identical across quality levels.
   --  To further speed up bake times, decrease bounces, disable use_denoiser and/or decrease texel_scale.
   --  To further increase quality, enable supersampling and/or increase texel_scale.
   function Get_Bake_Quality (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.BakeQuality;

   --  Number of light bounces that are taken into account during baking. Higher values result in brighter, more
   --  realistic lighting, at the cost of longer bake times. If set to 0, only environment lighting, direct light
   --  and emissive lighting is baked.
   procedure Set_Bounces (Self : Godot.LightmapGI.LightmapGI; Bounces : Integer);

   --  Number of light bounces that are taken into account during baking. Higher values result in brighter, more
   --  realistic lighting, at the cost of longer bake times. If set to 0, only environment lighting, direct light
   --  and emissive lighting is baked.
   function Get_Bounces (Self : Godot.LightmapGI.LightmapGI) return Integer;

   --  The energy multiplier for each bounce. Higher values will make indirect lighting brighter. A value of 1.0
   --  represents physically accurate behavior, but higher values can be used to make indirect lighting propagate
   --  more visibly when using a low number of bounces. This can be used to speed up bake times by lowering the
   --  number of bounces then increasing bounce_indirect_energy.
   --  Note: bounce_indirect_energy only has an effect if bounces is set to a value greater than or equal to 1.
   procedure Set_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI; Bounce_Indirect_Energy : Float);

   --  The energy multiplier for each bounce. Higher values will make indirect lighting brighter. A value of 1.0
   --  represents physically accurate behavior, but higher values can be used to make indirect lighting propagate
   --  more visibly when using a low number of bounces. This can be used to speed up bake times by lowering the
   --  number of bounces then increasing bounce_indirect_energy.
   --  Note: bounce_indirect_energy only has an effect if bounces is set to a value greater than or equal to 1.
   function Get_Bounce_Indirect_Energy (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  The level of subdivision to use when automatically generating LightmapProbes for dynamic object lighting.
   --  Higher values result in more accurate indirect lighting on dynamic objects, at the cost of longer bake
   --  times and larger file sizes.
   --  Note: Automatically generated LightmapProbes are not visible as nodes in the Scene tree dock, and cannot
   --  be modified this way after they are generated.
   --  Note: Regardless of generate_probes_subdiv, direct lighting on dynamic objects is always applied using
   --  Light3D nodes in real-time.
   procedure Set_Generate_Probes (Self : Godot.LightmapGI.LightmapGI; Subdivision : Godot.LightmapGI.GenerateProbes);

   --  The level of subdivision to use when automatically generating LightmapProbes for dynamic object lighting.
   --  Higher values result in more accurate indirect lighting on dynamic objects, at the cost of longer bake
   --  times and larger file sizes.
   --  Note: Automatically generated LightmapProbes are not visible as nodes in the Scene tree dock, and cannot
   --  be modified this way after they are generated.
   --  Note: Regardless of generate_probes_subdiv, direct lighting on dynamic objects is always applied using
   --  Light3D nodes in real-time.
   function Get_Generate_Probes (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.GenerateProbes;

   --  The bias to use when computing shadows. Increasing bias can fix shadow acne on the resulting baked
   --  lightmap, but can introduce peter-panning (shadows not connecting to their casters). Real-time Light3D
   --  shadows are not affected by this bias property.
   procedure Set_Bias (Self : Godot.LightmapGI.LightmapGI; Bias : Float);

   --  The bias to use when computing shadows. Increasing bias can fix shadow acne on the resulting baked
   --  lightmap, but can introduce peter-panning (shadows not connecting to their casters). Real-time Light3D
   --  shadows are not affected by this bias property.
   function Get_Bias (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  The environment mode to use when baking lightmaps.
   procedure Set_Environment_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGI.EnvironmentMode);

   --  The environment mode to use when baking lightmaps.
   function Get_Environment_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGI.EnvironmentMode;

   --  The sky to use as a source of environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_SKY.
   procedure Set_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI; Sky_Value : Godot.Sky.Sky'Class);

   --  The sky to use as a source of environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_SKY.
   function Get_Environment_Custom_Sky (Self : Godot.LightmapGI.LightmapGI) return Godot.Sky.Sky'Class;

   --  The color to use for environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_COLOR.
   procedure Set_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI; Color_Value : Godot.Color);

   --  The color to use for environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_COLOR.
   function Get_Environment_Custom_Color (Self : Godot.LightmapGI.LightmapGI) return Godot.Color;

   --  The color multiplier to use for environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_COLOR.
   procedure Set_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI; Energy : Float);

   --  The color multiplier to use for environment lighting. Only effective if environment_mode is
   --  ENVIRONMENT_MODE_CUSTOM_COLOR.
   function Get_Environment_Custom_Energy (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  Scales the lightmap texel density of all meshes for the current bake. This is a multiplier that builds
   --  upon the existing lightmap texel size defined in each imported 3D scene, along with the per-mesh density
   --  multiplier (which is designed to be used when the same mesh is used at different scales). Lower values
   --  will result in faster bake times.
   --  For example, doubling texel_scale doubles the lightmap texture resolution for all objects on each axis, so
   --  it will quadruple the texel count.
   procedure Set_Texel_Scale (Self : Godot.LightmapGI.LightmapGI; Texel_Scale : Float);

   --  Scales the lightmap texel density of all meshes for the current bake. This is a multiplier that builds
   --  upon the existing lightmap texel size defined in each imported 3D scene, along with the per-mesh density
   --  multiplier (which is designed to be used when the same mesh is used at different scales). Lower values
   --  will result in faster bake times.
   --  For example, doubling texel_scale doubles the lightmap texture resolution for all objects on each axis, so
   --  it will quadruple the texel count.
   function Get_Texel_Scale (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  The maximum texture size for the generated texture atlas. Higher values will result in fewer slices being
   --  generated, but may not work on all hardware as a result of hardware limitations on texture sizes. Leave
   --  max_texture_size at its default value of 16384 if unsure.
   --  Note: If supersampling is enabled, the texture atlas used while baking may be up to supersampling_factor
   --  times larger than max_texture_size, since it's downsampled before saving.
   procedure Set_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI; Max_Texture_Size : Integer);

   --  The maximum texture size for the generated texture atlas. Higher values will result in fewer slices being
   --  generated, but may not work on all hardware as a result of hardware limitations on texture sizes. Leave
   --  max_texture_size at its default value of 16384 if unsure.
   --  Note: If supersampling is enabled, the texture atlas used while baking may be up to supersampling_factor
   --  times larger than max_texture_size, since it's downsampled before saving.
   function Get_Max_Texture_Size (Self : Godot.LightmapGI.LightmapGI) return Integer;

   --  If true, lightmaps are baked with the texel scale multiplied with supersampling_factor and downsampled
   --  before saving the lightmap (so the effective texel density is identical to having supersampling disabled).
   --  Supersampling provides increased lightmap quality with less noise, smoother shadows and better shadowing
   --  of small-scale features in objects. However, it may result in significantly increased bake times and
   --  memory usage while baking lightmaps. Padding is automatically adjusted to avoid increasing light leaking.
   procedure Set_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean);

   --  If true, lightmaps are baked with the texel scale multiplied with supersampling_factor and downsampled
   --  before saving the lightmap (so the effective texel density is identical to having supersampling disabled).
   --  Supersampling provides increased lightmap quality with less noise, smoother shadows and better shadowing
   --  of small-scale features in objects. However, it may result in significantly increased bake times and
   --  memory usage while baking lightmaps. Padding is automatically adjusted to avoid increasing light leaking.
   function Is_Supersampling_Enabled (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   --  The factor by which the texel density is multiplied for supersampling. For best results, use an integer
   --  value. While fractional values are allowed, they can result in increased light leaking and a blurry
   --  lightmap.
   --  Higher values may result in better quality, but also increase bake times and memory usage while baking.
   --  See supersampling for more information.
   procedure Set_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI; Factor : Float);

   --  The factor by which the texel density is multiplied for supersampling. For best results, use an integer
   --  value. While fractional values are allowed, they can result in increased light leaking and a blurry
   --  lightmap.
   --  Higher values may result in better quality, but also increase bake times and memory usage while baking.
   --  See supersampling for more information.
   function Get_Supersampling_Factor (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  If true, uses a GPU-based denoising algorithm on the generated lightmap. This eliminates most noise within
   --  the generated lightmap at the cost of longer bake times. File sizes are generally not impacted
   --  significantly by the use of a denoiser, although lossless compression may do a better job at compressing a
   --  denoised image.
   procedure Set_Use_Denoiser (Self : Godot.LightmapGI.LightmapGI; Use_Denoiser : Boolean);

   --  If true, uses a GPU-based denoising algorithm on the generated lightmap. This eliminates most noise within
   --  the generated lightmap at the cost of longer bake times. File sizes are generally not impacted
   --  significantly by the use of a denoiser, although lossless compression may do a better job at compressing a
   --  denoised image.
   function Is_Using_Denoiser (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   --  The strength of denoising step applied to the generated lightmaps. Only effective if use_denoiser is true
   --  and ProjectSettings.rendering/lightmapping/denoising/denoiser is set to JNLM.
   procedure Set_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI; Denoiser_Strength : Float);

   --  The strength of denoising step applied to the generated lightmaps. Only effective if use_denoiser is true
   --  and ProjectSettings.rendering/lightmapping/denoising/denoiser is set to JNLM.
   function Get_Denoiser_Strength (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  The distance in pixels from which the denoiser samples. Lower values preserve more details, but may give
   --  blotchy results if the lightmap quality is not high enough. Only effective if use_denoiser is true and
   --  ProjectSettings.rendering/lightmapping/denoising/denoiser is set to JNLM.
   procedure Set_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI; Denoiser_Range : Integer);

   --  The distance in pixels from which the denoiser samples. Lower values preserve more details, but may give
   --  blotchy results if the lightmap quality is not high enough. Only effective if use_denoiser is true and
   --  ProjectSettings.rendering/lightmapping/denoising/denoiser is set to JNLM.
   function Get_Denoiser_Range (Self : Godot.LightmapGI.LightmapGI) return Integer;

   --  If true, ignore environment lighting when baking lightmaps.
   procedure Set_Interior (Self : Godot.LightmapGI.LightmapGI; Enable : Boolean);

   --  If true, ignore environment lighting when baking lightmaps.
   function Is_Interior (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   --  If true, bakes lightmaps to contain directional information as spherical harmonics. This results in more
   --  realistic lighting appearance, especially with normal mapped materials and for lights that have their
   --  direct light baked (Light3D.light_bake_mode set to Light3D.BAKE_STATIC and with Light3D.editor_only set to
   --  false). The directional information is also used to provide rough reflections for static and dynamic
   --  objects. This has a small run-time performance cost as the shader has to perform more work to interpret
   --  the direction information from the lightmap. Directional lightmaps also take longer to bake and result in
   --  larger file sizes.
   --  Note: The property's name has no relationship with DirectionalLight3D. directional works with all light
   --  types.
   procedure Set_Directional (Self : Godot.LightmapGI.LightmapGI; Directional : Boolean);

   --  If true, bakes lightmaps to contain directional information as spherical harmonics. This results in more
   --  realistic lighting appearance, especially with normal mapped materials and for lights that have their
   --  direct light baked (Light3D.light_bake_mode set to Light3D.BAKE_STATIC and with Light3D.editor_only set to
   --  false). The directional information is also used to provide rough reflections for static and dynamic
   --  objects. This has a small run-time performance cost as the shader has to perform more work to interpret
   --  the direction information from the lightmap. Directional lightmaps also take longer to bake and result in
   --  larger file sizes.
   --  Note: The property's name has no relationship with DirectionalLight3D. directional works with all light
   --  types.
   function Is_Directional (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   --  The shadowmasking policy to use for directional shadows on static objects that are baked with this
   --  LightmapGI instance.
   --  Shadowmasking allows DirectionalLight3D nodes to cast shadows even outside the range defined by their
   --  DirectionalLight3D.directional_shadow_max_distance property. This is done by baking a texture that
   --  contains a shadowmap for the directional light, then using this texture according to the current
   --  shadowmask mode.
   --  Note: The shadowmask texture is only created if shadowmask_mode is not
   --  LightmapGIData.SHADOWMASK_MODE_NONE. To see a difference, you need to bake lightmaps again after switching
   --  from LightmapGIData.SHADOWMASK_MODE_NONE to any other mode.
   procedure Set_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI; Mode : Godot.LightmapGIData.ShadowmaskMode);

   --  The shadowmasking policy to use for directional shadows on static objects that are baked with this
   --  LightmapGI instance.
   --  Shadowmasking allows DirectionalLight3D nodes to cast shadows even outside the range defined by their
   --  DirectionalLight3D.directional_shadow_max_distance property. This is done by baking a texture that
   --  contains a shadowmap for the directional light, then using this texture according to the current
   --  shadowmask mode.
   --  Note: The shadowmask texture is only created if shadowmask_mode is not
   --  LightmapGIData.SHADOWMASK_MODE_NONE. To see a difference, you need to bake lightmaps again after switching
   --  from LightmapGIData.SHADOWMASK_MODE_NONE to any other mode.
   function Get_Shadowmask_Mode (Self : Godot.LightmapGI.LightmapGI) return Godot.LightmapGIData.ShadowmaskMode;

   --  If true, a texture with the lighting information will be generated to speed up the generation of indirect
   --  lighting at the cost of some accuracy. The geometry might exhibit extra light leak artifacts when using
   --  low resolution lightmaps or UVs that stretch the lightmap significantly across surfaces. Leave
   --  use_texture_for_bounces at its default value of true if unsure.
   --  Note: use_texture_for_bounces only has an effect if bounces is set to a value greater than or equal to 1.
   procedure Set_Use_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI; Use_Texture_For_Bounces : Boolean);

   --  If true, a texture with the lighting information will be generated to speed up the generation of indirect
   --  lighting at the cost of some accuracy. The geometry might exhibit extra light leak artifacts when using
   --  low resolution lightmaps or UVs that stretch the lightmap significantly across surfaces. Leave
   --  use_texture_for_bounces at its default value of true if unsure.
   --  Note: use_texture_for_bounces only has an effect if bounces is set to a value greater than or equal to 1.
   function Is_Using_Texture_For_Bounces (Self : Godot.LightmapGI.LightmapGI) return Boolean;

   --  The CameraAttributes resource that specifies exposure levels to bake at. Auto-exposure and non exposure
   --  properties will be ignored. Exposure settings should be used to reduce the dynamic range present when
   --  baking. If exposure is too high, the LightmapGI will have banding artifacts or may have over-exposure
   --  artifacts.
   procedure Set_Camera_Attributes
     (Self              : Godot.LightmapGI.LightmapGI;
      Camera_Attributes : Godot.CameraAttributes.CameraAttributes'Class);

   --  The CameraAttributes resource that specifies exposure levels to bake at. Auto-exposure and non exposure
   --  properties will be ignored. Exposure settings should be used to reduce the dynamic range present when
   --  baking. If exposure is too high, the LightmapGI will have banding artifacts or may have over-exposure
   --  artifacts.
   function Get_Camera_Attributes
     (Self : Godot.LightmapGI.LightmapGI) return Godot.CameraAttributes.CameraAttributes'Class;

   --  The strength of the lightmap's approximated specular lobe. This helps make lightmapped scenes look closer
   --  to real-time lighting, which is particularly noticeable for lights that use the Light3D.BAKE_STATIC bake
   --  mode. Only effective if directional is true.
   --  Note: The lightmap is only able to represent one light direction per texel, which means that the specular
   --  direction may appear to be incorrect in certain cases. This can manifest as specular lobes appearing to
   --  warp around as the camera moves.
   procedure Set_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI; Specular_Intensity : Float);

   --  The strength of the lightmap's approximated specular lobe. This helps make lightmapped scenes look closer
   --  to real-time lighting, which is particularly noticeable for lights that use the Light3D.BAKE_STATIC bake
   --  mode. Only effective if directional is true.
   --  Note: The lightmap is only able to represent one light direction per texel, which means that the specular
   --  direction may appear to be incorrect in certain cases. This can manifest as specular lobes appearing to
   --  warp around as the camera moves.
   function Get_Specular_Intensity (Self : Godot.LightmapGI.LightmapGI) return Float;

   --  Make Extended, an Ada type derived from LightmapGI, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LightmapGI.LightmapGI with private;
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
      Get_Aabb :
        access function
          (Self : in out Extended)
          return Godot.AABB := null;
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
        (Extended, Name, "LightmapGI", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.LightmapGI;
