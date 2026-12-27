--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;
limited with Godot.RenderingDevice;

package Godot.RenderingServer is

   --  Server for anything visible.
   --
   --  The rendering server is the API backend for everything visible. The whole scene system mounts on it to
   --  display. The rendering server is completely opaque: the internals are entirely implementation-specific and
   --  cannot be accessed.
   --  The rendering server can be used to bypass the scene/Node system entirely. This can improve performance in
   --  cases where the scene system is the bottleneck, but won't improve performance otherwise (for instance, if
   --  the GPU is already fully utilized).
   --  Resources are created using the *_create functions. These functions return RIDs which are not references
   --  to the objects themselves, but opaque pointers towards these objects.
   --  All objects are drawn to a viewport. You can use the Viewport attached to the SceneTree or you can create
   --  one yourself with Viewport_Create. When using a custom scenario or canvas, the scenario or canvas needs to
   --  be attached to the viewport using Viewport_Set_Scenario or Viewport_Attach_Canvas.
   --  Scenarios: In 3D, all visual objects must be associated with a scenario. The scenario is a visual
   --  representation of the world. If accessing the rendering server from a running game, the scenario can be
   --  accessed from the scene tree from any Node3D node with Node3D.Get_World_3d. Otherwise, a scenario can be
   --  created with Scenario_Create.
   --  Similarly, in 2D, a canvas is needed to draw all canvas items.
   --  3D: In 3D, all visible objects are comprised of a resource and an instance. A resource can be a mesh, a
   --  particle system, a light, or any other 3D object. In order to be visible resources must be attached to an
   --  instance using Instance_Set_Base. The instance must also be attached to the scenario using
   --  Instance_Set_Scenario in order to be visible. RenderingServer methods that don't have a prefix are usually
   --  3D-specific (but not always).
   --  2D: In 2D, all visible objects are some form of canvas item. In order to be visible, a canvas item needs
   --  to be the child of a canvas attached to a viewport, or it needs to be the child of another canvas item
   --  that is eventually attached to the canvas. 2D-specific RenderingServer methods generally start with
   --  canvas_*.
   --  Headless mode: Starting the engine with the --headless command line argument
   --  ($DOCS_URL/tutorials/editor/command_line_tutorial.html) disables all rendering and window management
   --  functions. Most functions from RenderingServer will return dummy values in this case.
   type RenderingServer is new Godot.Object.Object with null record;

   --  Marks an error that shows that the index array is empty.
   NO_INDEX_ARRAY : constant := -1;
   --  Number of weights/bones per vertex.
   ARRAY_WEIGHTS_SIZE : constant := 4;
   --  The minimum Z-layer for canvas items.
   CANVAS_ITEM_Z_MIN : constant := -4096;
   --  The maximum Z-layer for canvas items.
   CANVAS_ITEM_Z_MAX : constant := 4096;
   --  The minimum canvas layer.
   CANVAS_LAYER_MIN : constant := -2147483648;
   --  The maximum canvas layer.
   CANVAS_LAYER_MAX : constant := 2147483647;
   --  The maximum number of glow levels that can be used with the glow post-processing effect.
   MAX_GLOW_LEVELS : constant := 7;
   MAX_CURSORS : constant := 8;
   --  The maximum number of directional lights that can be rendered at a given time in 2D.
   MAX_2D_DIRECTIONAL_LIGHTS : constant := 8;
   --  The maximum number of surfaces a mesh can have.
   MAX_MESH_SURFACES : constant := 256;
   --  The minimum renderpriority of all materials.
   MATERIAL_RENDER_PRIORITY_MIN : constant := -128;
   --  The maximum renderpriority of all materials.
   MATERIAL_RENDER_PRIORITY_MAX : constant := 127;
   --  The number of custom data arrays available (ARRAY_CUSTOM0, ARRAY_CUSTOM1, ARRAY_CUSTOM2, ARRAY_CUSTOM3).
   ARRAY_CUSTOM_COUNT : constant := 4;
   --  Particle starts at the specified position.
   PARTICLES_EMIT_FLAG_POSITION : constant := 1;
   --  Particle starts with specified rotation and scale.
   PARTICLES_EMIT_FLAG_ROTATION_SCALE : constant := 2;
   --  Particle starts with the specified velocity vector, which defines the emission direction and speed.
   PARTICLES_EMIT_FLAG_VELOCITY : constant := 4;
   --  Particle starts with specified color.
   PARTICLES_EMIT_FLAG_COLOR : constant := 8;
   --  Particle starts with specified CUSTOM data.
   PARTICLES_EMIT_FLAG_CUSTOM : constant := 16;

   type TextureType is
      --  2D texture.
     (TEXTURE_TYPE_2D,
      --  Layered texture.
      TEXTURE_TYPE_LAYERED,
      --  3D texture.
      TEXTURE_TYPE_3D);
   for TextureType use
     (TEXTURE_TYPE_2D => 0,
      TEXTURE_TYPE_LAYERED => 1,
      TEXTURE_TYPE_3D => 2);
   for TextureType'Size use 64;

   type TextureLayeredType is
      --  Array of 2-dimensional textures (see Texture2DArray).
     (TEXTURE_LAYERED_2D_ARRAY,
      --  Cubemap texture (see Cubemap).
      TEXTURE_LAYERED_CUBEMAP,
      --  Array of cubemap textures (see CubemapArray).
      TEXTURE_LAYERED_CUBEMAP_ARRAY);
   for TextureLayeredType use
     (TEXTURE_LAYERED_2D_ARRAY => 0,
      TEXTURE_LAYERED_CUBEMAP => 1,
      TEXTURE_LAYERED_CUBEMAP_ARRAY => 2);
   for TextureLayeredType'Size use 64;

   type CubeMapLayer is
      --  Left face of a Cubemap.
     (CUBEMAP_LAYER_LEFT,
      --  Right face of a Cubemap.
      CUBEMAP_LAYER_RIGHT,
      --  Bottom face of a Cubemap.
      CUBEMAP_LAYER_BOTTOM,
      --  Top face of a Cubemap.
      CUBEMAP_LAYER_TOP,
      --  Front face of a Cubemap.
      CUBEMAP_LAYER_FRONT,
      --  Back face of a Cubemap.
      CUBEMAP_LAYER_BACK);
   for CubeMapLayer use
     (CUBEMAP_LAYER_LEFT => 0,
      CUBEMAP_LAYER_RIGHT => 1,
      CUBEMAP_LAYER_BOTTOM => 2,
      CUBEMAP_LAYER_TOP => 3,
      CUBEMAP_LAYER_FRONT => 4,
      CUBEMAP_LAYER_BACK => 5);
   for CubeMapLayer'Size use 64;

   type TextureDrawableFormat is
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 8.
     (TEXTURE_DRAWABLE_FORMAT_RGBA8,
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 8.
      --  When drawn to, a linear to sRGB color encoding conversion is performed.
      TEXTURE_DRAWABLE_FORMAT_RGBA8_SRGB,
      --  OpenGL texture format GL_RGBA16F where there are four components, each a 16-bit "half-precision"
      --  floating-point value.
      TEXTURE_DRAWABLE_FORMAT_RGBAH,
      --  OpenGL texture format GL_RGBA32F where there are four components, each a 32-bit floating-point
      --  value.
      TEXTURE_DRAWABLE_FORMAT_RGBAF);
   for TextureDrawableFormat use
     (TEXTURE_DRAWABLE_FORMAT_RGBA8 => 0,
      TEXTURE_DRAWABLE_FORMAT_RGBA8_SRGB => 1,
      TEXTURE_DRAWABLE_FORMAT_RGBAH => 2,
      TEXTURE_DRAWABLE_FORMAT_RGBAF => 3);
   for TextureDrawableFormat'Size use 64;

   type ShaderMode is
      --  Shader is a 3D shader.
     (SHADER_SPATIAL,
      --  Shader is a 2D shader.
      SHADER_CANVAS_ITEM,
      --  Shader is a particle shader (can be used in both 2D and 3D).
      SHADER_PARTICLES,
      --  Shader is a 3D sky shader.
      SHADER_SKY,
      --  Shader is a 3D fog shader.
      SHADER_FOG,
      --  Shader is a texture_blit shader.
      SHADER_TEXTURE_BLIT,
      --  Represents the size of the ShaderMode enum.
      SHADER_MAX);
   for ShaderMode use
     (SHADER_SPATIAL => 0,
      SHADER_CANVAS_ITEM => 1,
      SHADER_PARTICLES => 2,
      SHADER_SKY => 3,
      SHADER_FOG => 4,
      SHADER_TEXTURE_BLIT => 5,
      SHADER_MAX => 6);
   for ShaderMode'Size use 64;

   type ArrayType is
      --  Array is a vertex position array.
     (ARRAY_VERTEX,
      --  Array is a normal array.
      ARRAY_NORMAL,
      --  Array is a tangent array.
      ARRAY_TANGENT,
      --  Array is a vertex color array.
      ARRAY_COLOR,
      --  Array is a UV coordinates array.
      ARRAY_TEX_UV,
      --  Array is a UV coordinates array for the second set of UV coordinates.
      ARRAY_TEX_UV2,
      --  Array is a custom data array for the first set of custom data.
      ARRAY_CUSTOM0,
      --  Array is a custom data array for the second set of custom data.
      ARRAY_CUSTOM1,
      --  Array is a custom data array for the third set of custom data.
      ARRAY_CUSTOM2,
      --  Array is a custom data array for the fourth set of custom data.
      ARRAY_CUSTOM3,
      --  Array contains bone information.
      ARRAY_BONES,
      --  Array is weight information.
      ARRAY_WEIGHTS,
      --  Array is an index array.
      ARRAY_INDEX,
      --  Represents the size of the ArrayType enum.
      ARRAY_MAX);
   for ArrayType use
     (ARRAY_VERTEX => 0,
      ARRAY_NORMAL => 1,
      ARRAY_TANGENT => 2,
      ARRAY_COLOR => 3,
      ARRAY_TEX_UV => 4,
      ARRAY_TEX_UV2 => 5,
      ARRAY_CUSTOM0 => 6,
      ARRAY_CUSTOM1 => 7,
      ARRAY_CUSTOM2 => 8,
      ARRAY_CUSTOM3 => 9,
      ARRAY_BONES => 10,
      ARRAY_WEIGHTS => 11,
      ARRAY_INDEX => 12,
      ARRAY_MAX => 13);
   for ArrayType'Size use 64;

   type ArrayCustomFormat is
      --  Custom data array contains 8-bit-per-channel red/green/blue/alpha color data. Values are normalized,
      --  unsigned floating-point in the [0.0, 1.0] range.
     (ARRAY_CUSTOM_RGBA8_UNORM,
      --  Custom data array contains 8-bit-per-channel red/green/blue/alpha color data. Values are normalized,
      --  signed floating-point in the [-1.0, 1.0] range.
      ARRAY_CUSTOM_RGBA8_SNORM,
      --  Custom data array contains 16-bit-per-channel red/green color data. Values are floating-point in
      --  half precision.
      ARRAY_CUSTOM_RG_HALF,
      --  Custom data array contains 16-bit-per-channel red/green/blue/alpha color data. Values are
      --  floating-point in half precision.
      ARRAY_CUSTOM_RGBA_HALF,
      --  Custom data array contains 32-bit-per-channel red color data. Values are floating-point in single
      --  precision.
      ARRAY_CUSTOM_R_FLOAT,
      --  Custom data array contains 32-bit-per-channel red/green color data. Values are floating-point in
      --  single precision.
      ARRAY_CUSTOM_RG_FLOAT,
      --  Custom data array contains 32-bit-per-channel red/green/blue color data. Values are floating-point
      --  in single precision.
      ARRAY_CUSTOM_RGB_FLOAT,
      --  Custom data array contains 32-bit-per-channel red/green/blue/alpha color data. Values are
      --  floating-point in single precision.
      ARRAY_CUSTOM_RGBA_FLOAT,
      --  Represents the size of the ArrayCustomFormat enum.
      ARRAY_CUSTOM_MAX);
   for ArrayCustomFormat use
     (ARRAY_CUSTOM_RGBA8_UNORM => 0,
      ARRAY_CUSTOM_RGBA8_SNORM => 1,
      ARRAY_CUSTOM_RG_HALF => 2,
      ARRAY_CUSTOM_RGBA_HALF => 3,
      ARRAY_CUSTOM_R_FLOAT => 4,
      ARRAY_CUSTOM_RG_FLOAT => 5,
      ARRAY_CUSTOM_RGB_FLOAT => 6,
      ARRAY_CUSTOM_RGBA_FLOAT => 7,
      ARRAY_CUSTOM_MAX => 8);
   for ArrayCustomFormat'Size use 64;

   type ArrayFormat is new Interfaces.Unsigned_64;
   --  Flag used to record the format used by prior mesh versions before the introduction of a version.
   ARRAY_FLAG_FORMAT_VERSION_1        : constant ArrayFormat := 0;
   --  Flag used to mark a vertex position array.
   ARRAY_FORMAT_VERTEX                : constant ArrayFormat := 1;
   --  Flag used to mark a normal array.
   ARRAY_FORMAT_NORMAL                : constant ArrayFormat := 2;
   --  Number of format bits per custom channel. See ArrayCustomFormat.
   ARRAY_FORMAT_CUSTOM_BITS           : constant ArrayFormat := 3;
   --  Flag used to mark a tangent array.
   ARRAY_FORMAT_TANGENT               : constant ArrayFormat := 4;
   --  Mask of mesh channels permitted in blend shapes.
   ARRAY_FORMAT_BLEND_SHAPE_MASK      : constant ArrayFormat := 7;
   --  Mask of custom format bits per custom channel. Must be shifted by one of the SHIFT constants. See
   --  ArrayCustomFormat.
   ARRAY_FORMAT_CUSTOM_MASK           : constant ArrayFormat := 7;
   --  Flag used to mark a vertex color array.
   ARRAY_FORMAT_COLOR                 : constant ArrayFormat := 8;
   --  Shift of first custom channel.
   ARRAY_FORMAT_CUSTOM_BASE           : constant ArrayFormat := 13;
   --  Amount to shift ArrayCustomFormat for custom channel index 0.
   ARRAY_FORMAT_CUSTOM0_SHIFT         : constant ArrayFormat := 13;
   --  Flag used to mark a UV coordinates array.
   ARRAY_FORMAT_TEX_UV                : constant ArrayFormat := 16;
   --  Amount to shift ArrayCustomFormat for custom channel index 1.
   ARRAY_FORMAT_CUSTOM1_SHIFT         : constant ArrayFormat := 16;
   --  Amount to shift ArrayCustomFormat for custom channel index 2.
   ARRAY_FORMAT_CUSTOM2_SHIFT         : constant ArrayFormat := 19;
   --  Amount to shift ArrayCustomFormat for custom channel index 3.
   ARRAY_FORMAT_CUSTOM3_SHIFT         : constant ArrayFormat := 22;
   --  Shift of first compress flag. Compress flags should be passed to ArrayMesh.Add_Surface_From_Arrays and
   --  SurfaceTool.Commit.
   ARRAY_COMPRESS_FLAGS_BASE          : constant ArrayFormat := 25;
   --  Flag used to mark a UV coordinates array for the second UV coordinates.
   ARRAY_FORMAT_TEX_UV2               : constant ArrayFormat := 32;
   --  Flag used to mark the start of the bits used to store the mesh version.
   ARRAY_FLAG_FORMAT_VERSION_BASE     : constant ArrayFormat := 35;
   --  Flag used to shift a mesh format int to bring the version into the lowest digits.
   ARRAY_FLAG_FORMAT_VERSION_SHIFT    : constant ArrayFormat := 35;
   --  Flag used to mark an array of custom per-vertex data for the first set of custom data.
   ARRAY_FORMAT_CUSTOM0               : constant ArrayFormat := 64;
   --  Flag used to mark an array of custom per-vertex data for the second set of custom data.
   ARRAY_FORMAT_CUSTOM1               : constant ArrayFormat := 128;
   --  Flag used to isolate the bits used for mesh version after using ARRAY_FLAG_FORMAT_VERSION_SHIFT to shift
   --  them into place.
   ARRAY_FLAG_FORMAT_VERSION_MASK     : constant ArrayFormat := 255;
   --  Flag used to mark an array of custom per-vertex data for the third set of custom data.
   ARRAY_FORMAT_CUSTOM2               : constant ArrayFormat := 256;
   --  Flag used to mark an array of custom per-vertex data for the fourth set of custom data.
   ARRAY_FORMAT_CUSTOM3               : constant ArrayFormat := 512;
   --  Flag used to mark a bone information array.
   ARRAY_FORMAT_BONES                 : constant ArrayFormat := 1024;
   --  Flag used to mark a weights array.
   ARRAY_FORMAT_WEIGHTS               : constant ArrayFormat := 2048;
   --  Flag used to mark an index array.
   ARRAY_FORMAT_INDEX                 : constant ArrayFormat := 4096;
   --  Flag used to mark that the array contains 2D vertices.
   ARRAY_FLAG_USE_2D_VERTICES         : constant ArrayFormat := 33554432;
   --  Flag used to mark that the mesh data will use GL_DYNAMIC_DRAW on GLES. Unused on Vulkan.
   ARRAY_FLAG_USE_DYNAMIC_UPDATE      : constant ArrayFormat := 67108864;
   --  Flag used to mark that the array uses 8 bone weights instead of 4.
   ARRAY_FLAG_USE_8_BONE_WEIGHTS      : constant ArrayFormat := 134217728;
   --  Flag used to mark that the mesh does not have a vertex array and instead will infer vertex positions in
   --  the shader using indices and other information.
   ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY : constant ArrayFormat := 268435456;
   --  Flag used to mark that a mesh is using compressed attributes (vertices, normals, tangents, UVs). When this
   --  form of compression is enabled, vertex positions will be packed into an RGBA16UNORM attribute and scaled
   --  in the vertex shader. The normal and tangent will be packed into an RG16UNORM representing an axis, and a
   --  16-bit float stored in the A-channel of the vertex. UVs will use 16-bit normalized floats instead of full
   --  32-bit signed floats. When using this compression mode you must use either vertices, normals, and tangents
   --  or only vertices. You cannot use normals without tangents. Importers will automatically enable this
   --  compression if they can.
   ARRAY_FLAG_COMPRESS_ATTRIBUTES     : constant ArrayFormat := 536870912;
   --  Flag used to mark that the surface's vertex, attribute, skin, and index buffers must be created with the
   --  storage-buffer usage bit so they can be bound as storage buffers in compute shaders. This is required to
   --  write into them from a compute pipeline through the RIDs returned by
   --  RenderingServer.Mesh_Surface_Get_Vertex_Buffer_Rd_Rid and the matching methods for the attribute, skin,
   --  and index buffers. Has no effect on the OpenGL backend, which does not expose RenderingDevice RIDs.
   ARRAY_FLAG_USE_STORAGE_BUFFER      : constant ArrayFormat := 1073741824;
   --  Flag used to record the second iteration of the mesh version flag. The primary difference between this and
   --  ARRAY_FLAG_FORMAT_VERSION_1 is that this version supports ARRAY_FLAG_COMPRESS_ATTRIBUTES and in this
   --  version vertex positions are de-interleaved from normals and tangents.
   ARRAY_FLAG_FORMAT_VERSION_2        : constant ArrayFormat := 34359738368;
   --  Flag used to record the current version that the engine expects. Currently this is the same as
   --  ARRAY_FLAG_FORMAT_VERSION_2.
   ARRAY_FLAG_FORMAT_CURRENT_VERSION  : constant ArrayFormat := 34359738368;

   type PrimitiveType is
      --  Primitive to draw consists of points.
     (PRIMITIVE_POINTS,
      --  Primitive to draw consists of lines.
      PRIMITIVE_LINES,
      --  Primitive to draw consists of a line strip from start to end.
      PRIMITIVE_LINE_STRIP,
      --  Primitive to draw consists of triangles.
      PRIMITIVE_TRIANGLES,
      --  Primitive to draw consists of a triangle strip (the last 3 vertices are always combined to make a
      --  triangle).
      PRIMITIVE_TRIANGLE_STRIP,
      --  Represents the size of the PrimitiveType enum.
      PRIMITIVE_MAX);
   for PrimitiveType use
     (PRIMITIVE_POINTS => 0,
      PRIMITIVE_LINES => 1,
      PRIMITIVE_LINE_STRIP => 2,
      PRIMITIVE_TRIANGLES => 3,
      PRIMITIVE_TRIANGLE_STRIP => 4,
      PRIMITIVE_MAX => 5);
   for PrimitiveType'Size use 64;

   type BlendShapeMode is
      --  Blend shapes are normalized.
     (BLEND_SHAPE_MODE_NORMALIZED,
      --  Blend shapes are relative to base weight.
      BLEND_SHAPE_MODE_RELATIVE);
   for BlendShapeMode use
     (BLEND_SHAPE_MODE_NORMALIZED => 0,
      BLEND_SHAPE_MODE_RELATIVE => 1);
   for BlendShapeMode'Size use 64;

   type MultimeshTransformFormat is
      --  Use Transform2D to store MultiMesh transform.
     (MULTIMESH_TRANSFORM_2D,
      --  Use Transform3D to store MultiMesh transform.
      MULTIMESH_TRANSFORM_3D);
   for MultimeshTransformFormat use
     (MULTIMESH_TRANSFORM_2D => 0,
      MULTIMESH_TRANSFORM_3D => 1);
   for MultimeshTransformFormat'Size use 64;

   type MultimeshPhysicsInterpolationQuality is
      --  MultiMesh physics interpolation favors speed over quality.
     (MULTIMESH_INTERP_QUALITY_FAST,
      --  MultiMesh physics interpolation favors quality over speed.
      MULTIMESH_INTERP_QUALITY_HIGH);
   for MultimeshPhysicsInterpolationQuality use
     (MULTIMESH_INTERP_QUALITY_FAST => 0,
      MULTIMESH_INTERP_QUALITY_HIGH => 1);
   for MultimeshPhysicsInterpolationQuality'Size use 64;

   type LightProjectorFilter is
      --  Nearest-neighbor filter for light projectors (use for pixel art light projectors). No mipmaps are
      --  used for rendering, which means light projectors at a distance will look sharp but grainy. This has
      --  roughly the same performance cost as using mipmaps.
     (LIGHT_PROJECTOR_FILTER_NEAREST,
      --  Linear filter for light projectors (use for non-pixel art light projectors). No mipmaps are used for
      --  rendering, which means light projectors at a distance will look smooth but blurry. This has roughly
      --  the same performance cost as using mipmaps.
      LIGHT_PROJECTOR_FILTER_LINEAR,
      --  Nearest-neighbor filter for light projectors (use for pixel art light projectors). Isotropic mipmaps
      --  are used for rendering, which means light projectors at a distance will look smooth but blurry. This
      --  has roughly the same performance cost as not using mipmaps.
      LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS,
      --  Linear filter for light projectors (use for non-pixel art light projectors). Isotropic mipmaps are
      --  used for rendering, which means light projectors at a distance will look smooth but blurry. This has
      --  roughly the same performance cost as not using mipmaps.
      LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS,
      --  Nearest-neighbor filter for light projectors (use for pixel art light projectors). Anisotropic
      --  mipmaps are used for rendering, which means light projectors at a distance will look smooth and
      --  sharp when viewed from oblique angles. This looks better compared to isotropic mipmaps, but is
      --  slower. The level of anisotropic filtering is defined by
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS_ANISOTROPIC,
      --  Linear filter for light projectors (use for non-pixel art light projectors). Anisotropic mipmaps are
      --  used for rendering, which means light projectors at a distance will look smooth and sharp when
      --  viewed from oblique angles. This looks better compared to isotropic mipmaps, but is slower. The
      --  level of anisotropic filtering is defined by
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS_ANISOTROPIC);
   for LightProjectorFilter use
     (LIGHT_PROJECTOR_FILTER_NEAREST => 0,
      LIGHT_PROJECTOR_FILTER_LINEAR => 1,
      LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS => 2,
      LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS => 3,
      LIGHT_PROJECTOR_FILTER_NEAREST_MIPMAPS_ANISOTROPIC => 4,
      LIGHT_PROJECTOR_FILTER_LINEAR_MIPMAPS_ANISOTROPIC => 5);
   for LightProjectorFilter'Size use 64;

   type LightType is
      --  Directional (sun/moon) light (see DirectionalLight3D).
     (LIGHT_DIRECTIONAL,
      --  Omni light (see OmniLight3D).
      LIGHT_OMNI,
      --  Spot light (see SpotLight3D).
      LIGHT_SPOT,
      --  Area light (see AreaLight3D).
      LIGHT_AREA);
   for LightType use
     (LIGHT_DIRECTIONAL => 0,
      LIGHT_OMNI => 1,
      LIGHT_SPOT => 2,
      LIGHT_AREA => 3);
   for LightType'Size use 64;

   type LightParam is
      --  The light's energy multiplier.
     (LIGHT_PARAM_ENERGY,
      --  The light's indirect energy multiplier (final indirect energy is LIGHT_PARAM_ENERGY *
      --  LIGHT_PARAM_INDIRECT_ENERGY).
      LIGHT_PARAM_INDIRECT_ENERGY,
      --  The light's volumetric fog energy multiplier (final volumetric fog energy is LIGHT_PARAM_ENERGY *
      --  LIGHT_PARAM_VOLUMETRIC_FOG_ENERGY).
      LIGHT_PARAM_VOLUMETRIC_FOG_ENERGY,
      --  The light's influence on specularity.
      LIGHT_PARAM_SPECULAR,
      --  The light's range.
      LIGHT_PARAM_RANGE,
      --  The size of the light when using spot light or omni light. The angular size of the light when using
      --  directional light.
      LIGHT_PARAM_SIZE,
      --  The light's attenuation.
      LIGHT_PARAM_ATTENUATION,
      --  The spotlight's angle.
      LIGHT_PARAM_SPOT_ANGLE,
      --  The spotlight's attenuation.
      LIGHT_PARAM_SPOT_ATTENUATION,
      --  The maximum distance for shadow splits. Increasing this value will make directional shadows visible
      --  from further away, at the cost of lower overall shadow detail and performance (since more objects
      --  need to be included in the directional shadow rendering).
      LIGHT_PARAM_SHADOW_MAX_DISTANCE,
      --  Proportion of shadow atlas occupied by the first split.
      LIGHT_PARAM_SHADOW_SPLIT_1_OFFSET,
      --  Proportion of shadow atlas occupied by the second split.
      LIGHT_PARAM_SHADOW_SPLIT_2_OFFSET,
      --  Proportion of shadow atlas occupied by the third split. The fourth split occupies the rest.
      LIGHT_PARAM_SHADOW_SPLIT_3_OFFSET,
      --  Proportion of shadow max distance where the shadow will start to fade out.
      LIGHT_PARAM_SHADOW_FADE_START,
      --  Normal bias used to offset shadow lookup by object normal. Can be used to fix self-shadowing
      --  artifacts.
      LIGHT_PARAM_SHADOW_NORMAL_BIAS,
      --  Bias for the shadow lookup to fix self-shadowing artifacts.
      LIGHT_PARAM_SHADOW_BIAS,
      --  Sets the size of the directional shadow pancake. The pancake offsets the start of the shadow's
      --  camera frustum to provide a higher effective depth resolution for the shadow. However, a high
      --  pancake size can cause artifacts in the shadows of large objects that are close to the edge of the
      --  frustum. Reducing the pancake size can help. Setting the size to 0 turns off the pancaking effect.
      LIGHT_PARAM_SHADOW_PANCAKE_SIZE,
      --  The light's shadow opacity. Values lower than 1.0 make the light appear through shadows. This can be
      --  used to fake global illumination at a low performance cost.
      LIGHT_PARAM_SHADOW_OPACITY,
      --  Blurs the edges of the shadow. Can be used to hide pixel artifacts in low resolution shadow maps. A
      --  high value can make shadows appear grainy and can cause other unwanted artifacts. Try to keep as
      --  near default as possible.
      LIGHT_PARAM_SHADOW_BLUR,
      LIGHT_PARAM_TRANSMITTANCE_BIAS,
      --  Constant representing the intensity of the light, measured in Lumens when dealing with a SpotLight3D
      --  or OmniLight3D, or measured in Lux with a DirectionalLight3D. Only used when
      --  ProjectSettings.rendering/lights_and_shadows/use_physical_light_units is true.
      LIGHT_PARAM_INTENSITY,
      --  Blurs the edges of the contact shadow. 0.0 produces sharp shadows; higher values increase the noise
      --  magnitude.
      LIGHT_PARAM_CONTACT_SHADOW_BLUR,
      --  Represents the size of the LightParam enum.
      LIGHT_PARAM_MAX);
   for LightParam use
     (LIGHT_PARAM_ENERGY => 0,
      LIGHT_PARAM_INDIRECT_ENERGY => 1,
      LIGHT_PARAM_VOLUMETRIC_FOG_ENERGY => 2,
      LIGHT_PARAM_SPECULAR => 3,
      LIGHT_PARAM_RANGE => 4,
      LIGHT_PARAM_SIZE => 5,
      LIGHT_PARAM_ATTENUATION => 6,
      LIGHT_PARAM_SPOT_ANGLE => 7,
      LIGHT_PARAM_SPOT_ATTENUATION => 8,
      LIGHT_PARAM_SHADOW_MAX_DISTANCE => 9,
      LIGHT_PARAM_SHADOW_SPLIT_1_OFFSET => 10,
      LIGHT_PARAM_SHADOW_SPLIT_2_OFFSET => 11,
      LIGHT_PARAM_SHADOW_SPLIT_3_OFFSET => 12,
      LIGHT_PARAM_SHADOW_FADE_START => 13,
      LIGHT_PARAM_SHADOW_NORMAL_BIAS => 14,
      LIGHT_PARAM_SHADOW_BIAS => 15,
      LIGHT_PARAM_SHADOW_PANCAKE_SIZE => 16,
      LIGHT_PARAM_SHADOW_OPACITY => 17,
      LIGHT_PARAM_SHADOW_BLUR => 18,
      LIGHT_PARAM_TRANSMITTANCE_BIAS => 19,
      LIGHT_PARAM_INTENSITY => 20,
      LIGHT_PARAM_CONTACT_SHADOW_BLUR => 21,
      LIGHT_PARAM_MAX => 22);
   for LightParam'Size use 64;

   type LightBakeMode is
      --  Light is ignored when baking. This is the fastest mode, but the light will be taken into account
      --  when baking global illumination. This mode should generally be used for dynamic lights that change
      --  quickly, as the effect of global illumination is less noticeable on those lights.
     (LIGHT_BAKE_DISABLED,
      --  Light is taken into account in static baking (VoxelGI, LightmapGI, SDFGI
      --  (Environment.sdfgi_enabled)). The light can be moved around or modified, but its global illumination
      --  will not update in real-time. This is suitable for subtle changes (such as flickering torches), but
      --  generally not large changes such as toggling a light on and off.
      LIGHT_BAKE_STATIC,
      --  Light is taken into account in dynamic baking (VoxelGI and SDFGI (Environment.sdfgi_enabled) only).
      --  The light can be moved around or modified with global illumination updating in real-time. The
      --  light's global illumination appearance will be slightly different compared to LIGHT_BAKE_STATIC.
      --  This has a greater performance cost compared to LIGHT_BAKE_STATIC. When using SDFGI, the update
      --  speed of dynamic lights is affected by
      --  ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights.
      LIGHT_BAKE_DYNAMIC);
   for LightBakeMode use
     (LIGHT_BAKE_DISABLED => 0,
      LIGHT_BAKE_STATIC => 1,
      LIGHT_BAKE_DYNAMIC => 2);
   for LightBakeMode'Size use 64;

   type LightOmniShadowMode is
      --  Use a dual paraboloid shadow map for omni lights.
     (LIGHT_OMNI_SHADOW_DUAL_PARABOLOID,
      --  Use a cubemap shadow map for omni lights. Slower but better quality than dual paraboloid.
      LIGHT_OMNI_SHADOW_CUBE);
   for LightOmniShadowMode use
     (LIGHT_OMNI_SHADOW_DUAL_PARABOLOID => 0,
      LIGHT_OMNI_SHADOW_CUBE => 1);
   for LightOmniShadowMode'Size use 64;

   type LightDirectionalShadowMode is
      --  Use orthogonal shadow projection for directional light.
     (LIGHT_DIRECTIONAL_SHADOW_ORTHOGONAL,
      --  Use 2 splits for shadow projection when using directional light.
      LIGHT_DIRECTIONAL_SHADOW_PARALLEL_2_SPLITS,
      --  Use 4 splits for shadow projection when using directional light.
      LIGHT_DIRECTIONAL_SHADOW_PARALLEL_4_SPLITS);
   for LightDirectionalShadowMode use
     (LIGHT_DIRECTIONAL_SHADOW_ORTHOGONAL => 0,
      LIGHT_DIRECTIONAL_SHADOW_PARALLEL_2_SPLITS => 1,
      LIGHT_DIRECTIONAL_SHADOW_PARALLEL_4_SPLITS => 2);
   for LightDirectionalShadowMode'Size use 64;

   type LightDirectionalSkyMode is
      --  Use DirectionalLight3D in both sky rendering and scene lighting.
     (LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_AND_SKY,
      --  Only use DirectionalLight3D in scene lighting.
      LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_ONLY,
      --  Only use DirectionalLight3D in sky rendering.
      LIGHT_DIRECTIONAL_SKY_MODE_SKY_ONLY);
   for LightDirectionalSkyMode use
     (LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_AND_SKY => 0,
      LIGHT_DIRECTIONAL_SKY_MODE_LIGHT_ONLY => 1,
      LIGHT_DIRECTIONAL_SKY_MODE_SKY_ONLY => 2);
   for LightDirectionalSkyMode'Size use 64;

   type ShadowQuality is
      --  Lowest shadow filtering quality (fastest). Soft shadows are not available with this quality setting,
      --  which means the Light3D.shadow_blur property is ignored if Light3D.light_size and
      --  Light3D.light_angular_distance is 0.0.
      --  Note: The variable shadow blur performed by Light3D.light_size and Light3D.light_angular_distance is
      --  still effective when using hard shadow filtering. In this case, Light3D.shadow_blur is taken into
      --  account. However, the results will not be blurred, instead the blur amount is treated as a maximum
      --  radius for the penumbra.
     (SHADOW_QUALITY_HARD,
      --  Very low shadow filtering quality (faster). When using this quality setting, Light3D.shadow_blur is
      --  automatically multiplied by 0.75x to avoid introducing too much noise. This division only applies to
      --  lights whose Light3D.light_size or Light3D.light_angular_distance is 0.0).
      SHADOW_QUALITY_SOFT_VERY_LOW,
      --  Low shadow filtering quality (fast).
      SHADOW_QUALITY_SOFT_LOW,
      --  Medium low shadow filtering quality (average).
      SHADOW_QUALITY_SOFT_MEDIUM,
      --  High low shadow filtering quality (slow). When using this quality setting, Light3D.shadow_blur is
      --  automatically multiplied by 1.5x to better make use of the high sample count. This increased blur
      --  also improves the stability of dynamic object shadows. This multiplier only applies to lights whose
      --  Light3D.light_size or Light3D.light_angular_distance is 0.0).
      SHADOW_QUALITY_SOFT_HIGH,
      --  Highest low shadow filtering quality (slowest). When using this quality setting, Light3D.shadow_blur
      --  is automatically multiplied by 2x to better make use of the high sample count. This increased blur
      --  also improves the stability of dynamic object shadows. This multiplier only applies to lights whose
      --  Light3D.light_size or Light3D.light_angular_distance is 0.0).
      SHADOW_QUALITY_SOFT_ULTRA,
      --  Represents the size of the ShadowQuality enum.
      SHADOW_QUALITY_MAX);
   for ShadowQuality use
     (SHADOW_QUALITY_HARD => 0,
      SHADOW_QUALITY_SOFT_VERY_LOW => 1,
      SHADOW_QUALITY_SOFT_LOW => 2,
      SHADOW_QUALITY_SOFT_MEDIUM => 3,
      SHADOW_QUALITY_SOFT_HIGH => 4,
      SHADOW_QUALITY_SOFT_ULTRA => 5,
      SHADOW_QUALITY_MAX => 6);
   for ShadowQuality'Size use 64;

   type ReflectionProbeUpdateMode is
      --  Reflection probe will update reflections once and then stop.
     (REFLECTION_PROBE_UPDATE_ONCE,
      --  Reflection probe will update each frame. This mode is necessary to capture moving objects.
      REFLECTION_PROBE_UPDATE_ALWAYS);
   for ReflectionProbeUpdateMode use
     (REFLECTION_PROBE_UPDATE_ONCE => 0,
      REFLECTION_PROBE_UPDATE_ALWAYS => 1);
   for ReflectionProbeUpdateMode'Size use 64;

   type ReflectionProbeAmbientMode is
      --  Do not apply any ambient lighting inside the reflection probe's box defined by its size.
     (REFLECTION_PROBE_AMBIENT_DISABLED,
      --  Apply automatically-sourced environment lighting inside the reflection probe's box defined by its
      --  size.
      REFLECTION_PROBE_AMBIENT_ENVIRONMENT,
      --  Apply custom ambient lighting inside the reflection probe's box defined by its size. See
      --  Reflection_Probe_Set_Ambient_Color and Reflection_Probe_Set_Ambient_Energy.
      REFLECTION_PROBE_AMBIENT_COLOR);
   for ReflectionProbeAmbientMode use
     (REFLECTION_PROBE_AMBIENT_DISABLED => 0,
      REFLECTION_PROBE_AMBIENT_ENVIRONMENT => 1,
      REFLECTION_PROBE_AMBIENT_COLOR => 2);
   for ReflectionProbeAmbientMode'Size use 64;

   type DecalTexture is
      --  Albedo texture slot in a decal (Decal.texture_albedo).
     (DECAL_TEXTURE_ALBEDO,
      --  Normal map texture slot in a decal (Decal.texture_normal).
      DECAL_TEXTURE_NORMAL,
      --  Occlusion/Roughness/Metallic texture slot in a decal (Decal.texture_orm).
      DECAL_TEXTURE_ORM,
      --  Emission texture slot in a decal (Decal.texture_emission).
      DECAL_TEXTURE_EMISSION,
      --  Represents the size of the DecalTexture enum.
      DECAL_TEXTURE_MAX);
   for DecalTexture use
     (DECAL_TEXTURE_ALBEDO => 0,
      DECAL_TEXTURE_NORMAL => 1,
      DECAL_TEXTURE_ORM => 2,
      DECAL_TEXTURE_EMISSION => 3,
      DECAL_TEXTURE_MAX => 4);
   for DecalTexture'Size use 64;

   type DecalFilter is
      --  Nearest-neighbor filter for decals (use for pixel art decals). No mipmaps are used for rendering,
      --  which means decals at a distance will look sharp but grainy. This has roughly the same performance
      --  cost as using mipmaps.
     (DECAL_FILTER_NEAREST,
      --  Linear filter for decals (use for non-pixel art decals). No mipmaps are used for rendering, which
      --  means decals at a distance will look smooth but blurry. This has roughly the same performance cost
      --  as using mipmaps.
      DECAL_FILTER_LINEAR,
      --  Nearest-neighbor filter for decals (use for pixel art decals). Isotropic mipmaps are used for
      --  rendering, which means decals at a distance will look smooth but blurry. This has roughly the same
      --  performance cost as not using mipmaps.
      DECAL_FILTER_NEAREST_MIPMAPS,
      --  Linear filter for decals (use for non-pixel art decals). Isotropic mipmaps are used for rendering,
      --  which means decals at a distance will look smooth but blurry. This has roughly the same performance
      --  cost as not using mipmaps.
      DECAL_FILTER_LINEAR_MIPMAPS,
      --  Nearest-neighbor filter for decals (use for pixel art decals). Anisotropic mipmaps are used for
      --  rendering, which means decals at a distance will look smooth and sharp when viewed from oblique
      --  angles. This looks better compared to isotropic mipmaps, but is slower. The level of anisotropic
      --  filtering is defined by
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      DECAL_FILTER_NEAREST_MIPMAPS_ANISOTROPIC,
      --  Linear filter for decals (use for non-pixel art decals). Anisotropic mipmaps are used for rendering,
      --  which means decals at a distance will look smooth and sharp when viewed from oblique angles. This
      --  looks better compared to isotropic mipmaps, but is slower. The level of anisotropic filtering is
      --  defined by ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      DECAL_FILTER_LINEAR_MIPMAPS_ANISOTROPIC);
   for DecalFilter use
     (DECAL_FILTER_NEAREST => 0,
      DECAL_FILTER_LINEAR => 1,
      DECAL_FILTER_NEAREST_MIPMAPS => 2,
      DECAL_FILTER_LINEAR_MIPMAPS => 3,
      DECAL_FILTER_NEAREST_MIPMAPS_ANISOTROPIC => 4,
      DECAL_FILTER_LINEAR_MIPMAPS_ANISOTROPIC => 5);
   for DecalFilter'Size use 64;

   type VoxelGIQuality is
      --  Low VoxelGI rendering quality using 4 cones.
     (VOXEL_GI_QUALITY_LOW,
      --  High VoxelGI rendering quality using 6 cones.
      VOXEL_GI_QUALITY_HIGH);
   for VoxelGIQuality use
     (VOXEL_GI_QUALITY_LOW => 0,
      VOXEL_GI_QUALITY_HIGH => 1);
   for VoxelGIQuality'Size use 64;

   type ParticlesMode is
      --  2D particles.
     (PARTICLES_MODE_2D,
      --  3D particles.
      PARTICLES_MODE_3D);
   for ParticlesMode use
     (PARTICLES_MODE_2D => 0,
      PARTICLES_MODE_3D => 1);
   for ParticlesMode'Size use 64;

   type ParticlesTransformAlign is
      --  Do not align particle transforms relative to the camera or velocity.
     (PARTICLES_TRANSFORM_ALIGN_DISABLED,
      --  Align each particle's Z axis to face the camera.
      PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD,
      --  Align each particle's Y axis to the velocity vector.
      PARTICLES_TRANSFORM_ALIGN_Y_TO_VELOCITY,
      --  Align each particle's Z axis to face the camera and Y axis to the velocity vector.
      PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY,
      --  Billboard each particles around a local axis.
      PARTICLES_TRANSFORM_ALIGN_LOCAL_BILLBOARD);
   for ParticlesTransformAlign use
     (PARTICLES_TRANSFORM_ALIGN_DISABLED => 0,
      PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD => 1,
      PARTICLES_TRANSFORM_ALIGN_Y_TO_VELOCITY => 2,
      PARTICLES_TRANSFORM_ALIGN_Z_BILLBOARD_Y_TO_VELOCITY => 3,
      PARTICLES_TRANSFORM_ALIGN_LOCAL_BILLBOARD => 4);
   for ParticlesTransformAlign'Size use 64;

   type ParticlesTransformAlignCustomSrc is
      --  Do not read from CUSTOM when performing billboarding.
     (PARTICLES_ALIGN_CHANNEL_FILTER_DISABLED,
      --  Read from CUSTOM.x when performing billboarding and use it as an angle, in radians.
      PARTICLES_ALIGN_CHANNEL_FILTER_X,
      --  Read from CUSTOM.y when performing billboarding and use it as an angle, in radians.
      PARTICLES_ALIGN_CHANNEL_FILTER_Y,
      --  Read from CUSTOM.z when performing billboarding and use it as an angle, in radians.
      PARTICLES_ALIGN_CHANNEL_FILTER_Z,
      --  Read from CUSTOM.w when performing billboarding and use it as an angle, in radians.
      PARTICLES_ALIGN_CHANNEL_FILTER_W);
   for ParticlesTransformAlignCustomSrc use
     (PARTICLES_ALIGN_CHANNEL_FILTER_DISABLED => 0,
      PARTICLES_ALIGN_CHANNEL_FILTER_X => 1,
      PARTICLES_ALIGN_CHANNEL_FILTER_Y => 2,
      PARTICLES_ALIGN_CHANNEL_FILTER_Z => 3,
      PARTICLES_ALIGN_CHANNEL_FILTER_W => 4);
   for ParticlesTransformAlignCustomSrc'Size use 64;

   type ParticlesTransformAlignAxis is
      --  Use the X axis for local billboarding.
     (PARTICLES_ALIGN_AXIS_X,
      --  Use the Y axis for local billboarding.
      PARTICLES_ALIGN_AXIS_Y);
   for ParticlesTransformAlignAxis use
     (PARTICLES_ALIGN_AXIS_X => 0,
      PARTICLES_ALIGN_AXIS_Y => 1);
   for ParticlesTransformAlignAxis'Size use 64;

   type ParticlesDrawOrder is
      --  Draw particles in the order that they appear in the particles array.
     (PARTICLES_DRAW_ORDER_INDEX,
      --  Sort particles based on their lifetime. In other words, the particle with the highest lifetime is
      --  drawn at the front.
      PARTICLES_DRAW_ORDER_LIFETIME,
      --  Sort particles based on the inverse of their lifetime. In other words, the particle with the lowest
      --  lifetime is drawn at the front.
      PARTICLES_DRAW_ORDER_REVERSE_LIFETIME,
      --  Sort particles based on their distance to the camera.
      PARTICLES_DRAW_ORDER_VIEW_DEPTH);
   for ParticlesDrawOrder use
     (PARTICLES_DRAW_ORDER_INDEX => 0,
      PARTICLES_DRAW_ORDER_LIFETIME => 1,
      PARTICLES_DRAW_ORDER_REVERSE_LIFETIME => 2,
      PARTICLES_DRAW_ORDER_VIEW_DEPTH => 3);
   for ParticlesDrawOrder'Size use 64;

   type ParticlesCollisionType is
      --  Sphere attractor type for GPUParticles3D (see GPUParticlesAttractorSphere3D).
     (PARTICLES_COLLISION_TYPE_SPHERE_ATTRACT,
      --  Box attractor type for GPUParticles3D (see GPUParticlesAttractorBox3D).
      PARTICLES_COLLISION_TYPE_BOX_ATTRACT,
      --  Vector field attractor type for GPUParticles3D (see GPUParticlesAttractorVectorField3D).
      PARTICLES_COLLISION_TYPE_VECTOR_FIELD_ATTRACT,
      --  Sphere collision type for GPUParticles3D (see GPUParticlesCollisionSphere3D).
      PARTICLES_COLLISION_TYPE_SPHERE_COLLIDE,
      --  Box collision type for GPUParticles3D (see GPUParticlesCollisionBox3D).
      PARTICLES_COLLISION_TYPE_BOX_COLLIDE,
      --  Signed distance field collision type for GPUParticles3D (see GPUParticlesCollisionSDF3D).
      PARTICLES_COLLISION_TYPE_SDF_COLLIDE,
      --  Heightfield collision type for GPUParticles3D (see GPUParticlesCollisionHeightField3D).
      PARTICLES_COLLISION_TYPE_HEIGHTFIELD_COLLIDE);
   for ParticlesCollisionType use
     (PARTICLES_COLLISION_TYPE_SPHERE_ATTRACT => 0,
      PARTICLES_COLLISION_TYPE_BOX_ATTRACT => 1,
      PARTICLES_COLLISION_TYPE_VECTOR_FIELD_ATTRACT => 2,
      PARTICLES_COLLISION_TYPE_SPHERE_COLLIDE => 3,
      PARTICLES_COLLISION_TYPE_BOX_COLLIDE => 4,
      PARTICLES_COLLISION_TYPE_SDF_COLLIDE => 5,
      PARTICLES_COLLISION_TYPE_HEIGHTFIELD_COLLIDE => 6);
   for ParticlesCollisionType'Size use 64;

   type ParticlesCollisionHeightfieldResolution is
      --  256x256 heightfield resolution for GPUParticlesCollisionHeightField3D.
     (PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_256,
      --  512x512 heightfield resolution for GPUParticlesCollisionHeightField3D.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_512,
      --  1024x1024 heightfield resolution for GPUParticlesCollisionHeightField3D.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_1024,
      --  2048x2048 heightfield resolution for GPUParticlesCollisionHeightField3D.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_2048,
      --  4096x4096 heightfield resolution for GPUParticlesCollisionHeightField3D.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_4096,
      --  8192x8192 heightfield resolution for GPUParticlesCollisionHeightField3D.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_8192,
      --  Represents the size of the ParticlesCollisionHeightfieldResolution enum.
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_MAX);
   for ParticlesCollisionHeightfieldResolution use
     (PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_256 => 0,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_512 => 1,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_1024 => 2,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_2048 => 3,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_4096 => 4,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_8192 => 5,
      PARTICLES_COLLISION_HEIGHTFIELD_RESOLUTION_MAX => 6);
   for ParticlesCollisionHeightfieldResolution'Size use 64;

   type FogVolumeShape is
      --  FogVolume will be shaped like an ellipsoid (stretched sphere).
     (FOG_VOLUME_SHAPE_ELLIPSOID,
      --  FogVolume will be shaped like a cone pointing upwards (in local coordinates). The cone's angle is
      --  set automatically to fill the size. The cone will be adjusted to fit within the size. Rotate the
      --  FogVolume node to reorient the cone. Non-uniform scaling via size is not supported (scale the
      --  FogVolume node instead).
      FOG_VOLUME_SHAPE_CONE,
      --  FogVolume will be shaped like an upright cylinder (in local coordinates). Rotate the FogVolume node
      --  to reorient the cylinder. The cylinder will be adjusted to fit within the size. Non-uniform scaling
      --  via size is not supported (scale the FogVolume node instead).
      FOG_VOLUME_SHAPE_CYLINDER,
      --  FogVolume will be shaped like a box.
      FOG_VOLUME_SHAPE_BOX,
      --  FogVolume will have no shape, will cover the whole world and will not be culled.
      FOG_VOLUME_SHAPE_WORLD,
      --  Represents the size of the FogVolumeShape enum.
      FOG_VOLUME_SHAPE_MAX);
   for FogVolumeShape use
     (FOG_VOLUME_SHAPE_ELLIPSOID => 0,
      FOG_VOLUME_SHAPE_CONE => 1,
      FOG_VOLUME_SHAPE_CYLINDER => 2,
      FOG_VOLUME_SHAPE_BOX => 3,
      FOG_VOLUME_SHAPE_WORLD => 4,
      FOG_VOLUME_SHAPE_MAX => 5);
   for FogVolumeShape'Size use 64;

   type ViewportScaling3DMode is
      --  Use bilinear scaling for the viewport's 3D buffer. The amount of scaling can be set using
      --  Viewport.scaling_3d_scale. Values less than 1.0 will result in undersampling while values greater
      --  than 1.0 will result in supersampling. A value of 1.0 disables scaling.
     (VIEWPORT_SCALING_3D_MODE_BILINEAR,
      --  Use AMD FidelityFX Super Resolution 1.0 upscaling for the viewport's 3D buffer. The amount of
      --  scaling can be set using Viewport.scaling_3d_scale. Values less than 1.0 will result in the viewport
      --  being upscaled using FSR. Values greater than 1.0 are not supported and bilinear downsampling will
      --  be used instead. A value of 1.0 disables scaling.
      VIEWPORT_SCALING_3D_MODE_FSR,
      --  Use AMD FidelityFX Super Resolution 2.2 upscaling for the viewport's 3D buffer. The amount of
      --  scaling can be set using Viewport.scaling_3d_scale. Values less than 1.0 will result in the viewport
      --  being upscaled using FSR2. Values greater than 1.0 are not supported and bilinear downsampling will
      --  be used instead. A value of 1.0 will use FSR2 at native resolution as a TAA solution.
      VIEWPORT_SCALING_3D_MODE_FSR2,
      --  Use MetalFX spatial upscaling for the viewport's 3D buffer. The amount of scaling can be set using
      --  Viewport.scaling_3d_scale. Values less than 1.0 will result in the viewport being upscaled using
      --  MetalFX. Values greater than 1.0 are not supported and bilinear downsampling will be used instead. A
      --  value of 1.0 disables scaling.
      --  Note: Only supported when the Metal rendering driver is in use, which limits this scaling mode to
      --  macOS and iOS.
      VIEWPORT_SCALING_3D_MODE_METALFX_SPATIAL,
      --  Use MetalFX temporal upscaling for the viewport's 3D buffer. The amount of scaling can be set using
      --  Viewport.scaling_3d_scale. Values less than 1.0 will result in the viewport being upscaled using
      --  MetalFX. Values greater than 1.0 are not supported and bilinear downsampling will be used instead. A
      --  value of 1.0 will use MetalFX at native resolution as a TAA solution.
      --  Note: Only supported when the Metal rendering driver is in use, which limits this scaling mode to
      --  macOS and iOS.
      VIEWPORT_SCALING_3D_MODE_METALFX_TEMPORAL,
      --  Use nearest-neighbor filtering for the viewport's 3D buffer. This looks crisper than
      --  VIEWPORT_SCALING_3D_MODE_BILINEAR and has no additional rendering cost. The amount of scaling can be
      --  set using Viewport.scaling_3d_scale. Values greater than 1.0 are not supported and bilinear
      --  downsampling will be used instead. A value of 1.0 disables scaling.
      --  Note: When using the Nearest scaling mode, to avoid uneven pixel scaling, it's highly recommended to
      --  use a value equal to an integer divisor with a dividend of 1. For example, it's best to use a scale
      --  of 0.5 (1/2), 0.3333 (1/3), 0.25 (1/4), 0.2 (1/5), and so on.
      VIEWPORT_SCALING_3D_MODE_NEAREST,
      --  Represents the size of the ViewportScaling3DMode enum.
      VIEWPORT_SCALING_3D_MODE_MAX);
   for ViewportScaling3DMode use
     (VIEWPORT_SCALING_3D_MODE_BILINEAR => 0,
      VIEWPORT_SCALING_3D_MODE_FSR => 1,
      VIEWPORT_SCALING_3D_MODE_FSR2 => 2,
      VIEWPORT_SCALING_3D_MODE_METALFX_SPATIAL => 3,
      VIEWPORT_SCALING_3D_MODE_METALFX_TEMPORAL => 4,
      VIEWPORT_SCALING_3D_MODE_NEAREST => 5,
      VIEWPORT_SCALING_3D_MODE_MAX => 6);
   for ViewportScaling3DMode'Size use 64;

   type ViewportUpdateMode is
      --  Do not update the viewport's render target.
     (VIEWPORT_UPDATE_DISABLED,
      --  Update the viewport's render target once, then switch to VIEWPORT_UPDATE_DISABLED.
      VIEWPORT_UPDATE_ONCE,
      --  Update the viewport's render target only when it is visible. This is the default value.
      VIEWPORT_UPDATE_WHEN_VISIBLE,
      --  Update the viewport's render target only when its parent is visible.
      VIEWPORT_UPDATE_WHEN_PARENT_VISIBLE,
      --  Always update the viewport's render target.
      VIEWPORT_UPDATE_ALWAYS);
   for ViewportUpdateMode use
     (VIEWPORT_UPDATE_DISABLED => 0,
      VIEWPORT_UPDATE_ONCE => 1,
      VIEWPORT_UPDATE_WHEN_VISIBLE => 2,
      VIEWPORT_UPDATE_WHEN_PARENT_VISIBLE => 3,
      VIEWPORT_UPDATE_ALWAYS => 4);
   for ViewportUpdateMode'Size use 64;

   type ViewportClearMode is
      --  Always clear the viewport's render target before drawing.
     (VIEWPORT_CLEAR_ALWAYS,
      --  Never clear the viewport's render target.
      VIEWPORT_CLEAR_NEVER,
      --  Clear the viewport's render target on the next frame, then switch to VIEWPORT_CLEAR_NEVER.
      VIEWPORT_CLEAR_ONLY_NEXT_FRAME);
   for ViewportClearMode use
     (VIEWPORT_CLEAR_ALWAYS => 0,
      VIEWPORT_CLEAR_NEVER => 1,
      VIEWPORT_CLEAR_ONLY_NEXT_FRAME => 2);
   for ViewportClearMode'Size use 64;

   type ViewportEnvironmentMode is
      --  Disable rendering of 3D environment over 2D canvas.
     (VIEWPORT_ENVIRONMENT_DISABLED,
      --  Enable rendering of 3D environment over 2D canvas.
      VIEWPORT_ENVIRONMENT_ENABLED,
      --  Inherit enable/disable value from parent. If the topmost parent is also set to
      --  VIEWPORT_ENVIRONMENT_INHERIT, then this has the same behavior as VIEWPORT_ENVIRONMENT_ENABLED.
      VIEWPORT_ENVIRONMENT_INHERIT,
      --  Represents the size of the ViewportEnvironmentMode enum.
      VIEWPORT_ENVIRONMENT_MAX);
   for ViewportEnvironmentMode use
     (VIEWPORT_ENVIRONMENT_DISABLED => 0,
      VIEWPORT_ENVIRONMENT_ENABLED => 1,
      VIEWPORT_ENVIRONMENT_INHERIT => 2,
      VIEWPORT_ENVIRONMENT_MAX => 3);
   for ViewportEnvironmentMode'Size use 64;

   type ViewportSDFOversize is
      --  Do not oversize the 2D signed distance field. Occluders may disappear when touching the viewport's
      --  edges, and GPUParticles3D collision may stop working earlier than intended. This has the lowest GPU
      --  requirements.
     (VIEWPORT_SDF_OVERSIZE_100_PERCENT,
      --  2D signed distance field covers 20% of the viewport's size outside the viewport on each side (top,
      --  right, bottom, left).
      VIEWPORT_SDF_OVERSIZE_120_PERCENT,
      --  2D signed distance field covers 50% of the viewport's size outside the viewport on each side (top,
      --  right, bottom, left).
      VIEWPORT_SDF_OVERSIZE_150_PERCENT,
      --  2D signed distance field covers 100% of the viewport's size outside the viewport on each side (top,
      --  right, bottom, left). This has the highest GPU requirements.
      VIEWPORT_SDF_OVERSIZE_200_PERCENT,
      --  Represents the size of the ViewportSDFOversize enum.
      VIEWPORT_SDF_OVERSIZE_MAX);
   for ViewportSDFOversize use
     (VIEWPORT_SDF_OVERSIZE_100_PERCENT => 0,
      VIEWPORT_SDF_OVERSIZE_120_PERCENT => 1,
      VIEWPORT_SDF_OVERSIZE_150_PERCENT => 2,
      VIEWPORT_SDF_OVERSIZE_200_PERCENT => 3,
      VIEWPORT_SDF_OVERSIZE_MAX => 4);
   for ViewportSDFOversize'Size use 64;

   type ViewportSDFScale is
      --  Full resolution 2D signed distance field scale. This has the highest GPU requirements.
     (VIEWPORT_SDF_SCALE_100_PERCENT,
      --  Half resolution 2D signed distance field scale on each axis (25% of the viewport pixel count).
      VIEWPORT_SDF_SCALE_50_PERCENT,
      --  Quarter resolution 2D signed distance field scale on each axis (6.25% of the viewport pixel count).
      --  This has the lowest GPU requirements.
      VIEWPORT_SDF_SCALE_25_PERCENT,
      --  Represents the size of the ViewportSDFScale enum.
      VIEWPORT_SDF_SCALE_MAX);
   for ViewportSDFScale use
     (VIEWPORT_SDF_SCALE_100_PERCENT => 0,
      VIEWPORT_SDF_SCALE_50_PERCENT => 1,
      VIEWPORT_SDF_SCALE_25_PERCENT => 2,
      VIEWPORT_SDF_SCALE_MAX => 3);
   for ViewportSDFScale'Size use 64;

   type ViewportMSAA is
      --  Multisample antialiasing for 3D is disabled. This is the default value, and also the fastest
      --  setting.
     (VIEWPORT_MSAA_DISABLED,
      --  Multisample antialiasing uses 2 samples per pixel for 3D. This has a moderate impact on performance.
      VIEWPORT_MSAA_2X,
      --  Multisample antialiasing uses 4 samples per pixel for 3D. This has a high impact on performance.
      VIEWPORT_MSAA_4X,
      --  Multisample antialiasing uses 8 samples per pixel for 3D. This has a very high impact on
      --  performance. Likely unsupported on low-end and older hardware.
      VIEWPORT_MSAA_8X,
      --  Represents the size of the ViewportMSAA enum.
      VIEWPORT_MSAA_MAX);
   for ViewportMSAA use
     (VIEWPORT_MSAA_DISABLED => 0,
      VIEWPORT_MSAA_2X => 1,
      VIEWPORT_MSAA_4X => 2,
      VIEWPORT_MSAA_8X => 3,
      VIEWPORT_MSAA_MAX => 4);
   for ViewportMSAA'Size use 64;

   type ViewportAnisotropicFiltering is
      --  Anisotropic filtering is disabled.
     (VIEWPORT_ANISOTROPY_DISABLED,
      --  Use 2x anisotropic filtering.
      VIEWPORT_ANISOTROPY_2X,
      --  Use 4x anisotropic filtering. This is the default value.
      VIEWPORT_ANISOTROPY_4X,
      --  Use 8x anisotropic filtering.
      VIEWPORT_ANISOTROPY_8X,
      --  Use 16x anisotropic filtering.
      VIEWPORT_ANISOTROPY_16X,
      --  Represents the size of the ViewportAnisotropicFiltering enum.
      VIEWPORT_ANISOTROPY_MAX);
   for ViewportAnisotropicFiltering use
     (VIEWPORT_ANISOTROPY_DISABLED => 0,
      VIEWPORT_ANISOTROPY_2X => 1,
      VIEWPORT_ANISOTROPY_4X => 2,
      VIEWPORT_ANISOTROPY_8X => 3,
      VIEWPORT_ANISOTROPY_16X => 4,
      VIEWPORT_ANISOTROPY_MAX => 5);
   for ViewportAnisotropicFiltering'Size use 64;

   type ViewportScreenSpaceAA is
      --  Do not perform any antialiasing in the full screen post-process.
     (VIEWPORT_SCREEN_SPACE_AA_DISABLED,
      --  Use fast approximate antialiasing. FXAA is a popular screen-space antialiasing method, which is fast
      --  but will make the image look blurry, especially at lower resolutions. It can still work relatively
      --  well at large resolutions such as 1440p and 4K.
      VIEWPORT_SCREEN_SPACE_AA_FXAA,
      --  Use subpixel morphological antialiasing. SMAA may produce clearer results than FXAA, but at a
      --  slightly higher performance cost.
      VIEWPORT_SCREEN_SPACE_AA_SMAA,
      --  Represents the size of the ViewportScreenSpaceAA enum.
      VIEWPORT_SCREEN_SPACE_AA_MAX);
   for ViewportScreenSpaceAA use
     (VIEWPORT_SCREEN_SPACE_AA_DISABLED => 0,
      VIEWPORT_SCREEN_SPACE_AA_FXAA => 1,
      VIEWPORT_SCREEN_SPACE_AA_SMAA => 2,
      VIEWPORT_SCREEN_SPACE_AA_MAX => 3);
   for ViewportScreenSpaceAA'Size use 64;

   type ViewportOcclusionCullingBuildQuality is
      --  Low occlusion culling BVH build quality (as defined by Embree). Results in the lowest CPU usage, but
      --  least effective culling.
     (VIEWPORT_OCCLUSION_BUILD_QUALITY_LOW,
      --  Medium occlusion culling BVH build quality (as defined by Embree).
      VIEWPORT_OCCLUSION_BUILD_QUALITY_MEDIUM,
      --  High occlusion culling BVH build quality (as defined by Embree). Results in the highest CPU usage,
      --  but most effective culling.
      VIEWPORT_OCCLUSION_BUILD_QUALITY_HIGH);
   for ViewportOcclusionCullingBuildQuality use
     (VIEWPORT_OCCLUSION_BUILD_QUALITY_LOW => 0,
      VIEWPORT_OCCLUSION_BUILD_QUALITY_MEDIUM => 1,
      VIEWPORT_OCCLUSION_BUILD_QUALITY_HIGH => 2);
   for ViewportOcclusionCullingBuildQuality'Size use 64;

   type ViewportRenderInfo is
      --  Number of objects drawn in a single frame.
     (VIEWPORT_RENDER_INFO_OBJECTS_IN_FRAME,
      --  Number of points, lines, or triangles drawn in a single frame.
      VIEWPORT_RENDER_INFO_PRIMITIVES_IN_FRAME,
      --  Number of draw calls during this frame.
      VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME,
      --  Represents the size of the ViewportRenderInfo enum.
      VIEWPORT_RENDER_INFO_MAX);
   for ViewportRenderInfo use
     (VIEWPORT_RENDER_INFO_OBJECTS_IN_FRAME => 0,
      VIEWPORT_RENDER_INFO_PRIMITIVES_IN_FRAME => 1,
      VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME => 2,
      VIEWPORT_RENDER_INFO_MAX => 3);
   for ViewportRenderInfo'Size use 64;

   type ViewportRenderInfoType is
      --  Visible render pass (excluding shadows).
     (VIEWPORT_RENDER_INFO_TYPE_VISIBLE,
      --  Shadow render pass. Objects will be rendered several times depending on the number of amounts of
      --  lights with shadows and the number of directional shadow splits.
      VIEWPORT_RENDER_INFO_TYPE_SHADOW,
      --  Canvas item rendering. This includes all 2D rendering.
      VIEWPORT_RENDER_INFO_TYPE_CANVAS,
      --  Represents the size of the ViewportRenderInfoType enum.
      VIEWPORT_RENDER_INFO_TYPE_MAX);
   for ViewportRenderInfoType use
     (VIEWPORT_RENDER_INFO_TYPE_VISIBLE => 0,
      VIEWPORT_RENDER_INFO_TYPE_SHADOW => 1,
      VIEWPORT_RENDER_INFO_TYPE_CANVAS => 2,
      VIEWPORT_RENDER_INFO_TYPE_MAX => 3);
   for ViewportRenderInfoType'Size use 64;

   type ViewportDebugDraw is
      --  Debug draw is disabled. Default setting.
     (VIEWPORT_DEBUG_DRAW_DISABLED,
      --  Objects are displayed without light information.
      VIEWPORT_DEBUG_DRAW_UNSHADED,
      --  Objects are displayed with only light information.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      VIEWPORT_DEBUG_DRAW_LIGHTING,
      --  Objects are displayed semi-transparent with additive blending so you can see where they are drawing
      --  over top of one another. A higher overdraw (represented by brighter colors) means you are wasting
      --  performance on drawing pixels that are being hidden behind others.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      VIEWPORT_DEBUG_DRAW_OVERDRAW,
      --  Debug draw draws objects in wireframe.
      --  Note: Set_Debug_Generate_Wireframes must be called before loading any meshes for wireframes to be
      --  visible when using the Compatibility renderer.
      --  Note: In the Compatibility renderer, backfaces are always visible when using wireframe rendering. In
      --  the Forward+ and Mobile renderers, wireframes follow the material's backface culling properties
      --  instead.
      VIEWPORT_DEBUG_DRAW_WIREFRAME,
      --  Normal buffer is drawn instead of regular scene so you can see the per-pixel normals that will be
      --  used by post-processing effects.
      VIEWPORT_DEBUG_DRAW_NORMAL_BUFFER,
      --  Objects are displayed with only the albedo value from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_ALBEDO,
      --  Objects are displayed with only the lighting value from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_LIGHTING,
      --  Objects are displayed with only the emission color from VoxelGIs. Requires at least one visible
      --  VoxelGI node that has been baked to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_EMISSION,
      --  Draws the shadow atlas that stores shadows from OmniLight3Ds and SpotLight3Ds in the upper left
      --  quadrant of the Viewport.
      VIEWPORT_DEBUG_DRAW_SHADOW_ATLAS,
      --  Draws the shadow atlas that stores shadows from DirectionalLight3Ds in the upper left quadrant of
      --  the Viewport.
      --  The slice of the camera frustum related to the shadow map cascade is superimposed to visualize
      --  coverage. The color of each slice matches the colors used for VIEWPORT_DEBUG_DRAW_PSSM_SPLITS. When
      --  shadow cascades are blended the overlap is taken into account when drawing the frustum slices.
      --  The last cascade shows all frustum slices to illustrate the coverage of all slices.
      VIEWPORT_DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS,
      --  Draws the estimated scene luminance. This is a 1x1 texture that is generated when autoexposure is
      --  enabled to control the scene's exposure.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      VIEWPORT_DEBUG_DRAW_SCENE_LUMINANCE,
      --  Draws the screen space ambient occlusion texture instead of the scene so that you can clearly see
      --  how it is affecting objects. In order for this display mode to work, you must have
      --  Environment.ssao_enabled set in your WorldEnvironment.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_SSAO,
      --  Draws the screen space indirect lighting texture instead of the scene so that you can clearly see
      --  how it is affecting objects. In order for this display mode to work, you must have
      --  Environment.ssil_enabled set in your WorldEnvironment.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_SSIL,
      --  Colors each PSSM split for the DirectionalLight3Ds in the scene a different color so you can see
      --  where the splits are. In order (from closest to furthest from the camera), they are colored red,
      --  green, blue, and yellow.
      --  Note: When using this debug draw mode, custom shaders are ignored since all materials in the scene
      --  temporarily use a debug material. This means the result from custom shader functions (such as vertex
      --  displacement) won't be visible anymore when using this debug draw mode.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      VIEWPORT_DEBUG_DRAW_PSSM_SPLITS,
      --  Draws the decal atlas that stores decal textures from Decals.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      VIEWPORT_DEBUG_DRAW_DECAL_ATLAS,
      --  Draws SDFGI cascade data. This is the data structure that is used to bounce lighting against and
      --  create reflections.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_SDFGI,
      --  Draws SDFGI probe data. This is the data structure that is used to give indirect lighting dynamic
      --  objects moving within the scene.
      --  When in the editor, left-clicking a probe will display additional bright dots that show its
      --  occlusion information. A white dot means the light is not occluded at all at the dot's position,
      --  while a red dot means the light is fully occluded. Intermediate values are possible.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_SDFGI_PROBES,
      --  Draws the global illumination buffer from VoxelGI or SDFGI. Requires VoxelGI (at least one visible
      --  baked VoxelGI node) or SDFGI (Environment.sdfgi_enabled) to be enabled to have a visible effect.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_GI_BUFFER,
      --  Disable mesh LOD. All meshes are drawn with full detail, which can be used to compare performance.
      VIEWPORT_DEBUG_DRAW_DISABLE_LOD,
      --  Draws the OmniLight3D cluster. Clustering determines where lights are positioned in screen-space,
      --  which allows the engine to only process these portions of the screen for lighting.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_CLUSTER_OMNI_LIGHTS,
      --  Draws the SpotLight3D cluster. Clustering determines where lights are positioned in screen-space,
      --  which allows the engine to only process these portions of the screen for lighting.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_CLUSTER_SPOT_LIGHTS,
      --  Draws the Decal cluster. Clustering determines where decals are positioned in screen-space, which
      --  allows the engine to only process these portions of the screen for decals.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_CLUSTER_DECALS,
      --  Draws the ReflectionProbe cluster. Clustering determines where reflection probes are positioned in
      --  screen-space, which allows the engine to only process these portions of the screen for reflection
      --  probes.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_CLUSTER_REFLECTION_PROBES,
      --  Draws the occlusion culling buffer. This low-resolution occlusion culling buffer is rasterized on
      --  the CPU and is used to check whether instances are occluded by other objects.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      VIEWPORT_DEBUG_DRAW_OCCLUDERS,
      --  Draws the motion vectors buffer. This is used by temporal antialiasing to correct for motion that
      --  occurs during gameplay.
      --  Note: Only supported when using the Forward+ rendering method.
      VIEWPORT_DEBUG_DRAW_MOTION_VECTORS,
      --  Internal buffer is drawn instead of regular scene so you can see the per-pixel output that will be
      --  used by post-processing effects.
      --  Note: Only supported when using the Forward+ or Mobile rendering methods.
      VIEWPORT_DEBUG_DRAW_INTERNAL_BUFFER);
   for ViewportDebugDraw use
     (VIEWPORT_DEBUG_DRAW_DISABLED => 0,
      VIEWPORT_DEBUG_DRAW_UNSHADED => 1,
      VIEWPORT_DEBUG_DRAW_LIGHTING => 2,
      VIEWPORT_DEBUG_DRAW_OVERDRAW => 3,
      VIEWPORT_DEBUG_DRAW_WIREFRAME => 4,
      VIEWPORT_DEBUG_DRAW_NORMAL_BUFFER => 5,
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_ALBEDO => 6,
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_LIGHTING => 7,
      VIEWPORT_DEBUG_DRAW_VOXEL_GI_EMISSION => 8,
      VIEWPORT_DEBUG_DRAW_SHADOW_ATLAS => 9,
      VIEWPORT_DEBUG_DRAW_DIRECTIONAL_SHADOW_ATLAS => 10,
      VIEWPORT_DEBUG_DRAW_SCENE_LUMINANCE => 11,
      VIEWPORT_DEBUG_DRAW_SSAO => 12,
      VIEWPORT_DEBUG_DRAW_SSIL => 13,
      VIEWPORT_DEBUG_DRAW_PSSM_SPLITS => 14,
      VIEWPORT_DEBUG_DRAW_DECAL_ATLAS => 15,
      VIEWPORT_DEBUG_DRAW_SDFGI => 16,
      VIEWPORT_DEBUG_DRAW_SDFGI_PROBES => 17,
      VIEWPORT_DEBUG_DRAW_GI_BUFFER => 18,
      VIEWPORT_DEBUG_DRAW_DISABLE_LOD => 19,
      VIEWPORT_DEBUG_DRAW_CLUSTER_OMNI_LIGHTS => 20,
      VIEWPORT_DEBUG_DRAW_CLUSTER_SPOT_LIGHTS => 21,
      VIEWPORT_DEBUG_DRAW_CLUSTER_DECALS => 22,
      VIEWPORT_DEBUG_DRAW_CLUSTER_REFLECTION_PROBES => 23,
      VIEWPORT_DEBUG_DRAW_OCCLUDERS => 24,
      VIEWPORT_DEBUG_DRAW_MOTION_VECTORS => 25,
      VIEWPORT_DEBUG_DRAW_INTERNAL_BUFFER => 26);
   for ViewportDebugDraw'Size use 64;

   type ViewportVRSMode is
      --  Variable rate shading is disabled.
     (VIEWPORT_VRS_DISABLED,
      --  Variable rate shading uses a texture. Note, for stereoscopic use a texture atlas with a texture for
      --  each view.
      VIEWPORT_VRS_TEXTURE,
      --  Variable rate shading texture is supplied by the primary XRInterface. Note that this may override
      --  the update mode.
      VIEWPORT_VRS_XR,
      --  Represents the size of the ViewportVRSMode enum.
      VIEWPORT_VRS_MAX);
   for ViewportVRSMode use
     (VIEWPORT_VRS_DISABLED => 0,
      VIEWPORT_VRS_TEXTURE => 1,
      VIEWPORT_VRS_XR => 2,
      VIEWPORT_VRS_MAX => 3);
   for ViewportVRSMode'Size use 64;

   type ViewportVRSUpdateMode is
      --  The input texture for variable rate shading will not be processed.
     (VIEWPORT_VRS_UPDATE_DISABLED,
      --  The input texture for variable rate shading will be processed once.
      VIEWPORT_VRS_UPDATE_ONCE,
      --  The input texture for variable rate shading will be processed each frame.
      VIEWPORT_VRS_UPDATE_ALWAYS,
      --  Represents the size of the ViewportVRSUpdateMode enum.
      VIEWPORT_VRS_UPDATE_MAX);
   for ViewportVRSUpdateMode use
     (VIEWPORT_VRS_UPDATE_DISABLED => 0,
      VIEWPORT_VRS_UPDATE_ONCE => 1,
      VIEWPORT_VRS_UPDATE_ALWAYS => 2,
      VIEWPORT_VRS_UPDATE_MAX => 3);
   for ViewportVRSUpdateMode'Size use 64;

   type SkyMode is
      --  Automatically selects the appropriate process mode based on your sky shader. If your shader uses
      --  TIME or POSITION, this will use SKY_MODE_REALTIME. If your shader uses any of the LIGHT_* variables
      --  or any custom uniforms, this uses SKY_MODE_INCREMENTAL. Otherwise, this defaults to
      --  SKY_MODE_QUALITY.
     (SKY_MODE_AUTOMATIC,
      --  Uses high quality importance sampling to process the radiance map. In general, this results in much
      --  higher quality than SKY_MODE_REALTIME but takes much longer to generate. This should not be used if
      --  you plan on changing the sky at runtime. If you are finding that the reflection is not blurry enough
      --  and is showing sparkles or fireflies, try increasing
      --  ProjectSettings.rendering/reflections/sky_reflections/ggx_samples.
      SKY_MODE_QUALITY,
      --  Uses the same high quality importance sampling to process the radiance map as SKY_MODE_QUALITY, but
      --  updates over several frames. The number of frames is determined by
      --  ProjectSettings.rendering/reflections/sky_reflections/roughness_layers. Use this when you need
      --  highest quality radiance maps, but have a sky that updates slowly.
      SKY_MODE_INCREMENTAL,
      --  Uses the fast filtering algorithm to process the radiance map. In general this results in lower
      --  quality, but substantially faster run times. If you need better quality, but still need to update
      --  the sky every frame, consider turning on
      --  ProjectSettings.rendering/reflections/sky_reflections/fast_filter_high_quality.
      --  Note: The fast filtering algorithm is limited to 256x256 cubemaps, so Sky_Set_Radiance_Size must be
      --  set to 256. Otherwise, a warning is printed and the overridden radiance size is ignored.
      SKY_MODE_REALTIME);
   for SkyMode use
     (SKY_MODE_AUTOMATIC => 0,
      SKY_MODE_QUALITY => 1,
      SKY_MODE_INCREMENTAL => 2,
      SKY_MODE_REALTIME => 3);
   for SkyMode'Size use 64;

   type CompositorEffectFlags is
      --  The rendering effect requires the color buffer to be resolved if MSAA is enabled.
     (COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_COLOR,
      --  The rendering effect requires the depth buffer to be resolved if MSAA is enabled.
      COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_DEPTH,
      --  The rendering effect requires motion vectors to be produced.
      COMPOSITOR_EFFECT_FLAG_NEEDS_MOTION_VECTORS,
      --  The rendering effect requires normals and roughness g-buffer to be produced (Forward+ only).
      COMPOSITOR_EFFECT_FLAG_NEEDS_ROUGHNESS,
      --  The rendering effect requires specular data to be separated out (Forward+ only).
      COMPOSITOR_EFFECT_FLAG_NEEDS_SEPARATE_SPECULAR);
   for CompositorEffectFlags use
     (COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_COLOR => 1,
      COMPOSITOR_EFFECT_FLAG_ACCESS_RESOLVED_DEPTH => 2,
      COMPOSITOR_EFFECT_FLAG_NEEDS_MOTION_VECTORS => 4,
      COMPOSITOR_EFFECT_FLAG_NEEDS_ROUGHNESS => 8,
      COMPOSITOR_EFFECT_FLAG_NEEDS_SEPARATE_SPECULAR => 16);
   for CompositorEffectFlags'Size use 64;

   type CompositorEffectCallbackType is
     (COMPOSITOR_EFFECT_CALLBACK_TYPE_ANY,
      --  The callback is called before our opaque rendering pass, but after depth prepass (if applicable).
      COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_OPAQUE,
      --  The callback is called after our opaque rendering pass, but before our sky is rendered.
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_OPAQUE,
      --  The callback is called after our sky is rendered, but before our back buffers are created (and if
      --  enabled, before subsurface scattering and/or screen space reflections).
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_SKY,
      --  The callback is called before our transparent rendering pass, but after our sky is rendered and
      --  we've created our back buffers.
      COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT,
      --  The callback is called after our transparent rendering pass, but before any built-in post-processing
      --  effects and output to our render target.
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_TRANSPARENT);
   for CompositorEffectCallbackType use
     (COMPOSITOR_EFFECT_CALLBACK_TYPE_ANY => -1,
      COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_OPAQUE => 0,
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_OPAQUE => 1,
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_SKY => 2,
      COMPOSITOR_EFFECT_CALLBACK_TYPE_PRE_TRANSPARENT => 3,
      COMPOSITOR_EFFECT_CALLBACK_TYPE_POST_TRANSPARENT => 4);
   for CompositorEffectCallbackType'Size use 64;

   type EnvironmentBG is
      --  Use the clear color as background.
     (ENV_BG_CLEAR_COLOR,
      --  Use a specified color as the background.
      ENV_BG_COLOR,
      --  Use a sky resource for the background.
      ENV_BG_SKY,
      --  Use a specified canvas layer as the background. This can be useful for instantiating a 2D scene in a
      --  3D world.
      ENV_BG_CANVAS,
      --  Do not clear the background, use whatever was rendered last frame as the background.
      ENV_BG_KEEP,
      --  Displays a camera feed in the background.
      ENV_BG_CAMERA_FEED,
      --  Represents the size of the EnvironmentBG enum.
      ENV_BG_MAX);
   for EnvironmentBG use
     (ENV_BG_CLEAR_COLOR => 0,
      ENV_BG_COLOR => 1,
      ENV_BG_SKY => 2,
      ENV_BG_CANVAS => 3,
      ENV_BG_KEEP => 4,
      ENV_BG_CAMERA_FEED => 5,
      ENV_BG_MAX => 6);
   for EnvironmentBG'Size use 64;

   type EnvironmentAmbientSource is
      --  Gather ambient light from whichever source is specified as the background.
     (ENV_AMBIENT_SOURCE_BG,
      --  Disable ambient light.
      ENV_AMBIENT_SOURCE_DISABLED,
      --  Specify a specific Color for ambient light.
      ENV_AMBIENT_SOURCE_COLOR,
      --  Gather ambient light from the Sky regardless of what the background is.
      ENV_AMBIENT_SOURCE_SKY);
   for EnvironmentAmbientSource use
     (ENV_AMBIENT_SOURCE_BG => 0,
      ENV_AMBIENT_SOURCE_DISABLED => 1,
      ENV_AMBIENT_SOURCE_COLOR => 2,
      ENV_AMBIENT_SOURCE_SKY => 3);
   for EnvironmentAmbientSource'Size use 64;

   type EnvironmentReflectionSource is
      --  Use the background for reflections.
     (ENV_REFLECTION_SOURCE_BG,
      --  Disable reflections.
      ENV_REFLECTION_SOURCE_DISABLED,
      --  Use the Sky for reflections regardless of what the background is.
      ENV_REFLECTION_SOURCE_SKY);
   for EnvironmentReflectionSource use
     (ENV_REFLECTION_SOURCE_BG => 0,
      ENV_REFLECTION_SOURCE_DISABLED => 1,
      ENV_REFLECTION_SOURCE_SKY => 2);
   for EnvironmentReflectionSource'Size use 64;

   type EnvironmentGlowBlendMode is
      --  Adds the glow effect to the scene.
     (ENV_GLOW_BLEND_MODE_ADDITIVE,
      --  Adds the glow effect to the scene after modifying the glow influence based on the scene value; dark
      --  values will be highly influenced by glow and bright values will not be influenced by glow. This
      --  approach avoids bright values becoming overly bright from the glow effect. Environment.tonemap_white
      --  is used to determine the maximum scene value where the glow should have no influence. When
      --  Environment.tonemap_mode is set to Environment.TONE_MAPPER_LINEAR and Viewport.use_hdr_2d is true,
      --  the parent window's Window.Get_Output_Max_Linear_Value will be used as the maximum scene value.
      ENV_GLOW_BLEND_MODE_SCREEN,
      --  Adds the glow effect to the tonemapped image after modifying the glow influence based on the image
      --  value; dark values and bright values will not be influenced by glow and mid-range values will be
      --  highly influenced by glow. This approach avoids bright values becoming overly bright from the glow
      --  effect. The glow will have the largest influence on image values of 0.25 and will have no influence
      --  when applied to image values greater than 1.0.
      --  Note: This blend mode does not support HDR output because expects a maximum output value of 1.0. It
      --  is recommended to use a different blend mode when rendering to an HDR screen.
      ENV_GLOW_BLEND_MODE_SOFTLIGHT,
      --  Replaces all pixels' color by the glow effect. This can be used to simulate a full-screen blur
      --  effect by tweaking the glow parameters to match the original image's brightness or to preview glow
      --  configuration in the editor.
      ENV_GLOW_BLEND_MODE_REPLACE,
      --  Mixes the glow image with the scene image. Best used with Environment.glow_bloom to avoid darkening
      --  the scene.
      ENV_GLOW_BLEND_MODE_MIX);
   for EnvironmentGlowBlendMode use
     (ENV_GLOW_BLEND_MODE_ADDITIVE => 0,
      ENV_GLOW_BLEND_MODE_SCREEN => 1,
      ENV_GLOW_BLEND_MODE_SOFTLIGHT => 2,
      ENV_GLOW_BLEND_MODE_REPLACE => 3,
      ENV_GLOW_BLEND_MODE_MIX => 4);
   for EnvironmentGlowBlendMode'Size use 64;

   type EnvironmentFogMode is
      --  Use a physically-based fog model defined primarily by fog density.
     (ENV_FOG_MODE_EXPONENTIAL,
      --  Use a simple fog model defined by start and end positions and a custom curve. While not physically
      --  accurate, this model can be useful when you need more artistic control.
      ENV_FOG_MODE_DEPTH);
   for EnvironmentFogMode use
     (ENV_FOG_MODE_EXPONENTIAL => 0,
      ENV_FOG_MODE_DEPTH => 1);
   for EnvironmentFogMode'Size use 64;

   type EnvironmentToneMapper is
      --  Does not modify color data, resulting in a linear tonemapping curve which unnaturally clips bright
      --  values, causing bright lighting to look blown out. The simplest and fastest tonemapper.
     (ENV_TONE_MAPPER_LINEAR,
      --  A simple tonemapping curve that rolls off bright values to prevent clipping. This results in an
      --  image that can appear dull and low contrast. Slower than ENV_TONE_MAPPER_LINEAR.
      --  Note: When Environment.tonemap_white is left at the default value of 1.0, ENV_TONE_MAPPER_REINHARD
      --  produces an identical image to ENV_TONE_MAPPER_LINEAR.
      ENV_TONE_MAPPER_REINHARD,
      --  Uses a film-like tonemapping curve to prevent clipping of bright values and provide better contrast
      --  than ENV_TONE_MAPPER_REINHARD. Slightly slower than ENV_TONE_MAPPER_REINHARD.
      --  Note: This tonemapper does not support HDR output because it produces output in the SDR range. It is
      --  recommended to use a different tonemapper when rendering to an HDR screen.
      ENV_TONE_MAPPER_FILMIC,
      --  Uses a high-contrast film-like tonemapping curve and desaturates bright values for a more realistic
      --  appearance. Slightly slower than ENV_TONE_MAPPER_FILMIC.
      --  Note: This tonemapping operator is called "ACES Fitted" in Godot 3.x.
      --  Note: This tonemapper does not support HDR output because it produces output in the SDR range. It is
      --  recommended to use a different tonemapper when rendering to an HDR screen.
      ENV_TONE_MAPPER_ACES,
      --  Uses an adjustable film-like tonemapping curve and desaturates bright values for a more realistic
      --  appearance. Better than other tonemappers at maintaining the hue of colors as they become brighter.
      --  The slowest tonemapping option.
      ENV_TONE_MAPPER_AGX);
   for EnvironmentToneMapper use
     (ENV_TONE_MAPPER_LINEAR => 0,
      ENV_TONE_MAPPER_REINHARD => 1,
      ENV_TONE_MAPPER_FILMIC => 2,
      ENV_TONE_MAPPER_ACES => 3,
      ENV_TONE_MAPPER_AGX => 4);
   for EnvironmentToneMapper'Size use 64;

   type EnvironmentSSRRoughnessQuality is
      --  Lowest quality of roughness filter for screen-space reflections. Rough materials will not have
      --  blurrier screen-space reflections compared to smooth (non-rough) materials. This is the fastest
      --  option.
     (ENV_SSR_ROUGHNESS_QUALITY_DISABLED,
      --  Low quality of roughness filter for screen-space reflections.
      ENV_SSR_ROUGHNESS_QUALITY_LOW,
      --  Medium quality of roughness filter for screen-space reflections.
      ENV_SSR_ROUGHNESS_QUALITY_MEDIUM,
      --  High quality of roughness filter for screen-space reflections. This is the slowest option.
      ENV_SSR_ROUGHNESS_QUALITY_HIGH);
   for EnvironmentSSRRoughnessQuality use
     (ENV_SSR_ROUGHNESS_QUALITY_DISABLED => 0,
      ENV_SSR_ROUGHNESS_QUALITY_LOW => 1,
      ENV_SSR_ROUGHNESS_QUALITY_MEDIUM => 2,
      ENV_SSR_ROUGHNESS_QUALITY_HIGH => 3);
   for EnvironmentSSRRoughnessQuality'Size use 64;

   type EnvironmentSSAOQuality is
      --  Lowest quality of screen-space ambient occlusion.
     (ENV_SSAO_QUALITY_VERY_LOW,
      --  Low quality screen-space ambient occlusion.
      ENV_SSAO_QUALITY_LOW,
      --  Medium quality screen-space ambient occlusion.
      ENV_SSAO_QUALITY_MEDIUM,
      --  High quality screen-space ambient occlusion.
      ENV_SSAO_QUALITY_HIGH,
      --  Highest quality screen-space ambient occlusion. Uses the adaptive target setting which can be
      --  dynamically adjusted to smoothly balance performance and visual quality.
      ENV_SSAO_QUALITY_ULTRA);
   for EnvironmentSSAOQuality use
     (ENV_SSAO_QUALITY_VERY_LOW => 0,
      ENV_SSAO_QUALITY_LOW => 1,
      ENV_SSAO_QUALITY_MEDIUM => 2,
      ENV_SSAO_QUALITY_HIGH => 3,
      ENV_SSAO_QUALITY_ULTRA => 4);
   for EnvironmentSSAOQuality'Size use 64;

   type EnvironmentSSILQuality is
      --  Lowest quality of screen-space indirect lighting.
     (ENV_SSIL_QUALITY_VERY_LOW,
      --  Low quality screen-space indirect lighting.
      ENV_SSIL_QUALITY_LOW,
      --  High quality screen-space indirect lighting.
      ENV_SSIL_QUALITY_MEDIUM,
      --  High quality screen-space indirect lighting.
      ENV_SSIL_QUALITY_HIGH,
      --  Highest quality screen-space indirect lighting. Uses the adaptive target setting which can be
      --  dynamically adjusted to smoothly balance performance and visual quality.
      ENV_SSIL_QUALITY_ULTRA);
   for EnvironmentSSILQuality use
     (ENV_SSIL_QUALITY_VERY_LOW => 0,
      ENV_SSIL_QUALITY_LOW => 1,
      ENV_SSIL_QUALITY_MEDIUM => 2,
      ENV_SSIL_QUALITY_HIGH => 3,
      ENV_SSIL_QUALITY_ULTRA => 4);
   for EnvironmentSSILQuality'Size use 64;

   type EnvironmentSDFGIYScale is
      --  Use 50% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be twice as short as they are
      --  wide. This allows providing increased GI detail and reduced light leaking with thin floors and
      --  ceilings. This is usually the best choice for scenes that don't feature much verticality.
     (ENV_SDFGI_Y_SCALE_50_PERCENT,
      --  Use 75% scale for SDFGI on the Y (vertical) axis. This is a balance between the 50% and 100% SDFGI Y
      --  scales.
      ENV_SDFGI_Y_SCALE_75_PERCENT,
      --  Use 100% scale for SDFGI on the Y (vertical) axis. SDFGI cells will be as tall as they are wide.
      --  This is usually the best choice for highly vertical scenes. The downside is that light leaking may
      --  become more noticeable with thin floors and ceilings.
      ENV_SDFGI_Y_SCALE_100_PERCENT);
   for EnvironmentSDFGIYScale use
     (ENV_SDFGI_Y_SCALE_50_PERCENT => 0,
      ENV_SDFGI_Y_SCALE_75_PERCENT => 1,
      ENV_SDFGI_Y_SCALE_100_PERCENT => 2);
   for EnvironmentSDFGIYScale'Size use 64;

   type EnvironmentSDFGIRayCount is
      --  Throw 4 rays per frame when converging SDFGI. This has the lowest GPU requirements, but creates the
      --  most noisy result.
     (ENV_SDFGI_RAY_COUNT_4,
      --  Throw 8 rays per frame when converging SDFGI.
      ENV_SDFGI_RAY_COUNT_8,
      --  Throw 16 rays per frame when converging SDFGI.
      ENV_SDFGI_RAY_COUNT_16,
      --  Throw 32 rays per frame when converging SDFGI.
      ENV_SDFGI_RAY_COUNT_32,
      --  Throw 64 rays per frame when converging SDFGI.
      ENV_SDFGI_RAY_COUNT_64,
      --  Throw 96 rays per frame when converging SDFGI. This has high GPU requirements.
      ENV_SDFGI_RAY_COUNT_96,
      --  Throw 128 rays per frame when converging SDFGI. This has very high GPU requirements, but creates the
      --  least noisy result.
      ENV_SDFGI_RAY_COUNT_128,
      --  Represents the size of the EnvironmentSDFGIRayCount enum.
      ENV_SDFGI_RAY_COUNT_MAX);
   for EnvironmentSDFGIRayCount use
     (ENV_SDFGI_RAY_COUNT_4 => 0,
      ENV_SDFGI_RAY_COUNT_8 => 1,
      ENV_SDFGI_RAY_COUNT_16 => 2,
      ENV_SDFGI_RAY_COUNT_32 => 3,
      ENV_SDFGI_RAY_COUNT_64 => 4,
      ENV_SDFGI_RAY_COUNT_96 => 5,
      ENV_SDFGI_RAY_COUNT_128 => 6,
      ENV_SDFGI_RAY_COUNT_MAX => 7);
   for EnvironmentSDFGIRayCount'Size use 64;

   type EnvironmentSDFGIFramesToConverge is
      --  Converge SDFGI over 5 frames. This is the most responsive, but creates the most noisy result with a
      --  given ray count.
     (ENV_SDFGI_CONVERGE_IN_5_FRAMES,
      --  Configure SDFGI to fully converge over 10 frames.
      ENV_SDFGI_CONVERGE_IN_10_FRAMES,
      --  Configure SDFGI to fully converge over 15 frames.
      ENV_SDFGI_CONVERGE_IN_15_FRAMES,
      --  Configure SDFGI to fully converge over 20 frames.
      ENV_SDFGI_CONVERGE_IN_20_FRAMES,
      --  Configure SDFGI to fully converge over 25 frames.
      ENV_SDFGI_CONVERGE_IN_25_FRAMES,
      --  Configure SDFGI to fully converge over 30 frames. This is the least responsive, but creates the
      --  least noisy result with a given ray count.
      ENV_SDFGI_CONVERGE_IN_30_FRAMES,
      --  Represents the size of the EnvironmentSDFGIFramesToConverge enum.
      ENV_SDFGI_CONVERGE_MAX);
   for EnvironmentSDFGIFramesToConverge use
     (ENV_SDFGI_CONVERGE_IN_5_FRAMES => 0,
      ENV_SDFGI_CONVERGE_IN_10_FRAMES => 1,
      ENV_SDFGI_CONVERGE_IN_15_FRAMES => 2,
      ENV_SDFGI_CONVERGE_IN_20_FRAMES => 3,
      ENV_SDFGI_CONVERGE_IN_25_FRAMES => 4,
      ENV_SDFGI_CONVERGE_IN_30_FRAMES => 5,
      ENV_SDFGI_CONVERGE_MAX => 6);
   for EnvironmentSDFGIFramesToConverge'Size use 64;

   type EnvironmentSDFGIFramesToUpdateLight is
      --  Update indirect light from dynamic lights in SDFGI over 1 frame. This is the most responsive, but
      --  has the highest GPU requirements.
     (ENV_SDFGI_UPDATE_LIGHT_IN_1_FRAME,
      --  Update indirect light from dynamic lights in SDFGI over 2 frames.
      ENV_SDFGI_UPDATE_LIGHT_IN_2_FRAMES,
      --  Update indirect light from dynamic lights in SDFGI over 4 frames.
      ENV_SDFGI_UPDATE_LIGHT_IN_4_FRAMES,
      --  Update indirect light from dynamic lights in SDFGI over 8 frames.
      ENV_SDFGI_UPDATE_LIGHT_IN_8_FRAMES,
      --  Update indirect light from dynamic lights in SDFGI over 16 frames. This is the least responsive, but
      --  has the lowest GPU requirements.
      ENV_SDFGI_UPDATE_LIGHT_IN_16_FRAMES,
      --  Represents the size of the EnvironmentSDFGIFramesToUpdateLight enum.
      ENV_SDFGI_UPDATE_LIGHT_MAX);
   for EnvironmentSDFGIFramesToUpdateLight use
     (ENV_SDFGI_UPDATE_LIGHT_IN_1_FRAME => 0,
      ENV_SDFGI_UPDATE_LIGHT_IN_2_FRAMES => 1,
      ENV_SDFGI_UPDATE_LIGHT_IN_4_FRAMES => 2,
      ENV_SDFGI_UPDATE_LIGHT_IN_8_FRAMES => 3,
      ENV_SDFGI_UPDATE_LIGHT_IN_16_FRAMES => 4,
      ENV_SDFGI_UPDATE_LIGHT_MAX => 5);
   for EnvironmentSDFGIFramesToUpdateLight'Size use 64;

   type SubSurfaceScatteringQuality is
      --  Disables subsurface scattering entirely, even on materials that have
      --  BaseMaterial3D.subsurf_scatter_enabled set to true. This has the lowest GPU requirements.
     (SUB_SURFACE_SCATTERING_QUALITY_DISABLED,
      --  Low subsurface scattering quality.
      SUB_SURFACE_SCATTERING_QUALITY_LOW,
      --  Medium subsurface scattering quality.
      SUB_SURFACE_SCATTERING_QUALITY_MEDIUM,
      --  High subsurface scattering quality. This has the highest GPU requirements.
      SUB_SURFACE_SCATTERING_QUALITY_HIGH);
   for SubSurfaceScatteringQuality use
     (SUB_SURFACE_SCATTERING_QUALITY_DISABLED => 0,
      SUB_SURFACE_SCATTERING_QUALITY_LOW => 1,
      SUB_SURFACE_SCATTERING_QUALITY_MEDIUM => 2,
      SUB_SURFACE_SCATTERING_QUALITY_HIGH => 3);
   for SubSurfaceScatteringQuality'Size use 64;

   type DOFBokehShape is
      --  Calculate the DOF blur using a box filter. The fastest option, but results in obvious lines in blur
      --  pattern.
     (DOF_BOKEH_BOX,
      --  Calculates DOF blur using a hexagon shaped filter.
      DOF_BOKEH_HEXAGON,
      --  Calculates DOF blur using a circle shaped filter. Best quality and most realistic, but slowest. Use
      --  only for areas where a lot of performance can be dedicated to post-processing (e.g. cutscenes).
      DOF_BOKEH_CIRCLE);
   for DOFBokehShape use
     (DOF_BOKEH_BOX => 0,
      DOF_BOKEH_HEXAGON => 1,
      DOF_BOKEH_CIRCLE => 2);
   for DOFBokehShape'Size use 64;

   type DOFBlurQuality is
      --  Lowest quality DOF blur. This is the fastest setting, but you may be able to see filtering
      --  artifacts.
     (DOF_BLUR_QUALITY_VERY_LOW,
      --  Low quality DOF blur.
      DOF_BLUR_QUALITY_LOW,
      --  Medium quality DOF blur.
      DOF_BLUR_QUALITY_MEDIUM,
      --  Highest quality DOF blur. Results in the smoothest looking blur by taking the most samples, but is
      --  also significantly slower.
      DOF_BLUR_QUALITY_HIGH);
   for DOFBlurQuality use
     (DOF_BLUR_QUALITY_VERY_LOW => 0,
      DOF_BLUR_QUALITY_LOW => 1,
      DOF_BLUR_QUALITY_MEDIUM => 2,
      DOF_BLUR_QUALITY_HIGH => 3);
   for DOFBlurQuality'Size use 64;

   type InstanceType is
      --  The instance does not have a type.
     (INSTANCE_NONE,
      --  The instance is a mesh.
      INSTANCE_MESH,
      --  The instance is a multimesh.
      INSTANCE_MULTIMESH,
      --  The instance is a particle emitter.
      INSTANCE_PARTICLES,
      --  The instance is a GPUParticles collision shape.
      INSTANCE_PARTICLES_COLLISION,
      --  The instance is a light.
      INSTANCE_LIGHT,
      --  The instance is a reflection probe.
      INSTANCE_REFLECTION_PROBE,
      --  The instance is a decal.
      INSTANCE_DECAL,
      --  The instance is a VoxelGI.
      INSTANCE_VOXEL_GI,
      --  The instance is a lightmap.
      INSTANCE_LIGHTMAP,
      --  The instance is an occlusion culling occluder.
      INSTANCE_OCCLUDER,
      --  The instance is a visible on-screen notifier.
      INSTANCE_VISIBLITY_NOTIFIER,
      --  The instance is a fog volume.
      INSTANCE_FOG_VOLUME,
      --  Represents the size of the InstanceType enum.
      INSTANCE_MAX,
      --  A combination of the flags of geometry instances (mesh, multimesh, immediate and particles).
      INSTANCE_GEOMETRY_MASK);
   for InstanceType use
     (INSTANCE_NONE => 0,
      INSTANCE_MESH => 1,
      INSTANCE_MULTIMESH => 2,
      INSTANCE_PARTICLES => 3,
      INSTANCE_PARTICLES_COLLISION => 4,
      INSTANCE_LIGHT => 5,
      INSTANCE_REFLECTION_PROBE => 6,
      INSTANCE_DECAL => 7,
      INSTANCE_VOXEL_GI => 8,
      INSTANCE_LIGHTMAP => 9,
      INSTANCE_OCCLUDER => 10,
      INSTANCE_VISIBLITY_NOTIFIER => 11,
      INSTANCE_FOG_VOLUME => 12,
      INSTANCE_MAX => 13,
      INSTANCE_GEOMETRY_MASK => 14);
   for InstanceType'Size use 64;

   type InstanceFlags is
      --  Allows the instance to be used in baked lighting.
     (INSTANCE_FLAG_USE_BAKED_LIGHT,
      --  Allows the instance to be used with dynamic global illumination.
      INSTANCE_FLAG_USE_DYNAMIC_GI,
      --  When set, manually requests to draw geometry on next frame.
      INSTANCE_FLAG_DRAW_NEXT_FRAME_IF_VISIBLE,
      --  Always draw, even if the instance would be culled by occlusion culling. Does not affect view frustum
      --  culling.
      INSTANCE_FLAG_IGNORE_OCCLUSION_CULLING,
      --  Represents the size of the InstanceFlags enum.
      INSTANCE_FLAG_MAX);
   for InstanceFlags use
     (INSTANCE_FLAG_USE_BAKED_LIGHT => 0,
      INSTANCE_FLAG_USE_DYNAMIC_GI => 1,
      INSTANCE_FLAG_DRAW_NEXT_FRAME_IF_VISIBLE => 2,
      INSTANCE_FLAG_IGNORE_OCCLUSION_CULLING => 3,
      INSTANCE_FLAG_MAX => 4);
   for InstanceFlags'Size use 64;

   type ShadowCastingSetting is
      --  Disable shadows from this instance.
     (SHADOW_CASTING_SETTING_OFF,
      --  Cast shadows from this instance.
      SHADOW_CASTING_SETTING_ON,
      --  Disable backface culling when rendering the shadow of the object. This is slightly slower but may
      --  result in more correct shadows.
      SHADOW_CASTING_SETTING_DOUBLE_SIDED,
      --  Only render the shadows from the object. The object itself will not be drawn.
      SHADOW_CASTING_SETTING_SHADOWS_ONLY);
   for ShadowCastingSetting use
     (SHADOW_CASTING_SETTING_OFF => 0,
      SHADOW_CASTING_SETTING_ON => 1,
      SHADOW_CASTING_SETTING_DOUBLE_SIDED => 2,
      SHADOW_CASTING_SETTING_SHADOWS_ONLY => 3);
   for ShadowCastingSetting'Size use 64;

   type VisibilityRangeFadeMode is
      --  Disable visibility range fading for the given instance.
     (VISIBILITY_RANGE_FADE_DISABLED,
      --  Fade-out the given instance when it approaches its visibility range limits.
      VISIBILITY_RANGE_FADE_SELF,
      --  Fade-in the given instance's dependencies when reaching its visibility range limits.
      VISIBILITY_RANGE_FADE_DEPENDENCIES);
   for VisibilityRangeFadeMode use
     (VISIBILITY_RANGE_FADE_DISABLED => 0,
      VISIBILITY_RANGE_FADE_SELF => 1,
      VISIBILITY_RANGE_FADE_DEPENDENCIES => 2);
   for VisibilityRangeFadeMode'Size use 64;

   type BakeChannels is
      --  Index of Image in array of Images returned by Bake_Render_Uv_2. Image uses Image.FORMAT_RGBA8 and
      --  contains albedo color in the .rgb channels and alpha in the .a channel.
     (BAKE_CHANNEL_ALBEDO_ALPHA,
      --  Index of Image in array of Images returned by Bake_Render_Uv_2. Image uses Image.FORMAT_RGBA8 and
      --  contains the per-pixel normal of the object in the .rgb channels and nothing in the .a channel. The
      --  per-pixel normal is encoded as normal * 0.5 + 0.5.
      BAKE_CHANNEL_NORMAL,
      --  Index of Image in array of Images returned by Bake_Render_Uv_2. Image uses Image.FORMAT_RGBA8 and
      --  contains ambient occlusion (from material and decals only) in the .r channel, roughness in the .g
      --  channel, metallic in the .b channel and sub surface scattering amount in the .a channel.
      BAKE_CHANNEL_ORM,
      --  Index of Image in array of Images returned by Bake_Render_Uv_2. Image uses Image.FORMAT_RGBAH and
      --  contains emission color in the .rgb channels and nothing in the .a channel.
      BAKE_CHANNEL_EMISSION);
   for BakeChannels use
     (BAKE_CHANNEL_ALBEDO_ALPHA => 0,
      BAKE_CHANNEL_NORMAL => 1,
      BAKE_CHANNEL_ORM => 2,
      BAKE_CHANNEL_EMISSION => 3);
   for BakeChannels'Size use 64;

   type CanvasTextureChannel is
      --  Diffuse canvas texture (CanvasTexture.diffuse_texture).
     (CANVAS_TEXTURE_CHANNEL_DIFFUSE,
      --  Normal map canvas texture (CanvasTexture.normal_texture).
      CANVAS_TEXTURE_CHANNEL_NORMAL,
      --  Specular map canvas texture (CanvasTexture.specular_texture).
      CANVAS_TEXTURE_CHANNEL_SPECULAR);
   for CanvasTextureChannel use
     (CANVAS_TEXTURE_CHANNEL_DIFFUSE => 0,
      CANVAS_TEXTURE_CHANNEL_NORMAL => 1,
      CANVAS_TEXTURE_CHANNEL_SPECULAR => 2);
   for CanvasTextureChannel'Size use 64;

   type NinePatchAxisMode is
      --  The nine patch gets stretched where needed.
     (NINE_PATCH_STRETCH,
      --  The nine patch gets filled with tiles where needed.
      NINE_PATCH_TILE,
      --  The nine patch gets filled with tiles where needed and stretches them a bit if needed.
      NINE_PATCH_TILE_FIT);
   for NinePatchAxisMode use
     (NINE_PATCH_STRETCH => 0,
      NINE_PATCH_TILE => 1,
      NINE_PATCH_TILE_FIT => 2);
   for NinePatchAxisMode'Size use 64;

   type CanvasItemTextureFilter is
      --  Uses the default filter mode for this Viewport.
     (CANVAS_ITEM_TEXTURE_FILTER_DEFAULT,
      --  The texture filter reads from the nearest pixel only. This makes the texture look pixelated from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST,
      --  The texture filter blends between the nearest 4 pixels. This makes the texture look smooth from up
      --  close, and grainy from a distance (due to mipmaps not being sampled).
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR,
      --  The texture filter reads from the nearest pixel and blends between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look pixelated from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS,
      --  The texture filter blends between the nearest 4 pixels and between the nearest 2 mipmaps (or uses
      --  the nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter
      --  is true). This makes the texture look smooth from up close, and smooth from a distance.
      --  Use this for non-pixel art textures that may be viewed at a low scale (e.g. due to Camera2D zoom or
      --  sprite scaling), as mipmaps are important to smooth out pixels that are smaller than on-screen
      --  pixels.
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS,
      --  The texture filter reads from the nearest pixel and blends between 2 mipmaps (or uses the nearest
      --  mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is true)
      --  based on the angle between the surface and the camera view. This makes the texture look pixelated
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects.
      --  CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS is usually more appropriate in this case.
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC,
      --  The texture filter blends between the nearest 4 pixels and blends between 2 mipmaps (or uses the
      --  nearest mipmap if ProjectSettings.rendering/textures/default_filters/use_nearest_mipmap_filter is
      --  true) based on the angle between the surface and the camera view. This makes the texture look smooth
      --  from up close, and smooth from a distance. Anisotropic filtering improves texture quality on
      --  surfaces that are almost in line with the camera, but is slightly slower. The anisotropic filtering
      --  level can be changed by adjusting
      --  ProjectSettings.rendering/textures/default_filters/anisotropic_filtering_level.
      --  Note: This texture filter is rarely useful in 2D projects.
      --  CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS is usually more appropriate in this case.
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC,
      --  Max value for CanvasItemTextureFilter enum.
      CANVAS_ITEM_TEXTURE_FILTER_MAX);
   for CanvasItemTextureFilter use
     (CANVAS_ITEM_TEXTURE_FILTER_DEFAULT => 0,
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST => 1,
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR => 2,
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS => 3,
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS => 4,
      CANVAS_ITEM_TEXTURE_FILTER_NEAREST_WITH_MIPMAPS_ANISOTROPIC => 5,
      CANVAS_ITEM_TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC => 6,
      CANVAS_ITEM_TEXTURE_FILTER_MAX => 7);
   for CanvasItemTextureFilter'Size use 64;

   type CanvasItemTextureRepeat is
      --  Uses the default repeat mode for this Viewport.
     (CANVAS_ITEM_TEXTURE_REPEAT_DEFAULT,
      --  Disables textures repeating. Instead, when reading UVs outside the 0-1 range, the value will be
      --  clamped to the edge of the texture, resulting in a stretched out look at the borders of the texture.
      CANVAS_ITEM_TEXTURE_REPEAT_DISABLED,
      --  Enables the texture to repeat when UV coordinates are outside the 0-1 range. If using one of the
      --  linear filtering modes, this can result in artifacts at the edges of a texture when the sampler
      --  filters across the edges of the texture.
      CANVAS_ITEM_TEXTURE_REPEAT_ENABLED,
      --  Flip the texture when repeating so that the edge lines up instead of abruptly changing.
      CANVAS_ITEM_TEXTURE_REPEAT_MIRROR,
      --  Max value for CanvasItemTextureRepeat enum.
      CANVAS_ITEM_TEXTURE_REPEAT_MAX);
   for CanvasItemTextureRepeat use
     (CANVAS_ITEM_TEXTURE_REPEAT_DEFAULT => 0,
      CANVAS_ITEM_TEXTURE_REPEAT_DISABLED => 1,
      CANVAS_ITEM_TEXTURE_REPEAT_ENABLED => 2,
      CANVAS_ITEM_TEXTURE_REPEAT_MIRROR => 3,
      CANVAS_ITEM_TEXTURE_REPEAT_MAX => 4);
   for CanvasItemTextureRepeat'Size use 64;

   type CanvasGroupMode is
      --  Child draws over parent and is not clipped.
     (CANVAS_GROUP_MODE_DISABLED,
      --  Parent is used for the purposes of clipping only. Child is clipped to the parent's visible area,
      --  parent is not drawn.
      CANVAS_GROUP_MODE_CLIP_ONLY,
      --  Parent is used for clipping child, but parent is also drawn underneath child as normal before
      --  clipping child to its visible area.
      CANVAS_GROUP_MODE_CLIP_AND_DRAW,
      CANVAS_GROUP_MODE_TRANSPARENT);
   for CanvasGroupMode use
     (CANVAS_GROUP_MODE_DISABLED => 0,
      CANVAS_GROUP_MODE_CLIP_ONLY => 1,
      CANVAS_GROUP_MODE_CLIP_AND_DRAW => 2,
      CANVAS_GROUP_MODE_TRANSPARENT => 3);
   for CanvasGroupMode'Size use 64;

   type CanvasLightMode is
      --  2D point light (see PointLight2D).
     (CANVAS_LIGHT_MODE_POINT,
      --  2D directional (sun/moon) light (see DirectionalLight2D).
      CANVAS_LIGHT_MODE_DIRECTIONAL);
   for CanvasLightMode use
     (CANVAS_LIGHT_MODE_POINT => 0,
      CANVAS_LIGHT_MODE_DIRECTIONAL => 1);
   for CanvasLightMode'Size use 64;

   type CanvasLightBlendMode is
      --  Adds light color additive to the canvas.
     (CANVAS_LIGHT_BLEND_MODE_ADD,
      --  Adds light color subtractive to the canvas.
      CANVAS_LIGHT_BLEND_MODE_SUB,
      --  The light adds color depending on transparency.
      CANVAS_LIGHT_BLEND_MODE_MIX);
   for CanvasLightBlendMode use
     (CANVAS_LIGHT_BLEND_MODE_ADD => 0,
      CANVAS_LIGHT_BLEND_MODE_SUB => 1,
      CANVAS_LIGHT_BLEND_MODE_MIX => 2);
   for CanvasLightBlendMode'Size use 64;

   type CanvasLightShadowFilter is
      --  Do not apply a filter to canvas light shadows.
     (CANVAS_LIGHT_FILTER_NONE,
      --  Use PCF5 filtering to filter canvas light shadows.
      CANVAS_LIGHT_FILTER_PCF5,
      --  Use PCF13 filtering to filter canvas light shadows.
      CANVAS_LIGHT_FILTER_PCF13,
      --  Max value of the CanvasLightShadowFilter enum.
      CANVAS_LIGHT_FILTER_MAX);
   for CanvasLightShadowFilter use
     (CANVAS_LIGHT_FILTER_NONE => 0,
      CANVAS_LIGHT_FILTER_PCF5 => 1,
      CANVAS_LIGHT_FILTER_PCF13 => 2,
      CANVAS_LIGHT_FILTER_MAX => 3);
   for CanvasLightShadowFilter'Size use 64;

   type CanvasOccluderPolygonCullMode is
      --  Culling of the canvas occluder is disabled.
     (CANVAS_OCCLUDER_POLYGON_CULL_DISABLED,
      --  Culling of the canvas occluder is clockwise.
      CANVAS_OCCLUDER_POLYGON_CULL_CLOCKWISE,
      --  Culling of the canvas occluder is counterclockwise.
      CANVAS_OCCLUDER_POLYGON_CULL_COUNTER_CLOCKWISE);
   for CanvasOccluderPolygonCullMode use
     (CANVAS_OCCLUDER_POLYGON_CULL_DISABLED => 0,
      CANVAS_OCCLUDER_POLYGON_CULL_CLOCKWISE => 1,
      CANVAS_OCCLUDER_POLYGON_CULL_COUNTER_CLOCKWISE => 2);
   for CanvasOccluderPolygonCullMode'Size use 64;

   type GlobalShaderParameterType is
      --  Boolean global shader parameter (global uniform bool ...).
     (GLOBAL_VAR_TYPE_BOOL,
      --  2-dimensional boolean vector global shader parameter (global uniform bvec2 ...).
      GLOBAL_VAR_TYPE_BVEC2,
      --  3-dimensional boolean vector global shader parameter (global uniform bvec3 ...).
      GLOBAL_VAR_TYPE_BVEC3,
      --  4-dimensional boolean vector global shader parameter (global uniform bvec4 ...).
      GLOBAL_VAR_TYPE_BVEC4,
      --  Integer global shader parameter (global uniform int ...).
      GLOBAL_VAR_TYPE_INT,
      --  2-dimensional integer vector global shader parameter (global uniform ivec2 ...).
      GLOBAL_VAR_TYPE_IVEC2,
      --  3-dimensional integer vector global shader parameter (global uniform ivec3 ...).
      GLOBAL_VAR_TYPE_IVEC3,
      --  4-dimensional integer vector global shader parameter (global uniform ivec4 ...).
      GLOBAL_VAR_TYPE_IVEC4,
      --  2-dimensional integer rectangle global shader parameter (global uniform ivec4 ...). Equivalent to
      --  GLOBAL_VAR_TYPE_IVEC4 in shader code, but exposed as a Rect2i in the editor UI.
      GLOBAL_VAR_TYPE_RECT2I,
      --  Unsigned integer global shader parameter (global uniform uint ...).
      GLOBAL_VAR_TYPE_UINT,
      --  2-dimensional unsigned integer vector global shader parameter (global uniform uvec2 ...).
      GLOBAL_VAR_TYPE_UVEC2,
      --  3-dimensional unsigned integer vector global shader parameter (global uniform uvec3 ...).
      GLOBAL_VAR_TYPE_UVEC3,
      --  4-dimensional unsigned integer vector global shader parameter (global uniform uvec4 ...).
      GLOBAL_VAR_TYPE_UVEC4,
      --  Single-precision floating-point global shader parameter (global uniform float ...).
      GLOBAL_VAR_TYPE_FLOAT,
      --  2-dimensional floating-point vector global shader parameter (global uniform vec2 ...).
      GLOBAL_VAR_TYPE_VEC2,
      --  3-dimensional floating-point vector global shader parameter (global uniform vec3 ...).
      GLOBAL_VAR_TYPE_VEC3,
      --  4-dimensional floating-point vector global shader parameter (global uniform vec4 ...).
      GLOBAL_VAR_TYPE_VEC4,
      --  Color global shader parameter (global uniform vec4 ...). Equivalent to GLOBAL_VAR_TYPE_VEC4 in
      --  shader code, but exposed as a Color in the editor UI.
      GLOBAL_VAR_TYPE_COLOR,
      --  2-dimensional floating-point rectangle global shader parameter (global uniform vec4 ...). Equivalent
      --  to GLOBAL_VAR_TYPE_VEC4 in shader code, but exposed as a Rect2 in the editor UI.
      GLOBAL_VAR_TYPE_RECT2,
      --  2x2 matrix global shader parameter (global uniform mat2 ...). Exposed as a PackedInt32Array in the
      --  editor UI.
      GLOBAL_VAR_TYPE_MAT2,
      --  3x3 matrix global shader parameter (global uniform mat3 ...). Exposed as a Basis in the editor UI.
      GLOBAL_VAR_TYPE_MAT3,
      --  4x4 matrix global shader parameter (global uniform mat4 ...). Exposed as a Projection in the editor
      --  UI.
      GLOBAL_VAR_TYPE_MAT4,
      --  2-dimensional transform global shader parameter (global uniform mat2x3 ...). Exposed as a
      --  Transform2D in the editor UI.
      GLOBAL_VAR_TYPE_TRANSFORM_2D,
      --  3-dimensional transform global shader parameter (global uniform mat3x4 ...). Exposed as a
      --  Transform3D in the editor UI.
      GLOBAL_VAR_TYPE_TRANSFORM,
      --  2D sampler global shader parameter (global uniform sampler2D ...). Exposed as a Texture2D in the
      --  editor UI.
      GLOBAL_VAR_TYPE_SAMPLER2D,
      --  2D sampler array global shader parameter (global uniform sampler2DArray ...). Exposed as a
      --  Texture2DArray in the editor UI.
      GLOBAL_VAR_TYPE_SAMPLER2DARRAY,
      --  3D sampler global shader parameter (global uniform sampler3D ...). Exposed as a Texture3D in the
      --  editor UI.
      GLOBAL_VAR_TYPE_SAMPLER3D,
      --  Cubemap sampler global shader parameter (global uniform samplerCube ...). Exposed as a Cubemap in
      --  the editor UI.
      GLOBAL_VAR_TYPE_SAMPLERCUBE,
      --  External sampler global shader parameter (global uniform samplerExternalOES ...). Exposed as an
      --  ExternalTexture in the editor UI.
      GLOBAL_VAR_TYPE_SAMPLEREXT,
      --  Represents the size of the GlobalShaderParameterType enum.
      GLOBAL_VAR_TYPE_MAX);
   for GlobalShaderParameterType use
     (GLOBAL_VAR_TYPE_BOOL => 0,
      GLOBAL_VAR_TYPE_BVEC2 => 1,
      GLOBAL_VAR_TYPE_BVEC3 => 2,
      GLOBAL_VAR_TYPE_BVEC4 => 3,
      GLOBAL_VAR_TYPE_INT => 4,
      GLOBAL_VAR_TYPE_IVEC2 => 5,
      GLOBAL_VAR_TYPE_IVEC3 => 6,
      GLOBAL_VAR_TYPE_IVEC4 => 7,
      GLOBAL_VAR_TYPE_RECT2I => 8,
      GLOBAL_VAR_TYPE_UINT => 9,
      GLOBAL_VAR_TYPE_UVEC2 => 10,
      GLOBAL_VAR_TYPE_UVEC3 => 11,
      GLOBAL_VAR_TYPE_UVEC4 => 12,
      GLOBAL_VAR_TYPE_FLOAT => 13,
      GLOBAL_VAR_TYPE_VEC2 => 14,
      GLOBAL_VAR_TYPE_VEC3 => 15,
      GLOBAL_VAR_TYPE_VEC4 => 16,
      GLOBAL_VAR_TYPE_COLOR => 17,
      GLOBAL_VAR_TYPE_RECT2 => 18,
      GLOBAL_VAR_TYPE_MAT2 => 19,
      GLOBAL_VAR_TYPE_MAT3 => 20,
      GLOBAL_VAR_TYPE_MAT4 => 21,
      GLOBAL_VAR_TYPE_TRANSFORM_2D => 22,
      GLOBAL_VAR_TYPE_TRANSFORM => 23,
      GLOBAL_VAR_TYPE_SAMPLER2D => 24,
      GLOBAL_VAR_TYPE_SAMPLER2DARRAY => 25,
      GLOBAL_VAR_TYPE_SAMPLER3D => 26,
      GLOBAL_VAR_TYPE_SAMPLERCUBE => 27,
      GLOBAL_VAR_TYPE_SAMPLEREXT => 28,
      GLOBAL_VAR_TYPE_MAX => 29);
   for GlobalShaderParameterType'Size use 64;

   type RenderingInfo is
      --  Number of objects rendered in the current 3D scene. This varies depending on camera position and
      --  rotation.
     (RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME,
      --  Number of points, lines, or triangles rendered in the current 3D scene. This varies depending on
      --  camera position and rotation.
      RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME,
      --  Number of draw calls performed to render in the current 3D scene. This varies depending on camera
      --  position and rotation.
      RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME,
      --  Texture memory used (in bytes).
      RENDERING_INFO_TEXTURE_MEM_USED,
      --  Buffer memory used (in bytes). This includes vertex data, uniform buffers, and many miscellaneous
      --  buffer types used internally.
      RENDERING_INFO_BUFFER_MEM_USED,
      --  Video memory used (in bytes). When using the Forward+ or Mobile renderers, this is always greater
      --  than the sum of RENDERING_INFO_TEXTURE_MEM_USED and RENDERING_INFO_BUFFER_MEM_USED, since there is
      --  miscellaneous data not accounted for by those two metrics. When using the Compatibility renderer,
      --  this is equal to the sum of RENDERING_INFO_TEXTURE_MEM_USED and RENDERING_INFO_BUFFER_MEM_USED.
      RENDERING_INFO_VIDEO_MEM_USED,
      --  Number of pipeline compilations that were triggered by the 2D canvas renderer.
      RENDERING_INFO_PIPELINE_COMPILATIONS_CANVAS,
      --  Number of pipeline compilations that were triggered by loading meshes. These compilations will show
      --  up as longer loading times the first time a user runs the game and the pipeline is required.
      RENDERING_INFO_PIPELINE_COMPILATIONS_MESH,
      --  Number of pipeline compilations that were triggered by building the surface cache before rendering
      --  the scene. These compilations will show up as a stutter when loading a scene the first time a user
      --  runs the game and the pipeline is required.
      RENDERING_INFO_PIPELINE_COMPILATIONS_SURFACE,
      --  Number of pipeline compilations that were triggered while drawing the scene. These compilations will
      --  show up as stutters during gameplay the first time a user runs the game and the pipeline is
      --  required.
      RENDERING_INFO_PIPELINE_COMPILATIONS_DRAW,
      --  Number of pipeline compilations that were triggered to optimize the current scene. These
      --  compilations are done in the background and should not cause any stutters whatsoever.
      RENDERING_INFO_PIPELINE_COMPILATIONS_SPECIALIZATION);
   for RenderingInfo use
     (RENDERING_INFO_TOTAL_OBJECTS_IN_FRAME => 0,
      RENDERING_INFO_TOTAL_PRIMITIVES_IN_FRAME => 1,
      RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME => 2,
      RENDERING_INFO_TEXTURE_MEM_USED => 3,
      RENDERING_INFO_BUFFER_MEM_USED => 4,
      RENDERING_INFO_VIDEO_MEM_USED => 5,
      RENDERING_INFO_PIPELINE_COMPILATIONS_CANVAS => 6,
      RENDERING_INFO_PIPELINE_COMPILATIONS_MESH => 7,
      RENDERING_INFO_PIPELINE_COMPILATIONS_SURFACE => 8,
      RENDERING_INFO_PIPELINE_COMPILATIONS_DRAW => 9,
      RENDERING_INFO_PIPELINE_COMPILATIONS_SPECIALIZATION => 10);
   for RenderingInfo'Size use 64;

   type PipelineSource is
      --  Pipeline compilation that was triggered by the 2D canvas renderer.
     (PIPELINE_SOURCE_CANVAS,
      --  Pipeline compilation that was triggered by loading a mesh.
      PIPELINE_SOURCE_MESH,
      --  Pipeline compilation that was triggered by building the surface cache before rendering the scene.
      PIPELINE_SOURCE_SURFACE,
      --  Pipeline compilation that was triggered while drawing the scene.
      PIPELINE_SOURCE_DRAW,
      --  Pipeline compilation that was triggered to optimize the current scene.
      PIPELINE_SOURCE_SPECIALIZATION,
      --  Represents the size of the PipelineSource enum.
      PIPELINE_SOURCE_MAX);
   for PipelineSource use
     (PIPELINE_SOURCE_CANVAS => 0,
      PIPELINE_SOURCE_MESH => 1,
      PIPELINE_SOURCE_SURFACE => 2,
      PIPELINE_SOURCE_DRAW => 3,
      PIPELINE_SOURCE_SPECIALIZATION => 4,
      PIPELINE_SOURCE_MAX => 5);
   for PipelineSource'Size use 64;

   type SplashStretchMode is
      --  No stretching is applied.
     (SPLASH_STRETCH_MODE_DISABLED,
      --  Stretches image to fullscreen while preserving aspect ratio.
      SPLASH_STRETCH_MODE_KEEP,
      --  Stretches the height of the image based on the width of the screen.
      SPLASH_STRETCH_MODE_KEEP_WIDTH,
      --  Stretches the width of the image based on the height of the screen.
      SPLASH_STRETCH_MODE_KEEP_HEIGHT,
      --  Stretches the image to cover the entire screen while preserving aspect ratio.
      SPLASH_STRETCH_MODE_COVER,
      --  Stretches the image to cover the entire screen but doesn't preserve aspect ratio.
      SPLASH_STRETCH_MODE_IGNORE);
   for SplashStretchMode use
     (SPLASH_STRETCH_MODE_DISABLED => 0,
      SPLASH_STRETCH_MODE_KEEP => 1,
      SPLASH_STRETCH_MODE_KEEP_WIDTH => 2,
      SPLASH_STRETCH_MODE_KEEP_HEIGHT => 3,
      SPLASH_STRETCH_MODE_COVER => 4,
      SPLASH_STRETCH_MODE_IGNORE => 5);
   for SplashStretchMode'Size use 64;

   type Features is
     (FEATURE_SHADERS,
      FEATURE_MULTITHREADED);
   for Features use
     (FEATURE_SHADERS => 0,
      FEATURE_MULTITHREADED => 1);
   for Features'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return RenderingServer;

   --  Creates a 2-dimensional texture and adds it to the RenderingServer. It can be accessed with the RID that
   --  is returned. This RID will be used in all texture_2d_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is Texture2D.
   --  Note: Not to be confused with RenderingDevice.Texture_Create, which creates the graphics API's own texture
   --  type as opposed to the Godot-specific Texture2D resource.
   function Texture_2d_Create
     (Self        : Godot.RenderingServer.RenderingServer;
      Image_Value : Godot.Image.Image'Class) return Godot.RID;

   --  Creates a 2-dimensional layered texture and adds it to the RenderingServer. It can be accessed with the
   --  RID that is returned. This RID will be used in all texture_2d_layered_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is TextureLayered.
   --  Godot types: Layers is Array[Image].
   function Texture_2d_Layered_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Layers       : Godot.GArray;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID;

   --  Note: The equivalent resource is Texture3D.
   --  Godot types: Data is Array[Image].
   function Texture_3d_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Mipmaps      : Boolean;
      Data         : Godot.GArray) return Godot.RID;

   --  This method does nothing and always returns an invalid RID.
   function Texture_Proxy_Create (Self : Godot.RenderingServer.RenderingServer; Base : Godot.RID) return Godot.RID;

   --  Creates a texture based on a native handle that was created outside of Godot's renderer.
   --  Note: If using only the rendering device renderer, it's recommend to use
   --  RenderingDevice.Texture_Create_From_Extension together with RenderingServer.Texture_Rd_Create, rather than
   --  this method. This way, the texture's format and usage can be controlled more effectively.
   function Texture_Create_From_Native_Handle
     (Self          : Godot.RenderingServer.RenderingServer;
      Type_Value    : Godot.RenderingServer.TextureType;
      Format_Value  : Godot.Image.Format;
      Native_Handle : Interfaces.Unsigned_64;
      Width         : Integer;
      Height        : Integer;
      Depth         : Integer;
      Layers        : Integer := 1;
      Layered_Type  : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID;

   --  Creates a 2-dimensional texture and adds it to the RenderingServer. It can be accessed with the RID that
   --  is returned. This RID will be used in all texture_drawable* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is DrawableTexture2D.
   function Texture_Drawable_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Width        : Integer;
      Height       : Integer;
      Format       : Godot.RenderingServer.TextureDrawableFormat;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      With_Mipmaps : Boolean := False) return Godot.RID;

   --  Updates the texture specified by the Texture RID with the data in Image. A Layer must also be specified,
   --  which should be 0 when updating a single-layer texture (Texture2D).
   --  Note: The Image must have the same width, height and format as the current Texture data. Otherwise, an
   --  error will be printed and the original texture won't be modified. If you need to use different width,
   --  height or format, use Texture_Replace instead.
   procedure Texture_2d_Update
     (Self        : Godot.RenderingServer.RenderingServer;
      Texture     : Godot.RID;
      Image_Value : Godot.Image.Image'Class;
      Layer       : Integer);

   --  Updates the texture specified by the Texture RID's data with the data in Data. All the texture's layers
   --  must be replaced at once.
   --  Note: The Texture must have the same width, height, depth and format as the current texture data.
   --  Otherwise, an error will be printed and the original texture won't be modified. If you need to use
   --  different width, height, depth or format, use Texture_Replace instead.
   --  Godot types: Data is Array[Image].
   procedure Texture_3d_Update
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Data    : Godot.GArray);

   --  This method does nothing.
   procedure Texture_Proxy_Update
     (Self     : Godot.RenderingServer.RenderingServer;
      Texture  : Godot.RID;
      Proxy_To : Godot.RID);

   --  Draws to Rect on up to 4 given Drawable Textures, using a TextureBlit Shader from Material. Modulate and
   --  up to 4 Source_Textures are uniforms for the Shader to process with. To_Mipmap can specify to perform this
   --  draw to a lower mipmap level.
   --  Note: All Textures must be the same size and format.
   --  Godot types: Textures is Array[RID]; Source_Textures is Array[RID].
   procedure Texture_Drawable_Blit_Rect
     (Self            : Godot.RenderingServer.RenderingServer;
      Textures        : Godot.GArray;
      Rect            : Godot.Rect2i;
      Material        : Godot.RID;
      Modulate        : Godot.Color;
      Source_Textures : Godot.GArray;
      To_Mipmap       : Integer := 0);

   --  Creates a placeholder for a 2-dimensional layered texture and adds it to the RenderingServer. It can be
   --  accessed with the RID that is returned. This RID will be used in all texture_2d_layered_* RenderingServer
   --  functions, although it does nothing when used. See also Texture_2d_Layered_Placeholder_Create.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is PlaceholderTexture2D.
   function Texture_2d_Placeholder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Creates a placeholder for a 2-dimensional layered texture and adds it to the RenderingServer. It can be
   --  accessed with the RID that is returned. This RID will be used in all texture_2d_layered_* RenderingServer
   --  functions, although it does nothing when used. See also Texture_2d_Placeholder_Create.
   --  Note: The equivalent resource is PlaceholderTextureLayered.
   function Texture_2d_Layered_Placeholder_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID;

   --  Creates a placeholder for a 3-dimensional texture and adds it to the RenderingServer. It can be accessed
   --  with the RID that is returned. This RID will be used in all texture_3d_* RenderingServer functions,
   --  although it does nothing when used.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is PlaceholderTexture3D.
   function Texture_3d_Placeholder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Returns an Image instance from the given Texture RID.
   --  Example: Get the test texture from Get_Test_Texture and apply it to a Sprite2D node:
   --
   --    var texture_rid = RenderingServer.get_test_texture()
   --    var texture = ImageTexture.create_from_image(RenderingServer.texture_2d_get(texture_rid))
   --    $Sprite2D.texture = texture
   function Texture_2d_Get
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID) return Godot.Image.Image'Class;

   --  Returns an Image instance from the given Texture RID and Layer.
   function Texture_2d_Layer_Get
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Layer   : Integer) return Godot.Image.Image'Class;

   --  Returns 3D texture data as an array of Images for the specified texture RID.
   --  Godot types: the result is Array[Image].
   function Texture_3d_Get (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID) return Godot.GArray;

   --  Calculates new MipMaps for the given Drawable Texture.
   procedure Texture_Drawable_Generate_Mipmaps (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID);

   --  Returns a ShaderMaterial with the default texture_blit Shader.
   function Texture_Drawable_Get_Default_Material (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Replaces Texture's texture data by the texture specified by the By_Texture RID, without changing Texture's
   --  RID.
   procedure Texture_Replace
     (Self       : Godot.RenderingServer.RenderingServer;
      Texture    : Godot.RID;
      By_Texture : Godot.RID);

   --  Replaces Texture's texture data by the texture specified by the By_Texture RID, without changing Texture's
   --  RID.
   --  Unlike Texture_Replace, this method automatically patches any uniform sets that reference Texture so they
   --  point to the new underlying resource. This makes it suitable for replacing textures that are already bound
   --  in materials or shaders without invalidating existing draw state. The new texture may have different
   --  dimensions (e.g. for texture streaming mip level changes).
   --  Textures that are not compatible will likely cause rendering errors, so it's recommended to only use this
   --  method on textures that are compatible with each other (e.g. same format and usage flags).
   procedure Texture_Replace_Compatible
     (Self       : Godot.RenderingServer.RenderingServer;
      Texture    : Godot.RID;
      By_Texture : Godot.RID);

   --  Sets the size at which the texture should be displayed in 2D, ignoring its original size. This does not
   --  rescale the texture data itself, only how it is drawn in 2D. Set Width and Height to 0 to disable the size
   --  override.
   procedure Texture_Set_Size_Override
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Width   : Integer;
      Height  : Integer);

   --  Sets the resource path for this texture RID. See also Texture_Get_Path.
   --  Note: This is purely a hint and does not cause the texture to be automatically saved when set to a res://
   --  path.
   procedure Texture_Set_Path
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Path    : Godot.GString);

   --  Returns the resource path (starting with res:// or uid://) for the specified texture RID. Returns an empty
   --  String if the resource is built-in. See also Texture_Set_Path.
   function Texture_Get_Path (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID) return Godot.GString;

   --  Returns the format for the texture.
   function Texture_Get_Format
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID) return Godot.Image.Format;

   --  Sets whether the texture RID should force redrawing when it's visible on screen when
   --  OS.low_processor_usage_mode is true. This is used by AnimatedTexture to force redrawing.
   procedure Texture_Set_Force_Redraw_If_Visible
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Enable  : Boolean);

   --  Creates a new texture object based on a texture created directly on the RenderingDevice. If the texture
   --  contains layers, Layer_Type is used to define the layer type.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The RenderingServer's Free_Rid won't free the underlying Rd_Texture, you will want to free the
   --  Rd_Texture using RenderingDevice.Free_Rid.
   function Texture_Rd_Create
     (Self       : Godot.RenderingServer.RenderingServer;
      Rd_Texture : Godot.RID;
      Layer_Type : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID;

   --  Returns a texture RID that can be used with RenderingDevice.
   --  Srgb should be true when the texture uses nonlinear sRGB encoding and false when the texture uses linear
   --  encoding.
   function Texture_Get_Rd_Texture
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Srgb    : Boolean := False) return Godot.RID;

   --  Returns the internal graphics handle for this texture object. For use when communicating with third-party
   --  APIs mostly with GDExtension.
   --  Srgb should be true when the texture uses nonlinear sRGB encoding and false when the texture uses linear
   --  encoding.
   --  Note: This function returns a uint64_t which internally maps to a GLuint (OpenGL) or VkImage (Vulkan).
   function Texture_Get_Native_Handle
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Srgb    : Boolean := False) return Interfaces.Unsigned_64;

   --  Creates an empty shader and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all shader_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is Shader.
   function Shader_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the shader's source code (which triggers recompilation after being changed).
   procedure Shader_Set_Code
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Code   : Godot.GString);

   --  Sets the path hint for the specified shader. This should generally match the Shader resource's
   --  Resource.resource_path.
   procedure Shader_Set_Path_Hint
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Path   : Godot.GString);

   --  Returns a shader's source code as a string.
   function Shader_Get_Code (Self : Godot.RenderingServer.RenderingServer; Shader : Godot.RID) return Godot.GString;

   --  Returns the parameters of a shader.
   --  Godot types: the result is Array[Dictionary].
   function Get_Shader_Parameter_List
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID) return Godot.GArray;

   --  Returns the default value for the specified shader uniform. This is usually the value written in the
   --  shader source code.
   function Shader_Get_Parameter_Default
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Name   : Godot.StringName) return Godot.Variant;

   --  Sets a shader's default texture. Overwrites the texture given by name.
   --  Note: If the sampler array is used use Index to access the specified texture.
   procedure Shader_Set_Default_Texture_Parameter
     (Self    : Godot.RenderingServer.RenderingServer;
      Shader  : Godot.RID;
      Name    : Godot.StringName;
      Texture : Godot.RID;
      Index   : Integer := 0);

   --  Returns a default texture from a shader searched by name.
   --  Note: If the sampler array is used use Index to access the specified texture.
   function Shader_Get_Default_Texture_Parameter
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Name   : Godot.StringName;
      Index  : Integer := 0) return Godot.RID;

   --  Creates an empty material and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all material_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is Material.
   function Material_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets a shader material's shader.
   procedure Material_Set_Shader
     (Self            : Godot.RenderingServer.RenderingServer;
      Shader_Material : Godot.RID;
      Shader          : Godot.RID);

   --  Sets a material's parameter.
   procedure Material_Set_Param
     (Self      : Godot.RenderingServer.RenderingServer;
      Material  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);

   --  Returns the value of a certain material's parameter.
   function Material_Get_Param
     (Self      : Godot.RenderingServer.RenderingServer;
      Material  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;

   --  Sets a material's render priority.
   procedure Material_Set_Render_Priority
     (Self     : Godot.RenderingServer.RenderingServer;
      Material : Godot.RID;
      Priority : Integer);

   --  Sets an object's next material.
   procedure Material_Set_Next_Pass
     (Self          : Godot.RenderingServer.RenderingServer;
      Material      : Godot.RID;
      Next_Material : Godot.RID);

   --  When using the Mobile renderer, Material_Set_Use_Debanding can be used to enable or disable the debanding
   --  feature of 3D materials (BaseMaterial3D and ShaderMaterial).
   --  Material_Set_Use_Debanding has no effect when using the Compatibility or Forward+ renderer. In Forward+,
   --  Viewport debanding can be used instead.
   --  See also ProjectSettings.rendering/anti_aliasing/quality/use_debanding and
   --  RenderingServer.Viewport_Set_Use_Debanding.
   procedure Material_Set_Use_Debanding (Self : Godot.RenderingServer.RenderingServer; Enable : Boolean);

   --  Creates a new mesh with predefined surfaces for it and adds the mesh to the RenderingServer. It can be
   --  accessed with the RID that is returned. This RID will be used in all mesh_* RenderingServer functions.
   --  This method is more efficient for creating meshes with multiple surfaces compared to creating an empty
   --  mesh with Mesh_Create and adding surfaces one by one with Mesh_Add_Surface.
   --  Each element in the Surfaces array must follow the same structure as described in Mesh_Add_Surface. The
   --  Blend_Shape_Count parameter must match the blend shape data defined in all surfaces.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this mesh to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent resource is Mesh.
   --  Godot types: Surfaces is Array[Dictionary].
   function Mesh_Create_From_Surfaces
     (Self              : Godot.RenderingServer.RenderingServer;
      Surfaces          : Godot.GArray;
      Blend_Shape_Count : Integer := 0) return Godot.RID;

   --  Creates a new mesh and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID will be used in all mesh_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this mesh to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent resource is Mesh.
   function Mesh_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Returns the offset of a given attribute by Array_Index in the start of its respective buffer.
   function Mesh_Surface_Get_Format_Offset
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer;
      Array_Index  : Integer) return Interfaces.Unsigned_32;

   --  Returns the stride of the vertex positions for a mesh with given Format. Note importantly that vertex
   --  positions are stored consecutively and are not interleaved with the other attributes in the vertex buffer
   --  (normals and tangents).
   function Mesh_Surface_Get_Format_Vertex_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;

   --  Returns the stride of the combined normals and tangents for a mesh with given Format. Note importantly
   --  that, while normals and tangents are in the vertex buffer with vertices, they are only interleaved with
   --  each other and so have a different stride than vertex positions.
   function Mesh_Surface_Get_Format_Normal_Tangent_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;

   --  Returns the stride of the attribute buffer for a mesh with given Format.
   function Mesh_Surface_Get_Format_Attribute_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;

   --  Returns the stride of the skin buffer for a mesh with given Format.
   function Mesh_Surface_Get_Format_Skin_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;

   --  Returns the stride of the index buffer for a mesh with the given Format.
   function Mesh_Surface_Get_Format_Index_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;

   --  Creates a new surface on the given Mesh. Equivalent to Mesh_Add_Surface_From_Arrays, but takes a single
   --  Dictionary argument instead of separate arguments. The dictionary must follow this structure:
   --
   --    {
   --        # Required:
   --        "primitive": RenderingServer.PrimitiveType,
   --        "format": RenderingServer.ArrayFormat,
   --        "vertex_data": PackedByteArray,
   --        "vertex_count": int,
   --        "aabb": AABB,
   --
   --        # Optional:
   --        "attribute_data": PackedByteArray,
   --        "skin_data": PackedByteArray,
   --        "index_data": PackedByteArray,
   --        "index_count": int, # Required if `index_data` is specified.
   --        "uv_scale": Vector4,
   --        "lods": [
   --            # Both values are required for each LOD level.
   --            {
   --                "edge_length": float,
   --                "index_data": PackedByteArray,
   --            },
   --        ],
   --        "bone_aabbs": Array[AABB],
   --        "blend_shape_data": PackedByteArray,
   --        "material": Material,
   --    }
   --
   --  See also Mesh_Get_Surface, which returns data in the same structure defined above.
   procedure Mesh_Add_Surface
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Godot.Dictionary);

   --  Creates a new surface on the given Mesh. Mesh_Get_Surface_Count will become the surface index for this new
   --  surface.
   --  Surfaces are created to be rendered using a Primitive, which may be any of the values defined in
   --  Mesh.PrimitiveType.
   --  The Arrays argument is an array of arrays. Each of the Mesh.ARRAY_MAX elements contains an array with some
   --  of the mesh data for this surface as described by the corresponding member of Mesh.ArrayType or null if it
   --  is not used by the surface. For example, arrays[0] is the array of vertices. That first vertex sub-array
   --  is always required; the others are optional. Adding an index array puts this surface into "index mode"
   --  where the vertex and other arrays become the sources of data and the index array defines the vertex order.
   --  All sub-arrays must have the same length as the vertex array (or be an exact multiple of the vertex
   --  array's length, when multiple elements of a sub-array correspond to a single vertex) or be empty, except
   --  for Mesh.ARRAY_INDEX if it is used.
   --  The Blend_Shapes argument is an array of vertex data for each blend shape. Each element is an array of the
   --  same structure as Arrays, but Mesh.ARRAY_VERTEX, Mesh.ARRAY_NORMAL, and Mesh.ARRAY_TANGENT are set if and
   --  only if they are set in Arrays and all other entries are null.
   --  The Lods argument is a dictionary with float keys and PackedInt32Array values. Each entry in the
   --  dictionary represents an LOD level of the surface, where the value is the Mesh.ARRAY_INDEX array to use
   --  for the LOD level and the key is roughly proportional to the distance at which the LOD stats being used.
   --  I.e., increasing the key of an LOD also increases the distance that the objects has to be from the camera
   --  before the LOD is used.
   --  The Compress_Format argument is the bitwise OR of, as required: One value of ArrayFormat left shifted by
   --  ARRAY_FORMAT_CUSTOMn_SHIFT for each custom channel in use, ARRAY_FLAG_USE_DYNAMIC_UPDATE,
   --  ARRAY_FLAG_USE_8_BONE_WEIGHTS, or ARRAY_FLAG_USES_EMPTY_VERTEX_ARRAY.
   --  See ArrayMesh.Add_Surface_From_Arrays and ImporterMesh.Add_Surface for higher-level equivalents of this
   --  method.
   --  Note: When using indices, it is recommended to only use points, lines, or triangles.
   procedure Mesh_Add_Surface_From_Arrays
     (Self            : Godot.RenderingServer.RenderingServer;
      Mesh            : Godot.RID;
      Primitive       : Godot.RenderingServer.PrimitiveType;
      Arrays          : Godot.GArray;
      Blend_Shapes    : Godot.GArray := Godot.Empty;
      Lods            : Godot.Dictionary := Godot.Empty;
      Compress_Format : Godot.RenderingServer.ArrayFormat := Godot.RenderingServer.ArrayFormat (0));

   --  Returns a mesh's blend shape count.
   function Mesh_Get_Blend_Shape_Count
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID) return Integer;

   --  Sets a mesh's blend shape mode.
   procedure Mesh_Set_Blend_Shape_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID;
      Mode : Godot.RenderingServer.BlendShapeMode);

   --  Returns a mesh's blend shape mode.
   function Mesh_Get_Blend_Shape_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID) return Godot.RenderingServer.BlendShapeMode;

   --  Sets a mesh's surface's material.
   procedure Mesh_Surface_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Mesh     : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID);

   --  Returns a mesh's surface's material.
   function Mesh_Surface_Get_Material
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID;

   --  Returns a mesh's surface as a dictionary following the same structure as described in Mesh_Add_Surface.
   function Mesh_Get_Surface
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.Dictionary;

   --  Returns a mesh's surface's buffer arrays.
   function Mesh_Surface_Get_Arrays
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.GArray;

   --  Returns a mesh's surface's arrays for blend shapes.
   --  Godot types: the result is Array[Array].
   function Mesh_Surface_Get_Blend_Shape_Arrays
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.GArray;

   --  Returns a mesh's number of surfaces.
   function Mesh_Get_Surface_Count (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID) return Integer;

   --  Sets a mesh's custom aabb.
   procedure Mesh_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Mesh       : Godot.RID;
      Aabb_Value : Godot.AABB);

   --  Returns a mesh's custom aabb.
   function Mesh_Get_Custom_Aabb (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID) return Godot.AABB;

   --  Removes the surface at the given index from the Mesh, shifting surfaces with higher index down by one.
   procedure Mesh_Surface_Remove
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer);

   --  Removes all surfaces from a mesh.
   procedure Mesh_Clear (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID);

   --  Updates the vertex buffer of the mesh surface with the given Data. The expected data per vertex is 8 or 12
   --  bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the mesh is
   --  using Vector2 or Vector3 vertices. This value can be determined with Mesh_Surface_Get_Format_Vertex_Stride
   --  instead.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each vertex.
   --  A PackedVector3Array of vertex locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Mesh_Surface_Update_Vertex_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);

   --  Updates the attribute buffer of the mesh surface with the given Data. The expected data per attribute is 8
   --  or 12 bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the mesh
   --  is using Vector2 or Vector3 vertices. This value can be determined with
   --  Mesh_Surface_Get_Format_Attribute_Stride instead.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each attribute.
   --  A PackedVector3Array of attribute locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Mesh_Surface_Update_Attribute_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);

   --  Updates the skin buffer of the mesh surface with the given Data. The expected data per skin is 8 or 12
   --  bytes (4 bytes per float, 2 floats per Vector2, and 3 floats per Vector3) depending on if the mesh is
   --  using Vector2 or Vector3 vertices. This value can be determined with Mesh_Surface_Get_Format_Skin_Stride
   --  instead.
   --  The starting point of the updates can be changed with Offset. The value of Offset should be a multiple of
   --  12 bytes in most cases to align to each skin.
   --  A PackedVector3Array of skin locations can be converted into a PackedByteArray using
   --  PackedVector3Array.To_Byte_Array for use in Data.
   procedure Mesh_Surface_Update_Skin_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);

   --  Updates the index buffer of the mesh surface with the given Data. The expected data are 16 or 32-bit
   --  unsigned integers, which can be determined with Mesh_Surface_Get_Format_Index_Stride.
   procedure Mesh_Surface_Update_Index_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);

   --  Returns the RenderingDevice RID handle of the vertex buffer of the given mesh surface (Vertex, Normal,
   --  Tangent). The returned RID can be used like any other buffer on the RenderingDevice, so the surface
   --  vertices can be read or written from a compute shader without a CPU round-trip. This is the Mesh
   --  equivalent of Multimesh_Get_Buffer_Rd_Rid and is intended for GPU-driven mesh workflows (procedural
   --  meshes, ribbon trails, cloth, hair, grass) implemented from a GDExtension.
   --  To bind the buffer as a storage buffer in compute, the surface must have been created with the
   --  ARRAY_FLAG_USE_STORAGE_BUFFER flag set in its format.
   --  Returns an invalid RID if the surface has no vertex buffer or if the rendering backend does not expose
   --  RenderingDevice RIDs (such as the OpenGL backend).
   function Mesh_Surface_Get_Vertex_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID;

   --  Returns the RenderingDevice RID handle of the attribute buffer of the given mesh surface (Color, UV, UV2,
   --  Custom0-3). The returned RID can be used like any other buffer on the RenderingDevice, so the surface
   --  attributes can be read or written from a compute shader without a CPU round-trip.
   --  To bind the buffer as a storage buffer in compute, the surface must have been created with the
   --  ARRAY_FLAG_USE_STORAGE_BUFFER flag set in its format.
   --  Returns an invalid RID if the surface has no attribute buffer or if the rendering backend does not expose
   --  RenderingDevice RIDs (such as the OpenGL backend).
   function Mesh_Surface_Get_Attribute_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID;

   --  Returns the RenderingDevice RID handle of the skin buffer of the given mesh surface (Bones, Weights). The
   --  returned RID can be used like any other buffer on the RenderingDevice, so the skin data can be read or
   --  written from a compute shader without a CPU round-trip.
   --  This buffer is created with the storage-buffer usage bit whenever the surface has skinning data, so it can
   --  be bound as a storage buffer in compute even without ARRAY_FLAG_USE_STORAGE_BUFFER.
   --  Returns an invalid RID if the surface has no skin buffer or if the rendering backend does not expose
   --  RenderingDevice RIDs (such as the OpenGL backend).
   function Mesh_Surface_Get_Skin_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID;

   --  Returns the RenderingDevice RID handle of the index buffer of the given mesh surface. The returned RID can
   --  be used like any other buffer on the RenderingDevice, so the indices can be read or written from a compute
   --  shader without a CPU round-trip.
   --  To bind the buffer as a storage buffer in compute, the surface must have been created with the
   --  ARRAY_FLAG_USE_STORAGE_BUFFER flag set in its format.
   --  Returns an invalid RID if the surface is not indexed or if the rendering backend does not expose
   --  RenderingDevice RIDs (such as the OpenGL backend).
   function Mesh_Surface_Get_Index_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID;

   --  Sets an optional second mesh which can be used for rendering shadows and the depth prepass. Can be used to
   --  increase performance by supplying a mesh with fused vertices and only vertex position data (without
   --  normals, UVs, colors, etc.).
   --  Note: This mesh must have exactly the same vertex positions as the source mesh (including the source
   --  mesh's LODs, if present). If vertex positions differ, then the mesh will not draw correctly.
   procedure Mesh_Set_Shadow_Mesh
     (Self        : Godot.RenderingServer.RenderingServer;
      Mesh        : Godot.RID;
      Shadow_Mesh : Godot.RID);

   --  Creates a new multimesh on the RenderingServer and returns an RID handle. This RID will be used in all
   --  multimesh_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this multimesh to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent resource is MultiMesh.
   function Multimesh_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets up the multimesh using the specified data. The number of instances is set by Instances. The format of
   --  the instance transforms is set by Transform_Format, which should be set according to whether the multimesh
   --  is meant to be rendered in 2D or 3D. If Color_Format is true, each instance will have a color associated
   --  with it. If Custom_Data_Format is true, each instance will have a custom data vector associated with it.
   --  If Use_Indirect is true, an indirect command buffer will be created for this multimesh, allowing the
   --  instance count to be modified directly on the GPU. See also Multimesh_Get_Command_Buffer_Rd_Rid.
   procedure Multimesh_Allocate_Data
     (Self               : Godot.RenderingServer.RenderingServer;
      Multimesh          : Godot.RID;
      Instances          : Integer;
      Transform_Format   : Godot.RenderingServer.MultimeshTransformFormat;
      Color_Format       : Boolean := False;
      Custom_Data_Format : Boolean := False;
      Use_Indirect       : Boolean := False);

   --  Returns the number of instances allocated for this multimesh.
   function Multimesh_Get_Instance_Count
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Integer;

   --  Sets the mesh to be drawn by the multimesh. Equivalent to MultiMesh.mesh.
   procedure Multimesh_Set_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Mesh      : Godot.RID);

   --  Sets the Transform3D for this instance. Equivalent to MultiMesh.Set_Instance_Transform.
   procedure Multimesh_Instance_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform3D);

   --  Sets the Transform2D for this instance. For use when multimesh is used in 2D. Equivalent to
   --  MultiMesh.Set_Instance_Transform_2d.
   procedure Multimesh_Instance_Set_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform2D);

   --  Sets the color by which this instance will be modulated. Equivalent to MultiMesh.Set_Instance_Color.
   procedure Multimesh_Instance_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Multimesh   : Godot.RID;
      Index       : Integer;
      Color_Value : Godot.Color);

   --  Sets the custom data for this instance. Custom data is passed as a Color, but is interpreted as a vec4 in
   --  the shader. Equivalent to MultiMesh.Set_Instance_Custom_Data.
   procedure Multimesh_Instance_Set_Custom_Data
     (Self        : Godot.RenderingServer.RenderingServer;
      Multimesh   : Godot.RID;
      Index       : Integer;
      Custom_Data : Godot.Color);

   --  Returns the RID of the mesh that will be used in drawing this multimesh.
   function Multimesh_Get_Mesh (Self : Godot.RenderingServer.RenderingServer; Multimesh : Godot.RID) return Godot.RID;

   --  Calculates and returns the axis-aligned bounding box that encloses all instances within the multimesh.
   function Multimesh_Get_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.AABB;

   --  Sets the custom AABB for this MultiMesh resource.
   procedure Multimesh_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Multimesh  : Godot.RID;
      Aabb_Value : Godot.AABB);

   --  Returns the custom AABB defined for this MultiMesh resource.
   function Multimesh_Get_Custom_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.AABB;

   --  Returns the Transform3D of the specified instance.
   function Multimesh_Instance_Get_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Transform3D;

   --  Returns the Transform2D of the specified instance. For use when the multimesh is set to use 2D transforms.
   function Multimesh_Instance_Get_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Transform2D;

   --  Returns the color by which the specified instance will be modulated.
   function Multimesh_Instance_Get_Color
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Color;

   --  Returns the custom data associated with the specified instance.
   function Multimesh_Instance_Get_Custom_Data
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Color;

   --  Sets the number of instances visible at a given time. If -1, all instances that have been allocated are
   --  drawn. Equivalent to MultiMesh.visible_instance_count.
   procedure Multimesh_Set_Visible_Instances
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Visible   : Integer);

   --  Returns the number of visible instances for this multimesh.
   function Multimesh_Get_Visible_Instances
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Integer;

   --  Set the entire data to use for drawing the Multimesh at once to Buffer (such as instance transforms and
   --  colors). Buffer's size must match the number of instances multiplied by the per-instance data size (which
   --  depends on the enabled MultiMesh fields). Otherwise, an error message is printed and nothing is rendered.
   --  See also Multimesh_Get_Buffer.
   --  The per-instance data size and expected data order is:
   --
   --    2D:
   --      - Position: 8 floats (8 floats for Transform2D)
   --      - Position + Vertex color: 12 floats (8 floats for Transform2D, 4 floats for Color)
   --      - Position + Custom data: 12 floats (8 floats for Transform2D, 4 floats of custom data)
   --      - Position + Vertex color + Custom data: 16 floats (8 floats for Transform2D, 4 floats for Color, 4 floats of
   --   custom data)
   --    3D:
   --      - Position: 12 floats (12 floats for Transform3D)
   --      - Position + Vertex color: 16 floats (12 floats for Transform3D, 4 floats for Color)
   --      - Position + Custom data: 16 floats (12 floats for Transform3D, 4 floats of custom data)
   --      - Position + Vertex color + Custom data: 20 floats (12 floats for Transform3D, 4 floats for Color, 4 floats o
   --  f custom data)
   --
   --  Instance transforms are in row-major order. Specifically:
   --  - For Transform2D the float-order is: (x.x, y.x, padding_float, origin.x, x.y, y.y, padding_float,
   --  origin.y).
   --  - For Transform3D the float-order is: (basis.x.x, basis.y.x, basis.z.x, origin.x, basis.x.y, basis.y.y,
   --  basis.z.y, origin.y, basis.x.z, basis.y.z, basis.z.z, origin.z).
   procedure Multimesh_Set_Buffer
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Buffer    : Godot.PackedFloat32Array);

   --  Returns the RenderingDevice RID handle of the MultiMesh command buffer. This RID is only valid if
   --  use_indirect is set to true when allocating data through Multimesh_Allocate_Data. It can be used to
   --  directly modify the instance count via buffer.
   --  The data structure is dependent on both how many surfaces the mesh contains and whether it is indexed or
   --  not, the buffer has 5 integers in it, with the last unused if the mesh is not indexed.
   --  Each of the values in the buffer correspond to these options:
   --
   --    Indexed:
   --      0 - indexCount;
   --      1 - instanceCount;
   --      2 - firstIndex;
   --      3 - vertexOffset;
   --      4 - firstInstance;
   --    Non-indexed:
   --      0 - vertexCount;
   --      1 - instanceCount;
   --      2 - firstVertex;
   --      3 - firstInstance;
   --      4 - unused;
   function Multimesh_Get_Command_Buffer_Rd_Rid
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.RID;

   --  Returns the RenderingDevice RID handle of the MultiMesh, which can be used as any other buffer on the
   --  Rendering Device.
   function Multimesh_Get_Buffer_Rd_Rid
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.RID;

   --  Returns the MultiMesh data (such as instance transforms, colors, etc.). See Multimesh_Set_Buffer for
   --  details on the returned data.
   --  Note: If the buffer is in the engine's internal cache, it will have to be fetched from GPU memory and
   --  possibly decompressed. This means Multimesh_Get_Buffer is potentially a slow operation and should be
   --  avoided whenever possible.
   function Multimesh_Get_Buffer
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.PackedFloat32Array;

   --  Alternative version of Multimesh_Set_Buffer for use with physics interpolation.
   --  Takes both an array of current data and an array of data for the previous physics tick.
   procedure Multimesh_Set_Buffer_Interpolated
     (Self            : Godot.RenderingServer.RenderingServer;
      Multimesh       : Godot.RID;
      Buffer          : Godot.PackedFloat32Array;
      Buffer_Previous : Godot.PackedFloat32Array);

   --  Turns on and off physics interpolation for this MultiMesh resource.
   procedure Multimesh_Set_Physics_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Multimesh    : Godot.RID;
      Interpolated : Boolean);

   --  Sets the physics interpolation quality for the MultiMesh.
   --  A value of MULTIMESH_INTERP_QUALITY_FAST gives fast but low quality interpolation, a value of
   --  MULTIMESH_INTERP_QUALITY_HIGH gives slower but higher quality interpolation.
   procedure Multimesh_Set_Physics_Interpolation_Quality
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Quality   : Godot.RenderingServer.MultimeshPhysicsInterpolationQuality);

   --  Prevents physics interpolation for the specified instance during the current physics tick.
   --  This is useful when moving an instance to a new location, to give an instantaneous change rather than
   --  interpolation from the previous location.
   procedure Multimesh_Instance_Reset_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer);

   --  Prevents physics interpolation for all instances during the current physics tick.
   --  This is useful when moving all instances to new locations, to give instantaneous changes rather than
   --  interpolation from the previous locations.
   procedure Multimesh_Instances_Reset_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID);

   --  Creates a skeleton and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID will be used in all skeleton_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   function Skeleton_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Allocates data for this skeleton using the number of bones specified in Bones. If Is_2d_Skeleton is true,
   --  the skeleton will be treated as a 2D skeleton instead of a 3D skeleton. See also Skeleton_Get_Bone_Count.
   procedure Skeleton_Allocate_Data
     (Self           : Godot.RenderingServer.RenderingServer;
      Skeleton       : Godot.RID;
      Bones          : Integer;
      Is_2d_Skeleton : Boolean := False);

   --  Returns the number of bones allocated for this skeleton. See also Skeleton_Allocate_Data.
   function Skeleton_Get_Bone_Count
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID) return Integer;

   --  Sets the Transform3D for a specific bone of this skeleton.
   procedure Skeleton_Bone_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform3D);

   --  Returns the Transform3D set for a specific bone of this skeleton.
   function Skeleton_Bone_Get_Transform
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID;
      Bone     : Integer) return Godot.Transform3D;

   --  Sets the Transform2D for a specific bone of this skeleton.
   procedure Skeleton_Bone_Set_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform2D);

   --  Returns the Transform2D set for a specific bone of this skeleton.
   function Skeleton_Bone_Get_Transform_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID;
      Bone     : Integer) return Godot.Transform2D;

   --  Sets the base Transform2D to use for the specified skeleton.
   procedure Skeleton_Set_Base_Transform_2d
     (Self           : Godot.RenderingServer.RenderingServer;
      Skeleton       : Godot.RID;
      Base_Transform : Godot.Transform2D);

   --  Creates a directional light and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID can be used in most light_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this directional light to an instance using Instance_Set_Base using the
   --  returned RID.
   --  Note: The equivalent node is DirectionalLight3D.
   function Directional_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Creates a new omni light and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID can be used in most light_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this omni light to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent node is OmniLight3D.
   function Omni_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Creates a spot light and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID can be used in most light_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this spot light to an instance using Instance_Set_Base using the returned RID.
   function Spot_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Creates a new area light and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID can be used in most light_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this area light to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent node is AreaLight3D.
   function Area_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the color of the light. Equivalent to Light3D.light_color.
   procedure Light_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets the specified 3D light parameter. Equivalent to Light3D.Set_Param.
   procedure Light_Set_Param
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Param : Godot.RenderingServer.LightParam;
      Value : Float);

   --  If true, light will cast shadows. Equivalent to Light3D.shadow_enabled.
   procedure Light_Set_Shadow
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean);

   --  Sets the projector texture to use for the specified 3D light. Equivalent to Light3D.light_projector.
   procedure Light_Set_Projector
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Texture : Godot.RID);

   --  If true, the 3D light will subtract light instead of adding light. Equivalent to Light3D.light_negative.
   procedure Light_Set_Negative
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean);

   --  Sets the cull mask for this 3D light. Lights only affect objects in the selected layers. Equivalent to
   --  Light3D.light_cull_mask.
   procedure Light_Set_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Interfaces.Unsigned_32);

   --  Sets the distance fade for this 3D light. This acts as a form of level of detail (LOD) and can be used to
   --  improve performance. Equivalent to Light3D.distance_fade_enabled, Light3D.distance_fade_begin,
   --  Light3D.distance_fade_shadow, and Light3D.distance_fade_length.
   procedure Light_Set_Distance_Fade
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Shadow      : Float;
      Length      : Float);

   --  If true, reverses the backface culling of the mesh. This can be useful when you have a flat mesh that has
   --  a light behind it. If you need to cast a shadow on both sides of the mesh, set the mesh to use
   --  double-sided shadows with Instance_Geometry_Set_Cast_Shadows_Setting. Equivalent to
   --  Light3D.shadow_reverse_cull_face.
   procedure Light_Set_Reverse_Cull_Face_Mode
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean);

   --  Sets the shadow caster mask for this 3D light. Shadows will only be cast using objects in the selected
   --  layers. Equivalent to Light3D.shadow_caster_mask.
   procedure Light_Set_Shadow_Caster_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Interfaces.Unsigned_32);

   --  Sets the bake mode to use for the specified 3D light. Equivalent to Light3D.light_bake_mode.
   procedure Light_Set_Bake_Mode
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Bake_Mode : Godot.RenderingServer.LightBakeMode);

   --  Sets the maximum SDFGI cascade in which the 3D light's indirect lighting is rendered. Higher values allow
   --  the light to be rendered in SDFGI further away from the camera.
   procedure Light_Set_Max_Sdfgi_Cascade
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Cascade : Interfaces.Unsigned_32);

   --  If true, allows screen-space contact shadows for this light. Only used when
   --  ProjectSettings.rendering/lights_and_shadows/contact_shadow/enabled is enabled. Equivalent to
   --  Light3D.shadow_contact_shadows_allow.
   procedure Light_Set_Allow_Contact_Shadows
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean);

   --  Sets whether to use a dual paraboloid or a cubemap for the shadow map. Dual paraboloid is faster but may
   --  suffer from artifacts. Equivalent to OmniLight3D.omni_shadow_mode.
   procedure Light_Omni_Set_Shadow_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightOmniShadowMode);

   --  Sets the shadow mode for this directional light. Equivalent to DirectionalLight3D.directional_shadow_mode.
   procedure Light_Directional_Set_Shadow_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalShadowMode);

   --  If true, this directional light will blend between shadow map splits resulting in a smoother transition
   --  between them. Equivalent to DirectionalLight3D.directional_shadow_blend_splits.
   procedure Light_Directional_Set_Blend_Splits
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean);

   --  If true, this light will not be used for anything except sky shaders. Use this for lights that impact your
   --  sky shader that you may want to hide from affecting the rest of the scene. For example, you may want to
   --  enable this when the sun in your sky shader falls below the horizon.
   procedure Light_Directional_Set_Sky_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalSkyMode);

   --  Sets the extents (width and height) in meters for this area light. Equivalent to AreaLight3D.area_size.
   procedure Light_Area_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Size  : Godot.Vector2);

   --  Defines whether the energy of an AreaLight3D is normalized (divided) by its area. If set to true, changing
   --  the size does not affect the total energy output. Equivalent to AreaLight3D.area_normalize_energy.
   procedure Light_Area_Set_Normalize_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean);

   --  Sets the texture filter mode to use when rendering light projectors. This parameter is global and cannot
   --  be set on a per-light basis.
   procedure Light_Projectors_Set_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Filter : Godot.RenderingServer.LightProjectorFilter);

   --  Toggles whether a bicubic filter should be used when lightmaps are sampled. This smoothens their
   --  appearance at a performance cost.
   procedure Lightmaps_Set_Bicubic_Filter (Self : Godot.RenderingServer.RenderingServer; Enable : Boolean);

   --  Sets the filter quality for omni and spot light shadows in 3D. See also
   --  ProjectSettings.rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality. This parameter
   --  is global and cannot be set on a per-viewport basis.
   procedure Positional_Soft_Shadow_Filter_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ShadowQuality);

   --  Sets the filter Quality for directional light shadows in 3D. See also
   --  ProjectSettings.rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality. This parameter
   --  is global and cannot be set on a per-viewport basis.
   procedure Directional_Soft_Shadow_Filter_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ShadowQuality);

   --  Sets the Size of the directional light shadows in 3D. See also
   --  ProjectSettings.rendering/lights_and_shadows/directional_shadow/size. This parameter is global and cannot
   --  be set on a per-viewport basis.
   procedure Directional_Shadow_Atlas_Set_Size
     (Self      : Godot.RenderingServer.RenderingServer;
      Size      : Integer;
      Is_16bits : Boolean);

   --  Creates a reflection probe and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all reflection_probe_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this reflection probe to an instance using Instance_Set_Base using the
   --  returned RID.
   --  Note: The equivalent node is ReflectionProbe.
   function Reflection_Probe_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets how often the reflection probe updates. Can either be once or every frame.
   procedure Reflection_Probe_Set_Update_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeUpdateMode);

   --  Sets the intensity of the reflection probe. Intensity modulates the strength of the reflection. Equivalent
   --  to ReflectionProbe.intensity.
   procedure Reflection_Probe_Set_Intensity
     (Self      : Godot.RenderingServer.RenderingServer;
      Probe     : Godot.RID;
      Intensity : Float);

   --  Sets the distance in meters over which a probe blends into the scene.
   procedure Reflection_Probe_Set_Blend_Distance
     (Self           : Godot.RenderingServer.RenderingServer;
      Probe          : Godot.RID;
      Blend_Distance : Float);

   --  Sets the reflection probe's ambient light mode. Equivalent to ReflectionProbe.ambient_mode.
   procedure Reflection_Probe_Set_Ambient_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeAmbientMode);

   --  Sets the reflection probe's custom ambient light color. Equivalent to ReflectionProbe.ambient_color.
   procedure Reflection_Probe_Set_Ambient_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Probe       : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets the reflection probe's custom ambient light energy. Equivalent to
   --  ReflectionProbe.ambient_color_energy.
   procedure Reflection_Probe_Set_Ambient_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Energy : Float);

   --  Sets the max distance away from the probe an object can be before it is culled. Equivalent to
   --  ReflectionProbe.max_distance.
   procedure Reflection_Probe_Set_Max_Distance
     (Self     : Godot.RenderingServer.RenderingServer;
      Probe    : Godot.RID;
      Distance : Float);

   --  Sets the size of the area that the reflection probe will capture. Equivalent to ReflectionProbe.size.
   procedure Reflection_Probe_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Size  : Godot.Vector3);

   --  Sets the origin offset to be used when this reflection probe is in box project mode. Equivalent to
   --  ReflectionProbe.origin_offset.
   procedure Reflection_Probe_Set_Origin_Offset
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Offset : Godot.Vector3);

   --  If true, reflections will ignore sky contribution. Equivalent to ReflectionProbe.interior.
   procedure Reflection_Probe_Set_As_Interior
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean);

   --  If true, uses box projection. This can make reflections look more correct in certain situations.
   --  Equivalent to ReflectionProbe.box_projection.
   procedure Reflection_Probe_Set_Enable_Box_Projection
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean);

   --  If true, computes shadows in the reflection probe. This makes the reflection much slower to compute.
   --  Equivalent to ReflectionProbe.enable_shadows.
   procedure Reflection_Probe_Set_Enable_Shadows
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean);

   --  Sets the render cull mask for this reflection probe. Only instances with a matching layer will be
   --  reflected by this probe. Equivalent to ReflectionProbe.cull_mask.
   procedure Reflection_Probe_Set_Cull_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Layers : Interfaces.Unsigned_32);

   --  Sets the render reflection mask for this reflection probe. Only instances with a matching layer will have
   --  reflections applied from this probe. Equivalent to ReflectionProbe.reflection_mask.
   procedure Reflection_Probe_Set_Reflection_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Layers : Interfaces.Unsigned_32);

   --  Deprecated. This method does nothing.
   procedure Reflection_Probe_Set_Resolution
     (Self       : Godot.RenderingServer.RenderingServer;
      Probe      : Godot.RID;
      Resolution : Integer);

   --  Sets the mesh level of detail to use in the reflection probe rendering. Higher values will use less
   --  detailed versions of meshes that have LOD variations generated, which can improve performance. Equivalent
   --  to ReflectionProbe.mesh_lod_threshold.
   procedure Reflection_Probe_Set_Mesh_Lod_Threshold
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Pixels : Float);

   --  Creates a decal and adds it to the RenderingServer. It can be accessed with the RID that is returned. This
   --  RID will be used in all decal_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this decal to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent node is Decal.
   function Decal_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the Size of the decal specified by the Decal RID. Equivalent to Decal.size.
   procedure Decal_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Size  : Godot.Vector3);

   --  Sets the Texture in the given texture Type_Value slot for the specified decal. Equivalent to
   --  Decal.Set_Texture.
   procedure Decal_Set_Texture
     (Self       : Godot.RenderingServer.RenderingServer;
      Decal      : Godot.RID;
      Type_Value : Godot.RenderingServer.DecalTexture;
      Texture    : Godot.RID);

   --  Sets the emission Energy in the decal specified by the Decal RID. Equivalent to Decal.emission_energy.
   procedure Decal_Set_Emission_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Decal  : Godot.RID;
      Energy : Float);

   --  Sets the Albedo_Mix in the decal specified by the Decal RID. Equivalent to Decal.albedo_mix.
   procedure Decal_Set_Albedo_Mix
     (Self       : Godot.RenderingServer.RenderingServer;
      Decal      : Godot.RID;
      Albedo_Mix : Float);

   --  Sets the color multiplier in the decal specified by the Decal RID to Color. Equivalent to Decal.modulate.
   procedure Decal_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets the cull Mask in the decal specified by the Decal RID. Equivalent to Decal.cull_mask.
   procedure Decal_Set_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Mask  : Interfaces.Unsigned_32);

   --  Sets the distance fade parameters in the decal specified by the Decal RID. Equivalent to
   --  Decal.distance_fade_enabled, Decal.distance_fade_begin and Decal.distance_fade_length.
   procedure Decal_Set_Distance_Fade
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Length      : Float);

   --  Sets the upper fade (Above) and lower fade (Below) in the decal specified by the Decal RID. Equivalent to
   --  Decal.upper_fade and Decal.lower_fade.
   procedure Decal_Set_Fade
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Above : Float;
      Below : Float);

   --  Sets the normal Fade in the decal specified by the Decal RID. Equivalent to Decal.normal_fade.
   procedure Decal_Set_Normal_Fade
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Fade  : Float);

   --  Sets the texture Filter mode to use when rendering decals. This parameter is global and cannot be set on a
   --  per-decal basis.
   procedure Decals_Set_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Filter : Godot.RenderingServer.DecalFilter);

   --  If Half_Resolution is true, renders VoxelGI and SDFGI (Environment.sdfgi_enabled) buffers at halved
   --  resolution on each axis (e.g. 960x540 when the viewport size is 1920x1080). This improves performance
   --  significantly when VoxelGI or SDFGI is enabled, at the cost of artifacts that may be visible on polygon
   --  edges. The loss in quality becomes less noticeable as the viewport resolution increases. LightmapGI
   --  rendering is not affected by this setting. Equivalent to
   --  ProjectSettings.rendering/global_illumination/gi/use_half_resolution.
   procedure Gi_Set_Use_Half_Resolution (Self : Godot.RenderingServer.RenderingServer; Half_Resolution : Boolean);

   --  Creates a new voxel-based global illumination object and adds it to the RenderingServer. It can be
   --  accessed with the RID that is returned. This RID will be used in all voxel_gi_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is VoxelGI.
   function Voxel_Gi_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Allocates and initializes the voxel GI data for the specified Voxel_Gi RID. Octree_Cells must be a
   --  multiple of 32. Octree_Cells must be double the size of Data_Cells. The allocated data can be retrieved
   --  later using the various voxel_gi_get_* methods.
   procedure Voxel_Gi_Allocate_Data
     (Self           : Godot.RenderingServer.RenderingServer;
      Voxel_Gi       : Godot.RID;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3i;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array);

   --  Returns the octree size for the specified voxel GI data instance, which corresponds to the number of
   --  subdivisions per axis. This can be viewed in the editor by hovering the Bake VoxelGI button at the top of
   --  the 3D editor viewport when a VoxelGI node is selected and looking at the Subdivisions field in the
   --  tooltip.
   function Voxel_Gi_Get_Octree_Size
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.Vector3i;

   --  Returns the octree cell data for the specified voxel GI data instance. See also Voxel_Gi_Allocate_Data.
   function Voxel_Gi_Get_Octree_Cells
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray;

   --  Returns the data cells for the specified voxel GI data instance. See also Voxel_Gi_Allocate_Data.
   function Voxel_Gi_Get_Data_Cells
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray;

   --  Returns the distance field data for the specified voxel GI data instance. See also Voxel_Gi_Allocate_Data.
   function Voxel_Gi_Get_Distance_Field
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray;

   --  Returns the level counts for the specified voxel GI data instance. See also Voxel_Gi_Allocate_Data.
   function Voxel_Gi_Get_Level_Counts
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedInt32Array;

   --  Returns the transform to cell space for the specified voxel GI data instance. See also
   --  Voxel_Gi_Allocate_Data.
   function Voxel_Gi_Get_To_Cell_Xform
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.Transform3D;

   --  Sets the VoxelGIData.dynamic_range value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Dynamic_Range
     (Self        : Godot.RenderingServer.RenderingServer;
      Voxel_Gi    : Godot.RID;
      Range_Value : Float);

   --  Sets the VoxelGIData.propagation value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Propagation
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Amount   : Float);

   --  Sets the VoxelGIData.energy value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Energy
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Energy   : Float);

   --  Used to inform the renderer what exposure normalization value was used while baking the voxel gi. This
   --  value will be used and modulated at run time to ensure that the voxel gi maintains a consistent level of
   --  exposure even if the scene-wide exposure normalization is changed at run time. For more information see
   --  Camera_Attributes_Set_Exposure.
   procedure Voxel_Gi_Set_Baked_Exposure_Normalization
     (Self           : Godot.RenderingServer.RenderingServer;
      Voxel_Gi       : Godot.RID;
      Baked_Exposure : Float);

   --  Sets the VoxelGIData.bias value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Bias     : Float);

   --  Sets the VoxelGIData.normal_bias value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Normal_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Bias     : Float);

   --  Sets the VoxelGIData.interior value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Interior
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Enable   : Boolean);

   --  Sets the VoxelGIData.use_two_bounces value to use on the specified Voxel_Gi's RID.
   procedure Voxel_Gi_Set_Use_Two_Bounces
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Enable   : Boolean);

   --  Sets the ProjectSettings.rendering/global_illumination/voxel_gi/quality value to use when rendering. This
   --  parameter is global and cannot be set on a per-VoxelGI basis.
   procedure Voxel_Gi_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.VoxelGIQuality);

   --  Creates a new lightmap global illumination instance and adds it to the RenderingServer. It can be accessed
   --  with the RID that is returned. This RID will be used in all lightmap_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is LightmapGI.
   function Lightmap_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Set the textures on the given Lightmap GI instance to the texture array pointed to by the Light RID. If
   --  the lightmap texture was baked with LightmapGI.directional set to true, then Uses_Sh must also be true.
   procedure Lightmap_Set_Textures
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Light    : Godot.RID;
      Uses_Sh  : Boolean);

   --  Sets the bounds that this lightmap instance should visually affect, both in terms of static lightmap
   --  baking and probe-based global illumination.
   procedure Lightmap_Set_Probe_Bounds
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Bounds   : Godot.AABB);

   --  Sets whether the lightmap instance should be considered as interior (when Interior is true). If the
   --  lightmap is marked as interior, environment lighting is ignored when baking lightmaps.
   procedure Lightmap_Set_Probe_Interior
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Interior : Boolean);

   --  Sets the probe capture data for the given lightmap instance. See Lightmap_Get_Probe_Capture_Points,
   --  Lightmap_Get_Probe_Capture_Sh, Lightmap_Get_Probe_Capture_Tetrahedra, and
   --  Lightmap_Get_Probe_Capture_Bsp_Tree for the expected data formats.
   procedure Lightmap_Set_Probe_Capture_Data
     (Self       : Godot.RenderingServer.RenderingServer;
      Lightmap   : Godot.RID;
      Points     : Godot.PackedVector3Array;
      Point_Sh   : Godot.PackedColorArray;
      Tetrahedra : Godot.PackedInt32Array;
      Bsp_Tree   : Godot.PackedInt32Array);

   --  Returns the local space positions of each lightmap probe capture point. Keep in mind the lightmap instance
   --  may have a non-zero transform, which will affect the position of the probe capture points. See also
   --  Lightmap_Set_Probe_Capture_Data.
   function Lightmap_Get_Probe_Capture_Points
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedVector3Array;

   --  Returns the L0, L1, and L2 spherical harmonics (https://en.wikipedia.org/wiki/Spherical_harmonics) data
   --  for each lightmap probe capture point. This is specified as 9 Color values per probe, which means the size
   --  of the returned data is always 9 times the number of probe points. See also
   --  Lightmap_Set_Probe_Capture_Data.
   function Lightmap_Get_Probe_Capture_Sh
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedColorArray;

   --  Returns the tetrahedralization data used for interpolating between lightmap probe capture points. Each
   --  tetrahedron is specified as a series of 4 numbers, each being an index into the probe capture points array
   --  returned by Lightmap_Get_Probe_Capture_Points. See also Lightmap_Set_Probe_Capture_Data.
   function Lightmap_Get_Probe_Capture_Tetrahedra
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedInt32Array;

   --  Returns the BSP tree data used for accelerating probe lookups. The BSP data is structured as a series of
   --  six signed 32-bit values per BSP node in this order: float plane_x, float plane_y, float plane_z, float
   --  plane_distance, int32_t over, int32_t under. An empty leaf is denoted by the value -2147483648 (the
   --  minimum 32-bit signed integer). See also Lightmap_Set_Probe_Capture_Data.
   function Lightmap_Get_Probe_Capture_Bsp_Tree
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedInt32Array;

   --  Used to inform the renderer what exposure normalization value was used while baking the lightmap. This
   --  value will be used and modulated at run time to ensure that the lightmap maintains a consistent level of
   --  exposure even if the scene-wide exposure normalization is changed at run time. For more information see
   --  Camera_Attributes_Set_Exposure.
   procedure Lightmap_Set_Baked_Exposure_Normalization
     (Self           : Godot.RenderingServer.RenderingServer;
      Lightmap       : Godot.RID;
      Baked_Exposure : Float);

   --  The framerate-independent update speed when representing dynamic object lighting from LightmapProbes.
   --  Higher values make dynamic object lighting update faster. Higher values can prevent fast-moving objects
   --  from having "outdated" indirect lighting displayed on them, at the cost of possible flickering when an
   --  object moves from a bright area to a shaded area. See also
   --  ProjectSettings.rendering/lightmapping/probe_capture/update_speed.
   procedure Lightmap_Set_Probe_Capture_Update_Speed (Self : Godot.RenderingServer.RenderingServer; Speed : Float);

   --  Creates a GPU-based particle system and adds it to the RenderingServer. It can be accessed with the RID
   --  that is returned. This RID will be used in all particles_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach these particles to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent nodes are GPUParticles2D and GPUParticles3D.
   --  Note: All particles_* methods only apply to GPU-based particles, not CPU-based particles. CPUParticles2D
   --  and CPUParticles3D do not have equivalent RenderingServer functions available, as these use
   --  MultiMeshInstance2D and MultiMeshInstance3D under the hood (see multimesh_* methods).
   function Particles_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets whether the GPU particles specified by the Particles RID should be rendered in 2D or 3D according to
   --  Mode.
   procedure Particles_Set_Mode
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Mode      : Godot.RenderingServer.ParticlesMode);

   --  If true, particles will emit over time. Setting to false does not reset the particles, but only stops
   --  their emission. Equivalent to GPUParticles3D.emitting.
   procedure Particles_Set_Emitting
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Emitting  : Boolean);

   --  Returns true if particles are currently set to emitting.
   function Particles_Get_Emitting
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Boolean;

   --  Sets the number of particles to be drawn and allocates the memory for them. Equivalent to
   --  GPUParticles3D.amount.
   procedure Particles_Set_Amount
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Amount    : Integer);

   --  Sets the amount ratio for particles to be emitted. Equivalent to GPUParticles3D.amount_ratio.
   procedure Particles_Set_Amount_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float);

   --  Sets the lifetime of each particle in the system. Equivalent to GPUParticles3D.lifetime.
   procedure Particles_Set_Lifetime
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Lifetime  : Long_Float);

   --  If true, particles will emit once and then stop. Equivalent to GPUParticles3D.one_shot.
   procedure Particles_Set_One_Shot
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      One_Shot  : Boolean);

   --  Sets the preprocess time for the particles' animation. This lets you delay starting an animation until
   --  after the particles have begun emitting. Equivalent to GPUParticles3D.preprocess.
   procedure Particles_Set_Pre_Process_Time
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Time      : Long_Float);

   --  Requests the particles to process for extra process time during a single frame.
   --  Process_Time defines the time that the particles will process while emitting is on. Process_Time_Residual
   --  defines the time that particles will process with emitting turned off for the simulation. When combined
   --  with the particles' speed scale set to 0.0, this is useful to be able to seek a particle system timeline.
   procedure Particles_Request_Process_Time
     (Self                  : Godot.RenderingServer.RenderingServer;
      Particles             : Godot.RID;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);

   --  Sets the explosiveness ratio. Equivalent to GPUParticles3D.explosiveness.
   procedure Particles_Set_Explosiveness_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float);

   --  Sets the emission randomness ratio. This randomizes the emission of particles within their phase.
   --  Equivalent to GPUParticles3D.randomness.
   procedure Particles_Set_Randomness_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float);

   --  Sets the value that informs a ParticleProcessMaterial to rush all particles towards the end of their
   --  lifetime.
   procedure Particles_Set_Interp_To_End
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Factor    : Float);

   --  Sets the velocity of a particle node, that will be used by ParticleProcessMaterial.inherit_velocity_ratio.
   procedure Particles_Set_Emitter_Velocity
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Velocity  : Godot.Vector3);

   --  Sets a custom axis-aligned bounding box for the particle system. Equivalent to
   --  GPUParticles3D.visibility_aabb.
   procedure Particles_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Aabb_Value : Godot.AABB);

   --  Sets the speed scale of the particle system. Equivalent to GPUParticles3D.speed_scale.
   procedure Particles_Set_Speed_Scale
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Scale     : Long_Float);

   --  If true, particles use local coordinates. If false they use global coordinates. Equivalent to
   --  GPUParticles3D.local_coords.
   procedure Particles_Set_Use_Local_Coordinates
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean);

   --  Sets the material for processing the particles.
   --  Note: This is not the material used to draw the materials. Equivalent to GPUParticles3D.process_material.
   procedure Particles_Set_Process_Material
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Material  : Godot.RID);

   --  Sets the frame rate that the particle system rendering will be fixed to. Equivalent to
   --  GPUParticles3D.fixed_fps.
   procedure Particles_Set_Fixed_Fps
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Fps       : Integer);

   --  Sets whether particles should use interpolation between fixed steps. Equivalent to
   --  GPUParticles3D.interpolate.
   procedure Particles_Set_Interpolate
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean);

   --  If true, uses fractional delta which smooths the movement of the particles. Equivalent to
   --  GPUParticles3D.fract_delta.
   procedure Particles_Set_Fractional_Delta
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean);

   --  Sets the base size for particle collision. Equivalent to GPUParticles3D.collision_base_size.
   procedure Particles_Set_Collision_Base_Size
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Size      : Float);

   --  Sets the transform alignment for the particle system. Equivalent to GPUParticles3D.transform_align.
   procedure Particles_Set_Transform_Align
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Align     : Godot.RenderingServer.ParticlesTransformAlign);

   --  When using Z-Billboarding, which CUSTOM channel to read from.
   procedure Particles_Set_Transform_Align_Channel_Filter
     (Self           : Godot.RenderingServer.RenderingServer;
      Particles      : Godot.RID;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc);

   --  Sets which axis to use for transform alignment.
   procedure Particles_Set_Transform_Align_Axis
     (Self          : Godot.RenderingServer.RenderingServer;
      Particles     : Godot.RID;
      Rotation_Axis : Godot.RenderingServer.ParticlesTransformAlignAxis);

   --  If Enable is true, enables trails for the Particles with the specified Length_Sec in seconds. Equivalent
   --  to GPUParticles3D.trail_enabled and GPUParticles3D.trail_lifetime.
   procedure Particles_Set_Trails
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Enable     : Boolean;
      Length_Sec : Float);

   --  Sets the trail bind poses for the particle system. This specified as an array of Transform3Ds representing
   --  the bind pose for each draw pass. See GPUParticles3D.draw_skin, Skin.Get_Bind_Count, and
   --  Skin.Get_Bind_Pose. Set the value for each draw pass to Transform3D.IDENTITY to use the default behavior,
   --  which is what built-in trails use (RibbonTrailMesh and TubeTrailMesh).
   --  Godot types: Bind_Poses is Array[Transform3D].
   procedure Particles_Set_Trail_Bind_Poses
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Bind_Poses : Godot.GArray);

   --  Returns true if particles are not emitting and particles are set to inactive.
   function Particles_Is_Inactive
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Boolean;

   --  Add particle system to list of particle systems that need to be updated. Update will take place on the
   --  next frame, or on the next call to Instances_Cull_Aabb, Instances_Cull_Convex, or Instances_Cull_Ray.
   procedure Particles_Request_Process (Self : Godot.RenderingServer.RenderingServer; Particles : Godot.RID);

   --  Reset the particles on the next update. Equivalent to GPUParticles3D.Restart.
   procedure Particles_Restart (Self : Godot.RenderingServer.RenderingServer; Particles : Godot.RID);

   --  Sets the subemitter particles for the particle system. Equivalent to GPUParticles3D.sub_emitter.
   procedure Particles_Set_Subemitter
     (Self                 : Godot.RenderingServer.RenderingServer;
      Particles            : Godot.RID;
      Subemitter_Particles : Godot.RID);

   --  Manually emits particles from the Particles instance.
   procedure Particles_Emit
     (Self        : Godot.RenderingServer.RenderingServer;
      Particles   : Godot.RID;
      Transform   : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Emit_Flags  : Interfaces.Unsigned_32);

   --  Sets the draw order of the particles. Equivalent to GPUParticles3D.draw_order.
   procedure Particles_Set_Draw_Order
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Order     : Godot.RenderingServer.ParticlesDrawOrder);

   --  Sets the number of draw passes to use. Equivalent to GPUParticles3D.draw_passes.
   procedure Particles_Set_Draw_Passes
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Count     : Integer);

   --  Sets the mesh to be used for the specified draw pass. Equivalent to GPUParticles3D.draw_pass_1,
   --  GPUParticles3D.draw_pass_2, GPUParticles3D.draw_pass_3, and GPUParticles3D.draw_pass_4.
   procedure Particles_Set_Draw_Pass_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Pass      : Integer;
      Mesh      : Godot.RID);

   --  Calculates and returns the axis-aligned bounding box that contains all the particles. Equivalent to
   --  GPUParticles3D.Capture_Aabb.
   function Particles_Get_Current_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Godot.AABB;

   --  Sets the Transform3D that will be used by the particles when they first emit.
   procedure Particles_Set_Emission_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Transform : Godot.Transform3D);

   --  Creates a new 3D GPU particle collision or attractor and adds it to the RenderingServer. It can be
   --  accessed with the RID that is returned. This RID can be used in most particles_collision_* RenderingServer
   --  functions.
   --  Note: The equivalent nodes are GPUParticlesCollision3D and GPUParticlesAttractor3D.
   function Particles_Collision_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the collision or attractor shape Type_Value for the 3D GPU particles collision or attractor specified
   --  by the Particles_Collision RID.
   procedure Particles_Collision_Set_Collision_Type
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Type_Value          : Godot.RenderingServer.ParticlesCollisionType);

   --  Sets the cull Mask for the 3D GPU particles collision or attractor specified by the Particles_Collision
   --  RID. Equivalent to GPUParticlesCollision3D.cull_mask or GPUParticlesAttractor3D.cull_mask depending on the
   --  Particles_Collision type.
   procedure Particles_Collision_Set_Cull_Mask
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32);

   --  Sets the Radius for the 3D GPU particles sphere collision or attractor specified by the
   --  Particles_Collision RID. Equivalent to GPUParticlesCollisionSphere3D.radius or
   --  GPUParticlesAttractorSphere3D.radius depending on the Particles_Collision type.
   procedure Particles_Collision_Set_Sphere_Radius
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Radius              : Float);

   --  Sets the Extents for the 3D GPU particles collision by the Particles_Collision RID. Equivalent to
   --  GPUParticlesCollisionBox3D.size, GPUParticlesCollisionSDF3D.size, GPUParticlesCollisionHeightField3D.size,
   --  GPUParticlesAttractorBox3D.size or GPUParticlesAttractorVectorField3D.size depending on the
   --  Particles_Collision type.
   procedure Particles_Collision_Set_Box_Extents
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Extents             : Godot.Vector3);

   --  Sets the Strength for the 3D GPU particles attractor specified by the Particles_Collision RID. Only used
   --  for attractors, not colliders. Equivalent to GPUParticlesAttractor3D.strength.
   procedure Particles_Collision_Set_Attractor_Strength
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Strength            : Float);

   --  Sets the directionality Amount for the 3D GPU particles attractor specified by the Particles_Collision
   --  RID. Only used for attractors, not colliders. Equivalent to GPUParticlesAttractor3D.directionality.
   procedure Particles_Collision_Set_Attractor_Directionality
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Amount              : Float);

   --  Sets the attenuation Curve for the 3D GPU particles attractor specified by the Particles_Collision RID.
   --  Only used for attractors, not colliders. Equivalent to GPUParticlesAttractor3D.attenuation.
   procedure Particles_Collision_Set_Attractor_Attenuation
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Curve               : Float);

   --  Sets the signed distance field Texture for the 3D GPU particles collision specified by the
   --  Particles_Collision RID. Equivalent to GPUParticlesCollisionSDF3D.texture or
   --  GPUParticlesAttractorVectorField3D.texture depending on the Particles_Collision type.
   procedure Particles_Collision_Set_Field_Texture
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Texture             : Godot.RID);

   --  Requests an update for the 3D GPU particle collision heightfield. This may be automatically called by the
   --  3D GPU particle collision heightfield depending on its GPUParticlesCollisionHeightField3D.update_mode.
   procedure Particles_Collision_Height_Field_Update
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID);

   --  Sets the heightmap Resolution for the 3D GPU particles heightfield collision specified by the
   --  Particles_Collision RID. Equivalent to GPUParticlesCollisionHeightField3D.resolution.
   procedure Particles_Collision_Set_Height_Field_Resolution
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Resolution          : Godot.RenderingServer.ParticlesCollisionHeightfieldResolution);

   --  Sets the heightfield Mask for the 3D GPU particles heightfield collision specified by the
   --  Particles_Collision RID. Equivalent to GPUParticlesCollisionHeightField3D.heightfield_mask.
   procedure Particles_Collision_Set_Height_Field_Mask
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32);

   --  Creates a new fog volume and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all fog_volume_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is FogVolume.
   function Fog_Volume_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the shape of the fog volume to either RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID,
   --  RenderingServer.FOG_VOLUME_SHAPE_CONE, RenderingServer.FOG_VOLUME_SHAPE_CYLINDER,
   --  RenderingServer.FOG_VOLUME_SHAPE_BOX or RenderingServer.FOG_VOLUME_SHAPE_WORLD.
   procedure Fog_Volume_Set_Shape
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Shape      : Godot.RenderingServer.FogVolumeShape);

   --  Sets the size of the fog volume when shape is RenderingServer.FOG_VOLUME_SHAPE_ELLIPSOID,
   --  RenderingServer.FOG_VOLUME_SHAPE_CONE, RenderingServer.FOG_VOLUME_SHAPE_CYLINDER or
   --  RenderingServer.FOG_VOLUME_SHAPE_BOX.
   procedure Fog_Volume_Set_Size
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Size       : Godot.Vector3);

   --  Sets the Material of the fog volume. Can be either a FogMaterial or a custom ShaderMaterial.
   procedure Fog_Volume_Set_Material
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Material   : Godot.RID);

   --  Creates a new 3D visibility notifier object and adds it to the RenderingServer. It can be accessed with
   --  the RID that is returned. This RID will be used in all visibility_notifier_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  To place in a scene, attach this notifier to an instance using Instance_Set_Base using the returned RID.
   --  Note: The equivalent node is VisibleOnScreenNotifier3D.
   function Visibility_Notifier_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the AABB of the specified visibility notifier.
   procedure Visibility_Notifier_Set_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Notifier   : Godot.RID;
      Aabb_Value : Godot.AABB);

   --  Sets the methods to be called when the notifier enters or exits the view.
   procedure Visibility_Notifier_Set_Callbacks
     (Self           : Godot.RenderingServer.RenderingServer;
      Notifier       : Godot.RID;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable);

   --  Creates an occluder instance and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all occluder_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is Occluder3D (not to be confused with the OccluderInstance3D node).
   function Occluder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the mesh data for the given occluder RID, which controls the shape of the occlusion culling that will
   --  be performed.
   procedure Occluder_Set_Mesh
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array);

   --  Creates a 3D camera and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID will be used in all camera_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is Camera3D.
   function Camera_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets camera to use perspective projection. Objects on the screen becomes smaller when they are far away.
   procedure Camera_Set_Perspective
     (Self         : Godot.RenderingServer.RenderingServer;
      Camera       : Godot.RID;
      Fovy_Degrees : Float;
      Z_Near       : Float;
      Z_Far        : Float);

   --  Sets camera to use orthogonal projection, also known as orthographic projection. Objects remain the same
   --  size on the screen no matter how far away they are.
   procedure Camera_Set_Orthogonal
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float);

   --  Sets camera to use frustum projection. This mode allows adjusting the Offset argument to create "tilted
   --  frustum" effects.
   procedure Camera_Set_Frustum
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float);

   --  Sets camera to use any set of Projections. You can specify one projection for each view set on the
   --  viewport. If the views are offset (e.g. ocular distance) and/or skewed, this data can be provided through
   --  Offsets.
   --  Godot types: Projections is Array[Projection]; Offsets is Array[Transform3D].
   procedure Camera_Set_Xr_Projections
     (Self        : Godot.RenderingServer.RenderingServer;
      Camera      : Godot.RID;
      Projections : Godot.GArray;
      Offsets     : Godot.GArray := Godot.Empty);

   --  Sets Transform3D of camera.
   procedure Camera_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Camera    : Godot.RID;
      Transform : Godot.Transform3D);

   --  Sets the cull mask associated with this camera. The cull mask describes which 3D layers are rendered by
   --  this camera. Equivalent to Camera3D.cull_mask.
   procedure Camera_Set_Cull_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Layers : Interfaces.Unsigned_32);

   --  Sets the environment used by this camera. Equivalent to Camera3D.environment.
   procedure Camera_Set_Environment
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Env    : Godot.RID);

   --  Sets the camera_attributes created with Camera_Attributes_Create to the given camera.
   procedure Camera_Set_Camera_Attributes
     (Self    : Godot.RenderingServer.RenderingServer;
      Camera  : Godot.RID;
      Effects : Godot.RID);

   --  Sets the compositor used by this camera. Equivalent to Camera3D.compositor.
   procedure Camera_Set_Compositor
     (Self       : Godot.RenderingServer.RenderingServer;
      Camera     : Godot.RID;
      Compositor : Godot.RID);

   --  If true, preserves the horizontal aspect ratio which is equivalent to Camera3D.KEEP_WIDTH. If false,
   --  preserves the vertical aspect ratio which is equivalent to Camera3D.KEEP_HEIGHT.
   procedure Camera_Set_Use_Vertical_Aspect
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Enable : Boolean);

   --  Creates an empty viewport and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all viewport_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is Viewport.
   function Viewport_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  If true, the viewport uses augmented or virtual reality technologies. See XRInterface.
   procedure Viewport_Set_Use_Xr
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Use_Xr   : Boolean);

   --  Sets the viewport's Width and Height in pixels. Optionally the View_Count can be set to increase the
   --  number of view layers for stereo rendering.
   procedure Viewport_Set_Size
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Width      : Integer;
      Height     : Integer;
      View_Count : Integer := 1);

   --  If true, sets the viewport active, else sets it inactive.
   procedure Viewport_Set_Active
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Active   : Boolean);

   --  Sets the viewport's parent to the viewport specified by the Parent_Viewport RID.
   procedure Viewport_Set_Parent_Viewport
     (Self            : Godot.RenderingServer.RenderingServer;
      Viewport        : Godot.RID;
      Parent_Viewport : Godot.RID);

   --  Copies the viewport to a region of the screen specified by Rect. If Viewport_Set_Render_Direct_To_Screen
   --  is true, then the viewport does not use a framebuffer and the contents of the viewport are rendered
   --  directly to screen. However, note that the root viewport is drawn last, therefore it will draw over the
   --  screen. Accordingly, you must set the root viewport to an area that does not cover the area that you have
   --  attached this viewport to.
   --  For example, you can set the root viewport to not render at all with the following code:
   --
   --    func _ready():
   --        RenderingServer.viewport_attach_to_screen(get_viewport().get_viewport_rid(), Rect2())
   --        RenderingServer.viewport_attach_to_screen($Viewport.get_viewport_rid(), Rect2(0, 0, 600, 600))
   --
   --  Using this can result in significant optimization, especially on lower-end devices. However, it comes at
   --  the cost of having to manage your viewports manually. For further optimization, see
   --  Viewport_Set_Render_Direct_To_Screen.
   procedure Viewport_Attach_To_Screen
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Rect     : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Screen   : Integer := 0);

   --  If true, render the contents of the viewport directly to screen. This allows a low-level optimization
   --  where you can skip drawing a viewport to the root viewport. While this optimization can result in a
   --  significant increase in speed (especially on older devices), it comes at a cost of usability. When this is
   --  enabled, you cannot read from the viewport or from the screen_texture. You also lose the benefit of
   --  certain window settings, such as the various stretch modes. Another consequence to be aware of is that in
   --  2D the rendering happens in window coordinates, so if you have a viewport that is double the size of the
   --  window, and you set this, then only the portion that fits within the window will be drawn, no automatic
   --  scaling is possible, even if your game scene is significantly larger than the window size.
   procedure Viewport_Set_Render_Direct_To_Screen
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean);

   --  Sets the rendering mask associated with this Viewport. Only CanvasItem nodes with a matching rendering
   --  visibility layer will be rendered by this Viewport.
   procedure Viewport_Set_Canvas_Cull_Mask
     (Self             : Godot.RenderingServer.RenderingServer;
      Viewport         : Godot.RID;
      Canvas_Cull_Mask : Interfaces.Unsigned_32);

   --  Sets the 3D resolution scaling mode. Bilinear scaling renders at different resolution to either
   --  undersample or supersample the viewport. FidelityFX Super Resolution 1.0, abbreviated to FSR, is an
   --  upscaling technology that produces high quality images at fast framerates by using a spatially aware
   --  upscaling algorithm. FSR is slightly more expensive than bilinear, but it produces significantly higher
   --  image quality. FSR should be used where possible.
   procedure Viewport_Set_Scaling_3d_Mode
     (Self            : Godot.RenderingServer.RenderingServer;
      Viewport        : Godot.RID;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode);

   --  Scales the 3D render buffer based on the viewport size uses an image filter specified in
   --  ViewportScaling3DMode to scale the output image to the full viewport size. Values lower than 1.0 can be
   --  used to speed up 3D rendering at the cost of quality (undersampling). Values greater than 1.0 are only
   --  valid for bilinear mode and can be used to improve 3D rendering quality at a high performance cost
   --  (supersampling). See also ViewportMSAA for multi-sample antialiasing, which is significantly cheaper but
   --  only smoothens the edges of polygons.
   --  When using FSR upscaling, AMD recommends exposing the following values as preset options to users "Ultra
   --  Quality: 0.77", "Quality: 0.67", "Balanced: 0.59", "Performance: 0.5" instead of exposing the entire
   --  scale.
   procedure Viewport_Set_Scaling_3d_Scale
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Scale    : Float);

   --  Determines how sharp the upscaled image will be when using the FSR upscaling mode. Sharpness halves with
   --  every whole number. Values go from 0.0 (sharpest) to 2.0. Values above 2.0 won't make a visible
   --  difference.
   procedure Viewport_Set_Fsr_Sharpness
     (Self      : Godot.RenderingServer.RenderingServer;
      Viewport  : Godot.RID;
      Sharpness : Float);

   --  Affects the final texture sharpness by reading from a lower or higher mipmap (also called "texture LOD
   --  bias"). Negative values make mipmapped textures sharper but grainier when viewed at a distance, while
   --  positive values make mipmapped textures blurrier (even when up close). To get sharper textures at a
   --  distance without introducing too much graininess, set this between -0.75 and 0.0. Enabling temporal
   --  antialiasing (ProjectSettings.rendering/anti_aliasing/quality/use_taa) can help reduce the graininess
   --  visible when using negative mipmap bias.
   --  Note: When the 3D scaling mode is set to FSR 1.0, this value is used to adjust the automatic mipmap bias
   --  which is calculated internally based on the scale factor. The formula for this is -log2(1.0 / scale) +
   --  mipmap_bias.
   --  Note: This method is only supported in the Forward+ and Mobile renderers, not Compatibility. In
   --  Compatibility, this method is always treated as if Mipmap_Bias was set to 0.0.
   procedure Viewport_Set_Texture_Mipmap_Bias
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Mipmap_Bias : Float);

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
   procedure Viewport_Set_Anisotropic_Filtering_Level
     (Self                        : Godot.RenderingServer.RenderingServer;
      Viewport                    : Godot.RID;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering);

   --  Sets when the viewport should be updated.
   procedure Viewport_Set_Update_Mode
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Update_Mode : Godot.RenderingServer.ViewportUpdateMode);

   --  Returns the viewport's update mode.
   --  Warning: Calling this from any thread other than the rendering thread will be detrimental to performance.
   function Viewport_Get_Update_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RenderingServer.ViewportUpdateMode;

   --  Sets the clear mode of a viewport.
   procedure Viewport_Set_Clear_Mode
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Clear_Mode : Godot.RenderingServer.ViewportClearMode);

   --  Returns the render target for the viewport.
   function Viewport_Get_Render_Target
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RID;

   --  Returns the viewport's last rendered frame.
   function Viewport_Get_Texture
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RID;

   --  If true, the viewport's 3D elements are not rendered.
   procedure Viewport_Set_Disable_3d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Disable  : Boolean);

   --  If true, the viewport's canvas (i.e. 2D and GUI elements) is not rendered.
   procedure Viewport_Set_Disable_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Disable  : Boolean);

   --  Sets the viewport's environment mode which allows enabling or disabling rendering of 3D environment over
   --  2D canvas. When disabled, 2D will not be affected by the environment. When enabled, 2D will be affected by
   --  the environment if the environment background mode is ENV_BG_CANVAS. The default behavior is to inherit
   --  the setting from the viewport's parent. If the topmost parent is also set to VIEWPORT_ENVIRONMENT_INHERIT,
   --  then the behavior will be the same as if it was set to VIEWPORT_ENVIRONMENT_ENABLED.
   procedure Viewport_Set_Environment_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportEnvironmentMode);

   --  Sets a viewport's camera.
   procedure Viewport_Attach_Camera
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Camera   : Godot.RID);

   --  Sets a viewport's scenario. The scenario contains information about environment information, reflection
   --  atlas, etc.
   procedure Viewport_Set_Scenario
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Scenario : Godot.RID);

   --  Sets a viewport's canvas.
   procedure Viewport_Attach_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID);

   --  Detaches a viewport from a canvas.
   procedure Viewport_Remove_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID);

   --  If true, canvas item transforms (i.e. origin position) are snapped to the nearest pixel when rendering.
   --  This can lead to a crisper appearance at the cost of less smooth movement, especially when Camera2D
   --  smoothing is enabled. Equivalent to ProjectSettings.rendering/2d/snap/snap_2d_transforms_to_pixel.
   procedure Viewport_Set_Snap_2d_Transforms_To_Pixel
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean);

   --  If true, canvas item vertices (i.e. polygon points) are snapped to the nearest pixel when rendering. This
   --  can lead to a crisper appearance at the cost of less smooth movement, especially when Camera2D smoothing
   --  is enabled. Equivalent to ProjectSettings.rendering/2d/snap/snap_2d_vertices_to_pixel.
   procedure Viewport_Set_Snap_2d_Vertices_To_Pixel
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean);

   --  Sets the default texture filtering mode for the specified Viewport RID.
   procedure Viewport_Set_Default_Canvas_Item_Texture_Filter
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Filter   : Godot.RenderingServer.CanvasItemTextureFilter);

   --  Sets the default texture repeat mode for the specified Viewport RID.
   procedure Viewport_Set_Default_Canvas_Item_Texture_Repeat
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Repeat   : Godot.RenderingServer.CanvasItemTextureRepeat);

   --  Sets the transformation of a viewport's canvas.
   procedure Viewport_Set_Canvas_Transform
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Offset   : Godot.Transform2D);

   --  Sets the stacking order for a viewport's canvas.
   --  Layer is the actual canvas layer, while Sublayer specifies the stacking order of the canvas among those in
   --  the same layer.
   --  Note: Layer should be between CANVAS_LAYER_MIN and CANVAS_LAYER_MAX (inclusive). Any other value will wrap
   --  around.
   procedure Viewport_Set_Canvas_Stacking
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Layer    : Integer;
      Sublayer : Integer);

   --  If true, the viewport renders its background as transparent.
   procedure Viewport_Set_Transparent_Background
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean);

   --  Sets the viewport's global transformation matrix.
   procedure Viewport_Set_Global_Canvas_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Viewport  : Godot.RID;
      Transform : Godot.Transform2D);

   --  Sets the viewport's 2D signed distance field ProjectSettings.rendering/2d/sdf/oversize and
   --  ProjectSettings.rendering/2d/sdf/scale. This is used when sampling the signed distance field in CanvasItem
   --  shaders as well as GPUParticles2D collision. This is not used by SDFGI in 3D rendering.
   procedure Viewport_Set_Sdf_Oversize_And_Scale
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Oversize : Godot.RenderingServer.ViewportSDFOversize;
      Scale    : Godot.RenderingServer.ViewportSDFScale);

   --  Sets the Size of the shadow atlas's images (used for omni and spot lights) on the viewport specified by
   --  the Viewport RID. The value is rounded up to the nearest power of 2. If Use_16_Bits is true, use 16 bits
   --  for the omni/spot shadow depth map. Enabling this results in shadows having less precision and may result
   --  in shadow acne, but can lead to performance improvements on some devices.
   --  Note: If this is set to 0, no positional shadows will be visible at all. This can improve performance
   --  significantly on low-end systems by reducing both the CPU and GPU load (as fewer draw calls are needed to
   --  draw the scene without shadows).
   procedure Viewport_Set_Positional_Shadow_Atlas_Size
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Size        : Integer;
      Use_16_Bits : Boolean := False);

   --  Sets the number of subdivisions to use in the specified shadow atlas Quadrant for omni and spot shadows.
   --  See also Viewport.Set_Positional_Shadow_Atlas_Quadrant_Subdiv.
   procedure Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Quadrant    : Integer;
      Subdivision : Integer);

   --  Sets the multisample antialiasing mode for 3D on the specified Viewport RID. Equivalent to
   --  ProjectSettings.rendering/anti_aliasing/quality/msaa_3d or Viewport.msaa_3d.
   procedure Viewport_Set_Msaa_3d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Msaa     : Godot.RenderingServer.ViewportMSAA);

   --  Sets the multisample antialiasing mode for 2D/Canvas on the specified Viewport RID. Equivalent to
   --  ProjectSettings.rendering/anti_aliasing/quality/msaa_2d or Viewport.msaa_2d.
   procedure Viewport_Set_Msaa_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Msaa     : Godot.RenderingServer.ViewportMSAA);

   --  If true, 2D rendering will use a high dynamic range (HDR) RGBA16 format framebuffer. Additionally, 2D
   --  rendering will be performed on linear values and will be converted using the appropriate transfer function
   --  immediately before blitting to the screen (if the Viewport is attached to the screen).
   --  Practically speaking, this means that the end result of the Viewport will not be clamped to the 0-1 range
   --  and can be used in 3D rendering without color encoding adjustments. This allows 2D rendering to take
   --  advantage of effects requiring high dynamic range (e.g. 2D glow) as well as substantially improves the
   --  appearance of effects requiring highly detailed gradients. This setting has the same effect as
   --  Viewport.use_hdr_2d.
   procedure Viewport_Set_Use_Hdr_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean);

   --  Sets the viewport's screen-space antialiasing mode. Equivalent to
   --  ProjectSettings.rendering/anti_aliasing/quality/screen_space_aa or Viewport.screen_space_aa.
   procedure Viewport_Set_Screen_Space_Aa
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportScreenSpaceAA);

   --  If true, use temporal antialiasing. Equivalent to ProjectSettings.rendering/anti_aliasing/quality/use_taa
   --  or Viewport.use_taa.
   procedure Viewport_Set_Use_Taa
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean);

   --  Equivalent to Viewport.use_debanding. See also
   --  ProjectSettings.rendering/anti_aliasing/quality/use_debanding.
   procedure Viewport_Set_Use_Debanding
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean);

   --  If true, enables occlusion culling on the specified viewport. Equivalent to
   --  ProjectSettings.rendering/occlusion_culling/use_occlusion_culling.
   procedure Viewport_Set_Use_Occlusion_Culling
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean);

   --  Sets the ProjectSettings.rendering/occlusion_culling/occlusion_rays_per_thread to use for occlusion
   --  culling. This parameter is global and cannot be set on a per-viewport basis.
   procedure Viewport_Set_Occlusion_Rays_Per_Thread
     (Self            : Godot.RenderingServer.RenderingServer;
      Rays_Per_Thread : Integer);

   --  Sets the ProjectSettings.rendering/occlusion_culling/bvh_build_quality to use for occlusion culling. This
   --  parameter is global and cannot be set on a per-viewport basis.
   procedure Viewport_Set_Occlusion_Culling_Build_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ViewportOcclusionCullingBuildQuality);

   --  Returns a statistic about the rendering engine which can be used for performance profiling. This is
   --  separated into render pass Type_Values, each of them having the same Infos you can query (different passes
   --  will return different values).
   --  See also Get_Rendering_Info, which returns global information across all viewports.
   --  Note: Viewport rendering information is not available until at least 2 frames have been rendered by the
   --  engine. If rendering information is not available, Viewport_Get_Render_Info returns 0. To print rendering
   --  information in _ready() successfully, use the following:
   --
   --    func _ready():
   --        for _i in 2:
   --            await get_tree().process_frame
   --
   --        print(
   --                RenderingServer.viewport_get_render_info(get_viewport().get_viewport_rid(),
   --                RenderingServer.VIEWPORT_RENDER_INFO_TYPE_VISIBLE,
   --                RenderingServer.VIEWPORT_RENDER_INFO_DRAW_CALLS_IN_FRAME)
   --        )
   function Viewport_Get_Render_Info
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Type_Value : Godot.RenderingServer.ViewportRenderInfoType;
      Info       : Godot.RenderingServer.ViewportRenderInfo) return Integer;

   --  Sets the debug draw mode of a viewport.
   procedure Viewport_Set_Debug_Draw
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Draw     : Godot.RenderingServer.ViewportDebugDraw);

   --  Sets the measurement for the given Viewport RID (obtained using Viewport.Get_Viewport_Rid). Once enabled,
   --  Viewport_Get_Measured_Render_Time_Cpu and Viewport_Get_Measured_Render_Time_Gpu will return values greater
   --  than 0.0 when queried with the given Viewport.
   procedure Viewport_Set_Measure_Render_Time
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean);

   --  Returns the CPU time taken to render the last frame in milliseconds. This only includes time spent in
   --  rendering-related operations; scripts' _process functions and other engine subsystems are not included in
   --  this readout. To get a complete readout of CPU time spent to render the scene, sum the render times of all
   --  viewports that are drawn every frame plus Get_Frame_Setup_Time_Cpu. Unlike Engine.Get_Frames_Per_Second,
   --  this method will accurately reflect CPU utilization even if framerate is capped via V-Sync or
   --  Engine.max_fps. See also Viewport_Get_Measured_Render_Time_Gpu.
   --  Note: Requires measurements to be enabled on the specified Viewport using
   --  Viewport_Set_Measure_Render_Time. Otherwise, this method returns 0.0.
   function Viewport_Get_Measured_Render_Time_Cpu
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Long_Float;

   --  Returns the GPU time taken to render the last frame in milliseconds. To get a complete readout of GPU time
   --  spent to render the scene, sum the render times of all viewports that are drawn every frame. Unlike
   --  Engine.Get_Frames_Per_Second, this method accurately reflects GPU utilization even if framerate is capped
   --  via V-Sync or Engine.max_fps. See also Viewport_Get_Measured_Render_Time_Cpu.
   --  Note: Requires measurements to be enabled on the specified Viewport using
   --  Viewport_Set_Measure_Render_Time. Otherwise, this method returns 0.0.
   --  Note: When GPU utilization is low enough during a certain period of time, GPUs will decrease their power
   --  state (which in turn decreases core and memory clock speeds). This can cause the reported GPU time to
   --  increase if GPU utilization is kept low enough by a framerate cap (compared to what it would be at the
   --  GPU's highest power state). Keep this in mind when benchmarking using
   --  Viewport_Get_Measured_Render_Time_Gpu. This behavior can be overridden in the graphics driver settings at
   --  the cost of higher power usage.
   function Viewport_Get_Measured_Render_Time_Gpu
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Long_Float;

   --  Sets the Variable Rate Shading (VRS) mode for the viewport. If the GPU does not support VRS, this property
   --  is ignored. Equivalent to ProjectSettings.rendering/vrs/mode.
   procedure Viewport_Set_Vrs_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportVRSMode);

   --  Sets the update mode for Variable Rate Shading (VRS) for the viewport. VRS requires the input texture to
   --  be converted to the format usable by the VRS method supported by the hardware. The update mode defines how
   --  often this happens. If the GPU does not support VRS, or VRS is not enabled, this property is ignored.
   --  If set to RenderingServer.VIEWPORT_VRS_UPDATE_ONCE, the input texture is copied once and the mode is
   --  changed to RenderingServer.VIEWPORT_VRS_UPDATE_DISABLED.
   procedure Viewport_Set_Vrs_Update_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportVRSUpdateMode);

   --  The texture to use when the VRS mode is set to RenderingServer.VIEWPORT_VRS_TEXTURE. Equivalent to
   --  ProjectSettings.rendering/vrs/texture.
   procedure Viewport_Set_Vrs_Texture
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Texture  : Godot.RID);

   --  Creates an empty sky and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID will be used in all sky_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   function Sky_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the Radiance_Size of the sky specified by the Sky RID (in pixels). Equivalent to Sky.radiance_size.
   procedure Sky_Set_Radiance_Size
     (Self          : Godot.RenderingServer.RenderingServer;
      Sky           : Godot.RID;
      Radiance_Size : Integer);

   --  Sets the process Mode of the sky specified by the Sky RID. Equivalent to Sky.process_mode.
   procedure Sky_Set_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Sky  : Godot.RID;
      Mode : Godot.RenderingServer.SkyMode);

   --  Sets the material that the sky uses to render the background, ambient and reflection maps.
   procedure Sky_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Sky      : Godot.RID;
      Material : Godot.RID);

   --  Generates and returns an Image containing the radiance map for the specified Sky RID. This supports
   --  built-in sky material and custom sky shaders. If Bake_Irradiance is true, the irradiance map is saved
   --  instead of the radiance map. The radiance map is used to render reflected light, while the irradiance map
   --  is used to render ambient light. See also Environment_Bake_Panorama.
   --  Note: The image is saved using linear encoding without any tonemapping performed, which means it will look
   --  too dark if viewed directly in an image editor. Energy values above 1.0 can be used to brighten the
   --  resulting image.
   --  Note: Size should be a 2:1 aspect ratio for the generated panorama to have square pixels. For radiance
   --  maps, there is no point in using a height greater than Sky.radiance_size, as it won't increase detail.
   --  Irradiance maps only contain low-frequency data, so there is usually no point in going past a size of
   --  128x64 pixels when saving an irradiance map.
   function Sky_Bake_Panorama
     (Self            : Godot.RenderingServer.RenderingServer;
      Sky             : Godot.RID;
      Energy          : Float;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class;

   --  Creates a new rendering effect and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   function Compositor_Effect_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Enables/disables this rendering effect.
   procedure Compositor_Effect_Set_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Effect  : Godot.RID;
      Enabled : Boolean);

   --  Sets the callback type (Callback_Type) and callback method(Callback) for this rendering effect.
   procedure Compositor_Effect_Set_Callback
     (Self          : Godot.RenderingServer.RenderingServer;
      Effect        : Godot.RID;
      Callback_Type : Godot.RenderingServer.CompositorEffectCallbackType;
      Callback      : Godot.Callable);

   --  Sets the flag (Flag) for this rendering effect to true or false (Set).
   procedure Compositor_Effect_Set_Flag
     (Self   : Godot.RenderingServer.RenderingServer;
      Effect : Godot.RID;
      Flag   : Godot.RenderingServer.CompositorEffectFlags;
      Set    : Boolean);

   --  Creates a new compositor and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   function Compositor_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the compositor effects for the specified compositor RID. Effects should be an array containing RIDs
   --  created with Compositor_Effect_Create.
   --  Godot types: Effects is Array[RID].
   procedure Compositor_Set_Compositor_Effects
     (Self       : Godot.RenderingServer.RenderingServer;
      Compositor : Godot.RID;
      Effects    : Godot.GArray);

   --  Creates an environment and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all environment_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is Environment.
   function Environment_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the environment's background mode. Equivalent to Environment.background_mode.
   procedure Environment_Set_Background
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Bg   : Godot.RenderingServer.EnvironmentBG);

   --  Sets the camera ID to be used as environment background.
   procedure Environment_Set_Camera_Id
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Id   : Integer);

   --  Sets the Sky to be used as the environment's background when using BGMode sky. Equivalent to
   --  Environment.sky.
   procedure Environment_Set_Sky
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Sky  : Godot.RID);

   --  Sets a custom field of view for the background Sky. Equivalent to Environment.sky_custom_fov.
   procedure Environment_Set_Sky_Custom_Fov
     (Self  : Godot.RenderingServer.RenderingServer;
      Env   : Godot.RID;
      Scale : Float);

   --  Sets the rotation of the background Sky expressed as a Basis. Equivalent to Environment.sky_rotation,
   --  where the rotation vector is used to construct the Basis.
   procedure Environment_Set_Sky_Orientation
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Orientation : Godot.Basis);

   --  Color displayed for clear areas of the scene. Only effective if using the ENV_BG_COLOR background mode.
   procedure Environment_Set_Bg_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets the intensity of the background color.
   procedure Environment_Set_Bg_Energy
     (Self           : Godot.RenderingServer.RenderingServer;
      Env            : Godot.RID;
      Multiplier     : Float;
      Exposure_Value : Float);

   --  Sets the maximum layer to use if using Canvas background mode.
   procedure Environment_Set_Canvas_Max_Layer
     (Self      : Godot.RenderingServer.RenderingServer;
      Env       : Godot.RID;
      Max_Layer : Integer);

   --  Sets the values to be used for ambient light rendering. See Environment for more details.
   procedure Environment_Set_Ambient_Light
     (Self              : Godot.RenderingServer.RenderingServer;
      Env               : Godot.RID;
      Color_Value       : Godot.Color;
      Ambient           : Godot.RenderingServer.EnvironmentAmbientSource := Godot.RenderingServer.ENV_AMBIENT_SOURCE_BG;
      Energy            : Float := 1.0;
      Sky_Contribution  : Float := 0.0;
      Reflection_Source : Godot.RenderingServer.EnvironmentReflectionSource :=
        Godot.RenderingServer.ENV_REFLECTION_SOURCE_BG);

   --  Configures glow for the specified environment RID. See glow_* properties in Environment for more
   --  information.
   procedure Environment_Set_Glow
     (Self                : Godot.RenderingServer.RenderingServer;
      Env                 : Godot.RID;
      Enable              : Boolean;
      Levels              : Godot.PackedFloat32Array;
      Intensity           : Float;
      Strength            : Float;
      Mix                 : Float;
      Bloom_Threshold     : Float;
      Blend_Mode          : Godot.RenderingServer.EnvironmentGlowBlendMode;
      Hdr_Bleed_Threshold : Float;
      Hdr_Bleed_Scale     : Float;
      Hdr_Luminance_Cap   : Float;
      Glow_Map_Strength   : Float;
      Glow_Map            : Godot.RID);

   --  Sets the variables to be used with the "tonemap" post-process effect. See Environment for more details.
   procedure Environment_Set_Tonemap
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Tone_Mapper : Godot.RenderingServer.EnvironmentToneMapper;
      Exposure    : Float;
      White       : Float);

   --  See Environment.tonemap_agx_contrast for more details.
   procedure Environment_Set_Tonemap_Agx_Contrast
     (Self         : Godot.RenderingServer.RenderingServer;
      Env          : Godot.RID;
      Agx_Contrast : Float);

   --  Sets the values to be used with the "adjustments" post-process effect. See Environment for more details.
   procedure Environment_Set_Adjustment
     (Self                    : Godot.RenderingServer.RenderingServer;
      Env                     : Godot.RID;
      Enable                  : Boolean;
      Brightness              : Float;
      Contrast                : Float;
      Saturation              : Float;
      Use_1d_Color_Correction : Boolean;
      Color_Correction        : Godot.RID);

   --  Sets the variables to be used with the screen-space reflections (SSR) post-process effect. See Environment
   --  for more details.
   procedure Environment_Set_Ssr
     (Self            : Godot.RenderingServer.RenderingServer;
      Env             : Godot.RID;
      Enable          : Boolean;
      Max_Steps       : Integer;
      Fade_In         : Float;
      Fade_Out        : Float;
      Depth_Tolerance : Float);

   --  Sets the variables to be used with the screen-space ambient occlusion (SSAO) post-process effect. See
   --  Environment for more details.
   procedure Environment_Set_Ssao
     (Self              : Godot.RenderingServer.RenderingServer;
      Env               : Godot.RID;
      Enable            : Boolean;
      Radius            : Float;
      Intensity         : Float;
      Power             : Float;
      Detail            : Float;
      Horizon           : Float;
      Sharpness         : Float;
      Light_Affect      : Float;
      Ao_Channel_Affect : Float);

   --  Configures fog for the specified environment RID. See fog_* properties in Environment for more
   --  information.
   procedure Environment_Set_Fog
     (Self               : Godot.RenderingServer.RenderingServer;
      Env                : Godot.RID;
      Enable             : Boolean;
      Light_Color        : Godot.Color;
      Light_Energy       : Float;
      Sun_Scatter        : Float;
      Density            : Float;
      Height             : Float;
      Height_Density     : Float;
      Aerial_Perspective : Float;
      Sky_Affect         : Float;
      Fog_Mode           : Godot.RenderingServer.EnvironmentFogMode := Godot.RenderingServer.ENV_FOG_MODE_EXPONENTIAL);

   --  Configures fog depth for the specified environment RID. Only has an effect when the fog mode of the
   --  environment is ENV_FOG_MODE_DEPTH. See fog_depth_* properties in Environment for more information.
   procedure Environment_Set_Fog_Depth
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Curve       : Float;
      Begin_Value : Float;
      End_Value   : Float);

   --  Configures signed distance field global illumination for the specified environment RID. See sdfgi_*
   --  properties in Environment for more information.
   procedure Environment_Set_Sdfgi
     (Self            : Godot.RenderingServer.RenderingServer;
      Env             : Godot.RID;
      Enable          : Boolean;
      Cascades        : Integer;
      Min_Cell_Size   : Float;
      Y_Scale         : Godot.RenderingServer.EnvironmentSDFGIYScale;
      Use_Occlusion   : Boolean;
      Bounce_Feedback : Float;
      Read_Sky        : Boolean;
      Energy          : Float;
      Normal_Bias     : Float;
      Probe_Bias      : Float);

   --  Sets the variables to be used with the volumetric fog post-process effect. See Environment for more
   --  details.
   procedure Environment_Set_Volumetric_Fog
     (Self                         : Godot.RenderingServer.RenderingServer;
      Env                          : Godot.RID;
      Enable                       : Boolean;
      Density                      : Float;
      Albedo                       : Godot.Color;
      Emission                     : Godot.Color;
      Emission_Energy              : Float;
      Anisotropy                   : Float;
      Length                       : Float;
      Detail_Spread                : Float;
      Gi_Inject                    : Float;
      Temporal_Reprojection        : Boolean;
      Temporal_Reprojection_Amount : Float;
      Ambient_Inject               : Float;
      Sky_Affect                   : Float);

   --  If Enable is true, enables bicubic upscaling for glow which improves quality at the cost of performance.
   --  Equivalent to ProjectSettings.rendering/environment/glow/upscale_mode.
   --  Note: This setting is only effective when using the Forward+ or Mobile rendering methods, as Compatibility
   --  uses a different glow implementation.
   procedure Environment_Glow_Set_Use_Bicubic_Upscale
     (Self   : Godot.RenderingServer.RenderingServer;
      Enable : Boolean);

   --  Sets whether screen-space reflections will be rendered at full or half size. Half size is faster, but may
   --  look pixelated or cause flickering.
   procedure Environment_Set_Ssr_Half_Size (Self : Godot.RenderingServer.RenderingServer; Half_Size : Boolean);

   procedure Environment_Set_Ssr_Roughness_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.EnvironmentSSRRoughnessQuality);

   --  Sets the quality level of the screen-space ambient occlusion (SSAO) post-process effect. See Environment
   --  for more details.
   procedure Environment_Set_Ssao_Quality
     (Self            : Godot.RenderingServer.RenderingServer;
      Quality         : Godot.RenderingServer.EnvironmentSSAOQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float);

   --  Sets the quality level of the screen-space indirect lighting (SSIL) post-process effect. See Environment
   --  for more details.
   procedure Environment_Set_Ssil_Quality
     (Self            : Godot.RenderingServer.RenderingServer;
      Quality         : Godot.RenderingServer.EnvironmentSSILQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float);

   --  Sets the number of rays to throw per frame when computing signed distance field global illumination.
   --  Equivalent to ProjectSettings.rendering/global_illumination/sdfgi/probe_ray_count.
   procedure Environment_Set_Sdfgi_Ray_Count
     (Self      : Godot.RenderingServer.RenderingServer;
      Ray_Count : Godot.RenderingServer.EnvironmentSDFGIRayCount);

   --  Sets the number of frames to use for converging signed distance field global illumination. Equivalent to
   --  ProjectSettings.rendering/global_illumination/sdfgi/frames_to_converge.
   procedure Environment_Set_Sdfgi_Frames_To_Converge
     (Self   : Godot.RenderingServer.RenderingServer;
      Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToConverge);

   --  Sets the update speed for dynamic lights' indirect lighting when computing signed distance field global
   --  illumination. Equivalent to ProjectSettings.rendering/global_illumination/sdfgi/frames_to_update_lights.
   procedure Environment_Set_Sdfgi_Frames_To_Update_Light
     (Self   : Godot.RenderingServer.RenderingServer;
      Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToUpdateLight);

   --  Sets the resolution of the volumetric fog's froxel buffer. Size is modified by the screen's aspect ratio
   --  and then used to set the width and height of the buffer. While Depth is directly used to set the depth of
   --  the buffer.
   procedure Environment_Set_Volumetric_Fog_Volume_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Size  : Integer;
      Depth : Integer);

   --  Enables filtering of the volumetric fog scattering buffer. This results in much smoother volumes with very
   --  few under-sampling artifacts.
   procedure Environment_Set_Volumetric_Fog_Filter_Active
     (Self   : Godot.RenderingServer.RenderingServer;
      Active : Boolean);

   --  Generates and returns an Image containing the radiance map for the specified Environment RID's sky. This
   --  supports built-in sky material and custom sky shaders. If Bake_Irradiance is true, the irradiance map is
   --  saved instead of the radiance map. The radiance map is used to render reflected light, while the
   --  irradiance map is used to render ambient light. See also Sky_Bake_Panorama.
   --  Note: The image is saved using linear encoding without any tonemapping performed, which means it will look
   --  too dark if viewed directly in an image editor.
   --  Note: Size should be a 2:1 aspect ratio for the generated panorama to have square pixels. For radiance
   --  maps, there is no point in using a height greater than Sky.radiance_size, as it won't increase detail.
   --  Irradiance maps only contain low-frequency data, so there is usually no point in going past a size of
   --  128x64 pixels when saving an irradiance map.
   function Environment_Bake_Panorama
     (Self            : Godot.RenderingServer.RenderingServer;
      Environment     : Godot.RID;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class;

   --  Sets the screen-space roughness limiter parameters, such as whether it should be enabled and its
   --  thresholds. Equivalent to ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/enabled,
   --  ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/amount and
   --  ProjectSettings.rendering/anti_aliasing/screen_space_roughness_limiter/limit.
   procedure Screen_Space_Roughness_Limiter_Set_Active
     (Self   : Godot.RenderingServer.RenderingServer;
      Enable : Boolean;
      Amount : Float;
      Limit  : Float);

   --  Sets ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_quality to use when
   --  rendering materials that have subsurface scattering enabled.
   procedure Sub_Surface_Scattering_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.SubSurfaceScatteringQuality);

   --  Sets the ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_scale and
   --  ProjectSettings.rendering/environment/subsurface_scattering/subsurface_scattering_depth_scale to use when
   --  rendering materials that have subsurface scattering enabled.
   procedure Sub_Surface_Scattering_Set_Scale
     (Self        : Godot.RenderingServer.RenderingServer;
      Scale       : Float;
      Depth_Scale : Float);

   --  Creates a camera attributes object and adds it to the RenderingServer. It can be accessed with the RID
   --  that is returned. This RID will be used in all camera_attributes_ RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is CameraAttributes.
   function Camera_Attributes_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the quality level of the DOF blur effect to Quality. Use_Jitter can be used to jitter samples taken
   --  during the blur pass to hide artifacts at the cost of looking more fuzzy.
   procedure Camera_Attributes_Set_Dof_Blur_Quality
     (Self       : Godot.RenderingServer.RenderingServer;
      Quality    : Godot.RenderingServer.DOFBlurQuality;
      Use_Jitter : Boolean);

   --  Sets the shape of the DOF bokeh pattern to Shape. Different shapes may be used to achieve artistic effect,
   --  or to meet performance targets.
   procedure Camera_Attributes_Set_Dof_Blur_Bokeh_Shape
     (Self  : Godot.RenderingServer.RenderingServer;
      Shape : Godot.RenderingServer.DOFBokehShape);

   --  Sets the parameters to use with the DOF blur effect. These parameters take on the same meaning as their
   --  counterparts in CameraAttributesPractical.
   procedure Camera_Attributes_Set_Dof_Blur
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Far_Enable        : Boolean;
      Far_Distance      : Float;
      Far_Transition    : Float;
      Near_Enable       : Boolean;
      Near_Distance     : Float;
      Near_Transition   : Float;
      Amount            : Float);

   --  Sets the exposure values that will be used by the renderers. The normalization amount is used to bake a
   --  given Exposure Value (EV) into rendering calculations to reduce the dynamic range of the scene.
   --  The normalization factor can be calculated from exposure value (EV100) as follows:
   --
   --    func get_exposure_normalization(ev100: float):
   --        return 1.0 / (pow(2.0, ev100) * 1.2)
   --
   --  The exposure value can be calculated from aperture (in f-stops), shutter speed (in seconds), and
   --  sensitivity (in ISO) as follows:
   --
   --    func get_exposure(aperture: float, shutter_speed: float, sensitivity: float):
   --        return log((aperture * aperture) / shutter_speed * (100.0 / sensitivity)) / log(2)
   procedure Camera_Attributes_Set_Exposure
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Multiplier        : Float;
      Normalization     : Float);

   --  Sets the parameters to use with the auto-exposure effect. These parameters take on the same meaning as
   --  their counterparts in CameraAttributes and CameraAttributesPractical.
   procedure Camera_Attributes_Set_Auto_Exposure
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Enable            : Boolean;
      Min_Sensitivity   : Float;
      Max_Sensitivity   : Float;
      Speed             : Float;
      Scale             : Float);

   --  Creates a scenario and adds it to the RenderingServer. It can be accessed with the RID that is returned.
   --  This RID will be used in all scenario_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  The scenario is the 3D world that all the visual instances exist in.
   function Scenario_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the environment that will be used with this scenario. See also Environment.
   procedure Scenario_Set_Environment
     (Self        : Godot.RenderingServer.RenderingServer;
      Scenario    : Godot.RID;
      Environment : Godot.RID);

   --  Sets the fallback environment to be used by this scenario. The fallback environment is used if no
   --  environment is set. Internally, this is used by the editor to provide a default environment.
   procedure Scenario_Set_Fallback_Environment
     (Self        : Godot.RenderingServer.RenderingServer;
      Scenario    : Godot.RID;
      Environment : Godot.RID);

   --  Sets the camera attributes (Effects) that will be used with this scenario. See also CameraAttributes.
   procedure Scenario_Set_Camera_Attributes
     (Self     : Godot.RenderingServer.RenderingServer;
      Scenario : Godot.RID;
      Effects  : Godot.RID);

   --  Sets the compositor (Compositor) that will be used with this scenario. See also Compositor.
   procedure Scenario_Set_Compositor
     (Self       : Godot.RenderingServer.RenderingServer;
      Scenario   : Godot.RID;
      Compositor : Godot.RID);

   --  Creates a visual instance, adds it to the RenderingServer, and sets both base and scenario. It can be
   --  accessed with the RID that is returned. This RID will be used in all instance_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  This is a shorthand for using Instance_Create and setting the base and scenario manually.
   function Instance_Create_2
     (Self     : Godot.RenderingServer.RenderingServer;
      Base     : Godot.RID;
      Scenario : Godot.RID) return Godot.RID;

   --  Creates a visual instance and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all instance_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  An instance is a way of placing a 3D object in the scenario. Objects like particles, meshes, reflection
   --  probes and decals need to be associated with an instance to be visible in the scenario using
   --  Instance_Set_Base.
   --  Note: The equivalent node is VisualInstance3D.
   function Instance_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the base of the instance. A base can be any of the 3D objects that are created in the RenderingServer
   --  that can be displayed. For example, any of the light types, mesh, multimesh, particle system, reflection
   --  probe, decal, lightmap, voxel GI and visibility notifiers are all types that can be set as the base of an
   --  instance in order to be displayed in the scenario.
   procedure Instance_Set_Base
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Base     : Godot.RID);

   --  Sets the scenario that the instance is in. The scenario is the 3D world that the objects will be displayed
   --  in.
   procedure Instance_Set_Scenario
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Scenario : Godot.RID);

   --  Sets the render layers that this instance will be drawn to. Equivalent to VisualInstance3D.layers.
   procedure Instance_Set_Layer_Mask
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Mask     : Interfaces.Unsigned_32);

   --  Sets the sorting offset and switches between using the bounding box or instance origin for depth sorting.
   procedure Instance_Set_Pivot_Data
     (Self            : Godot.RenderingServer.RenderingServer;
      Instance        : Godot.RID;
      Sorting_Offset  : Float;
      Use_Aabb_Center : Boolean);

   --  Sets the world space transform of the instance. Equivalent to Node3D.global_transform.
   procedure Instance_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Transform : Godot.Transform3D);

   --  Attaches a unique Object ID to instance. Object ID must be attached to instance for proper culling with
   --  Instances_Cull_Aabb, Instances_Cull_Convex, and Instances_Cull_Ray.
   procedure Instance_Attach_Object_Instance_Id
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Id       : Interfaces.Unsigned_64);

   --  Sets the weight for a given blend shape associated with this instance.
   procedure Instance_Set_Blend_Shape_Weight
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Shape    : Integer;
      Weight   : Float);

   --  Sets the override material of a specific surface. Equivalent to
   --  MeshInstance3D.Set_Surface_Override_Material.
   procedure Instance_Set_Surface_Override_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID);

   --  Sets whether an instance is drawn or not. Equivalent to Node3D.visible.
   procedure Instance_Set_Visible
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Visible  : Boolean);

   --  Sets the transparency for the given geometry instance. Equivalent to GeometryInstance3D.transparency.
   --  A transparency of 0.0 is fully opaque, while 1.0 is fully transparent. Values greater than 0.0 (exclusive)
   --  will force the geometry's materials to go through the transparent pipeline, which is slower to render and
   --  can exhibit rendering issues due to incorrect transparency sorting. However, unlike using a transparent
   --  material, setting Transparency to a value greater than 0.0 (exclusive) will not disable shadow rendering.
   --  In spatial shaders, 1.0 - transparency is set as the default value of the ALPHA built-in.
   --  Note: Transparency is clamped between 0.0 and 1.0, so this property cannot be used to make transparent
   --  materials more opaque than they originally are.
   procedure Instance_Geometry_Set_Transparency
     (Self         : Godot.RenderingServer.RenderingServer;
      Instance     : Godot.RID;
      Transparency : Float);

   --  Resets motion vectors and other interpolated values. Use this after teleporting a mesh from one position
   --  to another to avoid ghosting artifacts.
   procedure Instance_Teleport (Self : Godot.RenderingServer.RenderingServer; Instance : Godot.RID);

   --  Sets a custom AABB to use when culling objects from the view frustum. Equivalent to setting
   --  GeometryInstance3D.custom_aabb.
   procedure Instance_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Instance   : Godot.RID;
      Aabb_Value : Godot.AABB);

   --  Attaches a skeleton to an instance. Removes the previous skeleton from the instance.
   procedure Instance_Attach_Skeleton
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Skeleton : Godot.RID);

   --  Sets a margin to increase the size of the AABB when culling objects from the view frustum. This allows you
   --  to avoid culling objects that fall outside the view frustum. Equivalent to
   --  GeometryInstance3D.extra_cull_margin.
   procedure Instance_Set_Extra_Visibility_Margin
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Margin   : Float);

   --  Sets the visibility parent for the given instance. Equivalent to Node3D.visibility_parent.
   procedure Instance_Set_Visibility_Parent
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Parent   : Godot.RID);

   --  If true, ignores all culling on the specified 3D geometry instance, including frustum culling, occlusion
   --  culling, and layer culling. This is not the same as GeometryInstance3D.ignore_occlusion_culling, which
   --  only ignores occlusion culling but leaves frustum and layer culling intact.
   procedure Instance_Set_Ignore_Culling
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Enabled  : Boolean);

   --  Sets the Flag for a given Instance to Enabled.
   procedure Instance_Geometry_Set_Flag
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Flag     : Godot.RenderingServer.InstanceFlags;
      Enabled  : Boolean);

   --  Sets the shadow casting setting. Equivalent to GeometryInstance3D.cast_shadow.
   procedure Instance_Geometry_Set_Cast_Shadows_Setting
     (Self                   : Godot.RenderingServer.RenderingServer;
      Instance               : Godot.RID;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting);

   --  Sets a material that will override the material for all surfaces on the mesh associated with this
   --  instance. Equivalent to GeometryInstance3D.material_override.
   procedure Instance_Geometry_Set_Material_Override
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Material : Godot.RID);

   --  Sets a material that will be rendered for all surfaces on top of active materials for the mesh associated
   --  with this instance. Equivalent to GeometryInstance3D.material_overlay.
   procedure Instance_Geometry_Set_Material_Overlay
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Material : Godot.RID);

   --  Sets the visibility range values for the given geometry instance. Equivalent to
   --  GeometryInstance3D.visibility_range_begin and related properties.
   procedure Instance_Geometry_Set_Visibility_Range
     (Self       : Godot.RenderingServer.RenderingServer;
      Instance   : Godot.RID;
      Min        : Float;
      Max        : Float;
      Min_Margin : Float;
      Max_Margin : Float;
      Fade_Mode  : Godot.RenderingServer.VisibilityRangeFadeMode);

   --  Sets the lightmap GI instance to use for the specified 3D geometry instance. The lightmap UV scale for the
   --  specified instance (equivalent to GeometryInstance3D.gi_lightmap_scale) and lightmap atlas slice must also
   --  be specified.
   procedure Instance_Geometry_Set_Lightmap
     (Self              : Godot.RenderingServer.RenderingServer;
      Instance          : Godot.RID;
      Lightmap          : Godot.RID;
      Lightmap_Uv_Scale : Godot.Rect2;
      Lightmap_Slice    : Integer);

   --  Sets the level of detail bias to use when rendering the specified 3D geometry instance. Higher values
   --  result in higher detail from further away. Equivalent to GeometryInstance3D.lod_bias.
   procedure Instance_Geometry_Set_Lod_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Lod_Bias : Float);

   --  Sets the per-instance shader uniform on the specified 3D geometry instance. Equivalent to
   --  GeometryInstance3D.Set_Instance_Shader_Parameter.
   procedure Instance_Geometry_Set_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);

   --  Returns the value of the per-instance shader uniform from the specified 3D geometry instance. Equivalent
   --  to GeometryInstance3D.Get_Instance_Shader_Parameter.
   --  Note: Per-instance shader parameter names are case-sensitive.
   function Instance_Geometry_Get_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;

   --  Returns the default value of the per-instance shader uniform from the specified 3D geometry instance.
   --  Equivalent to GeometryInstance3D.Get_Instance_Shader_Parameter.
   function Instance_Geometry_Get_Shader_Parameter_Default_Value
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;

   --  Returns a dictionary of per-instance shader uniform names of the per-instance shader uniform from the
   --  specified 3D geometry instance. The returned dictionary is in PropertyInfo format, with the keys name,
   --  class_name, type, hint, hint_string and usage. Equivalent to
   --  GeometryInstance3D.Get_Instance_Shader_Parameter.
   --  Godot types: the result is Array[Dictionary].
   function Instance_Geometry_Get_Shader_Parameter_List
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID) return Godot.GArray;

   --  Returns an array of object IDs intersecting with the provided AABB. Only 3D nodes that inherit from
   --  VisualInstance3D are considered, such as MeshInstance3D or DirectionalLight3D. Use
   --  @GlobalScope.Instance_From_Id to obtain the actual nodes. A scenario RID must be provided, which is
   --  available in the World3D you want to query. This forces an update for all resources queued to update.
   --  Warning: This function is primarily intended for editor usage. For in-game use cases, prefer physics
   --  collision.
   function Instances_Cull_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Aabb_Value : Godot.AABB;
      Scenario   : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;

   --  Returns an array of object IDs intersecting with the provided 3D ray. Only 3D nodes that inherit from
   --  VisualInstance3D are considered, such as MeshInstance3D or DirectionalLight3D. Use
   --  @GlobalScope.Instance_From_Id to obtain the actual nodes. A scenario RID must be provided, which is
   --  available in the World3D you want to query. This forces an update for all resources queued to update.
   --  Warning: This function is primarily intended for editor usage. For in-game use cases, prefer physics
   --  collision.
   function Instances_Cull_Ray
     (Self     : Godot.RenderingServer.RenderingServer;
      From     : Godot.Vector3;
      To       : Godot.Vector3;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;

   --  Returns an array of object IDs intersecting with the provided convex shape. Only 3D nodes that inherit
   --  from VisualInstance3D are considered, such as MeshInstance3D or DirectionalLight3D. Use
   --  @GlobalScope.Instance_From_Id to obtain the actual nodes. A scenario RID must be provided, which is
   --  available in the World3D you want to query. This forces an update for all resources queued to update.
   --  Warning: This function is primarily intended for editor usage. For in-game use cases, prefer physics
   --  collision.
   --  Godot types: Convex is Array[Plane].
   function Instances_Cull_Convex
     (Self     : Godot.RenderingServer.RenderingServer;
      Convex   : Godot.GArray;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;

   --  Bakes the material data of the Mesh passed in the Base parameter with optional Material_Overrides to a set
   --  of Images of size Image_Size. Returns an array of Images containing material properties as specified in
   --  BakeChannels.
   --  Godot types: Material_Overrides is Array[RID]; the result is Array[Image].
   function Bake_Render_Uv_2
     (Self               : Godot.RenderingServer.RenderingServer;
      Base               : Godot.RID;
      Material_Overrides : Godot.GArray;
      Image_Size         : Godot.Vector2i) return Godot.GArray;

   --  Creates a canvas and returns the assigned RID. It can be accessed with the RID that is returned. This RID
   --  will be used in all canvas_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Canvas has no Resource or Node equivalent.
   function Canvas_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  A copy of the canvas item will be drawn with a local offset of the Mirroring.
   --  Note: This is equivalent to calling Canvas_Set_Item_Repeat like canvas_set_item_repeat(item, mirroring,
   --  1), with an additional check ensuring Canvas is a parent of Item.
   procedure Canvas_Set_Item_Mirroring
     (Self      : Godot.RenderingServer.RenderingServer;
      Canvas    : Godot.RID;
      Item      : Godot.RID;
      Mirroring : Godot.Vector2);

   --  A copy of the canvas item will be drawn with a local offset of the Repeat_Size by the number of times of
   --  the Repeat_Times. As the Repeat_Times increases, the copies will spread away from the origin texture.
   procedure Canvas_Set_Item_Repeat
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Repeat_Size  : Godot.Vector2;
      Repeat_Times : Integer);

   --  Modulates all colors in the given canvas.
   procedure Canvas_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Canvas      : Godot.RID;
      Color_Value : Godot.Color);

   --  If Disable is true, makes 2D rendering ignore the canvas scale defined for each canvas layer. This affects
   --  CanvasLayers with the CanvasLayer.follow_viewport_enabled property set to true.
   --  In the editor, this is set to true by default, and set to false when View > Preview Canvas Scale is
   --  enabled at the top of the 2D editor viewport.
   --  Note: Setting this to true does not impact the behavior of CanvasLayer.scale, Node2D.scale, or
   --  Control.scale.
   procedure Canvas_Set_Disable_Scale (Self : Godot.RenderingServer.RenderingServer; Disable : Boolean);

   --  Creates a canvas texture and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all canvas_texture_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  See also Texture_2d_Create.
   --  Note: The equivalent resource is CanvasTexture and is only meant to be used in 2D rendering, not 3D.
   function Canvas_Texture_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the Channel's Texture for the canvas texture specified by the Canvas_Texture RID. Equivalent to
   --  CanvasTexture.diffuse_texture, CanvasTexture.normal_texture and CanvasTexture.specular_texture.
   procedure Canvas_Texture_Set_Channel
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Channel        : Godot.RenderingServer.CanvasTextureChannel;
      Texture        : Godot.RID);

   --  Sets the Base_Color and Shininess to use for the canvas texture specified by the Canvas_Texture RID.
   --  Equivalent to CanvasTexture.specular_color and CanvasTexture.specular_shininess.
   procedure Canvas_Texture_Set_Shading_Parameters
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Base_Color     : Godot.Color;
      Shininess      : Float);

   --  Sets the texture Filter mode to use for the canvas texture specified by the Canvas_Texture RID.
   procedure Canvas_Texture_Set_Texture_Filter
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Filter         : Godot.RenderingServer.CanvasItemTextureFilter);

   --  Sets the texture Repeat mode to use for the canvas texture specified by the Canvas_Texture RID.
   procedure Canvas_Texture_Set_Texture_Repeat
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Repeat         : Godot.RenderingServer.CanvasItemTextureRepeat);

   --  Creates a new CanvasItem instance and returns its RID. It can be accessed with the RID that is returned.
   --  This RID will be used in all canvas_item_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is CanvasItem.
   function Canvas_Item_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets a parent CanvasItem to the CanvasItem. The item will inherit transform, modulation and visibility
   --  from its parent, like CanvasItem nodes in the scene tree.
   procedure Canvas_Item_Set_Parent
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Parent : Godot.RID);

   --  Sets the default texture filter mode for the canvas item specified by the Item RID. Equivalent to
   --  CanvasItem.texture_filter.
   procedure Canvas_Item_Set_Default_Texture_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Filter : Godot.RenderingServer.CanvasItemTextureFilter);

   --  Sets the default texture repeat mode for the canvas item specified by the Item RID. Equivalent to
   --  CanvasItem.texture_repeat.
   procedure Canvas_Item_Set_Default_Texture_Repeat
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Repeat : Godot.RenderingServer.CanvasItemTextureRepeat);

   --  Sets the visibility of the CanvasItem.
   procedure Canvas_Item_Set_Visible
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Visible : Boolean);

   --  Sets the light Mask for the canvas item specified by the Item RID. Equivalent to CanvasItem.light_mask.
   procedure Canvas_Item_Set_Light_Mask
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID;
      Mask : Integer);

   --  Sets the rendering visibility layer associated with this CanvasItem. Only Viewport nodes with a matching
   --  rendering mask will render this CanvasItem.
   procedure Canvas_Item_Set_Visibility_Layer
     (Self             : Godot.RenderingServer.RenderingServer;
      Item             : Godot.RID;
      Visibility_Layer : Interfaces.Unsigned_32);

   --  Sets the Transform of the canvas item specified by the Item RID. This affects where and how the item will
   --  be drawn. Child canvas items' transforms are multiplied by their parent's transform. Equivalent to
   --  Node2D.transform.
   procedure Canvas_Item_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D);

   --  If Clip is true, makes the canvas item specified by the Item RID not draw anything outside of its rect's
   --  coordinates. This clipping is fast, but works only with axis-aligned rectangles. This means that rotation
   --  is ignored by the clipping rectangle. For more advanced clipping shapes, use
   --  Canvas_Item_Set_Canvas_Group_Mode instead.
   --  Note: The equivalent node functionality is found in Label.clip_text, RichTextLabel (always enabled) and
   --  more.
   procedure Canvas_Item_Set_Clip
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID;
      Clip : Boolean);

   --  If Enabled is true, enables multichannel signed distance field rendering mode for the canvas item
   --  specified by the Item RID. This is meant to be used for font rendering, or with specially generated images
   --  using msdfgen (https://github.com/Chlumsky/msdfgen).
   procedure Canvas_Item_Set_Distance_Field_Mode
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean);

   --  If Use_Custom_Rect is true, sets the custom visibility rectangle (used for culling) to Rect for the canvas
   --  item specified by Item. Setting a custom visibility rect can reduce CPU load when drawing lots of 2D
   --  instances. If Use_Custom_Rect is false, automatically computes a visibility rectangle based on the canvas
   --  item's draw commands.
   procedure Canvas_Item_Set_Custom_Rect
     (Self            : Godot.RenderingServer.RenderingServer;
      Item            : Godot.RID;
      Use_Custom_Rect : Boolean;
      Rect            : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0)));

   --  Multiplies the color of the canvas item specified by the Item RID, while affecting its children. See also
   --  Canvas_Item_Set_Self_Modulate. Equivalent to CanvasItem.modulate.
   procedure Canvas_Item_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Color_Value : Godot.Color);

   --  Multiplies the color of the canvas item specified by the Item RID, without affecting its children. See
   --  also Canvas_Item_Set_Modulate. Equivalent to CanvasItem.self_modulate.
   procedure Canvas_Item_Set_Self_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Color_Value : Godot.Color);

   --  If Enabled is true, draws the canvas item specified by the Item RID behind its parent. Equivalent to
   --  CanvasItem.show_behind_parent.
   procedure Canvas_Item_Set_Draw_Behind_Parent
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean);

   --  If Interpolated is true, turns on physics interpolation for the canvas item.
   procedure Canvas_Item_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Interpolated : Boolean);

   --  Prevents physics interpolation for the current physics tick.
   --  This is useful when moving a canvas item to a new location, to give an instantaneous change rather than
   --  interpolation from the previous location.
   procedure Canvas_Item_Reset_Physics_Interpolation (Self : Godot.RenderingServer.RenderingServer; Item : Godot.RID);

   --  Transforms both the current and previous stored transform for a canvas item.
   --  This allows transforming a canvas item without creating a "glitch" in the interpolation, which is
   --  particularly useful for large worlds utilizing a shifting origin.
   procedure Canvas_Item_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D);

   --  Draws a line on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Line.
   procedure Canvas_Item_Add_Line
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a 2D polyline on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Polyline and
   --  CanvasItem.Draw_Polyline_Colors.
   procedure Canvas_Item_Add_Polyline
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a 2D multiline on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Multiline and
   --  CanvasItem.Draw_Multiline_Colors.
   procedure Canvas_Item_Add_Multiline
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);

   --  Draws a rectangle on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Rect.
   procedure Canvas_Item_Add_Rect
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);

   --  Draws a circle on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Circle.
   procedure Canvas_Item_Add_Circle
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);

   --  Draws an ellipse with semi-major axis Major and semi-minor axis Minor on the CanvasItem pointed to by the
   --  Item RID. See also CanvasItem.Draw_Ellipse.
   procedure Canvas_Item_Add_Ellipse
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);

   --  Draws a 2D textured rectangle on the CanvasItem pointed to by the Item RID. See also
   --  CanvasItem.Draw_Texture_Rect and Texture2D.Draw_Rect.
   procedure Canvas_Item_Add_Texture_Rect
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Tile      : Boolean := False;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False);

   --  See also CanvasItem.Draw_Msdf_Texture_Rect_Region.
   procedure Canvas_Item_Add_Msdf_Texture_Rect_Region
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Rect         : Godot.Rect2;
      Texture      : Godot.RID;
      Src_Rect     : Godot.Rect2;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size : Integer := 0;
      Px_Range     : Float := 1.0;
      Scale        : Float := 1.0);

   --  See also CanvasItem.Draw_Lcd_Texture_Rect_Region.
   procedure Canvas_Item_Add_Lcd_Texture_Rect_Region
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Rect     : Godot.Rect2;
      Texture  : Godot.RID;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color);

   --  Draws the specified region of a 2D textured rectangle on the CanvasItem pointed to by the Item RID. See
   --  also CanvasItem.Draw_Texture_Rect_Region and Texture2D.Draw_Rect_Region.
   procedure Canvas_Item_Add_Texture_Rect_Region
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True);

   --  Draws a nine-patch rectangle on the CanvasItem pointed to by the Item RID.
   procedure Canvas_Item_Add_Nine_Patch
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Source      : Godot.Rect2;
      Texture     : Godot.RID;
      Topleft     : Godot.Vector2;
      Bottomright : Godot.Vector2;
      X_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Y_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Draw_Center : Boolean := True;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));

   --  Draws a 2D primitive on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Primitive.
   procedure Canvas_Item_Add_Primitive
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.RID);

   --  Draws a 2D polygon on the CanvasItem pointed to by the Item RID. If you need more flexibility (such as
   --  being able to use bones), use Canvas_Item_Add_Triangle_Array instead. See also CanvasItem.Draw_Polygon.
   --  Note: If you frequently redraw the same polygon with a large number of vertices, consider pre-calculating
   --  the triangulation with Geometry2D.Triangulate_Polygon and using CanvasItem.Draw_Mesh,
   --  CanvasItem.Draw_Multimesh, or Canvas_Item_Add_Triangle_Array.
   procedure Canvas_Item_Add_Polygon
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty);

   --  Draws a triangle array on the CanvasItem pointed to by the Item RID. This is internally used by Line2D and
   --  StyleBoxFlat for rendering. Canvas_Item_Add_Triangle_Array is highly flexible, but more complex to use
   --  than Canvas_Item_Add_Polygon.
   --  Note: If Count is set to a non-negative value, only the first count * 3 indices (corresponding to [code
   --  skip-lint]count[/code] triangles) will be drawn. Otherwise, all indices are drawn.
   procedure Canvas_Item_Add_Triangle_Array
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Indices : Godot.PackedInt32Array;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Bones   : Godot.PackedInt32Array := Godot.Empty;
      Weights : Godot.PackedFloat32Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty;
      Count   : Integer := -1);

   --  Draws a mesh created with Mesh_Create with given Transform, Modulate color, and Texture. This is used
   --  internally by MeshInstance2D.
   procedure Canvas_Item_Add_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Mesh      : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Texture   : Godot.RID := Godot.Empty);

   --  Draws a 2D MultiMesh on the CanvasItem pointed to by the Item RID. See also CanvasItem.Draw_Multimesh.
   procedure Canvas_Item_Add_Multimesh
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Mesh    : Godot.RID;
      Texture : Godot.RID := Godot.Empty);

   --  Draws particles on the CanvasItem pointed to by the Item RID.
   procedure Canvas_Item_Add_Particles
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Particles : Godot.RID;
      Texture   : Godot.RID);

   --  Sets a Transform2D that will be used to transform subsequent canvas item commands.
   procedure Canvas_Item_Add_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D);

   --  If Ignore is true, ignore clipping on items drawn with this canvas item until this is called again with
   --  Ignore set to false.
   procedure Canvas_Item_Add_Clip_Ignore
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Ignore : Boolean);

   --  Subsequent drawing commands will be ignored unless they fall within the specified animation slice. This is
   --  a faster way to implement animations that loop on background rather than redrawing constantly.
   procedure Canvas_Item_Add_Animation_Slice
     (Self             : Godot.RenderingServer.RenderingServer;
      Item             : Godot.RID;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0);

   --  If Enabled is true, child nodes with the lowest Y position are drawn before those with a higher Y
   --  position. Y-sorting only affects children that inherit from the canvas item specified by the Item RID, not
   --  the canvas item itself. Equivalent to CanvasItem.y_sort_enabled.
   procedure Canvas_Item_Set_Sort_Children_By_Y
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean);

   --  Sets the CanvasItem's Z index, i.e. its draw order (lower indexes are drawn first).
   procedure Canvas_Item_Set_Z_Index
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Z_Index : Integer);

   --  If this is enabled, the Z index of the parent will be added to the children's Z index.
   procedure Canvas_Item_Set_Z_As_Relative_To_Parent
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean);

   --  Sets the CanvasItem to copy a rect to the backbuffer.
   procedure Canvas_Item_Set_Copy_To_Backbuffer
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean;
      Rect    : Godot.Rect2);

   --  Attaches a skeleton to the CanvasItem. Removes the previous skeleton.
   procedure Canvas_Item_Attach_Skeleton
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Skeleton : Godot.RID);

   --  Clears the CanvasItem and removes all commands in it.
   procedure Canvas_Item_Clear (Self : Godot.RenderingServer.RenderingServer; Item : Godot.RID);

   --  Sets the index for the CanvasItem.
   procedure Canvas_Item_Set_Draw_Index
     (Self  : Godot.RenderingServer.RenderingServer;
      Item  : Godot.RID;
      Index : Integer);

   --  Sets a new Material to the canvas item specified by the Item RID. Equivalent to CanvasItem.material.
   procedure Canvas_Item_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Material : Godot.RID);

   --  Sets if the CanvasItem uses its parent's material.
   procedure Canvas_Item_Set_Use_Parent_Material
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean);

   --  Sets the per-instance shader uniform on the specified canvas item instance. Equivalent to
   --  CanvasItem.Set_Instance_Shader_Parameter.
   procedure Canvas_Item_Set_Instance_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);

   --  Returns the value of the per-instance shader uniform from the specified canvas item instance. Equivalent
   --  to CanvasItem.Get_Instance_Shader_Parameter.
   function Canvas_Item_Get_Instance_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;

   --  Returns the default value of the per-instance shader uniform from the specified canvas item instance.
   --  Equivalent to CanvasItem.Get_Instance_Shader_Parameter.
   function Canvas_Item_Get_Instance_Shader_Parameter_Default_Value
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;

   --  Returns a dictionary of per-instance shader uniform names of the per-instance shader uniform from the
   --  specified canvas item instance.
   --  The returned dictionary is in PropertyInfo format, with the keys name, class_name, type, hint,
   --  hint_string, and usage.
   --  Godot types: the result is Array[Dictionary].
   function Canvas_Item_Get_Instance_Shader_Parameter_List
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID) return Godot.GArray;

   --  Sets the given CanvasItem as visibility notifier. Area defines the area of detecting visibility.
   --  Enter_Callable is called when the CanvasItem enters the screen, Exit_Callable is called when the
   --  CanvasItem exits the screen. If Enable is false, the item will no longer function as notifier.
   --  This method can be used to manually mimic VisibleOnScreenNotifier2D.
   procedure Canvas_Item_Set_Visibility_Notifier
     (Self           : Godot.RenderingServer.RenderingServer;
      Item           : Godot.RID;
      Enable         : Boolean;
      Area           : Godot.Rect2;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable);

   --  Sets the canvas group mode used during 2D rendering for the canvas item specified by the Item RID. For
   --  faster but more limited clipping, use Canvas_Item_Set_Clip instead.
   --  Note: The equivalent node functionality is found in CanvasGroup and CanvasItem.clip_children.
   procedure Canvas_Item_Set_Canvas_Group_Mode
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Mode         : Godot.RenderingServer.CanvasGroupMode;
      Clear_Margin : Float := 5.0;
      Fit_Empty    : Boolean := False;
      Fit_Margin   : Float := 0.0;
      Blur_Mipmaps : Boolean := False);

   --  Returns the bounding rectangle for a canvas item in local space, as calculated by the renderer. This bound
   --  is used internally for culling.
   --  Warning: This function is intended for debugging in the editor, and will pass through and return a zero
   --  Rect2 in exported projects.
   function Debug_Canvas_Item_Get_Rect
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID) return Godot.Rect2;

   --  Creates a canvas light and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all canvas_light_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is Light2D.
   function Canvas_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Attaches the canvas light to the canvas. Removes it from its previous canvas.
   procedure Canvas_Light_Attach_To_Canvas
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Canvas : Godot.RID);

   --  Enables or disables a canvas light.
   procedure Canvas_Light_Set_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean);

   --  Sets the scale factor of a PointLight2D's texture. Equivalent to PointLight2D.texture_scale.
   procedure Canvas_Light_Set_Texture_Scale
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Scale : Float);

   --  Sets the canvas light's Transform2D.
   procedure Canvas_Light_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Transform : Godot.Transform2D);

   --  Sets the texture to be used by a PointLight2D. Equivalent to PointLight2D.texture.
   procedure Canvas_Light_Set_Texture
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Texture : Godot.RID);

   --  Sets the offset of a PointLight2D's texture. Equivalent to PointLight2D.offset.
   procedure Canvas_Light_Set_Texture_Offset
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Offset : Godot.Vector2);

   --  Sets the color for a light.
   procedure Canvas_Light_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets a canvas light's height.
   procedure Canvas_Light_Set_Height
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Height : Float);

   --  Sets a canvas light's energy.
   procedure Canvas_Light_Set_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Energy : Float);

   --  Sets the Z range of objects that will be affected by this light. Equivalent to Light2D.range_z_min and
   --  Light2D.range_z_max.
   procedure Canvas_Light_Set_Z_Range
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Min_Z : Integer;
      Max_Z : Integer);

   --  The layer range that gets rendered with this light.
   procedure Canvas_Light_Set_Layer_Range
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Min_Layer : Integer;
      Max_Layer : Integer);

   --  The light mask. See LightOccluder2D for more information on light masks.
   procedure Canvas_Light_Set_Item_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Integer);

   --  The binary mask used to determine which layers this canvas light's shadows affects. See LightOccluder2D
   --  for more information on light masks.
   procedure Canvas_Light_Set_Item_Shadow_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Integer);

   --  Sets the mode of the canvas light.
   procedure Canvas_Light_Set_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.CanvasLightMode);

   --  Enables or disables the canvas light's shadow.
   procedure Canvas_Light_Set_Shadow_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean);

   --  Sets the canvas light's shadow's filter.
   procedure Canvas_Light_Set_Shadow_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Filter : Godot.RenderingServer.CanvasLightShadowFilter);

   --  Sets the color of the canvas light's shadow.
   procedure Canvas_Light_Set_Shadow_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color);

   --  Smoothens the shadow. The lower, the smoother.
   procedure Canvas_Light_Set_Shadow_Smooth
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Smooth : Float);

   --  Sets the blend mode for the given canvas light to Mode. Equivalent to Light2D.blend_mode.
   procedure Canvas_Light_Set_Blend_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.CanvasLightBlendMode);

   --  If Interpolated is true, turns on physics interpolation for the canvas light.
   procedure Canvas_Light_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Light        : Godot.RID;
      Interpolated : Boolean);

   --  Prevents physics interpolation for the current physics tick.
   --  This is useful when moving a canvas item to a new location, to give an instantaneous change rather than
   --  interpolation from the previous location.
   procedure Canvas_Light_Reset_Physics_Interpolation
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID);

   --  Transforms both the current and previous stored transform for a canvas light.
   --  This allows transforming a light without creating a "glitch" in the interpolation, which is particularly
   --  useful for large worlds utilizing a shifting origin.
   procedure Canvas_Light_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Transform : Godot.Transform2D);

   --  Creates a light occluder and adds it to the RenderingServer. It can be accessed with the RID that is
   --  returned. This RID will be used in all canvas_light_occluder_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent node is LightOccluder2D.
   function Canvas_Light_Occluder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Attaches a light occluder to the canvas. Removes it from its previous canvas.
   procedure Canvas_Light_Occluder_Attach_To_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Canvas   : Godot.RID);

   --  Enables or disables light occluder.
   procedure Canvas_Light_Occluder_Set_Enabled
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Enabled  : Boolean);

   --  Sets a light occluder's polygon.
   procedure Canvas_Light_Occluder_Set_Polygon
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Polygon  : Godot.RID);

   --  Enables or disables using the light occluder as a signed distance field for 2D particle collision.
   procedure Canvas_Light_Occluder_Set_As_Sdf_Collision
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Enable   : Boolean);

   --  Sets a light occluder's Transform2D.
   procedure Canvas_Light_Occluder_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Occluder  : Godot.RID;
      Transform : Godot.Transform2D);

   --  The light mask. See LightOccluder2D for more information on light masks.
   procedure Canvas_Light_Occluder_Set_Light_Mask
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Mask     : Integer);

   --  If Interpolated is true, turns on physics interpolation for the light occluder.
   procedure Canvas_Light_Occluder_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Occluder     : Godot.RID;
      Interpolated : Boolean);

   --  Prevents physics interpolation for the current physics tick.
   --  This is useful when moving an occluder to a new location, to give an instantaneous change rather than
   --  interpolation from the previous location.
   procedure Canvas_Light_Occluder_Reset_Physics_Interpolation
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID);

   --  Transforms both the current and previous stored transform for a light occluder.
   --  This allows transforming an occluder without creating a "glitch" in the interpolation, which is
   --  particularly useful for large worlds utilizing a shifting origin.
   procedure Canvas_Light_Occluder_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Occluder  : Godot.RID;
      Transform : Godot.Transform2D);

   --  Creates a new light occluder polygon and adds it to the RenderingServer. It can be accessed with the RID
   --  that is returned. This RID will be used in all canvas_occluder_polygon_* RenderingServer functions.
   --  Once finished with your RID, you will want to free the RID using the RenderingServer's Free_Rid method.
   --  Note: The equivalent resource is OccluderPolygon2D.
   function Canvas_Occluder_Polygon_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets the shape of the occluder polygon.
   procedure Canvas_Occluder_Polygon_Set_Shape
     (Self             : Godot.RenderingServer.RenderingServer;
      Occluder_Polygon : Godot.RID;
      Shape            : Godot.PackedVector2Array;
      Closed           : Boolean);

   --  Sets an occluder polygon's cull mode.
   procedure Canvas_Occluder_Polygon_Set_Cull_Mode
     (Self             : Godot.RenderingServer.RenderingServer;
      Occluder_Polygon : Godot.RID;
      Mode             : Godot.RenderingServer.CanvasOccluderPolygonCullMode);

   --  Sets the ProjectSettings.rendering/2d/shadow_atlas/size to use for Light2D shadow rendering (in pixels).
   --  The value is rounded up to the nearest power of 2.
   procedure Canvas_Set_Shadow_Texture_Size (Self : Godot.RenderingServer.RenderingServer; Size : Integer);

   --  Creates a new global shader uniform.
   --  Note: Global shader parameter names are case-sensitive.
   procedure Global_Shader_Parameter_Add
     (Self          : Godot.RenderingServer.RenderingServer;
      Name          : Godot.StringName;
      Type_Value    : Godot.RenderingServer.GlobalShaderParameterType;
      Default_Value : Godot.Variant);

   --  Removes the global shader uniform specified by Name.
   procedure Global_Shader_Parameter_Remove (Self : Godot.RenderingServer.RenderingServer; Name : Godot.StringName);

   --  Returns the list of global shader uniform names.
   --  Note: Global_Shader_Parameter_Get has a large performance penalty as the rendering thread needs to
   --  synchronize with the calling thread, which is slow. Do not use this method during gameplay to avoid
   --  stuttering. If you need to read values in a script after setting them, consider creating an autoload where
   --  you store the values you need to query at the same time you're setting them as global parameters.
   --  Godot types: the result is Array[StringName].
   function Global_Shader_Parameter_Get_List (Self : Godot.RenderingServer.RenderingServer) return Godot.GArray;

   --  Sets the global shader uniform Name to Value.
   procedure Global_Shader_Parameter_Set
     (Self  : Godot.RenderingServer.RenderingServer;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Overrides the global shader uniform Name with Value. Equivalent to the ShaderGlobalsOverride node.
   procedure Global_Shader_Parameter_Set_Override
     (Self  : Godot.RenderingServer.RenderingServer;
      Name  : Godot.StringName;
      Value : Godot.Variant);

   --  Returns the value of the global shader uniform specified by Name.
   --  Note: Global_Shader_Parameter_Get has a large performance penalty as the rendering thread needs to
   --  synchronize with the calling thread, which is slow. Do not use this method during gameplay to avoid
   --  stuttering. If you need to read values in a script after setting them, consider creating an autoload where
   --  you store the values you need to query at the same time you're setting them as global parameters.
   function Global_Shader_Parameter_Get
     (Self : Godot.RenderingServer.RenderingServer;
      Name : Godot.StringName) return Godot.Variant;

   --  Returns the type associated to the global shader uniform specified by Name.
   --  Note: Global_Shader_Parameter_Get has a large performance penalty as the rendering thread needs to
   --  synchronize with the calling thread, which is slow. Do not use this method during gameplay to avoid
   --  stuttering. If you need to read values in a script after setting them, consider creating an autoload where
   --  you store the values you need to query at the same time you're setting them as global parameters.
   function Global_Shader_Parameter_Get_Type
     (Self : Godot.RenderingServer.RenderingServer;
      Name : Godot.StringName) return Godot.RenderingServer.GlobalShaderParameterType;

   --  Tries to free an object in the RenderingServer. To avoid memory leaks, this should be called after using
   --  an object as memory management does not occur automatically when using RenderingServer directly.
   procedure Free_Rid (Self : Godot.RenderingServer.RenderingServer; Rid_Value : Godot.RID);

   --  Schedules a callback to the given callable after a frame has been drawn.
   procedure Request_Frame_Drawn_Callback
     (Self           : Godot.RenderingServer.RenderingServer;
      Callable_Value : Godot.Callable);

   --  Returns true if changes have been made to the RenderingServer's data. Force_Draw is usually called if this
   --  happens.
   function Has_Changed (Self : Godot.RenderingServer.RenderingServer) return Boolean;

   --  Returns a statistic about the rendering engine which can be used for performance profiling. See also
   --  Viewport_Get_Render_Info, which returns information specific to a viewport.
   --  Note: Only 3D rendering is currently taken into account by some of these values, such as the number of
   --  draw calls.
   --  Note: Rendering information is not available until at least 2 frames have been rendered by the engine. If
   --  rendering information is not available, Get_Rendering_Info returns 0. To print rendering information in
   --  _ready() successfully, use the following:
   --
   --    func _ready():
   --        for _i in 2:
   --            await get_tree().process_frame
   --
   --        print(RenderingServer.get_rendering_info(RENDERING_INFO_TOTAL_DRAW_CALLS_IN_FRAME))
   function Get_Rendering_Info
     (Self : Godot.RenderingServer.RenderingServer;
      Info : Godot.RenderingServer.RenderingInfo) return Interfaces.Unsigned_64;

   --  Returns the name of the video adapter (e.g. "GeForce GTX 1080/PCIe/SSE2").
   --  Note: When running a headless or server binary, this function returns an empty string.
   --  Note: On the web platform, some browsers such as Firefox may report a different, fixed GPU name such as
   --  "GeForce GTX 980" (regardless of the user's actual GPU model). This is done to make fingerprinting more
   --  difficult.
   function Get_Video_Adapter_Name (Self : Godot.RenderingServer.RenderingServer) return Godot.GString;

   --  Returns the vendor of the video adapter (e.g. "NVIDIA Corporation").
   --  Note: When running a headless or server binary, this function returns an empty string.
   function Get_Video_Adapter_Vendor (Self : Godot.RenderingServer.RenderingServer) return Godot.GString;

   --  Returns the type of the video adapter. Since dedicated graphics cards from a given generation will usually
   --  be significantly faster than integrated graphics made in the same generation, the device type can be used
   --  as a basis for automatic graphics settings adjustment. However, this is not always true, so make sure to
   --  provide users with a way to manually override graphics settings.
   --  Note: When using the OpenGL rendering driver or when running in headless mode, this function always
   --  returns RenderingDevice.DEVICE_TYPE_OTHER.
   function Get_Video_Adapter_Type
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.DeviceType;

   --  Returns the version of the graphics video adapter currently in use (e.g. "1.2.189" for Vulkan, "3.3.0
   --  NVIDIA 510.60.02" for OpenGL). This version may be different from the actual latest version supported by
   --  the hardware, as Godot may not always request the latest version. See also
   --  OS.Get_Video_Adapter_Driver_Info.
   --  Note: When running a headless or server binary, this function returns an empty string.
   function Get_Video_Adapter_Api_Version (Self : Godot.RenderingServer.RenderingServer) return Godot.GString;

   --  Returns the name of the current rendering driver. This can be vulkan, d3d12, metal, opengl3, opengl3_es,
   --  or opengl3_angle. See also Get_Current_Rendering_Method.
   --  When ProjectSettings.rendering/renderer/rendering_method is forward_plus or mobile, the rendering driver
   --  is determined by ProjectSettings.rendering/rendering_device/driver.
   --  When ProjectSettings.rendering/renderer/rendering_method is gl_compatibility, the rendering driver is
   --  determined by ProjectSettings.rendering/gl_compatibility/driver.
   --  The rendering driver is also determined by the --rendering-driver command line argument that overrides
   --  this project setting, or an automatic fallback that is applied depending on the hardware.
   function Get_Current_Rendering_Driver_Name (Self : Godot.RenderingServer.RenderingServer) return Godot.GString;

   --  Returns the name of the current rendering method. This can be forward_plus, mobile, or gl_compatibility.
   --  See also Get_Current_Rendering_Driver_Name.
   --  The rendering method is determined by ProjectSettings.rendering/renderer/rendering_method, the
   --  --rendering-method command line argument that overrides this project setting, or an automatic fallback
   --  that is applied depending on the hardware.
   function Get_Current_Rendering_Method (Self : Godot.RenderingServer.RenderingServer) return Godot.GString;

   --  Returns a mesh of a sphere with the given number of horizontal subdivisions, vertical subdivisions and
   --  radius. See also Get_Test_Cube.
   function Make_Sphere_Mesh
     (Self       : Godot.RenderingServer.RenderingServer;
      Latitudes  : Integer;
      Longitudes : Integer;
      Radius     : Float) return Godot.RID;

   --  Returns the RID of the test cube. This mesh will be created and returned on the first call to
   --  Get_Test_Cube, then it will be cached for subsequent calls. See also Make_Sphere_Mesh.
   function Get_Test_Cube (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Returns the RID of a 256x256 texture with a testing pattern on it (in Image.FORMAT_RGB8 format). This
   --  texture will be created and returned on the first call to Get_Test_Texture, then it will be cached for
   --  subsequent calls. See also Get_White_Texture.
   --  Example: Get the test texture and apply it to a Sprite2D node:
   --
   --    var texture_rid = RenderingServer.get_test_texture()
   --    var texture = ImageTexture.create_from_image(RenderingServer.texture_2d_get(texture_rid))
   --    $Sprite2D.texture = texture
   function Get_Test_Texture (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Returns the ID of a 4x4 white texture (in Image.FORMAT_RGB8 format). This texture will be created and
   --  returned on the first call to Get_White_Texture, then it will be cached for subsequent calls. See also
   --  Get_Test_Texture.
   --  Example: Get the white texture and apply it to a Sprite2D node:
   --
   --    var texture_rid = RenderingServer.get_white_texture()
   --    var texture = ImageTexture.create_from_image(RenderingServer.texture_2d_get(texture_rid))
   --    $Sprite2D.texture = texture
   function Get_White_Texture (Self : Godot.RenderingServer.RenderingServer) return Godot.RID;

   --  Sets a boot image. The Color defines the background color. The value of Stretch_Mode indicates how the
   --  image will be stretched (see SplashStretchMode for possible values). If Use_Filter is true, the image will
   --  be scaled with linear interpolation. If Use_Filter is false, the image will be scaled with
   --  nearest-neighbor interpolation.
   procedure Set_Boot_Image_With_Stretch
     (Self         : Godot.RenderingServer.RenderingServer;
      Image_Value  : Godot.Image.Image'Class;
      Color_Value  : Godot.Color;
      Stretch_Mode : Godot.RenderingServer.SplashStretchMode;
      Use_Filter   : Boolean := True);

   --  Sets a boot image. The Color defines the background color. The value of Scale indicates if the image will
   --  be scaled to fit the screen size. If Use_Filter is true, the image will be scaled with linear
   --  interpolation. If Use_Filter is false, the image will be scaled with nearest-neighbor interpolation.
   procedure Set_Boot_Image
     (Self        : Godot.RenderingServer.RenderingServer;
      Image_Value : Godot.Image.Image'Class;
      Color_Value : Godot.Color;
      Scale       : Boolean;
      Use_Filter  : Boolean := True);

   --  Returns the default clear color which is used when a specific clear color has not been selected. See also
   --  Set_Default_Clear_Color.
   function Get_Default_Clear_Color (Self : Godot.RenderingServer.RenderingServer) return Godot.Color;

   --  Sets the default clear color which is used when a specific clear color has not been selected. See also
   --  Get_Default_Clear_Color.
   procedure Set_Default_Clear_Color (Self : Godot.RenderingServer.RenderingServer; Color_Value : Godot.Color);

   --  Returns true if the OS supports a certain Feature. Features might be s3tc, rgtc, bptc, etc, etc2, astc,
   --  and astc_hdr.
   function Has_Os_Feature (Self : Godot.RenderingServer.RenderingServer; Feature : Godot.GString) return Boolean;

   --  If Generate is true, generates debug wireframes for all meshes that are loaded when using the
   --  Compatibility renderer. By default, the engine does not generate debug wireframes at runtime, since they
   --  slow down loading of assets and take up VRAM.
   --  Note: You must call this method before loading any meshes when using the Compatibility renderer.
   --  Otherwise, wireframes will not be used.
   procedure Set_Debug_Generate_Wireframes (Self : Godot.RenderingServer.RenderingServer; Generate : Boolean);

   --  If false, disables rendering completely, but the engine logic is still being processed. You can call
   --  Force_Draw to draw a frame even with rendering disabled.
   function Is_Render_Loop_Enabled (Self : Godot.RenderingServer.RenderingServer) return Boolean;

   --  If false, disables rendering completely, but the engine logic is still being processed. You can call
   --  Force_Draw to draw a frame even with rendering disabled.
   procedure Set_Render_Loop_Enabled (Self : Godot.RenderingServer.RenderingServer; Enabled : Boolean);

   --  Returns the time taken to setup rendering on the CPU in milliseconds. This value is shared across all
   --  viewports and does not require Viewport_Set_Measure_Render_Time to be enabled on a viewport to be queried.
   --  See also Viewport_Get_Measured_Render_Time_Cpu.
   function Get_Frame_Setup_Time_Cpu (Self : Godot.RenderingServer.RenderingServer) return Long_Float;

   --  Forces a synchronization between the CPU and GPU, which may be required in certain cases. Only call this
   --  when needed, as CPU-GPU synchronization has a performance cost.
   procedure Force_Sync (Self : Godot.RenderingServer.RenderingServer);

   --  Forces redrawing of all viewports at once. Must be called from the main thread.
   procedure Force_Draw
     (Self         : Godot.RenderingServer.RenderingServer;
      Swap_Buffers : Boolean := True;
      Frame_Step   : Long_Float := 0.0);

   --  Returns the global RenderingDevice.
   --  Note: When using the OpenGL rendering driver or when running in headless mode, this function always
   --  returns null.
   function Get_Rendering_Device
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.RenderingDevice'Class;

   --  Creates a RenderingDevice that can be used to do draw and compute operations on a separate thread. Cannot
   --  draw to the screen nor share data with the global RenderingDevice.
   --  Note: When using the OpenGL rendering driver or when running in headless mode, this function always
   --  returns null.
   function Create_Local_Rendering_Device
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.RenderingDevice'Class;

   --  Returns true if our code is currently executing on the rendering thread.
   function Is_On_Render_Thread (Self : Godot.RenderingServer.RenderingServer) return Boolean;

   --  As the RenderingServer actual logic may run on a separate thread, accessing its internals from the main
   --  (or any other) thread will result in errors. To make it easier to run code that can safely access the
   --  rendering internals (such as RenderingDevice and similar RD classes), push a callable via this function so
   --  it will be executed on the render thread.
   procedure Call_On_Render_Thread (Self : Godot.RenderingServer.RenderingServer; Callable_Value : Godot.Callable);

   --  This method does nothing and always returns false.
   function Has_Feature
     (Self    : Godot.RenderingServer.RenderingServer;
      Feature : Godot.RenderingServer.Features) return Boolean;

   --  The methods above, called on the Singleton.
   function Texture_2d_Create (Image_Value : Godot.Image.Image'Class) return Godot.RID;
   function Texture_2d_Layered_Create
     (Layers       : Godot.GArray;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID;
   function Texture_3d_Create
     (Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Mipmaps      : Boolean;
      Data         : Godot.GArray) return Godot.RID;
   function Texture_Proxy_Create (Base : Godot.RID) return Godot.RID;
   function Texture_Create_From_Native_Handle
     (Type_Value    : Godot.RenderingServer.TextureType;
      Format_Value  : Godot.Image.Format;
      Native_Handle : Interfaces.Unsigned_64;
      Width         : Integer;
      Height        : Integer;
      Depth         : Integer;
      Layers        : Integer := 1;
      Layered_Type  : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID;
   function Texture_Drawable_Create
     (Width        : Integer;
      Height       : Integer;
      Format       : Godot.RenderingServer.TextureDrawableFormat;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      With_Mipmaps : Boolean := False) return Godot.RID;
   procedure Texture_2d_Update
     (Texture     : Godot.RID;
      Image_Value : Godot.Image.Image'Class;
      Layer       : Integer);
   procedure Texture_3d_Update (Texture : Godot.RID; Data : Godot.GArray);
   procedure Texture_Proxy_Update (Texture : Godot.RID; Proxy_To : Godot.RID);
   procedure Texture_Drawable_Blit_Rect
     (Textures        : Godot.GArray;
      Rect            : Godot.Rect2i;
      Material        : Godot.RID;
      Modulate        : Godot.Color;
      Source_Textures : Godot.GArray;
      To_Mipmap       : Integer := 0);
   function Texture_2d_Placeholder_Create return Godot.RID;
   function Texture_2d_Layered_Placeholder_Create
     (Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID;
   function Texture_3d_Placeholder_Create return Godot.RID;
   function Texture_2d_Get (Texture : Godot.RID) return Godot.Image.Image'Class;
   function Texture_2d_Layer_Get (Texture : Godot.RID; Layer : Integer) return Godot.Image.Image'Class;
   function Texture_3d_Get (Texture : Godot.RID) return Godot.GArray;
   procedure Texture_Drawable_Generate_Mipmaps (Texture : Godot.RID);
   function Texture_Drawable_Get_Default_Material return Godot.RID;
   procedure Texture_Replace (Texture : Godot.RID; By_Texture : Godot.RID);
   procedure Texture_Replace_Compatible (Texture : Godot.RID; By_Texture : Godot.RID);
   procedure Texture_Set_Size_Override
     (Texture : Godot.RID;
      Width   : Integer;
      Height  : Integer);
   procedure Texture_Set_Path (Texture : Godot.RID; Path : Godot.GString);
   function Texture_Get_Path (Texture : Godot.RID) return Godot.GString;
   function Texture_Get_Format (Texture : Godot.RID) return Godot.Image.Format;
   procedure Texture_Set_Force_Redraw_If_Visible (Texture : Godot.RID; Enable : Boolean);
   function Texture_Rd_Create
     (Rd_Texture : Godot.RID;
      Layer_Type : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID;
   function Texture_Get_Rd_Texture (Texture : Godot.RID; Srgb : Boolean := False) return Godot.RID;
   function Texture_Get_Native_Handle (Texture : Godot.RID; Srgb : Boolean := False) return Interfaces.Unsigned_64;
   function Shader_Create return Godot.RID;
   procedure Shader_Set_Code (Shader : Godot.RID; Code : Godot.GString);
   procedure Shader_Set_Path_Hint (Shader : Godot.RID; Path : Godot.GString);
   function Shader_Get_Code (Shader : Godot.RID) return Godot.GString;
   function Get_Shader_Parameter_List (Shader : Godot.RID) return Godot.GArray;
   function Shader_Get_Parameter_Default (Shader : Godot.RID; Name : Godot.StringName) return Godot.Variant;
   procedure Shader_Set_Default_Texture_Parameter
     (Shader  : Godot.RID;
      Name    : Godot.StringName;
      Texture : Godot.RID;
      Index   : Integer := 0);
   function Shader_Get_Default_Texture_Parameter
     (Shader : Godot.RID;
      Name   : Godot.StringName;
      Index  : Integer := 0) return Godot.RID;
   function Material_Create return Godot.RID;
   procedure Material_Set_Shader (Shader_Material : Godot.RID; Shader : Godot.RID);
   procedure Material_Set_Param
     (Material  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);
   function Material_Get_Param (Material : Godot.RID; Parameter : Godot.StringName) return Godot.Variant;
   procedure Material_Set_Render_Priority (Material : Godot.RID; Priority : Integer);
   procedure Material_Set_Next_Pass (Material : Godot.RID; Next_Material : Godot.RID);
   procedure Material_Set_Use_Debanding (Enable : Boolean);
   function Mesh_Create_From_Surfaces (Surfaces : Godot.GArray; Blend_Shape_Count : Integer := 0) return Godot.RID;
   function Mesh_Create return Godot.RID;
   function Mesh_Surface_Get_Format_Offset
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer;
      Array_Index  : Integer) return Interfaces.Unsigned_32;
   function Mesh_Surface_Get_Format_Vertex_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;
   function Mesh_Surface_Get_Format_Normal_Tangent_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;
   function Mesh_Surface_Get_Format_Attribute_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;
   function Mesh_Surface_Get_Format_Skin_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;
   function Mesh_Surface_Get_Format_Index_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32;
   procedure Mesh_Add_Surface (Mesh : Godot.RID; Surface : Godot.Dictionary);
   procedure Mesh_Add_Surface_From_Arrays
     (Mesh            : Godot.RID;
      Primitive       : Godot.RenderingServer.PrimitiveType;
      Arrays          : Godot.GArray;
      Blend_Shapes    : Godot.GArray := Godot.Empty;
      Lods            : Godot.Dictionary := Godot.Empty;
      Compress_Format : Godot.RenderingServer.ArrayFormat := Godot.RenderingServer.ArrayFormat (0));
   function Mesh_Get_Blend_Shape_Count (Mesh : Godot.RID) return Integer;
   procedure Mesh_Set_Blend_Shape_Mode (Mesh : Godot.RID; Mode : Godot.RenderingServer.BlendShapeMode);
   function Mesh_Get_Blend_Shape_Mode (Mesh : Godot.RID) return Godot.RenderingServer.BlendShapeMode;
   procedure Mesh_Surface_Set_Material
     (Mesh     : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID);
   function Mesh_Surface_Get_Material (Mesh : Godot.RID; Surface : Integer) return Godot.RID;
   function Mesh_Get_Surface (Mesh : Godot.RID; Surface : Integer) return Godot.Dictionary;
   function Mesh_Surface_Get_Arrays (Mesh : Godot.RID; Surface : Integer) return Godot.GArray;
   function Mesh_Surface_Get_Blend_Shape_Arrays (Mesh : Godot.RID; Surface : Integer) return Godot.GArray;
   function Mesh_Get_Surface_Count (Mesh : Godot.RID) return Integer;
   procedure Mesh_Set_Custom_Aabb (Mesh : Godot.RID; Aabb_Value : Godot.AABB);
   function Mesh_Get_Custom_Aabb (Mesh : Godot.RID) return Godot.AABB;
   procedure Mesh_Surface_Remove (Mesh : Godot.RID; Surface : Integer);
   procedure Mesh_Clear (Mesh : Godot.RID);
   procedure Mesh_Surface_Update_Vertex_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);
   procedure Mesh_Surface_Update_Attribute_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);
   procedure Mesh_Surface_Update_Skin_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);
   procedure Mesh_Surface_Update_Index_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray);
   function Mesh_Surface_Get_Vertex_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID;
   function Mesh_Surface_Get_Attribute_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID;
   function Mesh_Surface_Get_Skin_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID;
   function Mesh_Surface_Get_Index_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID;
   procedure Mesh_Set_Shadow_Mesh (Mesh : Godot.RID; Shadow_Mesh : Godot.RID);
   function Multimesh_Create return Godot.RID;
   procedure Multimesh_Allocate_Data
     (Multimesh          : Godot.RID;
      Instances          : Integer;
      Transform_Format   : Godot.RenderingServer.MultimeshTransformFormat;
      Color_Format       : Boolean := False;
      Custom_Data_Format : Boolean := False;
      Use_Indirect       : Boolean := False);
   function Multimesh_Get_Instance_Count (Multimesh : Godot.RID) return Integer;
   procedure Multimesh_Set_Mesh (Multimesh : Godot.RID; Mesh : Godot.RID);
   procedure Multimesh_Instance_Set_Transform
     (Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform3D);
   procedure Multimesh_Instance_Set_Transform_2d
     (Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform2D);
   procedure Multimesh_Instance_Set_Color
     (Multimesh   : Godot.RID;
      Index       : Integer;
      Color_Value : Godot.Color);
   procedure Multimesh_Instance_Set_Custom_Data
     (Multimesh   : Godot.RID;
      Index       : Integer;
      Custom_Data : Godot.Color);
   function Multimesh_Get_Mesh (Multimesh : Godot.RID) return Godot.RID;
   function Multimesh_Get_Aabb (Multimesh : Godot.RID) return Godot.AABB;
   procedure Multimesh_Set_Custom_Aabb (Multimesh : Godot.RID; Aabb_Value : Godot.AABB);
   function Multimesh_Get_Custom_Aabb (Multimesh : Godot.RID) return Godot.AABB;
   function Multimesh_Instance_Get_Transform (Multimesh : Godot.RID; Index : Integer) return Godot.Transform3D;
   function Multimesh_Instance_Get_Transform_2d (Multimesh : Godot.RID; Index : Integer) return Godot.Transform2D;
   function Multimesh_Instance_Get_Color (Multimesh : Godot.RID; Index : Integer) return Godot.Color;
   function Multimesh_Instance_Get_Custom_Data (Multimesh : Godot.RID; Index : Integer) return Godot.Color;
   procedure Multimesh_Set_Visible_Instances (Multimesh : Godot.RID; Visible : Integer);
   function Multimesh_Get_Visible_Instances (Multimesh : Godot.RID) return Integer;
   procedure Multimesh_Set_Buffer (Multimesh : Godot.RID; Buffer : Godot.PackedFloat32Array);
   function Multimesh_Get_Command_Buffer_Rd_Rid (Multimesh : Godot.RID) return Godot.RID;
   function Multimesh_Get_Buffer_Rd_Rid (Multimesh : Godot.RID) return Godot.RID;
   function Multimesh_Get_Buffer (Multimesh : Godot.RID) return Godot.PackedFloat32Array;
   procedure Multimesh_Set_Buffer_Interpolated
     (Multimesh       : Godot.RID;
      Buffer          : Godot.PackedFloat32Array;
      Buffer_Previous : Godot.PackedFloat32Array);
   procedure Multimesh_Set_Physics_Interpolated (Multimesh : Godot.RID; Interpolated : Boolean);
   procedure Multimesh_Set_Physics_Interpolation_Quality
     (Multimesh : Godot.RID;
      Quality   : Godot.RenderingServer.MultimeshPhysicsInterpolationQuality);
   procedure Multimesh_Instance_Reset_Physics_Interpolation (Multimesh : Godot.RID; Index : Integer);
   procedure Multimesh_Instances_Reset_Physics_Interpolation (Multimesh : Godot.RID);
   function Skeleton_Create return Godot.RID;
   procedure Skeleton_Allocate_Data
     (Skeleton       : Godot.RID;
      Bones          : Integer;
      Is_2d_Skeleton : Boolean := False);
   function Skeleton_Get_Bone_Count (Skeleton : Godot.RID) return Integer;
   procedure Skeleton_Bone_Set_Transform
     (Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform3D);
   function Skeleton_Bone_Get_Transform (Skeleton : Godot.RID; Bone : Integer) return Godot.Transform3D;
   procedure Skeleton_Bone_Set_Transform_2d
     (Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform2D);
   function Skeleton_Bone_Get_Transform_2d (Skeleton : Godot.RID; Bone : Integer) return Godot.Transform2D;
   procedure Skeleton_Set_Base_Transform_2d (Skeleton : Godot.RID; Base_Transform : Godot.Transform2D);
   function Directional_Light_Create return Godot.RID;
   function Omni_Light_Create return Godot.RID;
   function Spot_Light_Create return Godot.RID;
   function Area_Light_Create return Godot.RID;
   procedure Light_Set_Color (Light : Godot.RID; Color_Value : Godot.Color);
   procedure Light_Set_Param
     (Light : Godot.RID;
      Param : Godot.RenderingServer.LightParam;
      Value : Float);
   procedure Light_Set_Shadow (Light : Godot.RID; Enabled : Boolean);
   procedure Light_Set_Projector (Light : Godot.RID; Texture : Godot.RID);
   procedure Light_Set_Negative (Light : Godot.RID; Enable : Boolean);
   procedure Light_Set_Cull_Mask (Light : Godot.RID; Mask : Interfaces.Unsigned_32);
   procedure Light_Set_Distance_Fade
     (Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Shadow      : Float;
      Length      : Float);
   procedure Light_Set_Reverse_Cull_Face_Mode (Light : Godot.RID; Enabled : Boolean);
   procedure Light_Set_Shadow_Caster_Mask (Light : Godot.RID; Mask : Interfaces.Unsigned_32);
   procedure Light_Set_Bake_Mode (Light : Godot.RID; Bake_Mode : Godot.RenderingServer.LightBakeMode);
   procedure Light_Set_Max_Sdfgi_Cascade (Light : Godot.RID; Cascade : Interfaces.Unsigned_32);
   procedure Light_Set_Allow_Contact_Shadows (Light : Godot.RID; Enable : Boolean);
   procedure Light_Omni_Set_Shadow_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.LightOmniShadowMode);
   procedure Light_Directional_Set_Shadow_Mode
     (Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalShadowMode);
   procedure Light_Directional_Set_Blend_Splits (Light : Godot.RID; Enable : Boolean);
   procedure Light_Directional_Set_Sky_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.LightDirectionalSkyMode);
   procedure Light_Area_Set_Size (Light : Godot.RID; Size : Godot.Vector2);
   procedure Light_Area_Set_Normalize_Energy (Light : Godot.RID; Enable : Boolean);
   procedure Light_Projectors_Set_Filter (Filter : Godot.RenderingServer.LightProjectorFilter);
   procedure Lightmaps_Set_Bicubic_Filter (Enable : Boolean);
   procedure Positional_Soft_Shadow_Filter_Set_Quality (Quality : Godot.RenderingServer.ShadowQuality);
   procedure Directional_Soft_Shadow_Filter_Set_Quality (Quality : Godot.RenderingServer.ShadowQuality);
   procedure Directional_Shadow_Atlas_Set_Size (Size : Integer; Is_16bits : Boolean);
   function Reflection_Probe_Create return Godot.RID;
   procedure Reflection_Probe_Set_Update_Mode
     (Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeUpdateMode);
   procedure Reflection_Probe_Set_Intensity (Probe : Godot.RID; Intensity : Float);
   procedure Reflection_Probe_Set_Blend_Distance (Probe : Godot.RID; Blend_Distance : Float);
   procedure Reflection_Probe_Set_Ambient_Mode
     (Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeAmbientMode);
   procedure Reflection_Probe_Set_Ambient_Color (Probe : Godot.RID; Color_Value : Godot.Color);
   procedure Reflection_Probe_Set_Ambient_Energy (Probe : Godot.RID; Energy : Float);
   procedure Reflection_Probe_Set_Max_Distance (Probe : Godot.RID; Distance : Float);
   procedure Reflection_Probe_Set_Size (Probe : Godot.RID; Size : Godot.Vector3);
   procedure Reflection_Probe_Set_Origin_Offset (Probe : Godot.RID; Offset : Godot.Vector3);
   procedure Reflection_Probe_Set_As_Interior (Probe : Godot.RID; Enable : Boolean);
   procedure Reflection_Probe_Set_Enable_Box_Projection (Probe : Godot.RID; Enable : Boolean);
   procedure Reflection_Probe_Set_Enable_Shadows (Probe : Godot.RID; Enable : Boolean);
   procedure Reflection_Probe_Set_Cull_Mask (Probe : Godot.RID; Layers : Interfaces.Unsigned_32);
   procedure Reflection_Probe_Set_Reflection_Mask (Probe : Godot.RID; Layers : Interfaces.Unsigned_32);
   procedure Reflection_Probe_Set_Resolution (Probe : Godot.RID; Resolution : Integer);
   procedure Reflection_Probe_Set_Mesh_Lod_Threshold (Probe : Godot.RID; Pixels : Float);
   function Decal_Create return Godot.RID;
   procedure Decal_Set_Size (Decal : Godot.RID; Size : Godot.Vector3);
   procedure Decal_Set_Texture
     (Decal      : Godot.RID;
      Type_Value : Godot.RenderingServer.DecalTexture;
      Texture    : Godot.RID);
   procedure Decal_Set_Emission_Energy (Decal : Godot.RID; Energy : Float);
   procedure Decal_Set_Albedo_Mix (Decal : Godot.RID; Albedo_Mix : Float);
   procedure Decal_Set_Modulate (Decal : Godot.RID; Color_Value : Godot.Color);
   procedure Decal_Set_Cull_Mask (Decal : Godot.RID; Mask : Interfaces.Unsigned_32);
   procedure Decal_Set_Distance_Fade
     (Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Length      : Float);
   procedure Decal_Set_Fade
     (Decal : Godot.RID;
      Above : Float;
      Below : Float);
   procedure Decal_Set_Normal_Fade (Decal : Godot.RID; Fade : Float);
   procedure Decals_Set_Filter (Filter : Godot.RenderingServer.DecalFilter);
   procedure Gi_Set_Use_Half_Resolution (Half_Resolution : Boolean);
   function Voxel_Gi_Create return Godot.RID;
   procedure Voxel_Gi_Allocate_Data
     (Voxel_Gi       : Godot.RID;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3i;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array);
   function Voxel_Gi_Get_Octree_Size (Voxel_Gi : Godot.RID) return Godot.Vector3i;
   function Voxel_Gi_Get_Octree_Cells (Voxel_Gi : Godot.RID) return Godot.PackedByteArray;
   function Voxel_Gi_Get_Data_Cells (Voxel_Gi : Godot.RID) return Godot.PackedByteArray;
   function Voxel_Gi_Get_Distance_Field (Voxel_Gi : Godot.RID) return Godot.PackedByteArray;
   function Voxel_Gi_Get_Level_Counts (Voxel_Gi : Godot.RID) return Godot.PackedInt32Array;
   function Voxel_Gi_Get_To_Cell_Xform (Voxel_Gi : Godot.RID) return Godot.Transform3D;
   procedure Voxel_Gi_Set_Dynamic_Range (Voxel_Gi : Godot.RID; Range_Value : Float);
   procedure Voxel_Gi_Set_Propagation (Voxel_Gi : Godot.RID; Amount : Float);
   procedure Voxel_Gi_Set_Energy (Voxel_Gi : Godot.RID; Energy : Float);
   procedure Voxel_Gi_Set_Baked_Exposure_Normalization (Voxel_Gi : Godot.RID; Baked_Exposure : Float);
   procedure Voxel_Gi_Set_Bias (Voxel_Gi : Godot.RID; Bias : Float);
   procedure Voxel_Gi_Set_Normal_Bias (Voxel_Gi : Godot.RID; Bias : Float);
   procedure Voxel_Gi_Set_Interior (Voxel_Gi : Godot.RID; Enable : Boolean);
   procedure Voxel_Gi_Set_Use_Two_Bounces (Voxel_Gi : Godot.RID; Enable : Boolean);
   procedure Voxel_Gi_Set_Quality (Quality : Godot.RenderingServer.VoxelGIQuality);
   function Lightmap_Create return Godot.RID;
   procedure Lightmap_Set_Textures
     (Lightmap : Godot.RID;
      Light    : Godot.RID;
      Uses_Sh  : Boolean);
   procedure Lightmap_Set_Probe_Bounds (Lightmap : Godot.RID; Bounds : Godot.AABB);
   procedure Lightmap_Set_Probe_Interior (Lightmap : Godot.RID; Interior : Boolean);
   procedure Lightmap_Set_Probe_Capture_Data
     (Lightmap   : Godot.RID;
      Points     : Godot.PackedVector3Array;
      Point_Sh   : Godot.PackedColorArray;
      Tetrahedra : Godot.PackedInt32Array;
      Bsp_Tree   : Godot.PackedInt32Array);
   function Lightmap_Get_Probe_Capture_Points (Lightmap : Godot.RID) return Godot.PackedVector3Array;
   function Lightmap_Get_Probe_Capture_Sh (Lightmap : Godot.RID) return Godot.PackedColorArray;
   function Lightmap_Get_Probe_Capture_Tetrahedra (Lightmap : Godot.RID) return Godot.PackedInt32Array;
   function Lightmap_Get_Probe_Capture_Bsp_Tree (Lightmap : Godot.RID) return Godot.PackedInt32Array;
   procedure Lightmap_Set_Baked_Exposure_Normalization (Lightmap : Godot.RID; Baked_Exposure : Float);
   procedure Lightmap_Set_Probe_Capture_Update_Speed (Speed : Float);
   function Particles_Create return Godot.RID;
   procedure Particles_Set_Mode (Particles : Godot.RID; Mode : Godot.RenderingServer.ParticlesMode);
   procedure Particles_Set_Emitting (Particles : Godot.RID; Emitting : Boolean);
   function Particles_Get_Emitting (Particles : Godot.RID) return Boolean;
   procedure Particles_Set_Amount (Particles : Godot.RID; Amount : Integer);
   procedure Particles_Set_Amount_Ratio (Particles : Godot.RID; Ratio : Float);
   procedure Particles_Set_Lifetime (Particles : Godot.RID; Lifetime : Long_Float);
   procedure Particles_Set_One_Shot (Particles : Godot.RID; One_Shot : Boolean);
   procedure Particles_Set_Pre_Process_Time (Particles : Godot.RID; Time : Long_Float);
   procedure Particles_Request_Process_Time
     (Particles             : Godot.RID;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0);
   procedure Particles_Set_Explosiveness_Ratio (Particles : Godot.RID; Ratio : Float);
   procedure Particles_Set_Randomness_Ratio (Particles : Godot.RID; Ratio : Float);
   procedure Particles_Set_Interp_To_End (Particles : Godot.RID; Factor : Float);
   procedure Particles_Set_Emitter_Velocity (Particles : Godot.RID; Velocity : Godot.Vector3);
   procedure Particles_Set_Custom_Aabb (Particles : Godot.RID; Aabb_Value : Godot.AABB);
   procedure Particles_Set_Speed_Scale (Particles : Godot.RID; Scale : Long_Float);
   procedure Particles_Set_Use_Local_Coordinates (Particles : Godot.RID; Enable : Boolean);
   procedure Particles_Set_Process_Material (Particles : Godot.RID; Material : Godot.RID);
   procedure Particles_Set_Fixed_Fps (Particles : Godot.RID; Fps : Integer);
   procedure Particles_Set_Interpolate (Particles : Godot.RID; Enable : Boolean);
   procedure Particles_Set_Fractional_Delta (Particles : Godot.RID; Enable : Boolean);
   procedure Particles_Set_Collision_Base_Size (Particles : Godot.RID; Size : Float);
   procedure Particles_Set_Transform_Align
     (Particles : Godot.RID;
      Align     : Godot.RenderingServer.ParticlesTransformAlign);
   procedure Particles_Set_Transform_Align_Channel_Filter
     (Particles      : Godot.RID;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc);
   procedure Particles_Set_Transform_Align_Axis
     (Particles     : Godot.RID;
      Rotation_Axis : Godot.RenderingServer.ParticlesTransformAlignAxis);
   procedure Particles_Set_Trails
     (Particles  : Godot.RID;
      Enable     : Boolean;
      Length_Sec : Float);
   procedure Particles_Set_Trail_Bind_Poses (Particles : Godot.RID; Bind_Poses : Godot.GArray);
   function Particles_Is_Inactive (Particles : Godot.RID) return Boolean;
   procedure Particles_Request_Process (Particles : Godot.RID);
   procedure Particles_Restart (Particles : Godot.RID);
   procedure Particles_Set_Subemitter (Particles : Godot.RID; Subemitter_Particles : Godot.RID);
   procedure Particles_Emit
     (Particles   : Godot.RID;
      Transform   : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Emit_Flags  : Interfaces.Unsigned_32);
   procedure Particles_Set_Draw_Order (Particles : Godot.RID; Order : Godot.RenderingServer.ParticlesDrawOrder);
   procedure Particles_Set_Draw_Passes (Particles : Godot.RID; Count : Integer);
   procedure Particles_Set_Draw_Pass_Mesh
     (Particles : Godot.RID;
      Pass      : Integer;
      Mesh      : Godot.RID);
   function Particles_Get_Current_Aabb (Particles : Godot.RID) return Godot.AABB;
   procedure Particles_Set_Emission_Transform (Particles : Godot.RID; Transform : Godot.Transform3D);
   function Particles_Collision_Create return Godot.RID;
   procedure Particles_Collision_Set_Collision_Type
     (Particles_Collision : Godot.RID;
      Type_Value          : Godot.RenderingServer.ParticlesCollisionType);
   procedure Particles_Collision_Set_Cull_Mask (Particles_Collision : Godot.RID; Mask : Interfaces.Unsigned_32);
   procedure Particles_Collision_Set_Sphere_Radius (Particles_Collision : Godot.RID; Radius : Float);
   procedure Particles_Collision_Set_Box_Extents (Particles_Collision : Godot.RID; Extents : Godot.Vector3);
   procedure Particles_Collision_Set_Attractor_Strength (Particles_Collision : Godot.RID; Strength : Float);
   procedure Particles_Collision_Set_Attractor_Directionality (Particles_Collision : Godot.RID; Amount : Float);
   procedure Particles_Collision_Set_Attractor_Attenuation (Particles_Collision : Godot.RID; Curve : Float);
   procedure Particles_Collision_Set_Field_Texture (Particles_Collision : Godot.RID; Texture : Godot.RID);
   procedure Particles_Collision_Height_Field_Update (Particles_Collision : Godot.RID);
   procedure Particles_Collision_Set_Height_Field_Resolution
     (Particles_Collision : Godot.RID;
      Resolution          : Godot.RenderingServer.ParticlesCollisionHeightfieldResolution);
   procedure Particles_Collision_Set_Height_Field_Mask
     (Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32);
   function Fog_Volume_Create return Godot.RID;
   procedure Fog_Volume_Set_Shape (Fog_Volume : Godot.RID; Shape : Godot.RenderingServer.FogVolumeShape);
   procedure Fog_Volume_Set_Size (Fog_Volume : Godot.RID; Size : Godot.Vector3);
   procedure Fog_Volume_Set_Material (Fog_Volume : Godot.RID; Material : Godot.RID);
   function Visibility_Notifier_Create return Godot.RID;
   procedure Visibility_Notifier_Set_Aabb (Notifier : Godot.RID; Aabb_Value : Godot.AABB);
   procedure Visibility_Notifier_Set_Callbacks
     (Notifier       : Godot.RID;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable);
   function Occluder_Create return Godot.RID;
   procedure Occluder_Set_Mesh
     (Occluder : Godot.RID;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array);
   function Camera_Create return Godot.RID;
   procedure Camera_Set_Perspective
     (Camera       : Godot.RID;
      Fovy_Degrees : Float;
      Z_Near       : Float;
      Z_Far        : Float);
   procedure Camera_Set_Orthogonal
     (Camera : Godot.RID;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float);
   procedure Camera_Set_Frustum
     (Camera : Godot.RID;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float);
   procedure Camera_Set_Xr_Projections
     (Camera      : Godot.RID;
      Projections : Godot.GArray;
      Offsets     : Godot.GArray := Godot.Empty);
   procedure Camera_Set_Transform (Camera : Godot.RID; Transform : Godot.Transform3D);
   procedure Camera_Set_Cull_Mask (Camera : Godot.RID; Layers : Interfaces.Unsigned_32);
   procedure Camera_Set_Environment (Camera : Godot.RID; Env : Godot.RID);
   procedure Camera_Set_Camera_Attributes (Camera : Godot.RID; Effects : Godot.RID);
   procedure Camera_Set_Compositor (Camera : Godot.RID; Compositor : Godot.RID);
   procedure Camera_Set_Use_Vertical_Aspect (Camera : Godot.RID; Enable : Boolean);
   function Viewport_Create return Godot.RID;
   procedure Viewport_Set_Use_Xr (Viewport : Godot.RID; Use_Xr : Boolean);
   procedure Viewport_Set_Size
     (Viewport   : Godot.RID;
      Width      : Integer;
      Height     : Integer;
      View_Count : Integer := 1);
   procedure Viewport_Set_Active (Viewport : Godot.RID; Active : Boolean);
   procedure Viewport_Set_Parent_Viewport (Viewport : Godot.RID; Parent_Viewport : Godot.RID);
   procedure Viewport_Attach_To_Screen
     (Viewport : Godot.RID;
      Rect     : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Screen   : Integer := 0);
   procedure Viewport_Set_Render_Direct_To_Screen (Viewport : Godot.RID; Enabled : Boolean);
   procedure Viewport_Set_Canvas_Cull_Mask (Viewport : Godot.RID; Canvas_Cull_Mask : Interfaces.Unsigned_32);
   procedure Viewport_Set_Scaling_3d_Mode
     (Viewport        : Godot.RID;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode);
   procedure Viewport_Set_Scaling_3d_Scale (Viewport : Godot.RID; Scale : Float);
   procedure Viewport_Set_Fsr_Sharpness (Viewport : Godot.RID; Sharpness : Float);
   procedure Viewport_Set_Texture_Mipmap_Bias (Viewport : Godot.RID; Mipmap_Bias : Float);
   procedure Viewport_Set_Anisotropic_Filtering_Level
     (Viewport                    : Godot.RID;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering);
   procedure Viewport_Set_Update_Mode (Viewport : Godot.RID; Update_Mode : Godot.RenderingServer.ViewportUpdateMode);
   function Viewport_Get_Update_Mode (Viewport : Godot.RID) return Godot.RenderingServer.ViewportUpdateMode;
   procedure Viewport_Set_Clear_Mode (Viewport : Godot.RID; Clear_Mode : Godot.RenderingServer.ViewportClearMode);
   function Viewport_Get_Render_Target (Viewport : Godot.RID) return Godot.RID;
   function Viewport_Get_Texture (Viewport : Godot.RID) return Godot.RID;
   procedure Viewport_Set_Disable_3d (Viewport : Godot.RID; Disable : Boolean);
   procedure Viewport_Set_Disable_2d (Viewport : Godot.RID; Disable : Boolean);
   procedure Viewport_Set_Environment_Mode
     (Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportEnvironmentMode);
   procedure Viewport_Attach_Camera (Viewport : Godot.RID; Camera : Godot.RID);
   procedure Viewport_Set_Scenario (Viewport : Godot.RID; Scenario : Godot.RID);
   procedure Viewport_Attach_Canvas (Viewport : Godot.RID; Canvas : Godot.RID);
   procedure Viewport_Remove_Canvas (Viewport : Godot.RID; Canvas : Godot.RID);
   procedure Viewport_Set_Snap_2d_Transforms_To_Pixel (Viewport : Godot.RID; Enabled : Boolean);
   procedure Viewport_Set_Snap_2d_Vertices_To_Pixel (Viewport : Godot.RID; Enabled : Boolean);
   procedure Viewport_Set_Default_Canvas_Item_Texture_Filter
     (Viewport : Godot.RID;
      Filter   : Godot.RenderingServer.CanvasItemTextureFilter);
   procedure Viewport_Set_Default_Canvas_Item_Texture_Repeat
     (Viewport : Godot.RID;
      Repeat   : Godot.RenderingServer.CanvasItemTextureRepeat);
   procedure Viewport_Set_Canvas_Transform
     (Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Offset   : Godot.Transform2D);
   procedure Viewport_Set_Canvas_Stacking
     (Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Layer    : Integer;
      Sublayer : Integer);
   procedure Viewport_Set_Transparent_Background (Viewport : Godot.RID; Enabled : Boolean);
   procedure Viewport_Set_Global_Canvas_Transform (Viewport : Godot.RID; Transform : Godot.Transform2D);
   procedure Viewport_Set_Sdf_Oversize_And_Scale
     (Viewport : Godot.RID;
      Oversize : Godot.RenderingServer.ViewportSDFOversize;
      Scale    : Godot.RenderingServer.ViewportSDFScale);
   procedure Viewport_Set_Positional_Shadow_Atlas_Size
     (Viewport    : Godot.RID;
      Size        : Integer;
      Use_16_Bits : Boolean := False);
   procedure Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision
     (Viewport    : Godot.RID;
      Quadrant    : Integer;
      Subdivision : Integer);
   procedure Viewport_Set_Msaa_3d (Viewport : Godot.RID; Msaa : Godot.RenderingServer.ViewportMSAA);
   procedure Viewport_Set_Msaa_2d (Viewport : Godot.RID; Msaa : Godot.RenderingServer.ViewportMSAA);
   procedure Viewport_Set_Use_Hdr_2d (Viewport : Godot.RID; Enabled : Boolean);
   procedure Viewport_Set_Screen_Space_Aa (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportScreenSpaceAA);
   procedure Viewport_Set_Use_Taa (Viewport : Godot.RID; Enable : Boolean);
   procedure Viewport_Set_Use_Debanding (Viewport : Godot.RID; Enable : Boolean);
   procedure Viewport_Set_Use_Occlusion_Culling (Viewport : Godot.RID; Enable : Boolean);
   procedure Viewport_Set_Occlusion_Rays_Per_Thread (Rays_Per_Thread : Integer);
   procedure Viewport_Set_Occlusion_Culling_Build_Quality
     (Quality : Godot.RenderingServer.ViewportOcclusionCullingBuildQuality);
   function Viewport_Get_Render_Info
     (Viewport   : Godot.RID;
      Type_Value : Godot.RenderingServer.ViewportRenderInfoType;
      Info       : Godot.RenderingServer.ViewportRenderInfo) return Integer;
   procedure Viewport_Set_Debug_Draw (Viewport : Godot.RID; Draw : Godot.RenderingServer.ViewportDebugDraw);
   procedure Viewport_Set_Measure_Render_Time (Viewport : Godot.RID; Enable : Boolean);
   function Viewport_Get_Measured_Render_Time_Cpu (Viewport : Godot.RID) return Long_Float;
   function Viewport_Get_Measured_Render_Time_Gpu (Viewport : Godot.RID) return Long_Float;
   procedure Viewport_Set_Vrs_Mode (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportVRSMode);
   procedure Viewport_Set_Vrs_Update_Mode (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportVRSUpdateMode);
   procedure Viewport_Set_Vrs_Texture (Viewport : Godot.RID; Texture : Godot.RID);
   function Sky_Create return Godot.RID;
   procedure Sky_Set_Radiance_Size (Sky : Godot.RID; Radiance_Size : Integer);
   procedure Sky_Set_Mode (Sky : Godot.RID; Mode : Godot.RenderingServer.SkyMode);
   procedure Sky_Set_Material (Sky : Godot.RID; Material : Godot.RID);
   function Sky_Bake_Panorama
     (Sky             : Godot.RID;
      Energy          : Float;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class;
   function Compositor_Effect_Create return Godot.RID;
   procedure Compositor_Effect_Set_Enabled (Effect : Godot.RID; Enabled : Boolean);
   procedure Compositor_Effect_Set_Callback
     (Effect        : Godot.RID;
      Callback_Type : Godot.RenderingServer.CompositorEffectCallbackType;
      Callback      : Godot.Callable);
   procedure Compositor_Effect_Set_Flag
     (Effect : Godot.RID;
      Flag   : Godot.RenderingServer.CompositorEffectFlags;
      Set    : Boolean);
   function Compositor_Create return Godot.RID;
   procedure Compositor_Set_Compositor_Effects (Compositor : Godot.RID; Effects : Godot.GArray);
   function Environment_Create return Godot.RID;
   procedure Environment_Set_Background (Env : Godot.RID; Bg : Godot.RenderingServer.EnvironmentBG);
   procedure Environment_Set_Camera_Id (Env : Godot.RID; Id : Integer);
   procedure Environment_Set_Sky (Env : Godot.RID; Sky : Godot.RID);
   procedure Environment_Set_Sky_Custom_Fov (Env : Godot.RID; Scale : Float);
   procedure Environment_Set_Sky_Orientation (Env : Godot.RID; Orientation : Godot.Basis);
   procedure Environment_Set_Bg_Color (Env : Godot.RID; Color_Value : Godot.Color);
   procedure Environment_Set_Bg_Energy
     (Env            : Godot.RID;
      Multiplier     : Float;
      Exposure_Value : Float);
   procedure Environment_Set_Canvas_Max_Layer (Env : Godot.RID; Max_Layer : Integer);
   procedure Environment_Set_Ambient_Light
     (Env               : Godot.RID;
      Color_Value       : Godot.Color;
      Ambient           : Godot.RenderingServer.EnvironmentAmbientSource := Godot.RenderingServer.ENV_AMBIENT_SOURCE_BG;
      Energy            : Float := 1.0;
      Sky_Contribution  : Float := 0.0;
      Reflection_Source : Godot.RenderingServer.EnvironmentReflectionSource :=
        Godot.RenderingServer.ENV_REFLECTION_SOURCE_BG);
   procedure Environment_Set_Glow
     (Env                 : Godot.RID;
      Enable              : Boolean;
      Levels              : Godot.PackedFloat32Array;
      Intensity           : Float;
      Strength            : Float;
      Mix                 : Float;
      Bloom_Threshold     : Float;
      Blend_Mode          : Godot.RenderingServer.EnvironmentGlowBlendMode;
      Hdr_Bleed_Threshold : Float;
      Hdr_Bleed_Scale     : Float;
      Hdr_Luminance_Cap   : Float;
      Glow_Map_Strength   : Float;
      Glow_Map            : Godot.RID);
   procedure Environment_Set_Tonemap
     (Env         : Godot.RID;
      Tone_Mapper : Godot.RenderingServer.EnvironmentToneMapper;
      Exposure    : Float;
      White       : Float);
   procedure Environment_Set_Tonemap_Agx_Contrast (Env : Godot.RID; Agx_Contrast : Float);
   procedure Environment_Set_Adjustment
     (Env                     : Godot.RID;
      Enable                  : Boolean;
      Brightness              : Float;
      Contrast                : Float;
      Saturation              : Float;
      Use_1d_Color_Correction : Boolean;
      Color_Correction        : Godot.RID);
   procedure Environment_Set_Ssr
     (Env             : Godot.RID;
      Enable          : Boolean;
      Max_Steps       : Integer;
      Fade_In         : Float;
      Fade_Out        : Float;
      Depth_Tolerance : Float);
   procedure Environment_Set_Ssao
     (Env               : Godot.RID;
      Enable            : Boolean;
      Radius            : Float;
      Intensity         : Float;
      Power             : Float;
      Detail            : Float;
      Horizon           : Float;
      Sharpness         : Float;
      Light_Affect      : Float;
      Ao_Channel_Affect : Float);
   procedure Environment_Set_Fog
     (Env                : Godot.RID;
      Enable             : Boolean;
      Light_Color        : Godot.Color;
      Light_Energy       : Float;
      Sun_Scatter        : Float;
      Density            : Float;
      Height             : Float;
      Height_Density     : Float;
      Aerial_Perspective : Float;
      Sky_Affect         : Float;
      Fog_Mode           : Godot.RenderingServer.EnvironmentFogMode := Godot.RenderingServer.ENV_FOG_MODE_EXPONENTIAL);
   procedure Environment_Set_Fog_Depth
     (Env         : Godot.RID;
      Curve       : Float;
      Begin_Value : Float;
      End_Value   : Float);
   procedure Environment_Set_Sdfgi
     (Env             : Godot.RID;
      Enable          : Boolean;
      Cascades        : Integer;
      Min_Cell_Size   : Float;
      Y_Scale         : Godot.RenderingServer.EnvironmentSDFGIYScale;
      Use_Occlusion   : Boolean;
      Bounce_Feedback : Float;
      Read_Sky        : Boolean;
      Energy          : Float;
      Normal_Bias     : Float;
      Probe_Bias      : Float);
   procedure Environment_Set_Volumetric_Fog
     (Env                          : Godot.RID;
      Enable                       : Boolean;
      Density                      : Float;
      Albedo                       : Godot.Color;
      Emission                     : Godot.Color;
      Emission_Energy              : Float;
      Anisotropy                   : Float;
      Length                       : Float;
      Detail_Spread                : Float;
      Gi_Inject                    : Float;
      Temporal_Reprojection        : Boolean;
      Temporal_Reprojection_Amount : Float;
      Ambient_Inject               : Float;
      Sky_Affect                   : Float);
   procedure Environment_Glow_Set_Use_Bicubic_Upscale (Enable : Boolean);
   procedure Environment_Set_Ssr_Half_Size (Half_Size : Boolean);
   procedure Environment_Set_Ssr_Roughness_Quality (Quality : Godot.RenderingServer.EnvironmentSSRRoughnessQuality);
   procedure Environment_Set_Ssao_Quality
     (Quality         : Godot.RenderingServer.EnvironmentSSAOQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float);
   procedure Environment_Set_Ssil_Quality
     (Quality         : Godot.RenderingServer.EnvironmentSSILQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float);
   procedure Environment_Set_Sdfgi_Ray_Count (Ray_Count : Godot.RenderingServer.EnvironmentSDFGIRayCount);
   procedure Environment_Set_Sdfgi_Frames_To_Converge
     (Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToConverge);
   procedure Environment_Set_Sdfgi_Frames_To_Update_Light
     (Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToUpdateLight);
   procedure Environment_Set_Volumetric_Fog_Volume_Size (Size : Integer; Depth : Integer);
   procedure Environment_Set_Volumetric_Fog_Filter_Active (Active : Boolean);
   function Environment_Bake_Panorama
     (Environment     : Godot.RID;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class;
   procedure Screen_Space_Roughness_Limiter_Set_Active
     (Enable : Boolean;
      Amount : Float;
      Limit  : Float);
   procedure Sub_Surface_Scattering_Set_Quality (Quality : Godot.RenderingServer.SubSurfaceScatteringQuality);
   procedure Sub_Surface_Scattering_Set_Scale (Scale : Float; Depth_Scale : Float);
   function Camera_Attributes_Create return Godot.RID;
   procedure Camera_Attributes_Set_Dof_Blur_Quality
     (Quality    : Godot.RenderingServer.DOFBlurQuality;
      Use_Jitter : Boolean);
   procedure Camera_Attributes_Set_Dof_Blur_Bokeh_Shape (Shape : Godot.RenderingServer.DOFBokehShape);
   procedure Camera_Attributes_Set_Dof_Blur
     (Camera_Attributes : Godot.RID;
      Far_Enable        : Boolean;
      Far_Distance      : Float;
      Far_Transition    : Float;
      Near_Enable       : Boolean;
      Near_Distance     : Float;
      Near_Transition   : Float;
      Amount            : Float);
   procedure Camera_Attributes_Set_Exposure
     (Camera_Attributes : Godot.RID;
      Multiplier        : Float;
      Normalization     : Float);
   procedure Camera_Attributes_Set_Auto_Exposure
     (Camera_Attributes : Godot.RID;
      Enable            : Boolean;
      Min_Sensitivity   : Float;
      Max_Sensitivity   : Float;
      Speed             : Float;
      Scale             : Float);
   function Scenario_Create return Godot.RID;
   procedure Scenario_Set_Environment (Scenario : Godot.RID; Environment : Godot.RID);
   procedure Scenario_Set_Fallback_Environment (Scenario : Godot.RID; Environment : Godot.RID);
   procedure Scenario_Set_Camera_Attributes (Scenario : Godot.RID; Effects : Godot.RID);
   procedure Scenario_Set_Compositor (Scenario : Godot.RID; Compositor : Godot.RID);
   function Instance_Create_2 (Base : Godot.RID; Scenario : Godot.RID) return Godot.RID;
   function Instance_Create return Godot.RID;
   procedure Instance_Set_Base (Instance : Godot.RID; Base : Godot.RID);
   procedure Instance_Set_Scenario (Instance : Godot.RID; Scenario : Godot.RID);
   procedure Instance_Set_Layer_Mask (Instance : Godot.RID; Mask : Interfaces.Unsigned_32);
   procedure Instance_Set_Pivot_Data
     (Instance        : Godot.RID;
      Sorting_Offset  : Float;
      Use_Aabb_Center : Boolean);
   procedure Instance_Set_Transform (Instance : Godot.RID; Transform : Godot.Transform3D);
   procedure Instance_Attach_Object_Instance_Id (Instance : Godot.RID; Id : Interfaces.Unsigned_64);
   procedure Instance_Set_Blend_Shape_Weight
     (Instance : Godot.RID;
      Shape    : Integer;
      Weight   : Float);
   procedure Instance_Set_Surface_Override_Material
     (Instance : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID);
   procedure Instance_Set_Visible (Instance : Godot.RID; Visible : Boolean);
   procedure Instance_Geometry_Set_Transparency (Instance : Godot.RID; Transparency : Float);
   procedure Instance_Teleport (Instance : Godot.RID);
   procedure Instance_Set_Custom_Aabb (Instance : Godot.RID; Aabb_Value : Godot.AABB);
   procedure Instance_Attach_Skeleton (Instance : Godot.RID; Skeleton : Godot.RID);
   procedure Instance_Set_Extra_Visibility_Margin (Instance : Godot.RID; Margin : Float);
   procedure Instance_Set_Visibility_Parent (Instance : Godot.RID; Parent : Godot.RID);
   procedure Instance_Set_Ignore_Culling (Instance : Godot.RID; Enabled : Boolean);
   procedure Instance_Geometry_Set_Flag
     (Instance : Godot.RID;
      Flag     : Godot.RenderingServer.InstanceFlags;
      Enabled  : Boolean);
   procedure Instance_Geometry_Set_Cast_Shadows_Setting
     (Instance               : Godot.RID;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting);
   procedure Instance_Geometry_Set_Material_Override (Instance : Godot.RID; Material : Godot.RID);
   procedure Instance_Geometry_Set_Material_Overlay (Instance : Godot.RID; Material : Godot.RID);
   procedure Instance_Geometry_Set_Visibility_Range
     (Instance   : Godot.RID;
      Min        : Float;
      Max        : Float;
      Min_Margin : Float;
      Max_Margin : Float;
      Fade_Mode  : Godot.RenderingServer.VisibilityRangeFadeMode);
   procedure Instance_Geometry_Set_Lightmap
     (Instance          : Godot.RID;
      Lightmap          : Godot.RID;
      Lightmap_Uv_Scale : Godot.Rect2;
      Lightmap_Slice    : Integer);
   procedure Instance_Geometry_Set_Lod_Bias (Instance : Godot.RID; Lod_Bias : Float);
   procedure Instance_Geometry_Set_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);
   function Instance_Geometry_Get_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;
   function Instance_Geometry_Get_Shader_Parameter_Default_Value
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;
   function Instance_Geometry_Get_Shader_Parameter_List (Instance : Godot.RID) return Godot.GArray;
   function Instances_Cull_Aabb
     (Aabb_Value : Godot.AABB;
      Scenario   : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;
   function Instances_Cull_Ray
     (From     : Godot.Vector3;
      To       : Godot.Vector3;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;
   function Instances_Cull_Convex
     (Convex   : Godot.GArray;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array;
   function Bake_Render_Uv_2
     (Base               : Godot.RID;
      Material_Overrides : Godot.GArray;
      Image_Size         : Godot.Vector2i) return Godot.GArray;
   function Canvas_Create return Godot.RID;
   procedure Canvas_Set_Item_Mirroring
     (Canvas    : Godot.RID;
      Item      : Godot.RID;
      Mirroring : Godot.Vector2);
   procedure Canvas_Set_Item_Repeat
     (Item         : Godot.RID;
      Repeat_Size  : Godot.Vector2;
      Repeat_Times : Integer);
   procedure Canvas_Set_Modulate (Canvas : Godot.RID; Color_Value : Godot.Color);
   procedure Canvas_Set_Disable_Scale (Disable : Boolean);
   function Canvas_Texture_Create return Godot.RID;
   procedure Canvas_Texture_Set_Channel
     (Canvas_Texture : Godot.RID;
      Channel        : Godot.RenderingServer.CanvasTextureChannel;
      Texture        : Godot.RID);
   procedure Canvas_Texture_Set_Shading_Parameters
     (Canvas_Texture : Godot.RID;
      Base_Color     : Godot.Color;
      Shininess      : Float);
   procedure Canvas_Texture_Set_Texture_Filter
     (Canvas_Texture : Godot.RID;
      Filter         : Godot.RenderingServer.CanvasItemTextureFilter);
   procedure Canvas_Texture_Set_Texture_Repeat
     (Canvas_Texture : Godot.RID;
      Repeat         : Godot.RenderingServer.CanvasItemTextureRepeat);
   function Canvas_Item_Create return Godot.RID;
   procedure Canvas_Item_Set_Parent (Item : Godot.RID; Parent : Godot.RID);
   procedure Canvas_Item_Set_Default_Texture_Filter
     (Item   : Godot.RID;
      Filter : Godot.RenderingServer.CanvasItemTextureFilter);
   procedure Canvas_Item_Set_Default_Texture_Repeat
     (Item   : Godot.RID;
      Repeat : Godot.RenderingServer.CanvasItemTextureRepeat);
   procedure Canvas_Item_Set_Visible (Item : Godot.RID; Visible : Boolean);
   procedure Canvas_Item_Set_Light_Mask (Item : Godot.RID; Mask : Integer);
   procedure Canvas_Item_Set_Visibility_Layer (Item : Godot.RID; Visibility_Layer : Interfaces.Unsigned_32);
   procedure Canvas_Item_Set_Transform (Item : Godot.RID; Transform : Godot.Transform2D);
   procedure Canvas_Item_Set_Clip (Item : Godot.RID; Clip : Boolean);
   procedure Canvas_Item_Set_Distance_Field_Mode (Item : Godot.RID; Enabled : Boolean);
   procedure Canvas_Item_Set_Custom_Rect
     (Item            : Godot.RID;
      Use_Custom_Rect : Boolean;
      Rect            : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0)));
   procedure Canvas_Item_Set_Modulate (Item : Godot.RID; Color_Value : Godot.Color);
   procedure Canvas_Item_Set_Self_Modulate (Item : Godot.RID; Color_Value : Godot.Color);
   procedure Canvas_Item_Set_Draw_Behind_Parent (Item : Godot.RID; Enabled : Boolean);
   procedure Canvas_Item_Set_Interpolated (Item : Godot.RID; Interpolated : Boolean);
   procedure Canvas_Item_Reset_Physics_Interpolation (Item : Godot.RID);
   procedure Canvas_Item_Transform_Physics_Interpolation (Item : Godot.RID; Transform : Godot.Transform2D);
   procedure Canvas_Item_Add_Line
     (Item        : Godot.RID;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Polyline
     (Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Multiline
     (Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Rect
     (Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Circle
     (Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Ellipse
     (Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False);
   procedure Canvas_Item_Add_Texture_Rect
     (Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Tile      : Boolean := False;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False);
   procedure Canvas_Item_Add_Msdf_Texture_Rect_Region
     (Item         : Godot.RID;
      Rect         : Godot.Rect2;
      Texture      : Godot.RID;
      Src_Rect     : Godot.Rect2;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size : Integer := 0;
      Px_Range     : Float := 1.0;
      Scale        : Float := 1.0);
   procedure Canvas_Item_Add_Lcd_Texture_Rect_Region
     (Item     : Godot.RID;
      Rect     : Godot.Rect2;
      Texture  : Godot.RID;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color);
   procedure Canvas_Item_Add_Texture_Rect_Region
     (Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True);
   procedure Canvas_Item_Add_Nine_Patch
     (Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Source      : Godot.Rect2;
      Texture     : Godot.RID;
      Topleft     : Godot.Vector2;
      Bottomright : Godot.Vector2;
      X_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Y_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Draw_Center : Boolean := True;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0));
   procedure Canvas_Item_Add_Primitive
     (Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.RID);
   procedure Canvas_Item_Add_Polygon
     (Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty);
   procedure Canvas_Item_Add_Triangle_Array
     (Item    : Godot.RID;
      Indices : Godot.PackedInt32Array;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Bones   : Godot.PackedInt32Array := Godot.Empty;
      Weights : Godot.PackedFloat32Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty;
      Count   : Integer := -1);
   procedure Canvas_Item_Add_Mesh
     (Item      : Godot.RID;
      Mesh      : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Texture   : Godot.RID := Godot.Empty);
   procedure Canvas_Item_Add_Multimesh
     (Item    : Godot.RID;
      Mesh    : Godot.RID;
      Texture : Godot.RID := Godot.Empty);
   procedure Canvas_Item_Add_Particles
     (Item      : Godot.RID;
      Particles : Godot.RID;
      Texture   : Godot.RID);
   procedure Canvas_Item_Add_Set_Transform (Item : Godot.RID; Transform : Godot.Transform2D);
   procedure Canvas_Item_Add_Clip_Ignore (Item : Godot.RID; Ignore : Boolean);
   procedure Canvas_Item_Add_Animation_Slice
     (Item             : Godot.RID;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0);
   procedure Canvas_Item_Set_Sort_Children_By_Y (Item : Godot.RID; Enabled : Boolean);
   procedure Canvas_Item_Set_Z_Index (Item : Godot.RID; Z_Index : Integer);
   procedure Canvas_Item_Set_Z_As_Relative_To_Parent (Item : Godot.RID; Enabled : Boolean);
   procedure Canvas_Item_Set_Copy_To_Backbuffer
     (Item    : Godot.RID;
      Enabled : Boolean;
      Rect    : Godot.Rect2);
   procedure Canvas_Item_Attach_Skeleton (Item : Godot.RID; Skeleton : Godot.RID);
   procedure Canvas_Item_Clear (Item : Godot.RID);
   procedure Canvas_Item_Set_Draw_Index (Item : Godot.RID; Index : Integer);
   procedure Canvas_Item_Set_Material (Item : Godot.RID; Material : Godot.RID);
   procedure Canvas_Item_Set_Use_Parent_Material (Item : Godot.RID; Enabled : Boolean);
   procedure Canvas_Item_Set_Instance_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant);
   function Canvas_Item_Get_Instance_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;
   function Canvas_Item_Get_Instance_Shader_Parameter_Default_Value
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant;
   function Canvas_Item_Get_Instance_Shader_Parameter_List (Instance : Godot.RID) return Godot.GArray;
   procedure Canvas_Item_Set_Visibility_Notifier
     (Item           : Godot.RID;
      Enable         : Boolean;
      Area           : Godot.Rect2;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable);
   procedure Canvas_Item_Set_Canvas_Group_Mode
     (Item         : Godot.RID;
      Mode         : Godot.RenderingServer.CanvasGroupMode;
      Clear_Margin : Float := 5.0;
      Fit_Empty    : Boolean := False;
      Fit_Margin   : Float := 0.0;
      Blur_Mipmaps : Boolean := False);
   function Debug_Canvas_Item_Get_Rect (Item : Godot.RID) return Godot.Rect2;
   function Canvas_Light_Create return Godot.RID;
   procedure Canvas_Light_Attach_To_Canvas (Light : Godot.RID; Canvas : Godot.RID);
   procedure Canvas_Light_Set_Enabled (Light : Godot.RID; Enabled : Boolean);
   procedure Canvas_Light_Set_Texture_Scale (Light : Godot.RID; Scale : Float);
   procedure Canvas_Light_Set_Transform (Light : Godot.RID; Transform : Godot.Transform2D);
   procedure Canvas_Light_Set_Texture (Light : Godot.RID; Texture : Godot.RID);
   procedure Canvas_Light_Set_Texture_Offset (Light : Godot.RID; Offset : Godot.Vector2);
   procedure Canvas_Light_Set_Color (Light : Godot.RID; Color_Value : Godot.Color);
   procedure Canvas_Light_Set_Height (Light : Godot.RID; Height : Float);
   procedure Canvas_Light_Set_Energy (Light : Godot.RID; Energy : Float);
   procedure Canvas_Light_Set_Z_Range
     (Light : Godot.RID;
      Min_Z : Integer;
      Max_Z : Integer);
   procedure Canvas_Light_Set_Layer_Range
     (Light     : Godot.RID;
      Min_Layer : Integer;
      Max_Layer : Integer);
   procedure Canvas_Light_Set_Item_Cull_Mask (Light : Godot.RID; Mask : Integer);
   procedure Canvas_Light_Set_Item_Shadow_Cull_Mask (Light : Godot.RID; Mask : Integer);
   procedure Canvas_Light_Set_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.CanvasLightMode);
   procedure Canvas_Light_Set_Shadow_Enabled (Light : Godot.RID; Enabled : Boolean);
   procedure Canvas_Light_Set_Shadow_Filter
     (Light  : Godot.RID;
      Filter : Godot.RenderingServer.CanvasLightShadowFilter);
   procedure Canvas_Light_Set_Shadow_Color (Light : Godot.RID; Color_Value : Godot.Color);
   procedure Canvas_Light_Set_Shadow_Smooth (Light : Godot.RID; Smooth : Float);
   procedure Canvas_Light_Set_Blend_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.CanvasLightBlendMode);
   procedure Canvas_Light_Set_Interpolated (Light : Godot.RID; Interpolated : Boolean);
   procedure Canvas_Light_Reset_Physics_Interpolation (Light : Godot.RID);
   procedure Canvas_Light_Transform_Physics_Interpolation (Light : Godot.RID; Transform : Godot.Transform2D);
   function Canvas_Light_Occluder_Create return Godot.RID;
   procedure Canvas_Light_Occluder_Attach_To_Canvas (Occluder : Godot.RID; Canvas : Godot.RID);
   procedure Canvas_Light_Occluder_Set_Enabled (Occluder : Godot.RID; Enabled : Boolean);
   procedure Canvas_Light_Occluder_Set_Polygon (Occluder : Godot.RID; Polygon : Godot.RID);
   procedure Canvas_Light_Occluder_Set_As_Sdf_Collision (Occluder : Godot.RID; Enable : Boolean);
   procedure Canvas_Light_Occluder_Set_Transform (Occluder : Godot.RID; Transform : Godot.Transform2D);
   procedure Canvas_Light_Occluder_Set_Light_Mask (Occluder : Godot.RID; Mask : Integer);
   procedure Canvas_Light_Occluder_Set_Interpolated (Occluder : Godot.RID; Interpolated : Boolean);
   procedure Canvas_Light_Occluder_Reset_Physics_Interpolation (Occluder : Godot.RID);
   procedure Canvas_Light_Occluder_Transform_Physics_Interpolation
     (Occluder  : Godot.RID;
      Transform : Godot.Transform2D);
   function Canvas_Occluder_Polygon_Create return Godot.RID;
   procedure Canvas_Occluder_Polygon_Set_Shape
     (Occluder_Polygon : Godot.RID;
      Shape            : Godot.PackedVector2Array;
      Closed           : Boolean);
   procedure Canvas_Occluder_Polygon_Set_Cull_Mode
     (Occluder_Polygon : Godot.RID;
      Mode             : Godot.RenderingServer.CanvasOccluderPolygonCullMode);
   procedure Canvas_Set_Shadow_Texture_Size (Size : Integer);
   procedure Global_Shader_Parameter_Add
     (Name          : Godot.StringName;
      Type_Value    : Godot.RenderingServer.GlobalShaderParameterType;
      Default_Value : Godot.Variant);
   procedure Global_Shader_Parameter_Remove (Name : Godot.StringName);
   function Global_Shader_Parameter_Get_List return Godot.GArray;
   procedure Global_Shader_Parameter_Set (Name : Godot.StringName; Value : Godot.Variant);
   procedure Global_Shader_Parameter_Set_Override (Name : Godot.StringName; Value : Godot.Variant);
   function Global_Shader_Parameter_Get (Name : Godot.StringName) return Godot.Variant;
   function Global_Shader_Parameter_Get_Type
     (Name : Godot.StringName) return Godot.RenderingServer.GlobalShaderParameterType;
   procedure Free_Rid (Rid_Value : Godot.RID);
   procedure Request_Frame_Drawn_Callback (Callable_Value : Godot.Callable);
   function Has_Changed return Boolean;
   function Get_Rendering_Info (Info : Godot.RenderingServer.RenderingInfo) return Interfaces.Unsigned_64;
   function Get_Video_Adapter_Name return Godot.GString;
   function Get_Video_Adapter_Vendor return Godot.GString;
   function Get_Video_Adapter_Type return Godot.RenderingDevice.DeviceType;
   function Get_Video_Adapter_Api_Version return Godot.GString;
   function Get_Current_Rendering_Driver_Name return Godot.GString;
   function Get_Current_Rendering_Method return Godot.GString;
   function Make_Sphere_Mesh
     (Latitudes  : Integer;
      Longitudes : Integer;
      Radius     : Float) return Godot.RID;
   function Get_Test_Cube return Godot.RID;
   function Get_Test_Texture return Godot.RID;
   function Get_White_Texture return Godot.RID;
   procedure Set_Boot_Image_With_Stretch
     (Image_Value  : Godot.Image.Image'Class;
      Color_Value  : Godot.Color;
      Stretch_Mode : Godot.RenderingServer.SplashStretchMode;
      Use_Filter   : Boolean := True);
   procedure Set_Boot_Image
     (Image_Value : Godot.Image.Image'Class;
      Color_Value : Godot.Color;
      Scale       : Boolean;
      Use_Filter  : Boolean := True);
   function Get_Default_Clear_Color return Godot.Color;
   procedure Set_Default_Clear_Color (Color_Value : Godot.Color);
   function Has_Os_Feature (Feature : Godot.GString) return Boolean;
   procedure Set_Debug_Generate_Wireframes (Generate : Boolean);
   function Is_Render_Loop_Enabled return Boolean;
   procedure Set_Render_Loop_Enabled (Enabled : Boolean);
   function Get_Frame_Setup_Time_Cpu return Long_Float;
   procedure Force_Sync;
   procedure Force_Draw (Swap_Buffers : Boolean := True; Frame_Step : Long_Float := 0.0);
   function Get_Rendering_Device return Godot.RenderingDevice.RenderingDevice'Class;
   function Create_Local_Rendering_Device return Godot.RenderingDevice.RenderingDevice'Class;
   function Is_On_Render_Thread return Boolean;
   procedure Call_On_Render_Thread (Callable_Value : Godot.Callable);
   function Has_Feature (Feature : Godot.RenderingServer.Features) return Boolean;

   --  Make Extended, an Ada type derived from RenderingServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RenderingServer.RenderingServer with private;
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
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "RenderingServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.RenderingServer;
