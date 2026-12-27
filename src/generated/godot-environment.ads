--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.Sky;
limited with Godot.Texture;

package Godot.Environment is

   --  Resource for environment nodes (like WorldEnvironment) that define multiple rendering options.
   --
   --  Resource for environment nodes (like WorldEnvironment) that define multiple environment operations (such
   --  as background Sky or Color, ambient light, fog, depth-of-field...). These parameters affect the final
   --  render of the scene. The order of these operations is:
   --  - Depth of Field Blur
   --  - Auto Exposure
   --  - Glow
   --  - Tonemap
   --  - Adjustments
   type Environment is new Godot.Resource.Resource with null record;

   type BGMode is
      --  Clears the background using the clear color defined in
      --  ProjectSettings.rendering/environment/defaults/default_clear_color.
     (BG_CLEAR_COLOR,
      --  Clears the background using a custom clear color.
      BG_COLOR,
      --  Displays a user-defined sky in the background.
      BG_SKY,
      --  Displays a CanvasLayer in the background.
      BG_CANVAS,
      --  Keeps on screen every pixel drawn in the background. This is the fastest background mode, but it can
      --  only be safely used in fully-interior scenes (no visible sky or sky reflections). If enabled in a
      --  scene where the background is visible, "ghost trail" artifacts will be visible when moving the
      --  camera.
      BG_KEEP,
      --  Displays a camera feed in the background.
      BG_CAMERA_FEED,
      --  Represents the size of the BGMode enum.
      BG_MAX);
   for BGMode use
     (BG_CLEAR_COLOR => 0,
      BG_COLOR => 1,
      BG_SKY => 2,
      BG_CANVAS => 3,
      BG_KEEP => 4,
      BG_CAMERA_FEED => 5,
      BG_MAX => 6);
   for BGMode'Size use 64;

   type AmbientSource is
      --  Gather ambient light from whichever source is specified as the background.
     (AMBIENT_SOURCE_BG,
      --  Disable ambient light. This provides a slight performance boost over AMBIENT_SOURCE_SKY.
      AMBIENT_SOURCE_DISABLED,
      --  Specify a specific Color for ambient light. This provides a slight performance boost over
      --  AMBIENT_SOURCE_SKY.
      AMBIENT_SOURCE_COLOR,
      --  Gather ambient light from the Sky regardless of what the background is.
      AMBIENT_SOURCE_SKY);
   for AmbientSource use
     (AMBIENT_SOURCE_BG => 0,
      AMBIENT_SOURCE_DISABLED => 1,
      AMBIENT_SOURCE_COLOR => 2,
      AMBIENT_SOURCE_SKY => 3);
   for AmbientSource'Size use 64;

   type ReflectionSource is
      --  Use the background for reflections.
     (REFLECTION_SOURCE_BG,
      --  Disable reflections. This provides a slight performance boost over other options.
      REFLECTION_SOURCE_DISABLED,
      --  Use the Sky for reflections regardless of what the background is.
      REFLECTION_SOURCE_SKY);
   for ReflectionSource use
     (REFLECTION_SOURCE_BG => 0,
      REFLECTION_SOURCE_DISABLED => 1,
      REFLECTION_SOURCE_SKY => 2);
   for ReflectionSource'Size use 64;

   type ToneMapper is
      --  Does not modify color data, resulting in a linear tonemapping curve which unnaturally clips bright
      --  values, causing bright lighting to look blown out. The simplest and fastest tonemapper.
     (TONE_MAPPER_LINEAR,
      --  A simple tonemapping curve that rolls off bright values to prevent clipping. This results in an
      --  image that can appear dull and low contrast. Slower than TONE_MAPPER_LINEAR.
      --  Note: When tonemap_white is left at the default value of 1.0, TONE_MAPPER_REINHARDT produces an
      --  identical image to TONE_MAPPER_LINEAR.
      TONE_MAPPER_REINHARDT,
      --  Uses a film-like tonemapping curve to prevent clipping of bright values and provide better contrast
      --  than TONE_MAPPER_REINHARDT. Slightly slower than TONE_MAPPER_REINHARDT.
      --  Note: This tonemapper does not support HDR output because it produces output in the SDR range. It is
      --  recommended to use a different tonemapper when rendering to an HDR screen.
      TONE_MAPPER_FILMIC,
      --  Uses a high-contrast film-like tonemapping curve and desaturates bright values for a more realistic
      --  appearance. Slightly slower than TONE_MAPPER_FILMIC.
      --  Note: This tonemapping operator is called "ACES Fitted" in Godot 3.x.
      --  Note: This tonemapper does not support HDR output because it produces output in the SDR range. It is
      --  recommended to use a different tonemapper when rendering to an HDR screen.
      TONE_MAPPER_ACES,
      --  Uses an adjustable film-like tonemapping curve and desaturates bright values for a more realistic
      --  appearance. Better than other tonemappers at maintaining the hue of colors as they become brighter.
      --  The slowest tonemapping option.
      TONE_MAPPER_AGX);
   for ToneMapper use
     (TONE_MAPPER_LINEAR => 0,
      TONE_MAPPER_REINHARDT => 1,
      TONE_MAPPER_FILMIC => 2,
      TONE_MAPPER_ACES => 3,
      TONE_MAPPER_AGX => 4);
   for ToneMapper'Size use 64;

   type GlowBlendMode is
      --  Adds the glow effect to the scene.
     (GLOW_BLEND_MODE_ADDITIVE,
      --  Adds the glow effect to the scene after modifying the glow influence based on the scene value; dark
      --  values will be highly influenced by glow and bright values will not be influenced by glow. This
      --  approach avoids bright values becoming overly bright from the glow effect. tonemap_white is used to
      --  determine the maximum scene value where the glow should have no influence. When tonemap_mode is set
      --  to TONE_MAPPER_LINEAR and Viewport.use_hdr_2d is true, the parent window's
      --  Window.Get_Output_Max_Linear_Value will be used as the maximum scene value.
      GLOW_BLEND_MODE_SCREEN,
      --  Adds the glow effect to the tonemapped image after modifying the glow influence based on the image
      --  value; dark values and bright values will not be influenced by glow and mid-range values will be
      --  highly influenced by glow. This approach avoids bright values becoming overly bright from the glow
      --  effect. The glow will have the largest influence on image values of 0.25 and will have no influence
      --  when applied to image values greater than 1.0.
      --  Note: This blend mode does not support HDR output because expects a maximum output value of 1.0. It
      --  is recommended to use a different blend mode when rendering to an HDR screen.
      GLOW_BLEND_MODE_SOFTLIGHT,
      --  Replaces all pixels' color by the glow effect. This can be used to simulate a full-screen blur
      --  effect by tweaking the glow parameters to match the original image's brightness or to preview glow
      --  configuration in the editor.
      GLOW_BLEND_MODE_REPLACE,
      --  Mixes the glow image with the scene image. Best used with glow_bloom to avoid darkening the scene.
      GLOW_BLEND_MODE_MIX);
   for GlowBlendMode use
     (GLOW_BLEND_MODE_ADDITIVE => 0,
      GLOW_BLEND_MODE_SCREEN => 1,
      GLOW_BLEND_MODE_SOFTLIGHT => 2,
      GLOW_BLEND_MODE_REPLACE => 3,
      GLOW_BLEND_MODE_MIX => 4);
   for GlowBlendMode'Size use 64;

   type FogMode is
      --  Use a physically-based fog model defined primarily by fog density.
     (FOG_MODE_EXPONENTIAL,
      --  Use a simple fog model defined by start and end positions and a custom curve. While not physically
      --  accurate, this model can be useful when you need more artistic control.
      FOG_MODE_DEPTH);
   for FogMode use
     (FOG_MODE_EXPONENTIAL => 0,
      FOG_MODE_DEPTH => 1);
   for FogMode'Size use 64;

   type SDFGIYScale is
      --  Use 50% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be twice as short as they are
      --  wide. This allows providing increased GI detail and reduced light leaking with thin floors and
      --  ceilings. This is usually the best choice for scenes that don't feature much verticality.
     (SDFGI_Y_SCALE_50_PERCENT,
      --  Use 75% scale for SDFGI on the Y (vertical) axis. This is a balance between the 50% and 100% SDFGI Y
      --  scales.
      SDFGI_Y_SCALE_75_PERCENT,
      --  Use 100% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be as tall as they are wide.
      --  This is usually the best choice for highly vertical scenes. The downside is that light leaking may
      --  become more noticeable with thin floors and ceilings.
      SDFGI_Y_SCALE_100_PERCENT);
   for SDFGIYScale use
     (SDFGI_Y_SCALE_50_PERCENT => 0,
      SDFGI_Y_SCALE_75_PERCENT => 1,
      SDFGI_Y_SCALE_100_PERCENT => 2);
   for SDFGIYScale'Size use 64;

   --  A new Environment, like Environment.new () in GDScript.
   function Create return Environment'Class;

   --  The background mode.
   procedure Set_Background (Self : Godot.Environment.Environment; Mode : Godot.Environment.BGMode);

   --  The background mode.
   function Get_Background (Self : Godot.Environment.Environment) return Godot.Environment.BGMode;

   --  The Sky resource used for this Environment.
   procedure Set_Sky (Self : Godot.Environment.Environment; Sky_Value : Godot.Sky.Sky'Class);

   --  The Sky resource used for this Environment.
   function Get_Sky (Self : Godot.Environment.Environment) return Godot.Sky.Sky'Class;

   --  If set to a value greater than 0.0, overrides the field of view to use for sky rendering. If set to 0.0,
   --  the same FOV as the current Camera3D is used for sky rendering.
   procedure Set_Sky_Custom_Fov (Self : Godot.Environment.Environment; Scale : Float);

   --  If set to a value greater than 0.0, overrides the field of view to use for sky rendering. If set to 0.0,
   --  the same FOV as the current Camera3D is used for sky rendering.
   function Get_Sky_Custom_Fov (Self : Godot.Environment.Environment) return Float;

   --  The rotation to use for sky rendering.
   procedure Set_Sky_Rotation (Self : Godot.Environment.Environment; Euler_Radians : Godot.Vector3);

   --  The rotation to use for sky rendering.
   function Get_Sky_Rotation (Self : Godot.Environment.Environment) return Godot.Vector3;

   --  The Color displayed for clear areas of the scene. Only effective when using the BG_COLOR background mode.
   procedure Set_Bg_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   --  The Color displayed for clear areas of the scene. Only effective when using the BG_COLOR background mode.
   function Get_Bg_Color (Self : Godot.Environment.Environment) return Godot.Color;

   --  Multiplier for background energy. Increase to make background brighter, decrease to make background
   --  dimmer.
   procedure Set_Bg_Energy_Multiplier (Self : Godot.Environment.Environment; Energy : Float);

   --  Multiplier for background energy. Increase to make background brighter, decrease to make background
   --  dimmer.
   function Get_Bg_Energy_Multiplier (Self : Godot.Environment.Environment) return Float;

   --  Luminance of background measured in nits (candela per square meter). Only used when
   --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled. The default value is
   --  roughly equivalent to the sky at midday.
   procedure Set_Bg_Intensity (Self : Godot.Environment.Environment; Energy : Float);

   --  Luminance of background measured in nits (candela per square meter). Only used when
   --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is enabled. The default value is
   --  roughly equivalent to the sky at midday.
   function Get_Bg_Intensity (Self : Godot.Environment.Environment) return Float;

   --  The maximum layer ID to display. Only effective when using the BG_CANVAS background mode.
   procedure Set_Canvas_Max_Layer (Self : Godot.Environment.Environment; Layer : Integer);

   --  The maximum layer ID to display. Only effective when using the BG_CANVAS background mode.
   function Get_Canvas_Max_Layer (Self : Godot.Environment.Environment) return Integer;

   --  The ID of the camera feed to show in the background.
   procedure Set_Camera_Feed_Id (Self : Godot.Environment.Environment; Id : Integer);

   --  The ID of the camera feed to show in the background.
   function Get_Camera_Feed_Id (Self : Godot.Environment.Environment) return Integer;

   --  The ambient light's Color. Only effective if ambient_light_sky_contribution is lower than 1.0 (exclusive).
   procedure Set_Ambient_Light_Color (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   --  The ambient light's Color. Only effective if ambient_light_sky_contribution is lower than 1.0 (exclusive).
   function Get_Ambient_Light_Color (Self : Godot.Environment.Environment) return Godot.Color;

   --  The ambient light source to use for rendering materials and global illumination.
   procedure Set_Ambient_Source (Self : Godot.Environment.Environment; Source : Godot.Environment.AmbientSource);

   --  The ambient light source to use for rendering materials and global illumination.
   function Get_Ambient_Source (Self : Godot.Environment.Environment) return Godot.Environment.AmbientSource;

   --  The ambient light's energy. The higher the value, the stronger the light. Only effective if
   --  ambient_light_sky_contribution is lower than 1.0 (exclusive).
   procedure Set_Ambient_Light_Energy (Self : Godot.Environment.Environment; Energy : Float);

   --  The ambient light's energy. The higher the value, the stronger the light. Only effective if
   --  ambient_light_sky_contribution is lower than 1.0 (exclusive).
   function Get_Ambient_Light_Energy (Self : Godot.Environment.Environment) return Float;

   --  Defines the amount of light that the sky brings on the scene. A value of 0.0 means that the sky's light
   --  emission has no effect on the scene illumination, thus all ambient illumination is provided by the ambient
   --  light. On the contrary, a value of 1.0 means that all the light that affects the scene is provided by the
   --  sky, thus the ambient light parameter has no effect on the scene.
   --  Note: ambient_light_sky_contribution is internally clamped between 0.0 and 1.0 (inclusive).
   procedure Set_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment; Ratio : Float);

   --  Defines the amount of light that the sky brings on the scene. A value of 0.0 means that the sky's light
   --  emission has no effect on the scene illumination, thus all ambient illumination is provided by the ambient
   --  light. On the contrary, a value of 1.0 means that all the light that affects the scene is provided by the
   --  sky, thus the ambient light parameter has no effect on the scene.
   --  Note: ambient_light_sky_contribution is internally clamped between 0.0 and 1.0 (inclusive).
   function Get_Ambient_Light_Sky_Contribution (Self : Godot.Environment.Environment) return Float;

   --  The reflected (specular) light source.
   procedure Set_Reflection_Source
     (Self   : Godot.Environment.Environment;
      Source : Godot.Environment.ReflectionSource);

   --  The reflected (specular) light source.
   function Get_Reflection_Source (Self : Godot.Environment.Environment) return Godot.Environment.ReflectionSource;

   --  The tonemapping mode to use. Tonemapping is the process that "converts" HDR values to be suitable for
   --  rendering on an LDR display. (Godot doesn't support rendering on HDR displays yet.)
   procedure Set_Tonemapper (Self : Godot.Environment.Environment; Mode : Godot.Environment.ToneMapper);

   --  The tonemapping mode to use. Tonemapping is the process that "converts" HDR values to be suitable for
   --  rendering on an LDR display. (Godot doesn't support rendering on HDR displays yet.)
   function Get_Tonemapper (Self : Godot.Environment.Environment) return Godot.Environment.ToneMapper;

   --  Adjusts the brightness of values before they are provided to the tonemapper. Higher tonemap_exposure
   --  values result in a brighter image. See also tonemap_white.
   --  Note: Values provided to the tonemapper will also be multiplied by 2.0 and 1.8 for TONE_MAPPER_FILMIC and
   --  TONE_MAPPER_ACES respectively to produce a similar apparent brightness as TONE_MAPPER_LINEAR.
   procedure Set_Tonemap_Exposure (Self : Godot.Environment.Environment; Exposure : Float);

   --  Adjusts the brightness of values before they are provided to the tonemapper. Higher tonemap_exposure
   --  values result in a brighter image. See also tonemap_white.
   --  Note: Values provided to the tonemapper will also be multiplied by 2.0 and 1.8 for TONE_MAPPER_FILMIC and
   --  TONE_MAPPER_ACES respectively to produce a similar apparent brightness as TONE_MAPPER_LINEAR.
   function Get_Tonemap_Exposure (Self : Godot.Environment.Environment) return Float;

   --  The white reference value for tonemapping, which indicates where bright white is located in the scale of
   --  values provided to the tonemapper. For photorealistic lighting, it is recommended to set tonemap_white to
   --  at least 6.0. Higher values result in less blown out highlights, but may make the scene appear lower
   --  contrast. tonemap_agx_white will be used instead when using the TONE_MAPPER_AGX tonemapper. See also
   --  tonemap_exposure.
   --  Note: tonemap_white must be set to 2.0 or lower on the Mobile renderer to produce bright images.
   --  Note: tonemap_white is ignored when using TONE_MAPPER_LINEAR and will be dynamically adjusted at runtime
   --  to never be less than the parent window's Window.Get_Output_Max_Linear_Value when using
   --  TONE_MAPPER_REINHARDT with Viewport.use_hdr_2d.
   procedure Set_Tonemap_White (Self : Godot.Environment.Environment; White : Float);

   --  The white reference value for tonemapping, which indicates where bright white is located in the scale of
   --  values provided to the tonemapper. For photorealistic lighting, it is recommended to set tonemap_white to
   --  at least 6.0. Higher values result in less blown out highlights, but may make the scene appear lower
   --  contrast. tonemap_agx_white will be used instead when using the TONE_MAPPER_AGX tonemapper. See also
   --  tonemap_exposure.
   --  Note: tonemap_white must be set to 2.0 or lower on the Mobile renderer to produce bright images.
   --  Note: tonemap_white is ignored when using TONE_MAPPER_LINEAR and will be dynamically adjusted at runtime
   --  to never be less than the parent window's Window.Get_Output_Max_Linear_Value when using
   --  TONE_MAPPER_REINHARDT with Viewport.use_hdr_2d.
   function Get_Tonemap_White (Self : Godot.Environment.Environment) return Float;

   --  The white reference value for tonemapping, which indicates where bright white is located in the scale of
   --  values provided to the tonemapper. For photorealistic lighting, it is recommended to set tonemap_agx_white
   --  to at least 6.0. Higher values result in less blown out highlights, but may make the scene appear lower
   --  contrast. tonemap_agx_white is the same as tonemap_white, but is only effective with the TONE_MAPPER_AGX
   --  tonemapper. See also tonemap_exposure.
   --  Note: When using the Mobile renderer with Viewport.use_hdr_2d disabled, tonemap_agx_white is ignored and a
   --  white value of 2.0 will always be used instead. Otherwise, tonemap_agx_white will be dynamically adjusted
   --  at runtime by multiplying it by the parent window's Window.Get_Output_Max_Linear_Value when using
   --  Viewport.use_hdr_2d to ensure good behavior with both SDR and HDR output.
   procedure Set_Tonemap_Agx_White (Self : Godot.Environment.Environment; White : Float);

   --  The white reference value for tonemapping, which indicates where bright white is located in the scale of
   --  values provided to the tonemapper. For photorealistic lighting, it is recommended to set tonemap_agx_white
   --  to at least 6.0. Higher values result in less blown out highlights, but may make the scene appear lower
   --  contrast. tonemap_agx_white is the same as tonemap_white, but is only effective with the TONE_MAPPER_AGX
   --  tonemapper. See also tonemap_exposure.
   --  Note: When using the Mobile renderer with Viewport.use_hdr_2d disabled, tonemap_agx_white is ignored and a
   --  white value of 2.0 will always be used instead. Otherwise, tonemap_agx_white will be dynamically adjusted
   --  at runtime by multiplying it by the parent window's Window.Get_Output_Max_Linear_Value when using
   --  Viewport.use_hdr_2d to ensure good behavior with both SDR and HDR output.
   function Get_Tonemap_Agx_White (Self : Godot.Environment.Environment) return Float;

   --  Increasing tonemap_agx_contrast will make dark values darker and bright values brighter. Produces a higher
   --  quality result than adjustment_contrast without any additional performance cost, but is only available
   --  when using the TONE_MAPPER_AGX tonemapper.
   procedure Set_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment; Contrast : Float);

   --  Increasing tonemap_agx_contrast will make dark values darker and bright values brighter. Produces a higher
   --  quality result than adjustment_contrast without any additional performance cost, but is only available
   --  when using the TONE_MAPPER_AGX tonemapper.
   function Get_Tonemap_Agx_Contrast (Self : Godot.Environment.Environment) return Float;

   --  If true, screen-space reflections are enabled. Screen-space reflections are more accurate than reflections
   --  from VoxelGIs or ReflectionProbes, but are slower and can't reflect surfaces occluded by others.
   --  Note: SSR is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   --  Note: SSR is not supported on viewports that have a transparent background (where Viewport.transparent_bg
   --  is true).
   procedure Set_Ssr_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, screen-space reflections are enabled. Screen-space reflections are more accurate than reflections
   --  from VoxelGIs or ReflectionProbes, but are slower and can't reflect surfaces occluded by others.
   --  Note: SSR is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   --  Note: SSR is not supported on viewports that have a transparent background (where Viewport.transparent_bg
   --  is true).
   function Is_Ssr_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The maximum number of steps for screen-space reflections. Higher values are slower.
   procedure Set_Ssr_Max_Steps (Self : Godot.Environment.Environment; Max_Steps : Integer);

   --  The maximum number of steps for screen-space reflections. Higher values are slower.
   function Get_Ssr_Max_Steps (Self : Godot.Environment.Environment) return Integer;

   --  The fade-in distance for screen-space reflections. Affects the area from the reflected material to the
   --  screen-space reflection. Only positive values are valid (negative values will be clamped to 0.0).
   procedure Set_Ssr_Fade_In (Self : Godot.Environment.Environment; Fade_In : Float);

   --  The fade-in distance for screen-space reflections. Affects the area from the reflected material to the
   --  screen-space reflection. Only positive values are valid (negative values will be clamped to 0.0).
   function Get_Ssr_Fade_In (Self : Godot.Environment.Environment) return Float;

   --  The fade-out distance for screen-space reflections. Affects the area from the screen-space reflection to
   --  the "global" reflection. Only positive values are valid (negative values will be clamped to 0.0).
   procedure Set_Ssr_Fade_Out (Self : Godot.Environment.Environment; Fade_Out : Float);

   --  The fade-out distance for screen-space reflections. Affects the area from the screen-space reflection to
   --  the "global" reflection. Only positive values are valid (negative values will be clamped to 0.0).
   function Get_Ssr_Fade_Out (Self : Godot.Environment.Environment) return Float;

   --  The depth tolerance for screen-space reflections.
   procedure Set_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment; Depth_Tolerance : Float);

   --  The depth tolerance for screen-space reflections.
   function Get_Ssr_Depth_Tolerance (Self : Godot.Environment.Environment) return Float;

   --  If true, the screen-space ambient occlusion effect is enabled. This darkens objects' corners and cavities
   --  to simulate ambient light not reaching the entire object as in real life. This works well for small,
   --  dynamic objects, but baked lighting or ambient occlusion textures will do a better job at displaying
   --  ambient occlusion on large static objects. Godot uses a form of SSAO called Adaptive Screen Space Ambient
   --  Occlusion which is itself a form of Horizon Based Ambient Occlusion.
   --  Note: SSAO is only supported in the Forward+ and Compatibility rendering methods, not Mobile.
   procedure Set_Ssao_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, the screen-space ambient occlusion effect is enabled. This darkens objects' corners and cavities
   --  to simulate ambient light not reaching the entire object as in real life. This works well for small,
   --  dynamic objects, but baked lighting or ambient occlusion textures will do a better job at displaying
   --  ambient occlusion on large static objects. Godot uses a form of SSAO called Adaptive Screen Space Ambient
   --  Occlusion which is itself a form of Horizon Based Ambient Occlusion.
   --  Note: SSAO is only supported in the Forward+ and Compatibility rendering methods, not Mobile.
   function Is_Ssao_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The distance at which objects can occlude each other when calculating screen-space ambient occlusion.
   --  Higher values will result in occlusion over a greater distance at the cost of performance and quality.
   procedure Set_Ssao_Radius (Self : Godot.Environment.Environment; Radius : Float);

   --  The distance at which objects can occlude each other when calculating screen-space ambient occlusion.
   --  Higher values will result in occlusion over a greater distance at the cost of performance and quality.
   function Get_Ssao_Radius (Self : Godot.Environment.Environment) return Float;

   --  The primary screen-space ambient occlusion intensity. Acts as a multiplier for the screen-space ambient
   --  occlusion effect. A higher value results in darker occlusion.
   procedure Set_Ssao_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   --  The primary screen-space ambient occlusion intensity. Acts as a multiplier for the screen-space ambient
   --  occlusion effect. A higher value results in darker occlusion.
   function Get_Ssao_Intensity (Self : Godot.Environment.Environment) return Float;

   --  The distribution of occlusion. A higher value results in darker occlusion, similar to ssao_intensity, but
   --  with a sharper falloff.
   procedure Set_Ssao_Power (Self : Godot.Environment.Environment; Power : Float);

   --  The distribution of occlusion. A higher value results in darker occlusion, similar to ssao_intensity, but
   --  with a sharper falloff.
   function Get_Ssao_Power (Self : Godot.Environment.Environment) return Float;

   --  Sets the strength of the additional level of detail for the screen-space ambient occlusion effect. A high
   --  value makes the detail pass more prominent, but it may contribute to aliasing in your final image.
   procedure Set_Ssao_Detail (Self : Godot.Environment.Environment; Detail : Float);

   --  Sets the strength of the additional level of detail for the screen-space ambient occlusion effect. A high
   --  value makes the detail pass more prominent, but it may contribute to aliasing in your final image.
   function Get_Ssao_Detail (Self : Godot.Environment.Environment) return Float;

   --  The threshold for considering whether a given point on a surface is occluded or not represented as an
   --  angle from the horizon mapped into the 0.0-1.0 range. A value of 1.0 results in no occlusion.
   procedure Set_Ssao_Horizon (Self : Godot.Environment.Environment; Horizon : Float);

   --  The threshold for considering whether a given point on a surface is occluded or not represented as an
   --  angle from the horizon mapped into the 0.0-1.0 range. A value of 1.0 results in no occlusion.
   function Get_Ssao_Horizon (Self : Godot.Environment.Environment) return Float;

   --  The amount that the screen-space ambient occlusion effect is allowed to blur over the edges of objects.
   --  Setting too high will result in aliasing around the edges of objects. Setting too low will make object
   --  edges appear blurry.
   procedure Set_Ssao_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float);

   --  The amount that the screen-space ambient occlusion effect is allowed to blur over the edges of objects.
   --  Setting too high will result in aliasing around the edges of objects. Setting too low will make object
   --  edges appear blurry.
   function Get_Ssao_Sharpness (Self : Godot.Environment.Environment) return Float;

   --  The screen-space ambient occlusion intensity in direct light. In real life, ambient occlusion only applies
   --  to indirect light, which means its effects can't be seen in direct light. Values higher than 0 will make
   --  the SSAO effect visible in direct light.
   procedure Set_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment; Amount : Float);

   --  The screen-space ambient occlusion intensity in direct light. In real life, ambient occlusion only applies
   --  to indirect light, which means its effects can't be seen in direct light. Values higher than 0 will make
   --  the SSAO effect visible in direct light.
   function Get_Ssao_Direct_Light_Affect (Self : Godot.Environment.Environment) return Float;

   --  The screen-space ambient occlusion intensity on materials that have an AO texture defined. Values higher
   --  than 0 will make the SSAO effect visible in areas darkened by AO textures.
   procedure Set_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment; Amount : Float);

   --  The screen-space ambient occlusion intensity on materials that have an AO texture defined. Values higher
   --  than 0 will make the SSAO effect visible in areas darkened by AO textures.
   function Get_Ssao_Ao_Channel_Affect (Self : Godot.Environment.Environment) return Float;

   --  If true, the screen-space indirect lighting effect is enabled. Screen space indirect lighting is a form of
   --  indirect lighting that allows diffuse light to bounce between nearby objects. Screen-space indirect
   --  lighting works very similarly to screen-space ambient occlusion, in that it only affects a limited range.
   --  It is intended to be used along with a form of proper global illumination like SDFGI or VoxelGI.
   --  Screen-space indirect lighting is not affected by individual light's Light3D.light_indirect_energy.
   --  Note: SSIL is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   procedure Set_Ssil_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, the screen-space indirect lighting effect is enabled. Screen space indirect lighting is a form of
   --  indirect lighting that allows diffuse light to bounce between nearby objects. Screen-space indirect
   --  lighting works very similarly to screen-space ambient occlusion, in that it only affects a limited range.
   --  It is intended to be used along with a form of proper global illumination like SDFGI or VoxelGI.
   --  Screen-space indirect lighting is not affected by individual light's Light3D.light_indirect_energy.
   --  Note: SSIL is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   function Is_Ssil_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The distance that bounced lighting can travel when using the screen space indirect lighting effect. A
   --  larger value will result in light bouncing further in a scene, but may result in under-sampling artifacts
   --  which look like long spikes surrounding light sources.
   procedure Set_Ssil_Radius (Self : Godot.Environment.Environment; Radius : Float);

   --  The distance that bounced lighting can travel when using the screen space indirect lighting effect. A
   --  larger value will result in light bouncing further in a scene, but may result in under-sampling artifacts
   --  which look like long spikes surrounding light sources.
   function Get_Ssil_Radius (Self : Godot.Environment.Environment) return Float;

   --  The brightness multiplier for the screen-space indirect lighting effect. A higher value will result in
   --  brighter light.
   procedure Set_Ssil_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   --  The brightness multiplier for the screen-space indirect lighting effect. A higher value will result in
   --  brighter light.
   function Get_Ssil_Intensity (Self : Godot.Environment.Environment) return Float;

   --  The amount that the screen-space indirect lighting effect is allowed to blur over the edges of objects.
   --  Setting too high will result in aliasing around the edges of objects. Setting too low will make object
   --  edges appear blurry.
   procedure Set_Ssil_Sharpness (Self : Godot.Environment.Environment; Sharpness : Float);

   --  The amount that the screen-space indirect lighting effect is allowed to blur over the edges of objects.
   --  Setting too high will result in aliasing around the edges of objects. Setting too low will make object
   --  edges appear blurry.
   function Get_Ssil_Sharpness (Self : Godot.Environment.Environment) return Float;

   --  Amount of normal rejection used when calculating screen-space indirect lighting. Normal rejection uses the
   --  normal of a given sample point to reject samples that are facing away from the current pixel. Normal
   --  rejection is necessary to avoid light leaking when only one side of an object is illuminated. However,
   --  normal rejection can be disabled if light leaking is desirable, such as when the scene mostly contains
   --  emissive objects that emit light from faces that cannot be seen from the camera.
   procedure Set_Ssil_Normal_Rejection (Self : Godot.Environment.Environment; Normal_Rejection : Float);

   --  Amount of normal rejection used when calculating screen-space indirect lighting. Normal rejection uses the
   --  normal of a given sample point to reject samples that are facing away from the current pixel. Normal
   --  rejection is necessary to avoid light leaking when only one side of an object is illuminated. However,
   --  normal rejection can be disabled if light leaking is desirable, such as when the scene mostly contains
   --  emissive objects that emit light from faces that cannot be seen from the camera.
   function Get_Ssil_Normal_Rejection (Self : Godot.Environment.Environment) return Float;

   --  If true, enables signed distance field global illumination for meshes that have their
   --  GeometryInstance3D.gi_mode set to GeometryInstance3D.GI_MODE_STATIC. SDFGI is a real-time global
   --  illumination technique that works well with procedurally generated and user-built levels, including in
   --  situations where geometry is created during gameplay. The signed distance field is automatically generated
   --  around the camera as it moves. Dynamic lights are supported, but dynamic occluders and emissive surfaces
   --  are not.
   --  Note: SDFGI is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   --  Performance: SDFGI is relatively demanding on the GPU and is not suited to low-end hardware such as
   --  integrated graphics (consider LightmapGI instead). To improve SDFGI performance, enable
   --  ProjectSettings.rendering/global_illumination/gi/use_half_resolution in the Project Settings.
   --  Note: Meshes should have sufficiently thick walls to avoid light leaks (avoid one-sided walls). For
   --  interior levels, enclose your level geometry in a sufficiently large box and bridge the loops to close the
   --  mesh.
   procedure Set_Sdfgi_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, enables signed distance field global illumination for meshes that have their
   --  GeometryInstance3D.gi_mode set to GeometryInstance3D.GI_MODE_STATIC. SDFGI is a real-time global
   --  illumination technique that works well with procedurally generated and user-built levels, including in
   --  situations where geometry is created during gameplay. The signed distance field is automatically generated
   --  around the camera as it moves. Dynamic lights are supported, but dynamic occluders and emissive surfaces
   --  are not.
   --  Note: SDFGI is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   --  Performance: SDFGI is relatively demanding on the GPU and is not suited to low-end hardware such as
   --  integrated graphics (consider LightmapGI instead). To improve SDFGI performance, enable
   --  ProjectSettings.rendering/global_illumination/gi/use_half_resolution in the Project Settings.
   --  Note: Meshes should have sufficiently thick walls to avoid light leaks (avoid one-sided walls). For
   --  interior levels, enclose your level geometry in a sufficiently large box and bridge the loops to close the
   --  mesh.
   function Is_Sdfgi_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The number of cascades to use for SDFGI (between 1 and 8). A higher number of cascades allows displaying
   --  SDFGI further away while preserving detail up close, at the cost of performance. When using SDFGI on
   --  small-scale levels, sdfgi_cascades can often be decreased between 1 and 4 to improve performance.
   procedure Set_Sdfgi_Cascades (Self : Godot.Environment.Environment; Amount : Integer);

   --  The number of cascades to use for SDFGI (between 1 and 8). A higher number of cascades allows displaying
   --  SDFGI further away while preserving detail up close, at the cost of performance. When using SDFGI on
   --  small-scale levels, sdfgi_cascades can often be decreased between 1 and 4 to improve performance.
   function Get_Sdfgi_Cascades (Self : Godot.Environment.Environment) return Integer;

   --  The cell size to use for the closest SDFGI cascade (in 3D units). Lower values allow SDFGI to be more
   --  precise up close, at the cost of making SDFGI updates more demanding. This can cause stuttering when the
   --  camera moves fast. Higher values allow SDFGI to cover more ground, while also reducing the performance
   --  impact of SDFGI updates.
   --  Note: This property is linked to sdfgi_max_distance and sdfgi_cascade0_distance. Changing its value will
   --  automatically change those properties as well.
   procedure Set_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment; Size : Float);

   --  The cell size to use for the closest SDFGI cascade (in 3D units). Lower values allow SDFGI to be more
   --  precise up close, at the cost of making SDFGI updates more demanding. This can cause stuttering when the
   --  camera moves fast. Higher values allow SDFGI to cover more ground, while also reducing the performance
   --  impact of SDFGI updates.
   --  Note: This property is linked to sdfgi_max_distance and sdfgi_cascade0_distance. Changing its value will
   --  automatically change those properties as well.
   function Get_Sdfgi_Min_Cell_Size (Self : Godot.Environment.Environment) return Float;

   --  The maximum distance at which SDFGI is visible. Beyond this distance, environment lighting or other
   --  sources of GI such as ReflectionProbe will be used as a fallback.
   --  Note: This property is linked to sdfgi_min_cell_size and sdfgi_cascade0_distance. Changing its value will
   --  automatically change those properties as well.
   procedure Set_Sdfgi_Max_Distance (Self : Godot.Environment.Environment; Distance : Float);

   --  The maximum distance at which SDFGI is visible. Beyond this distance, environment lighting or other
   --  sources of GI such as ReflectionProbe will be used as a fallback.
   --  Note: This property is linked to sdfgi_min_cell_size and sdfgi_cascade0_distance. Changing its value will
   --  automatically change those properties as well.
   function Get_Sdfgi_Max_Distance (Self : Godot.Environment.Environment) return Float;

   --  Note: This property is linked to sdfgi_min_cell_size and sdfgi_max_distance. Changing its value will
   --  automatically change those properties as well.
   procedure Set_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment; Distance : Float);

   --  Note: This property is linked to sdfgi_min_cell_size and sdfgi_max_distance. Changing its value will
   --  automatically change those properties as well.
   function Get_Sdfgi_Cascade_0_Distance (Self : Godot.Environment.Environment) return Float;

   --  The Y scale to use for SDFGI cells. Lower values will result in SDFGI cells being packed together more
   --  closely on the Y axis. This is used to balance between quality and covering a lot of vertical ground.
   --  sdfgi_y_scale should be set depending on how vertical your scene is (and how fast your camera may move on
   --  the Y axis).
   procedure Set_Sdfgi_Y_Scale (Self : Godot.Environment.Environment; Scale : Godot.Environment.SDFGIYScale);

   --  The Y scale to use for SDFGI cells. Lower values will result in SDFGI cells being packed together more
   --  closely on the Y axis. This is used to balance between quality and covering a lot of vertical ground.
   --  sdfgi_y_scale should be set depending on how vertical your scene is (and how fast your camera may move on
   --  the Y axis).
   function Get_Sdfgi_Y_Scale (Self : Godot.Environment.Environment) return Godot.Environment.SDFGIYScale;

   --  If true, SDFGI uses an occlusion detection approach to reduce light leaking. Occlusion may however
   --  introduce dark blotches in certain spots, which may be undesired in mostly outdoor scenes.
   --  sdfgi_use_occlusion has a performance impact and should only be enabled when needed.
   procedure Set_Sdfgi_Use_Occlusion (Self : Godot.Environment.Environment; Enable : Boolean);

   --  If true, SDFGI uses an occlusion detection approach to reduce light leaking. Occlusion may however
   --  introduce dark blotches in certain spots, which may be undesired in mostly outdoor scenes.
   --  sdfgi_use_occlusion has a performance impact and should only be enabled when needed.
   function Is_Sdfgi_Using_Occlusion (Self : Godot.Environment.Environment) return Boolean;

   --  The energy multiplier applied to light every time it bounces from a surface when using SDFGI. Values
   --  greater than 0.0 will simulate multiple bounces, resulting in a more realistic appearance. Increasing
   --  sdfgi_bounce_feedback generally has no performance impact. See also sdfgi_energy.
   --  Note: Values greater than 0.5 can cause infinite feedback loops and should be avoided in scenes with
   --  bright materials.
   --  Note: If sdfgi_bounce_feedback is 0.0, indirect lighting will not be represented in reflections as light
   --  will only bounce one time.
   procedure Set_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment; Amount : Float);

   --  The energy multiplier applied to light every time it bounces from a surface when using SDFGI. Values
   --  greater than 0.0 will simulate multiple bounces, resulting in a more realistic appearance. Increasing
   --  sdfgi_bounce_feedback generally has no performance impact. See also sdfgi_energy.
   --  Note: Values greater than 0.5 can cause infinite feedback loops and should be avoided in scenes with
   --  bright materials.
   --  Note: If sdfgi_bounce_feedback is 0.0, indirect lighting will not be represented in reflections as light
   --  will only bounce one time.
   function Get_Sdfgi_Bounce_Feedback (Self : Godot.Environment.Environment) return Float;

   --  If true, SDFGI takes the environment lighting into account. This should be set to false for interior
   --  scenes.
   procedure Set_Sdfgi_Read_Sky_Light (Self : Godot.Environment.Environment; Enable : Boolean);

   --  If true, SDFGI takes the environment lighting into account. This should be set to false for interior
   --  scenes.
   function Is_Sdfgi_Reading_Sky_Light (Self : Godot.Environment.Environment) return Boolean;

   --  The energy multiplier to use for SDFGI. Higher values will result in brighter indirect lighting and
   --  reflections. See also sdfgi_bounce_feedback.
   procedure Set_Sdfgi_Energy (Self : Godot.Environment.Environment; Amount : Float);

   --  The energy multiplier to use for SDFGI. Higher values will result in brighter indirect lighting and
   --  reflections. See also sdfgi_bounce_feedback.
   function Get_Sdfgi_Energy (Self : Godot.Environment.Environment) return Float;

   --  The normal bias to use for SDFGI probes. Increasing this value can reduce visible streaking artifacts on
   --  sloped surfaces, at the cost of increased light leaking.
   procedure Set_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment; Bias : Float);

   --  The normal bias to use for SDFGI probes. Increasing this value can reduce visible streaking artifacts on
   --  sloped surfaces, at the cost of increased light leaking.
   function Get_Sdfgi_Normal_Bias (Self : Godot.Environment.Environment) return Float;

   --  The constant bias to use for SDFGI probes. Increasing this value can reduce visible streaking artifacts on
   --  sloped surfaces, at the cost of increased light leaking.
   procedure Set_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment; Bias : Float);

   --  The constant bias to use for SDFGI probes. Increasing this value can reduce visible streaking artifacts on
   --  sloped surfaces, at the cost of increased light leaking.
   function Get_Sdfgi_Probe_Bias (Self : Godot.Environment.Environment) return Float;

   --  If true, the glow effect is enabled. This simulates real world atmosphere and eye/camera behavior by
   --  causing bright pixels to bleed onto surrounding pixels.
   --  Note: When using the Mobile rendering method, glow looks different due to the lower dynamic range
   --  available in the Mobile rendering method.
   --  Note: When using the Compatibility rendering method, glow uses a different implementation with some
   --  properties being unavailable and hidden from the inspector: glow_levels/*, glow_normalized, glow_strength,
   --  glow_blend_mode, glow_mix, glow_map, and glow_map_strength. This implementation is optimized to run on
   --  low-end devices and is less flexible as a result.
   procedure Set_Glow_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, the glow effect is enabled. This simulates real world atmosphere and eye/camera behavior by
   --  causing bright pixels to bleed onto surrounding pixels.
   --  Note: When using the Mobile rendering method, glow looks different due to the lower dynamic range
   --  available in the Mobile rendering method.
   --  Note: When using the Compatibility rendering method, glow uses a different implementation with some
   --  properties being unavailable and hidden from the inspector: glow_levels/*, glow_normalized, glow_strength,
   --  glow_blend_mode, glow_mix, glow_map, and glow_map_strength. This implementation is optimized to run on
   --  low-end devices and is less flexible as a result.
   function Is_Glow_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  Sets the intensity of the glow level Idx. A value above 0.0 enables the level. Each level relies on the
   --  previous level. This means that enabling higher glow levels will slow down the glow effect rendering, even
   --  if previous levels aren't enabled.
   procedure Set_Glow_Level
     (Self      : Godot.Environment.Environment;
      Idx       : Integer;
      Intensity : Float);

   --  Returns the intensity of the glow level Idx.
   function Get_Glow_Level (Self : Godot.Environment.Environment; Idx : Integer) return Float;

   --  If true, glow levels will be normalized so that summed together their intensities equal 1.0.
   --  Note: glow_normalized has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   procedure Set_Glow_Normalized (Self : Godot.Environment.Environment; Normalize : Boolean);

   --  If true, glow levels will be normalized so that summed together their intensities equal 1.0.
   --  Note: glow_normalized has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   function Is_Glow_Normalized (Self : Godot.Environment.Environment) return Boolean;

   --  The overall brightness multiplier that is applied to the glow effect just before it is blended with the
   --  scene. When using the Mobile rendering method (which only supports a lower dynamic range up to 2.0), this
   --  should be increased to 1.5 to compensate.
   procedure Set_Glow_Intensity (Self : Godot.Environment.Environment; Intensity : Float);

   --  The overall brightness multiplier that is applied to the glow effect just before it is blended with the
   --  scene. When using the Mobile rendering method (which only supports a lower dynamic range up to 2.0), this
   --  should be increased to 1.5 to compensate.
   function Get_Glow_Intensity (Self : Godot.Environment.Environment) return Float;

   --  The strength that is used when blurring across the screen to generate the glow effect. This affects the
   --  distance and intensity of the blur. When using the Mobile rendering method, this should be increased to
   --  compensate for the lower dynamic range.
   --  Note: glow_strength has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   procedure Set_Glow_Strength (Self : Godot.Environment.Environment; Strength : Float);

   --  The strength that is used when blurring across the screen to generate the glow effect. This affects the
   --  distance and intensity of the blur. When using the Mobile rendering method, this should be increased to
   --  compensate for the lower dynamic range.
   --  Note: glow_strength has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   function Get_Glow_Strength (Self : Godot.Environment.Environment) return Float;

   --  When using the GLOW_BLEND_MODE_MIX glow_blend_mode, this controls how much the source image is blended
   --  with the glow layer. A value of 0.0 makes the glow rendering invisible, while a value of 1.0 is equivalent
   --  to GLOW_BLEND_MODE_REPLACE.
   --  Note: glow_mix has no effect when using the Compatibility rendering method, due to this rendering method
   --  using a simpler glow implementation optimized for low-end devices.
   procedure Set_Glow_Mix (Self : Godot.Environment.Environment; Mix : Float);

   --  When using the GLOW_BLEND_MODE_MIX glow_blend_mode, this controls how much the source image is blended
   --  with the glow layer. A value of 0.0 makes the glow rendering invisible, while a value of 1.0 is equivalent
   --  to GLOW_BLEND_MODE_REPLACE.
   --  Note: glow_mix has no effect when using the Compatibility rendering method, due to this rendering method
   --  using a simpler glow implementation optimized for low-end devices.
   function Get_Glow_Mix (Self : Godot.Environment.Environment) return Float;

   --  The bloom's intensity. If set to a value higher than 0, this will make glow visible in areas darker than
   --  the glow_hdr_threshold.
   procedure Set_Glow_Bloom (Self : Godot.Environment.Environment; Amount : Float);

   --  The bloom's intensity. If set to a value higher than 0, this will make glow visible in areas darker than
   --  the glow_hdr_threshold.
   function Get_Glow_Bloom (Self : Godot.Environment.Environment) return Float;

   --  The glow blending mode.
   --  Note: The Compatibility renderer always uses GLOW_BLEND_MODE_SCREEN and glow_blend_mode will have no
   --  effect.
   procedure Set_Glow_Blend_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.GlowBlendMode);

   --  The glow blending mode.
   --  Note: The Compatibility renderer always uses GLOW_BLEND_MODE_SCREEN and glow_blend_mode will have no
   --  effect.
   function Get_Glow_Blend_Mode (Self : Godot.Environment.Environment) return Godot.Environment.GlowBlendMode;

   --  The lower threshold of the HDR glow. When using the Mobile rendering method (which only supports a lower
   --  dynamic range up to 2.0), this may need to be below 1.0 for glow to be visible. A value of 0.9 works well
   --  in this case. This value also needs to be decreased below 1.0 when using glow in 2D, as 2D rendering is
   --  performed in SDR.
   procedure Set_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment; Threshold : Float);

   --  The lower threshold of the HDR glow. When using the Mobile rendering method (which only supports a lower
   --  dynamic range up to 2.0), this may need to be below 1.0 for glow to be visible. A value of 0.9 works well
   --  in this case. This value also needs to be decreased below 1.0 when using glow in 2D, as 2D rendering is
   --  performed in SDR.
   function Get_Glow_Hdr_Bleed_Threshold (Self : Godot.Environment.Environment) return Float;

   --  Smooths the transition between values that are below and above glow_hdr_threshold by reducing the amount
   --  of glow generated by values that are close to glow_hdr_threshold. Values above glow_hdr_threshold +
   --  glow_hdr_scale will not have glow reduced in this way.
   procedure Set_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment; Scale : Float);

   --  Smooths the transition between values that are below and above glow_hdr_threshold by reducing the amount
   --  of glow generated by values that are close to glow_hdr_threshold. Values above glow_hdr_threshold +
   --  glow_hdr_scale will not have glow reduced in this way.
   function Get_Glow_Hdr_Bleed_Scale (Self : Godot.Environment.Environment) return Float;

   --  The higher threshold of the HDR glow. Areas brighter than this threshold will be clamped for the purposes
   --  of the glow effect.
   procedure Set_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment; Amount : Float);

   --  The higher threshold of the HDR glow. Areas brighter than this threshold will be clamped for the purposes
   --  of the glow effect.
   function Get_Glow_Hdr_Luminance_Cap (Self : Godot.Environment.Environment) return Float;

   --  How strong of an influence the glow_map should have on the overall glow effect. A strength of 0.0 means
   --  the glow map has no influence, while a strength of 1.0 means the glow map has full influence.
   --  Note: If the glow map has black areas, a value of 1.0 can also turn off the glow effect entirely in
   --  specific areas of the screen.
   --  Note: glow_map_strength has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   procedure Set_Glow_Map_Strength (Self : Godot.Environment.Environment; Strength : Float);

   --  How strong of an influence the glow_map should have on the overall glow effect. A strength of 0.0 means
   --  the glow map has no influence, while a strength of 1.0 means the glow map has full influence.
   --  Note: If the glow map has black areas, a value of 1.0 can also turn off the glow effect entirely in
   --  specific areas of the screen.
   --  Note: glow_map_strength has no effect when using the Compatibility rendering method, due to this rendering
   --  method using a simpler glow implementation optimized for low-end devices.
   function Get_Glow_Map_Strength (Self : Godot.Environment.Environment) return Float;

   --  The texture that should be used as a glow map to multiply the resulting glow color according to
   --  glow_map_strength. This can be used to create a "lens dirt" effect. The texture's RGB color channels are
   --  used for modulation, but the alpha channel is ignored.
   --  Note: The texture will be stretched to fit the screen. Therefore, it's recommended to use a texture with
   --  an aspect ratio that matches your project's base aspect ratio (typically 16:9).
   --  Note: glow_map has no effect when using the Compatibility rendering method, due to this rendering method
   --  using a simpler glow implementation optimized for low-end devices.
   procedure Set_Glow_Map (Self : Godot.Environment.Environment; Mode : Godot.Texture.Texture'Class);

   --  The texture that should be used as a glow map to multiply the resulting glow color according to
   --  glow_map_strength. This can be used to create a "lens dirt" effect. The texture's RGB color channels are
   --  used for modulation, but the alpha channel is ignored.
   --  Note: The texture will be stretched to fit the screen. Therefore, it's recommended to use a texture with
   --  an aspect ratio that matches your project's base aspect ratio (typically 16:9).
   --  Note: glow_map has no effect when using the Compatibility rendering method, due to this rendering method
   --  using a simpler glow implementation optimized for low-end devices.
   function Get_Glow_Map (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class;

   --  If true, fog effects are enabled.
   procedure Set_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, fog effects are enabled.
   function Is_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The fog mode.
   procedure Set_Fog_Mode (Self : Godot.Environment.Environment; Mode : Godot.Environment.FogMode);

   --  The fog mode.
   function Get_Fog_Mode (Self : Godot.Environment.Environment) return Godot.Environment.FogMode;

   --  The fog's color.
   procedure Set_Fog_Light_Color (Self : Godot.Environment.Environment; Light_Color : Godot.Color);

   --  The fog's color.
   function Get_Fog_Light_Color (Self : Godot.Environment.Environment) return Godot.Color;

   --  The fog's brightness. Higher values result in brighter fog.
   procedure Set_Fog_Light_Energy (Self : Godot.Environment.Environment; Light_Energy : Float);

   --  The fog's brightness. Higher values result in brighter fog.
   function Get_Fog_Light_Energy (Self : Godot.Environment.Environment) return Float;

   --  If set above 0.0, renders the scene's directional light(s) in the fog color depending on the view angle.
   --  This can be used to give the impression that the sun is "piercing" through the fog.
   procedure Set_Fog_Sun_Scatter (Self : Godot.Environment.Environment; Sun_Scatter : Float);

   --  If set above 0.0, renders the scene's directional light(s) in the fog color depending on the view angle.
   --  This can be used to give the impression that the sun is "piercing" through the fog.
   function Get_Fog_Sun_Scatter (Self : Godot.Environment.Environment) return Float;

   --  The fog density to be used. This is demonstrated in different ways depending on the fog_mode mode chosen:
   --  Exponential Fog Mode: Higher values result in denser fog. The fog rendering is exponential like in real
   --  life.
   --  Depth Fog mode: The maximum intensity of the deep fog, effect will appear in the distance (relative to the
   --  camera). At 1.0 the fog will fully obscure the scene, at 0.0 the fog will not be visible.
   procedure Set_Fog_Density (Self : Godot.Environment.Environment; Density : Float);

   --  The fog density to be used. This is demonstrated in different ways depending on the fog_mode mode chosen:
   --  Exponential Fog Mode: Higher values result in denser fog. The fog rendering is exponential like in real
   --  life.
   --  Depth Fog mode: The maximum intensity of the deep fog, effect will appear in the distance (relative to the
   --  camera). At 1.0 the fog will fully obscure the scene, at 0.0 the fog will not be visible.
   function Get_Fog_Density (Self : Godot.Environment.Environment) return Float;

   --  The height at which the height fog effect begins.
   procedure Set_Fog_Height (Self : Godot.Environment.Environment; Height : Float);

   --  The height at which the height fog effect begins.
   function Get_Fog_Height (Self : Godot.Environment.Environment) return Float;

   --  The density used to increase fog as height decreases. To make fog increase as height increases, use a
   --  negative value.
   procedure Set_Fog_Height_Density (Self : Godot.Environment.Environment; Height_Density : Float);

   --  The density used to increase fog as height decreases. To make fog increase as height increases, use a
   --  negative value.
   function Get_Fog_Height_Density (Self : Godot.Environment.Environment) return Float;

   --  If set above 0.0 (exclusive), blends between the fog's color and the color of the background Sky, as read
   --  from the radiance cubemap. This has a small performance cost when set above 0.0. Must have background_mode
   --  set to BG_SKY.
   --  This is useful to simulate aerial perspective (https://en.wikipedia.org/wiki/Aerial_perspective) in large
   --  scenes with low density fog. However, it is not very useful for high-density fog, as the sky will shine
   --  through. When set to 1.0, the fog color comes completely from the Sky. If set to 0.0, aerial perspective
   --  is disabled.
   --  Notice that this does not sample the Sky directly, but rather the radiance cubemap. The cubemap is sampled
   --  at a mipmap level depending on the depth of the rendered pixel; the farther away, the higher the
   --  resolution of the sampled mipmap. This results in the actual color being a blurred version of the sky,
   --  with more blur closer to the camera. The highest mipmap resolution is used at a depth of Camera3D.far.
   procedure Set_Fog_Aerial_Perspective (Self : Godot.Environment.Environment; Aerial_Perspective : Float);

   --  If set above 0.0 (exclusive), blends between the fog's color and the color of the background Sky, as read
   --  from the radiance cubemap. This has a small performance cost when set above 0.0. Must have background_mode
   --  set to BG_SKY.
   --  This is useful to simulate aerial perspective (https://en.wikipedia.org/wiki/Aerial_perspective) in large
   --  scenes with low density fog. However, it is not very useful for high-density fog, as the sky will shine
   --  through. When set to 1.0, the fog color comes completely from the Sky. If set to 0.0, aerial perspective
   --  is disabled.
   --  Notice that this does not sample the Sky directly, but rather the radiance cubemap. The cubemap is sampled
   --  at a mipmap level depending on the depth of the rendered pixel; the farther away, the higher the
   --  resolution of the sampled mipmap. This results in the actual color being a blurred version of the sky,
   --  with more blur closer to the camera. The highest mipmap resolution is used at a depth of Camera3D.far.
   function Get_Fog_Aerial_Perspective (Self : Godot.Environment.Environment) return Float;

   --  The factor to use when affecting the sky with non-volumetric fog. 1.0 means that fog can fully obscure the
   --  sky. Lower values reduce the impact of fog on sky rendering, with 0.0 not affecting sky rendering at all.
   --  Note: fog_sky_affect has no visual effect if fog_aerial_perspective is 1.0.
   procedure Set_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float);

   --  The factor to use when affecting the sky with non-volumetric fog. 1.0 means that fog can fully obscure the
   --  sky. Lower values reduce the impact of fog on sky rendering, with 0.0 not affecting sky rendering at all.
   --  Note: fog_sky_affect has no visual effect if fog_aerial_perspective is 1.0.
   function Get_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float;

   --  The fog depth's intensity curve. A number of presets are available in the Inspector by right-clicking the
   --  curve. Only available when fog_mode is set to FOG_MODE_DEPTH.
   procedure Set_Fog_Depth_Curve (Self : Godot.Environment.Environment; Curve : Float);

   --  The fog depth's intensity curve. A number of presets are available in the Inspector by right-clicking the
   --  curve. Only available when fog_mode is set to FOG_MODE_DEPTH.
   function Get_Fog_Depth_Curve (Self : Godot.Environment.Environment) return Float;

   --  The fog's depth starting distance from the camera. Only available when fog_mode is set to FOG_MODE_DEPTH.
   procedure Set_Fog_Depth_Begin (Self : Godot.Environment.Environment; Begin_Value : Float);

   --  The fog's depth starting distance from the camera. Only available when fog_mode is set to FOG_MODE_DEPTH.
   function Get_Fog_Depth_Begin (Self : Godot.Environment.Environment) return Float;

   --  The fog's depth end distance from the camera. If this value is set to 0, it will be equal to the current
   --  camera's Camera3D.far value. Only available when fog_mode is set to FOG_MODE_DEPTH.
   procedure Set_Fog_Depth_End (Self : Godot.Environment.Environment; End_Value : Float);

   --  The fog's depth end distance from the camera. If this value is set to 0, it will be equal to the current
   --  camera's Camera3D.far value. Only available when fog_mode is set to FOG_MODE_DEPTH.
   function Get_Fog_Depth_End (Self : Godot.Environment.Environment) return Float;

   --  Enables the volumetric fog effect. Volumetric fog uses a screen-aligned froxel buffer to calculate
   --  accurate volumetric scattering in the short to medium range. Volumetric fog interacts with FogVolumes and
   --  lights to calculate localized and global fog. Volumetric fog uses a PBR single-scattering model based on
   --  extinction, scattering, and emission which it exposes to users as density, albedo, and emission.
   --  Note: Volumetric fog is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   procedure Set_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  Enables the volumetric fog effect. Volumetric fog uses a screen-aligned froxel buffer to calculate
   --  accurate volumetric scattering in the short to medium range. Volumetric fog interacts with FogVolumes and
   --  lights to calculate localized and global fog. Volumetric fog uses a PBR single-scattering model based on
   --  extinction, scattering, and emission which it exposes to users as density, albedo, and emission.
   --  Note: Volumetric fog is only supported in the Forward+ rendering method, not Mobile or Compatibility.
   function Is_Volumetric_Fog_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The emitted light from the volumetric fog. Even with emission, volumetric fog will not cast light onto
   --  other surfaces. Emission is useful to establish an ambient color. As the volumetric fog effect uses
   --  single-scattering only, fog tends to need a little bit of emission to soften the harsh shadows.
   procedure Set_Volumetric_Fog_Emission (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   --  The emitted light from the volumetric fog. Even with emission, volumetric fog will not cast light onto
   --  other surfaces. Emission is useful to establish an ambient color. As the volumetric fog effect uses
   --  single-scattering only, fog tends to need a little bit of emission to soften the harsh shadows.
   function Get_Volumetric_Fog_Emission (Self : Godot.Environment.Environment) return Godot.Color;

   --  The Color of the volumetric fog when interacting with lights. Mist and fog have an albedo close to
   --  Color(1, 1, 1, 1) while smoke has a darker albedo.
   procedure Set_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment; Color_Value : Godot.Color);

   --  The Color of the volumetric fog when interacting with lights. Mist and fog have an albedo close to
   --  Color(1, 1, 1, 1) while smoke has a darker albedo.
   function Get_Volumetric_Fog_Albedo (Self : Godot.Environment.Environment) return Godot.Color;

   --  The base exponential density of the volumetric fog. Set this to the lowest density you want to have
   --  globally. FogVolumes can be used to add to or subtract from this density in specific areas. Fog rendering
   --  is exponential as in real life.
   --  A value of 0.0 disables global volumetric fog while allowing FogVolumes to display volumetric fog in
   --  specific areas.
   --  To make volumetric fog work as a volumetric lighting solution, set volumetric_fog_density to the lowest
   --  non-zero value (0.0001) then increase lights' Light3D.light_volumetric_fog_energy to values between 10000
   --  and 100000 to compensate for the very low density.
   procedure Set_Volumetric_Fog_Density (Self : Godot.Environment.Environment; Density : Float);

   --  The base exponential density of the volumetric fog. Set this to the lowest density you want to have
   --  globally. FogVolumes can be used to add to or subtract from this density in specific areas. Fog rendering
   --  is exponential as in real life.
   --  A value of 0.0 disables global volumetric fog while allowing FogVolumes to display volumetric fog in
   --  specific areas.
   --  To make volumetric fog work as a volumetric lighting solution, set volumetric_fog_density to the lowest
   --  non-zero value (0.0001) then increase lights' Light3D.light_volumetric_fog_energy to values between 10000
   --  and 100000 to compensate for the very low density.
   function Get_Volumetric_Fog_Density (Self : Godot.Environment.Environment) return Float;

   --  The brightness of the emitted light from the volumetric fog.
   procedure Set_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment; Begin_Value : Float);

   --  The brightness of the emitted light from the volumetric fog.
   function Get_Volumetric_Fog_Emission_Energy (Self : Godot.Environment.Environment) return Float;

   --  The direction of scattered light as it goes through the volumetric fog. A value close to 1.0 means almost
   --  all light is scattered forward. A value close to 0.0 means light is scattered equally in all directions. A
   --  value close to -1.0 means light is scattered mostly backward. Fog and mist scatter light slightly forward,
   --  while smoke scatters light equally in all directions.
   procedure Set_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment; Anisotropy : Float);

   --  The direction of scattered light as it goes through the volumetric fog. A value close to 1.0 means almost
   --  all light is scattered forward. A value close to 0.0 means light is scattered equally in all directions. A
   --  value close to -1.0 means light is scattered mostly backward. Fog and mist scatter light slightly forward,
   --  while smoke scatters light equally in all directions.
   function Get_Volumetric_Fog_Anisotropy (Self : Godot.Environment.Environment) return Float;

   --  The distance over which the volumetric fog is computed. Increase to compute fog over a greater range,
   --  decrease to add more detail when a long range is not needed. For best quality fog, keep this as low as
   --  possible. See also ProjectSettings.rendering/environment/volumetric_fog/volume_depth.
   procedure Set_Volumetric_Fog_Length (Self : Godot.Environment.Environment; Length : Float);

   --  The distance over which the volumetric fog is computed. Increase to compute fog over a greater range,
   --  decrease to add more detail when a long range is not needed. For best quality fog, keep this as low as
   --  possible. See also ProjectSettings.rendering/environment/volumetric_fog/volume_depth.
   function Get_Volumetric_Fog_Length (Self : Godot.Environment.Environment) return Float;

   --  The distribution of size down the length of the froxel buffer. A higher value compresses the froxels
   --  closer to the camera and places more detail closer to the camera.
   procedure Set_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment; Detail_Spread : Float);

   --  The distribution of size down the length of the froxel buffer. A higher value compresses the froxels
   --  closer to the camera and places more detail closer to the camera.
   function Get_Volumetric_Fog_Detail_Spread (Self : Godot.Environment.Environment) return Float;

   --  Scales the strength of Global Illumination used in the volumetric fog's albedo color. A value of 0.0 means
   --  that Global Illumination will not impact the volumetric fog. volumetric_fog_gi_inject has a small
   --  performance cost when set above 0.0.
   --  Note: This has no visible effect if volumetric_fog_density is 0.0 or if volumetric_fog_albedo is a fully
   --  black color.
   --  Note: Only VoxelGI and SDFGI (Environment.sdfgi_enabled) are taken into account when using
   --  volumetric_fog_gi_inject. Global illumination from LightmapGI, ReflectionProbe and SSIL (see ssil_enabled)
   --  will be ignored by volumetric fog.
   procedure Set_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment; Gi_Inject : Float);

   --  Scales the strength of Global Illumination used in the volumetric fog's albedo color. A value of 0.0 means
   --  that Global Illumination will not impact the volumetric fog. volumetric_fog_gi_inject has a small
   --  performance cost when set above 0.0.
   --  Note: This has no visible effect if volumetric_fog_density is 0.0 or if volumetric_fog_albedo is a fully
   --  black color.
   --  Note: Only VoxelGI and SDFGI (Environment.sdfgi_enabled) are taken into account when using
   --  volumetric_fog_gi_inject. Global illumination from LightmapGI, ReflectionProbe and SSIL (see ssil_enabled)
   --  will be ignored by volumetric fog.
   function Get_Volumetric_Fog_Gi_Inject (Self : Godot.Environment.Environment) return Float;

   --  Scales the strength of ambient light used in the volumetric fog. A value of 0.0 means that ambient light
   --  will not impact the volumetric fog. volumetric_fog_ambient_inject has a small performance cost when set
   --  above 0.0.
   --  Note: This has no visible effect if volumetric_fog_density is 0.0 or if volumetric_fog_albedo is a fully
   --  black color.
   procedure Set_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment; Enabled : Float);

   --  Scales the strength of ambient light used in the volumetric fog. A value of 0.0 means that ambient light
   --  will not impact the volumetric fog. volumetric_fog_ambient_inject has a small performance cost when set
   --  above 0.0.
   --  Note: This has no visible effect if volumetric_fog_density is 0.0 or if volumetric_fog_albedo is a fully
   --  black color.
   function Get_Volumetric_Fog_Ambient_Inject (Self : Godot.Environment.Environment) return Float;

   --  The factor to use when affecting the sky with volumetric fog. 1.0 means that volumetric fog can fully
   --  obscure the sky. Lower values reduce the impact of volumetric fog on sky rendering, with 0.0 not affecting
   --  sky rendering at all.
   --  Note: volumetric_fog_sky_affect also affects FogVolumes, even if volumetric_fog_density is 0.0. If you
   --  notice FogVolumes are disappearing when looking towards the sky, set volumetric_fog_sky_affect to 1.0.
   procedure Set_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment; Sky_Affect : Float);

   --  The factor to use when affecting the sky with volumetric fog. 1.0 means that volumetric fog can fully
   --  obscure the sky. Lower values reduce the impact of volumetric fog on sky rendering, with 0.0 not affecting
   --  sky rendering at all.
   --  Note: volumetric_fog_sky_affect also affects FogVolumes, even if volumetric_fog_density is 0.0. If you
   --  notice FogVolumes are disappearing when looking towards the sky, set volumetric_fog_sky_affect to 1.0.
   function Get_Volumetric_Fog_Sky_Affect (Self : Godot.Environment.Environment) return Float;

   --  Enables temporal reprojection in the volumetric fog. Temporal reprojection blends the current frame's
   --  volumetric fog with the last frame's volumetric fog to smooth out jagged edges. The performance cost is
   --  minimal; however, it leads to moving FogVolumes and Light3Ds "ghosting" and leaving a trail behind them.
   --  When temporal reprojection is enabled, try to avoid moving FogVolumes or Light3Ds too fast. Short-lived
   --  dynamic lighting effects should have Light3D.light_volumetric_fog_energy set to 0.0 to avoid ghosting.
   procedure Set_Volumetric_Fog_Temporal_Reprojection_Enabled
     (Self    : Godot.Environment.Environment;
      Enabled : Boolean);

   --  Enables temporal reprojection in the volumetric fog. Temporal reprojection blends the current frame's
   --  volumetric fog with the last frame's volumetric fog to smooth out jagged edges. The performance cost is
   --  minimal; however, it leads to moving FogVolumes and Light3Ds "ghosting" and leaving a trail behind them.
   --  When temporal reprojection is enabled, try to avoid moving FogVolumes or Light3Ds too fast. Short-lived
   --  dynamic lighting effects should have Light3D.light_volumetric_fog_energy set to 0.0 to avoid ghosting.
   function Is_Volumetric_Fog_Temporal_Reprojection_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  The amount by which to blend the last frame with the current frame. A higher number results in smoother
   --  volumetric fog, but makes "ghosting" much worse. A lower value reduces ghosting but can result in the
   --  per-frame temporal jitter becoming visible.
   procedure Set_Volumetric_Fog_Temporal_Reprojection_Amount
     (Self                         : Godot.Environment.Environment;
      Temporal_Reprojection_Amount : Float);

   --  The amount by which to blend the last frame with the current frame. A higher number results in smoother
   --  volumetric fog, but makes "ghosting" much worse. A lower value reduces ghosting but can result in the
   --  per-frame temporal jitter becoming visible.
   function Get_Volumetric_Fog_Temporal_Reprojection_Amount (Self : Godot.Environment.Environment) return Float;

   --  If true, enables the adjustment_* properties provided by this resource. If false, modifications to the
   --  adjustment_* properties will have no effect on the rendered scene.
   procedure Set_Adjustment_Enabled (Self : Godot.Environment.Environment; Enabled : Boolean);

   --  If true, enables the adjustment_* properties provided by this resource. If false, modifications to the
   --  adjustment_* properties will have no effect on the rendered scene.
   function Is_Adjustment_Enabled (Self : Godot.Environment.Environment) return Boolean;

   --  Applies a simple brightness adjustment to the rendered image after tonemaping. To adjust scene brightness
   --  use tonemap_exposure instead, which is applied before tonemapping and thus less prone to issues with
   --  bright colors. Effective only if adjustment_enabled is true.
   procedure Set_Adjustment_Brightness (Self : Godot.Environment.Environment; Brightness : Float);

   --  Applies a simple brightness adjustment to the rendered image after tonemaping. To adjust scene brightness
   --  use tonemap_exposure instead, which is applied before tonemapping and thus less prone to issues with
   --  bright colors. Effective only if adjustment_enabled is true.
   function Get_Adjustment_Brightness (Self : Godot.Environment.Environment) return Float;

   --  Increasing adjustment_contrast will make dark values darker and bright values brighter. This simple
   --  adjustment is applied to the rendered image after tonemaping. When set to a value greater than 1.0,
   --  adjustment_contrast is prone to clipping colors that become too bright or too dark. Effective only if
   --  adjustment_enabled is true.
   procedure Set_Adjustment_Contrast (Self : Godot.Environment.Environment; Contrast : Float);

   --  Increasing adjustment_contrast will make dark values darker and bright values brighter. This simple
   --  adjustment is applied to the rendered image after tonemaping. When set to a value greater than 1.0,
   --  adjustment_contrast is prone to clipping colors that become too bright or too dark. Effective only if
   --  adjustment_enabled is true.
   function Get_Adjustment_Contrast (Self : Godot.Environment.Environment) return Float;

   --  Applies a simple saturation adjustment to the rendered image after tonemaping. When adjustment_saturation
   --  is set to 0.0, the rendered image will be fully converted to a grayscale image. Effective only if
   --  adjustment_enabled is true.
   procedure Set_Adjustment_Saturation (Self : Godot.Environment.Environment; Saturation : Float);

   --  Applies a simple saturation adjustment to the rendered image after tonemaping. When adjustment_saturation
   --  is set to 0.0, the rendered image will be fully converted to a grayscale image. Effective only if
   --  adjustment_enabled is true.
   function Get_Adjustment_Saturation (Self : Godot.Environment.Environment) return Float;

   --  The Texture2D or Texture3D lookup table (LUT) to use for the built-in post-process color grading. Can use
   --  a GradientTexture1D for a 1-dimensional LUT, or a Texture3D for a more complex LUT. Effective only if
   --  adjustment_enabled is true.
   --  Note: Color correction does not currently support HDR output due to only supporting values in the SDR (0.0
   --  to 1.0) range.
   procedure Set_Adjustment_Color_Correction
     (Self             : Godot.Environment.Environment;
      Color_Correction : Godot.Texture.Texture'Class);

   --  The Texture2D or Texture3D lookup table (LUT) to use for the built-in post-process color grading. Can use
   --  a GradientTexture1D for a 1-dimensional LUT, or a Texture3D for a more complex LUT. Effective only if
   --  adjustment_enabled is true.
   --  Note: Color correction does not currently support HDR output due to only supporting values in the SDR (0.0
   --  to 1.0) range.
   function Get_Adjustment_Color_Correction (Self : Godot.Environment.Environment) return Godot.Texture.Texture'Class;

   --  Make Extended, an Ada type derived from Environment, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Environment.Environment with private;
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
        (Extended, Name, "Environment", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Environment;
