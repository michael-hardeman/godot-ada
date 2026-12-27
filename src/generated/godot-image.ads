--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.Image is

   --  Image datatype.
   --
   --  Native image datatype. Contains image data which can be converted to an ImageTexture and provides commonly
   --  used image processing methods. The maximum width and height for an Image are MAX_WIDTH and MAX_HEIGHT.
   --  An Image cannot be assigned to a texture property of an object directly (such as Sprite2D.texture), and
   --  has to be converted manually to an ImageTexture first.
   --  Note: Methods that modify the image data cannot be used on VRAM-compressed images. Use Decompress to
   --  convert the image to an uncompressed format first.
   --  Note: The maximum image size is 16384x16384 pixels due to graphics hardware limitations. Larger images may
   --  fail to import.
   type Image is new Godot.Resource.Resource with null record;

   --  The maximal width allowed for Image resources.
   MAX_WIDTH : constant := 16777216;
   --  The maximal height allowed for Image resources.
   MAX_HEIGHT : constant := 16777216;

   type Format is
      --  Texture format with a single 8-bit depth representing luminance.
     (FORMAT_L8,
      --  OpenGL texture format with two values, luminance and alpha each stored with 8 bits.
      FORMAT_LA8,
      --  OpenGL texture format RED with a single component and a bitdepth of 8.
      FORMAT_R8,
      --  OpenGL texture format RG with two components and a bitdepth of 8 for each.
      FORMAT_RG8,
      --  OpenGL texture format RGB with three components, each with a bitdepth of 8.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_RGB8,
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 8.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_RGBA8,
      --  OpenGL texture format RGBA with four components, each with a bitdepth of 4.
      FORMAT_RGBA4444,
      --  OpenGL texture format RGB with three components. Red and blue have a bitdepth of 5, and green has a
      --  bitdepth of 6.
      FORMAT_RGB565,
      --  OpenGL texture format GL_R32F where there's one component, a 32-bit floating-point value.
      FORMAT_RF,
      --  OpenGL texture format GL_RG32F where there are two components, each a 32-bit floating-point values.
      FORMAT_RGF,
      --  OpenGL texture format GL_RGB32F where there are three components, each a 32-bit floating-point
      --  values.
      FORMAT_RGBF,
      --  OpenGL texture format GL_RGBA32F where there are four components, each a 32-bit floating-point
      --  values.
      FORMAT_RGBAF,
      --  OpenGL texture format GL_R16F where there's one component, a 16-bit "half-precision" floating-point
      --  value.
      FORMAT_RH,
      --  OpenGL texture format GL_RG16F where there are two components, each a 16-bit "half-precision"
      --  floating-point value.
      FORMAT_RGH,
      --  OpenGL texture format GL_RGB16F where there are three components, each a 16-bit "half-precision"
      --  floating-point value.
      FORMAT_RGBH,
      --  OpenGL texture format GL_RGBA16F where there are four components, each a 16-bit "half-precision"
      --  floating-point value.
      FORMAT_RGBAH,
      --  A special OpenGL texture format where the three color components have 9 bits of precision and all
      --  three share a single 5-bit exponent.
      FORMAT_RGBE9995,
      --  The S3TC (https://en.wikipedia.org/wiki/S3_Texture_Compression) texture format that uses Block
      --  Compression 1, and is the smallest variation of S3TC, only providing 1 bit of alpha and color data
      --  being premultiplied with alpha.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_DXT1,
      --  The S3TC (https://en.wikipedia.org/wiki/S3_Texture_Compression) texture format that uses Block
      --  Compression 2, and color data is interpreted as not having been premultiplied by alpha. Well suited
      --  for images with sharp alpha transitions between translucent and opaque areas.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_DXT3,
      --  The S3TC (https://en.wikipedia.org/wiki/S3_Texture_Compression) texture format also known as Block
      --  Compression 3 or BC3 that contains 64 bits of alpha channel data followed by 64 bits of DXT1-encoded
      --  color data. Color data is not premultiplied by alpha, same as DXT3. DXT5 generally produces superior
      --  results for transparent gradients compared to DXT3.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_DXT5,
      --  Texture format that uses Red Green Texture Compression
      --  (https://www.khronos.org/opengl/wiki/Red_Green_Texture_Compression), normalizing the red channel
      --  data using the same compression algorithm that DXT5 uses for the alpha channel.
      FORMAT_RGTC_R,
      --  Texture format that uses Red Green Texture Compression
      --  (https://www.khronos.org/opengl/wiki/Red_Green_Texture_Compression), normalizing the red and green
      --  channel data using the same compression algorithm that DXT5 uses for the alpha channel.
      FORMAT_RGTC_RG,
      --  Texture format that uses BPTC (https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression)
      --  compression with unsigned normalized RGBA components.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_BPTC_RGBA,
      --  Texture format that uses BPTC (https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression)
      --  compression with signed floating-point RGB components.
      FORMAT_BPTC_RGBF,
      --  Texture format that uses BPTC (https://www.khronos.org/opengl/wiki/BPTC_Texture_Compression)
      --  compression with unsigned floating-point RGB components.
      FORMAT_BPTC_RGBFU,
      --  Ericsson Texture Compression format 1
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC1), also referred to as "ETC1", and
      --  is part of the OpenGL ES graphics standard. This format cannot store an alpha channel.
      FORMAT_ETC,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (R11_EAC variant), which
      --  provides one channel of unsigned data.
      FORMAT_ETC2_R11,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (SIGNED_R11_EAC variant),
      --  which provides one channel of signed data.
      FORMAT_ETC2_R11S,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (RG11_EAC variant), which
      --  provides two channels of unsigned data.
      FORMAT_ETC2_RG11,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (SIGNED_RG11_EAC variant),
      --  which provides two channels of signed data.
      FORMAT_ETC2_RG11S,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (RGB8 variant), which is a
      --  follow-up of ETC1 and compresses RGB888 data.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_ETC2_RGB8,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (RGBA8variant), which
      --  compresses RGBA8888 data with full alpha support.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_ETC2_RGBA8,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (RGB8_PUNCHTHROUGH_ALPHA1
      --  variant), which compresses RGBA data to make alpha either fully transparent or fully opaque.
      --  Note: When creating an ImageTexture, a nonlinear sRGB to linear encoding conversion is performed.
      FORMAT_ETC2_RGB8A1,
      --  Ericsson Texture Compression format 2
      --  (https://en.wikipedia.org/wiki/Ericsson_Texture_Compression#ETC2_and_EAC) (RGBA8 variant), which
      --  compresses RA data and interprets it as two channels (red and green). See also FORMAT_ETC2_RGBA8.
      FORMAT_ETC2_RA_AS_RG,
      --  The S3TC (https://en.wikipedia.org/wiki/S3_Texture_Compression) texture format also known as Block
      --  Compression 3 or BC3, which compresses RA data and interprets it as two channels (red and green).
      --  See also FORMAT_DXT5.
      FORMAT_DXT5_RA_AS_RG,
      --  Adaptive Scalable Texture Compression
      --  (https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression). This implements the 4x4 (high
      --  quality) mode.
      FORMAT_ASTC_4x4,
      --  Same format as FORMAT_ASTC_4x4, but with the hint to let the GPU know it is used for HDR.
      FORMAT_ASTC_4x4_HDR,
      --  Adaptive Scalable Texture Compression
      --  (https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression). This implements the 8x8 (low
      --  quality) mode.
      FORMAT_ASTC_8x8,
      --  Same format as FORMAT_ASTC_8x8, but with the hint to let the GPU know it is used for HDR.
      FORMAT_ASTC_8x8_HDR,
      --  OpenGL texture format GL_R16 where there's one component, a 16-bit unsigned normalized integer
      --  value. Since the value is normalized, each component is clamped between 0.0 and 1.0 (inclusive).
      --  Note: Due to limited hardware support, it is mainly recommended to be used on desktop or console
      --  devices. It may be unsupported on mobile or web, and will consequently be converted to FORMAT_RF.
      FORMAT_R16,
      --  OpenGL texture format GL_RG16 where there are two components, each a 16-bit unsigned normalized
      --  integer value. Since the value is normalized, each component is clamped between 0.0 and 1.0
      --  (inclusive).
      --  Note: Due to limited hardware support, it is mainly recommended to be used on desktop or console
      --  devices. It may be unsupported on mobile or web, and will consequently be converted to FORMAT_RGF.
      FORMAT_RG16,
      --  OpenGL texture format GL_RGB16 where there are three components, each a 16-bit unsigned normalized
      --  integer value. Since the value is normalized, each component is clamped between 0.0 and 1.0
      --  (inclusive).
      --  Note: Due to limited hardware support, it is mainly recommended to be used on desktop or console
      --  devices. It may be unsupported on mobile or web, and will consequently be converted to FORMAT_RGBF.
      FORMAT_RGB16,
      --  OpenGL texture format GL_RGBA16 where there are four components, each a 16-bit unsigned normalized
      --  integer value. Since the value is normalized, each component is clamped between 0.0 and 1.0
      --  (inclusive).
      --  Note: Due to limited hardware support, it is mainly recommended to be used on desktop or console
      --  devices. It may be unsupported on mobile or web, and will consequently be converted to FORMAT_RGBAF.
      FORMAT_RGBA16,
      --  OpenGL texture format GL_R16UI where there's one component, a 16-bit unsigned integer value. Each
      --  component is clamped between 0 and 65535 (inclusive).
      --  Note: When used in a shader, the texture requires usage of usampler samplers. Additionally, it only
      --  supports nearest-neighbor filtering under the Compatibility renderer.
      --  Note: When sampling using Image.Get_Pixel, returned Colors have to be divided by 65535 to get the
      --  correct color value.
      FORMAT_R16I,
      --  OpenGL texture format GL_RG16UI where there are two components, each a 16-bit unsigned integer
      --  value. Each component is clamped between 0 and 65535 (inclusive).
      --  Note: When used in a shader, the texture requires usage of usampler samplers. Additionally, it only
      --  supports nearest-neighbor filtering under the Compatibility renderer.
      --  Note: When sampling using Image.Get_Pixel, returned Colors have to be divided by 65535 to get the
      --  correct color value.
      FORMAT_RG16I,
      --  OpenGL texture format GL_RGB16UI where there are three components, each a 16-bit unsigned integer
      --  value. Each component is clamped between 0 and 65535 (inclusive).
      --  Note: When used in a shader, the texture requires usage of usampler samplers. Additionally, it only
      --  supports nearest-neighbor filtering under the Compatibility renderer.
      --  Note: When sampling using Image.Get_Pixel, returned Colors have to be divided by 65535 to get the
      --  correct color value.
      FORMAT_RGB16I,
      --  OpenGL texture format GL_RGBA16UI where there are four components, each a 16-bit unsigned integer
      --  value. Each component is clamped between 0 and 65535 (inclusive).
      --  Note: When used in a shader, the texture requires usage of usampler samplers. Additionally, it only
      --  supports nearest-neighbor filtering under the Compatibility renderer.
      --  Note: When sampling using Image.Get_Pixel, returned Colors have to be divided by 65535 to get the
      --  correct color value.
      FORMAT_RGBA16I,
      --  Adaptive Scalable Texture Compression
      --  (https://en.wikipedia.org/wiki/Adaptive_scalable_texture_compression). This implements the 6x6
      --  (medium quality) mode.
      FORMAT_ASTC_6x6,
      --  Same format as FORMAT_ASTC_6x6, but with the hint to let the GPU know it is used for HDR.
      FORMAT_ASTC_6x6_HDR,
      --  Represents the size of the Format enum.
      FORMAT_MAX);
   for Format use
     (FORMAT_L8 => 0,
      FORMAT_LA8 => 1,
      FORMAT_R8 => 2,
      FORMAT_RG8 => 3,
      FORMAT_RGB8 => 4,
      FORMAT_RGBA8 => 5,
      FORMAT_RGBA4444 => 6,
      FORMAT_RGB565 => 7,
      FORMAT_RF => 8,
      FORMAT_RGF => 9,
      FORMAT_RGBF => 10,
      FORMAT_RGBAF => 11,
      FORMAT_RH => 12,
      FORMAT_RGH => 13,
      FORMAT_RGBH => 14,
      FORMAT_RGBAH => 15,
      FORMAT_RGBE9995 => 16,
      FORMAT_DXT1 => 17,
      FORMAT_DXT3 => 18,
      FORMAT_DXT5 => 19,
      FORMAT_RGTC_R => 20,
      FORMAT_RGTC_RG => 21,
      FORMAT_BPTC_RGBA => 22,
      FORMAT_BPTC_RGBF => 23,
      FORMAT_BPTC_RGBFU => 24,
      FORMAT_ETC => 25,
      FORMAT_ETC2_R11 => 26,
      FORMAT_ETC2_R11S => 27,
      FORMAT_ETC2_RG11 => 28,
      FORMAT_ETC2_RG11S => 29,
      FORMAT_ETC2_RGB8 => 30,
      FORMAT_ETC2_RGBA8 => 31,
      FORMAT_ETC2_RGB8A1 => 32,
      FORMAT_ETC2_RA_AS_RG => 33,
      FORMAT_DXT5_RA_AS_RG => 34,
      FORMAT_ASTC_4x4 => 35,
      FORMAT_ASTC_4x4_HDR => 36,
      FORMAT_ASTC_8x8 => 37,
      FORMAT_ASTC_8x8_HDR => 38,
      FORMAT_R16 => 39,
      FORMAT_RG16 => 40,
      FORMAT_RGB16 => 41,
      FORMAT_RGBA16 => 42,
      FORMAT_R16I => 43,
      FORMAT_RG16I => 44,
      FORMAT_RGB16I => 45,
      FORMAT_RGBA16I => 46,
      FORMAT_ASTC_6x6 => 47,
      FORMAT_ASTC_6x6_HDR => 48,
      FORMAT_MAX => 49);
   for Format'Size use 64;

   type Interpolation is
      --  Performs nearest-neighbor interpolation. If the image is resized, it will be pixelated.
     (INTERPOLATE_NEAREST,
      --  Performs bilinear interpolation. If the image is resized, it will be blurry. This mode is faster
      --  than INTERPOLATE_CUBIC, but it results in lower quality.
      INTERPOLATE_BILINEAR,
      --  Performs cubic interpolation. If the image is resized, it will be blurry. This mode often gives
      --  better results compared to INTERPOLATE_BILINEAR, at the cost of being slower.
      INTERPOLATE_CUBIC,
      --  Performs bilinear separately on the two most-suited mipmap levels, then linearly interpolates
      --  between them.
      --  It's slower than INTERPOLATE_BILINEAR, but produces higher-quality results with far fewer aliasing
      --  artifacts.
      --  If the image does not have mipmaps, they will be generated and used internally, but no mipmaps will
      --  be generated on the resulting image.
      --  Note: If you intend to scale multiple copies of the original image, it's better to call
      --  Generate_Mipmaps on it in advance, to avoid wasting processing power in generating them again and
      --  again.
      --  On the other hand, if the image already has mipmaps, they will be used, and a new set will be
      --  generated for the resulting image.
      INTERPOLATE_TRILINEAR,
      --  Performs Lanczos interpolation. This is the slowest image resizing mode, but it typically gives the
      --  best results, especially when downscaling images.
      INTERPOLATE_LANCZOS);
   for Interpolation use
     (INTERPOLATE_NEAREST => 0,
      INTERPOLATE_BILINEAR => 1,
      INTERPOLATE_CUBIC => 2,
      INTERPOLATE_TRILINEAR => 3,
      INTERPOLATE_LANCZOS => 4);
   for Interpolation'Size use 64;

   type AlphaMode is
      --  Image is fully opaque. It does not store alpha data.
     (ALPHA_NONE,
      --  Image stores either fully opaque or fully transparent pixels. Also known as punchthrough alpha.
      ALPHA_BIT,
      --  Image stores alpha data with values varying between 0.0 and 1.0.
      ALPHA_BLEND);
   for AlphaMode use
     (ALPHA_NONE => 0,
      ALPHA_BIT => 1,
      ALPHA_BLEND => 2);
   for AlphaMode'Size use 64;

   type CompressMode is
      --  Use S3TC compression.
     (COMPRESS_S3TC,
      --  Use ETC compression.
      COMPRESS_ETC,
      --  Use ETC2 compression.
      COMPRESS_ETC2,
      --  Use BPTC compression.
      COMPRESS_BPTC,
      --  Use ASTC compression.
      COMPRESS_ASTC,
      --  Represents the size of the CompressMode enum.
      COMPRESS_MAX);
   for CompressMode use
     (COMPRESS_S3TC => 0,
      COMPRESS_ETC => 1,
      COMPRESS_ETC2 => 2,
      COMPRESS_BPTC => 3,
      COMPRESS_ASTC => 4,
      COMPRESS_MAX => 5);
   for CompressMode'Size use 64;

   type UsedChannels is
      --  The image only uses one channel for luminance (grayscale).
     (USED_CHANNELS_L,
      --  The image uses two channels for luminance and alpha, respectively.
      USED_CHANNELS_LA,
      --  The image only uses the red channel.
      USED_CHANNELS_R,
      --  The image uses two channels for red and green.
      USED_CHANNELS_RG,
      --  The image uses three channels for red, green, and blue.
      USED_CHANNELS_RGB,
      --  The image uses four channels for red, green, blue, and alpha.
      USED_CHANNELS_RGBA);
   for UsedChannels use
     (USED_CHANNELS_L => 0,
      USED_CHANNELS_LA => 1,
      USED_CHANNELS_R => 2,
      USED_CHANNELS_RG => 3,
      USED_CHANNELS_RGB => 4,
      USED_CHANNELS_RGBA => 5);
   for UsedChannels'Size use 64;

   type CompressSource is
      --  Source texture (before compression) is a regular texture. Default for all textures.
     (COMPRESS_SOURCE_GENERIC,
      --  Source texture (before compression) uses nonlinear sRGB encoding.
      COMPRESS_SOURCE_SRGB,
      --  Source texture (before compression) is a normal texture (e.g. it can be compressed into two
      --  channels).
      COMPRESS_SOURCE_NORMAL);
   for CompressSource use
     (COMPRESS_SOURCE_GENERIC => 0,
      COMPRESS_SOURCE_SRGB => 1,
      COMPRESS_SOURCE_NORMAL => 2);
   for CompressSource'Size use 64;

   type CompressProfile is
      --  Automatically adjusts the quality level based on the number of unique color channels present in the
      --  image. For ASTC, this corresponds to picking 8x8 when only one channel is detected (R, L), 6x6 when
      --  two channels are detected (RG, LA), and 4x4 in all other cases.
     (COMPRESS_PROFILE_AUTOMATIC,
      --  Prioritizes highest quality over compression. For ASTC, this corresponds to using a 4x4 block size.
      COMPRESS_PROFILE_MAX_QUALITY,
      --  Prioritizes some compression over quality. For ASTC, this corresponds to using a 6x6 block size.
      COMPRESS_PROFILE_COMPRESSED,
      --  Prioritizes highest compression over quality. For ASTC, this corresponds to using an 8x8 block size.
      COMPRESS_PROFILE_MAX_COMPRESSION,
      --  Represents the size of the CompressProfile enum.
      COMPRESS_PROFILE_MAX);
   for CompressProfile use
     (COMPRESS_PROFILE_AUTOMATIC => 0,
      COMPRESS_PROFILE_MAX_QUALITY => 1,
      COMPRESS_PROFILE_COMPRESSED => 2,
      COMPRESS_PROFILE_MAX_COMPRESSION => 3,
      COMPRESS_PROFILE_MAX => 4);
   for CompressProfile'Size use 64;

   type ASTCFormat is
      --  Hint to indicate that the high quality 4x4 ASTC compression format should be used.
     (ASTC_FORMAT_4x4,
      --  Hint to indicate that the low quality 8x8 ASTC compression format should be used.
      ASTC_FORMAT_8x8);
   for ASTCFormat use
     (ASTC_FORMAT_4x4 => 0,
      ASTC_FORMAT_8x8 => 1);
   for ASTCFormat'Size use 64;

   --  A new Image, like Image.new () in GDScript.
   function Create return Image'Class;

   --  Returns the image's width.
   function Get_Width (Self : Godot.Image.Image) return Integer;

   --  Returns the image's height.
   function Get_Height (Self : Godot.Image.Image) return Integer;

   --  Returns the image's size (width and height).
   function Get_Size (Self : Godot.Image.Image) return Godot.Vector2i;

   --  Returns true if the image has generated mipmaps.
   function Has_Mipmaps (Self : Godot.Image.Image) return Boolean;

   --  Returns this image's format.
   function Get_Format (Self : Godot.Image.Image) return Godot.Image.Format;

   --  Returns a copy of the image's raw data.
   function Get_Data (Self : Godot.Image.Image) return Godot.PackedByteArray;

   --  Returns size (in bytes) of the image's raw data.
   function Get_Data_Size (Self : Godot.Image.Image) return Long_Long_Integer;

   --  Converts this image's format to the given Format.
   procedure Convert (Self : Godot.Image.Image; Format_Value : Godot.Image.Format);

   --  Returns the number of mipmap levels or 0 if the image has no mipmaps. The largest main level image is not
   --  counted as a mipmap level by this method, so if you want to include it you can add 1 to this count.
   function Get_Mipmap_Count (Self : Godot.Image.Image) return Integer;

   --  Returns the offset where the image's mipmap with index Mipmap is stored in the data dictionary.
   function Get_Mipmap_Offset (Self : Godot.Image.Image; Mipmap : Integer) return Long_Long_Integer;

   --  Resizes the image to the nearest power of 2 for the width and height. If Square is true, sets width and
   --  height to be the same. New pixels are calculated using the Interpolation mode defined via Interpolation
   --  constants.
   procedure Resize_To_Po_2
     (Self                : Godot.Image.Image;
      Square              : Boolean := False;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR);

   --  Resizes the image to the given Width and Height. New pixels are calculated using the Interpolation mode
   --  defined via Interpolation constants.
   --  Note: If the image's format is FORMAT_RGBA4444, FORMAT_RGB565, or FORMAT_RGBE9995, it will be temporarily
   --  converted to either FORMAT_RGBA8 or FORMAT_RGBAH. This can affect the quality of the resized image.
   procedure Resize
     (Self                : Godot.Image.Image;
      Width               : Integer;
      Height              : Integer;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR);

   --  Shrinks the image by a factor of 2 on each axis (this divides the pixel count by 4).
   procedure Shrink_X_2 (Self : Godot.Image.Image);

   --  Crops the image to the given Width and Height. If the specified size is larger than the current size, the
   --  extra area is filled with black pixels.
   procedure Crop
     (Self   : Godot.Image.Image;
      Width  : Integer;
      Height : Integer);

   --  Flips the image horizontally.
   procedure Flip_X (Self : Godot.Image.Image);

   --  Flips the image vertically.
   procedure Flip_Y (Self : Godot.Image.Image);

   --  Generates mipmaps for the image. Mipmaps are precalculated lower-resolution copies of the image that are
   --  automatically used if the image needs to be scaled down when rendered. They help improve image quality and
   --  performance when rendering. This method returns an error if the image is compressed, in a custom format,
   --  or if the image's width/height is 0. Enabling Renormalize when generating mipmaps for normal map textures
   --  will make sure all resulting vector values are normalized.
   --  It is possible to check if the image has mipmaps by calling Has_Mipmaps or Get_Mipmap_Count. Calling
   --  Generate_Mipmaps on an image that already has mipmaps will replace existing mipmaps in the image.
   --  If Preserve_Alpha_Test_Coverage is true it automatically adjusts alpha values to maintain consistent
   --  coverage when alpha testing is used. This is especially useful for hair, foliage, or other alpha-tested
   --  materials, as it prevents fading or popping artifacts across mipmap levels (LODs). This option is intended
   --  for color textures and clamps the alpha channel in the 0.0 - 1.0 range.
   --  The Alpha_Test_Threshold parameter is the alpha threshold used when preserving alpha test coverage across
   --  mipmap levels. The coverage is measured at mipmap 0 using the setting and the lower mipmaps are adjusted
   --  to match that coverage. Higher values preserve more detail, lower values create softer edges. Note that
   --  this threshold is independent from the Alpha Scissor Threshold set on the material and they both may need
   --  to be tuned for optimal results.
   function Generate_Mipmaps
     (Self                         : Godot.Image.Image;
      Renormalize                  : Boolean := False;
      Preserve_Alpha_Test_Coverage : Boolean := False;
      Alpha_Test_Threshold         : Float := 0.5) return Godot.Global_Scope.Error;

   --  Generate_Mipmaps, raising Godot_Error unless the result is OK.
   procedure Generate_Mipmaps
     (Self                         : Godot.Image.Image;
      Renormalize                  : Boolean := False;
      Preserve_Alpha_Test_Coverage : Boolean := False;
      Alpha_Test_Threshold         : Float := 0.5);

   --  Removes the image's mipmaps.
   procedure Clear_Mipmaps (Self : Godot.Image.Image);

   --  Creates an empty image of the given size and format. If Use_Mipmaps is true, generates mipmaps for this
   --  image (see Generate_Mipmaps).
   function Create
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class;

   --  Creates an empty image of the given size and format. If Use_Mipmaps is true, generates mipmaps for this
   --  image (see Generate_Mipmaps).
   function Create_Empty
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class;

   --  Creates a new image of the given size and format. Fills the image with the given raw data. If Use_Mipmaps
   --  is true, loads the mipmaps for this image from Data. See Generate_Mipmaps.
   function Create_From_Data
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray) return Godot.Image.Image'Class;

   --  Overwrites data of an existing Image. Non-static equivalent of Create_From_Data.
   procedure Set_Data
     (Self         : Godot.Image.Image;
      Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray);

   --  Returns true if the image has no data.
   function Is_Empty (Self : Godot.Image.Image) return Boolean;

   --  Loads an image from file Path. See Supported image formats
   --  ($DOCS_URL/tutorials/assets_pipeline/importing_images.html#supported-image-formats) for a list of
   --  supported image formats and limitations.
   --  Warning: This method should only be used in the editor or in cases when you need to load external images
   --  at run-time, such as images located at the user:// directory, and may not work in exported projects.
   --  See also ImageTexture description for usage examples.
   function Load (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Load, raising Godot_Error unless the result is OK.
   procedure Load (Self : Godot.Image.Image; Path : Godot.GString);

   --  Creates a new Image and loads data from the specified file.
   function Load_From_File (Path : Godot.GString) return Godot.Image.Image'Class;

   --  Saves the image as a PNG file to the file at Path.
   function Save_Png (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_Png, raising Godot_Error unless the result is OK.
   procedure Save_Png (Self : Godot.Image.Image; Path : Godot.GString);

   --  Saves the image as a PNG file to a byte array.
   function Save_Png_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray;

   --  Saves the image as a JPEG file to Path with the specified Quality between 0.01 and 1.0 (inclusive). Higher
   --  Quality values result in better-looking output at the cost of larger file sizes. Recommended Quality
   --  values are between 0.75 and 0.90. Even at quality 1.00, JPEG compression remains lossy.
   --  Note: JPEG does not save an alpha channel. If the Image contains an alpha channel, the image will still be
   --  saved, but the resulting JPEG file won't contain the alpha channel.
   function Save_Jpg
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Quality : Float := 0.75) return Godot.Global_Scope.Error;

   --  Save_Jpg, raising Godot_Error unless the result is OK.
   procedure Save_Jpg
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Quality : Float := 0.75);

   --  Saves the image as a JPEG file to a byte array with the specified Quality between 0.01 and 1.0
   --  (inclusive). Higher Quality values result in better-looking output at the cost of larger byte array sizes
   --  (and therefore memory usage). Recommended Quality values are between 0.75 and 0.90. Even at quality 1.00,
   --  JPEG compression remains lossy.
   --  Note: JPEG does not save an alpha channel. If the Image contains an alpha channel, the image will still be
   --  saved, but the resulting byte array won't contain the alpha channel.
   function Save_Jpg_To_Buffer (Self : Godot.Image.Image; Quality : Float := 0.75) return Godot.PackedByteArray;

   --  Saves the image as an EXR file to Path. If Grayscale is true and the image has only one channel, it will
   --  be saved explicitly as monochrome rather than one red channel. Set Color_Image to true when saving a color
   --  image, such as a screenshot. Negative values will be included when Color_Image is false, which may be
   --  useful for saving raw floating point data such as a lightmap that includes negative light information.
   --  Color component values in the resulting EXR file will not exceed Max_Linear_Value if Max_Linear_Value is
   --  not negative. This function will return ERR_UNAVAILABLE if Godot was compiled without the TinyEXR module.
   --  When saving screenshots of a project that uses HDR output, use Window.Get_Output_Max_Linear_Value for
   --  Max_Linear_Value.
   function Save_Exr
     (Self             : Godot.Image.Image;
      Path             : Godot.GString;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.Global_Scope.Error;

   --  Save_Exr, raising Godot_Error unless the result is OK.
   procedure Save_Exr
     (Self             : Godot.Image.Image;
      Path             : Godot.GString;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0);

   --  Saves the image as an EXR file to a byte array. If Grayscale is true and the image has only one channel,
   --  it will be saved explicitly as monochrome rather than one red channel. Set Color_Image to true when saving
   --  a color image, such as a screenshot. Negative values will be included when Color_Image is false, which may
   --  be useful for saving raw floating point data such as a lightmap that includes negative light information.
   --  Color component values in the resulting EXR file will not exceed Max_Linear_Value if Max_Linear_Value is
   --  not negative. This function will return an empty byte array if Godot was compiled without the TinyEXR
   --  module.
   --  When saving screenshots of a project that uses HDR output, use Window.Get_Output_Max_Linear_Value for
   --  Max_Linear_Value.
   function Save_Exr_To_Buffer
     (Self             : Godot.Image.Image;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.PackedByteArray;

   --  Saves the image as a DDS (DirectDraw Surface) file to Path. DDS is a container format that can store
   --  textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return
   --  ERR_UNAVAILABLE if Godot was compiled without the DDS module.
   --  Note: The DDS module may be disabled in certain builds, which means Save_Dds will return ERR_UNAVAILABLE
   --  when it is called from an exported project.
   function Save_Dds (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_Dds, raising Godot_Error unless the result is OK.
   procedure Save_Dds (Self : Godot.Image.Image; Path : Godot.GString);

   --  Saves the image as a DDS (DirectDraw Surface) file to a byte array. DDS is a container format that can
   --  store textures in various compression formats, such as DXT1, DXT5, or BC7. This function will return an
   --  empty byte array if Godot was compiled without the DDS module.
   --  Note: The DDS module may be disabled in certain builds, which means Save_Dds_To_Buffer will return an
   --  empty byte array when it is called from an exported project.
   function Save_Dds_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray;

   --  Saves the image as a WebP (Web Picture) file to the file at Path. By default it will save lossless. If
   --  Lossy is true, the image will be saved lossy, using the Quality setting between 0.0 and 1.0 (inclusive).
   --  Lossless WebP offers more efficient compression than PNG.
   --  Note: The WebP format is limited to a size of 16383x16383 pixels, while PNG can save larger images.
   function Save_Webp
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.Global_Scope.Error;

   --  Save_Webp, raising Godot_Error unless the result is OK.
   procedure Save_Webp
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Lossy   : Boolean := False;
      Quality : Float := 0.75);

   --  Saves the image as a WebP (Web Picture) file to a byte array. By default it will save lossless. If Lossy
   --  is true, the image will be saved lossy, using the Quality setting between 0.0 and 1.0 (inclusive).
   --  Lossless WebP offers more efficient compression than PNG.
   --  Note: The WebP format is limited to a size of 16383x16383 pixels, while PNG can save larger images.
   function Save_Webp_To_Buffer
     (Self    : Godot.Image.Image;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.PackedByteArray;

   --  Returns ALPHA_BLEND if the image has data for alpha values. Returns ALPHA_BIT if all the alpha values are
   --  stored in a single bit. Returns ALPHA_NONE if no data for alpha values is found.
   function Detect_Alpha (Self : Godot.Image.Image) return Godot.Image.AlphaMode;

   --  Returns true if all the image's pixels have an alpha value of 0. Returns false if any pixel has an alpha
   --  value higher than 0.
   function Is_Invisible (Self : Godot.Image.Image) return Boolean;

   --  Returns the color channels used by this image. If the image is compressed, the original Source must be
   --  specified.
   function Detect_Used_Channels
     (Self   : Godot.Image.Image;
      Source : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC) return Godot.Image.UsedChannels;

   --  Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data
   --  while the image is compressed. Returns error if the chosen compression mode is not available.
   --  The Source parameter helps to pick the best compression method for DXT and ETC2 formats. It is ignored for
   --  ASTC compression.
   --  The Profile lets the user pick whether the compression should prioritize quality or a smaller size. Only
   --  ASTC compression uses this currently.
   --  Note: Compress is only supported in editor builds. When run in an exported project, this method always
   --  returns ERR_UNAVAILABLE.
   function Compress
     (Self    : Godot.Image.Image;
      Mode    : Godot.Image.CompressMode;
      Source  : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC;
      Profile : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error;

   --  Compress, raising Godot_Error unless the result is OK.
   procedure Compress
     (Self    : Godot.Image.Image;
      Mode    : Godot.Image.CompressMode;
      Source  : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC;
      Profile : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC);

   --  Compresses the image with a VRAM-compressed format to use less memory. Can not directly access pixel data
   --  while the image is compressed. Returns error if the chosen compression mode is not available.
   --  This is an alternative to Compress that lets the user supply the channels used in order for the compressor
   --  to pick the best DXT, ETC2, and ASTC formats. For other formats (non DXT, ETC2, or ASTC), this argument is
   --  ignored.
   --  The Profile lets the user pick whether the compression should prioritize quality or a smaller size. Only
   --  ASTC compression uses this currently.
   --  Note: Compress_From_Channels is only supported in editor builds. When run in an exported project, this
   --  method always returns ERR_UNAVAILABLE.
   function Compress_From_Channels
     (Self     : Godot.Image.Image;
      Mode     : Godot.Image.CompressMode;
      Channels : Godot.Image.UsedChannels;
      Profile  : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error;

   --  Compress_From_Channels, raising Godot_Error unless the result is OK.
   procedure Compress_From_Channels
     (Self     : Godot.Image.Image;
      Mode     : Godot.Image.CompressMode;
      Channels : Godot.Image.UsedChannels;
      Profile  : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC);

   --  Decompresses the image if it is VRAM-compressed in a supported format. This increases memory utilization,
   --  but allows modifying the image. Returns OK if the format is supported, otherwise ERR_UNAVAILABLE. All
   --  VRAM-compressed formats supported by Godot can be decompressed with this method, except FORMAT_ETC2_R11S,
   --  FORMAT_ETC2_RG11S, and FORMAT_ETC2_RGB8A1.
   function Decompress (Self : Godot.Image.Image) return Godot.Global_Scope.Error;

   --  Decompress, raising Godot_Error unless the result is OK.
   procedure Decompress (Self : Godot.Image.Image);

   --  Returns true if the image is compressed.
   function Is_Compressed (Self : Godot.Image.Image) return Boolean;

   --  Rotates the image in the specified Direction by 90 degrees. The width and height of the image must be
   --  greater than 1. If the width and height are not equal, the image will be resized.
   procedure Rotate_90 (Self : Godot.Image.Image; Direction : Godot.Global_Scope.ClockDirection);

   --  Rotates the image by 180 degrees. The width and height of the image must be greater than 1.
   procedure Rotate_180 (Self : Godot.Image.Image);

   --  Blends low-alpha pixels with nearby pixels.
   procedure Fix_Alpha_Edges (Self : Godot.Image.Image);

   --  Multiplies color values with alpha values. Resulting color values for a pixel are (color * alpha)/256. See
   --  also CanvasItemMaterial.blend_mode.
   procedure Premultiply_Alpha (Self : Godot.Image.Image);

   --  Converts the raw data from nonlinear sRGB encoding to linear encoding. Only works on images with
   --  FORMAT_RGB8, FORMAT_RGBA8, FORMAT_RGBH, or FORMAT_RGBAH format.
   --  Note: The 8-bit formats are not suitable for storing linearly encoded values; a significant amount of
   --  color information will be lost in darker values. Use this function on images that use a floating point
   --  format instead.
   procedure Srgb_To_Linear (Self : Godot.Image.Image);

   --  Converts the entire image from linear encoding to nonlinear sRGB encoding. Only works on images with
   --  FORMAT_RGB8, FORMAT_RGBA8, FORMAT_RGBH, or FORMAT_RGBAH format.
   procedure Linear_To_Srgb (Self : Godot.Image.Image);

   --  Converts the image's data to represent coordinates on a 3D plane. This is used when the image represents a
   --  normal map. A normal map can add lots of detail to a 3D surface without increasing the polygon count.
   procedure Normal_Map_To_Xy (Self : Godot.Image.Image);

   --  Converts a standard linear RGBE (Red Green Blue Exponent) image to an image that uses nonlinear sRGB
   --  encoding.
   function Rgbe_To_Srgb (Self : Godot.Image.Image) return Godot.Image.Image'Class;

   --  Converts a bump map to a normal map. A bump map provides a height offset per-pixel, while a normal map
   --  provides a normal direction per pixel.
   procedure Bump_Map_To_Normal_Map (Self : Godot.Image.Image; Bump_Scale : Float := 1.0);

   --  Compute image metrics on the current image and the compared image. This can be used to calculate the
   --  similarity between two images.
   --  The dictionary contains max, mean, mean_squared, root_mean_squared and peak_snr.
   function Compute_Image_Metrics
     (Self           : Godot.Image.Image;
      Compared_Image : Godot.Image.Image'Class;
      Use_Luma       : Boolean) return Godot.Dictionary;

   --  Copies Src_Rect from Src image to this image at coordinates Dst, clipped accordingly to both image bounds.
   --  This image and Src image must have the same format. Src_Rect with non-positive size is treated as empty.
   --  Note: The alpha channel data in Src will overwrite the corresponding data in this image at the target
   --  position. To blend alpha channels, use Blend_Rect instead.
   procedure Blit_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   --  Blits Src_Rect area from Src image to this image at the coordinates given by Dst, clipped accordingly to
   --  both image bounds. Src pixel is copied onto Dst if the corresponding Mask pixel's alpha value is not 0.
   --  This image and Src image must have the same format. Src image and Mask image must have the same size
   --  (width and height) but they can have different formats. Src_Rect with non-positive size is treated as
   --  empty.
   procedure Blit_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   --  Alpha-blends Src_Rect from Src image to this image at coordinates Dst, clipped accordingly to both image
   --  bounds. This image and Src image must have the same format. Src_Rect with non-positive size is treated as
   --  empty.
   --  Note: Simultaneously reading and writing to the same image reference may lead to unexpected results.
   procedure Blend_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   --  Alpha-blends Src_Rect from Src image to this image using Mask image at coordinates Dst, clipped
   --  accordingly to both image bounds. Alpha channels are required for both Src and Mask. Dst pixels and Src
   --  pixels will blend if the corresponding mask pixel's alpha value is not 0. This image and Src image must
   --  have the same format. Src image and Mask image must have the same size (width and height) but they can
   --  have different formats. Src_Rect with non-positive size is treated as empty.
   procedure Blend_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   --  Fills the image with Color.
   procedure Fill (Self : Godot.Image.Image; Color_Value : Godot.Color);

   --  Fills Rect with Color.
   procedure Fill_Rect
     (Self        : Godot.Image.Image;
      Rect        : Godot.Rect2i;
      Color_Value : Godot.Color);

   --  Returns a Rect2i enclosing the visible portion of the image, considering each pixel with a non-zero alpha
   --  channel as visible.
   function Get_Used_Rect (Self : Godot.Image.Image) return Godot.Rect2i;

   --  Returns a new Image that is a copy of this Image's area specified with Region.
   function Get_Region (Self : Godot.Image.Image; Region : Godot.Rect2i) return Godot.Image.Image'Class;

   --  Copies Src image to this image.
   procedure Copy_From (Self : Godot.Image.Image; Src : Godot.Image.Image'Class);

   --  Returns the color of the pixel at Point.
   --  This is the same as Get_Pixel, but with a Vector2i argument instead of two integer arguments.
   function Get_Pixelv (Self : Godot.Image.Image; Point : Godot.Vector2i) return Godot.Color;

   --  Returns the color of the pixel at (x, y).
   --  This is the same as Get_Pixelv, but with two integer arguments instead of a Vector2i argument.
   function Get_Pixel
     (Self : Godot.Image.Image;
      X    : Integer;
      Y    : Integer) return Godot.Color;

   --  Sets the Color of the pixel at Point to Color.
   --
   --    var img_width = 10
   --    var img_height = 5
   --    var img = Image.create(img_width, img_height, false, Image.FORMAT_RGBA8)
   --
   --    img.set_pixelv(Vector2i(1, 2), Color.RED) # Sets the color at (1, 2) to red.
   --
   --  This is the same as Set_Pixel, but with a Vector2i argument instead of two integer arguments.
   --  Note: Depending on the image's format, the color set here may be clamped or lose precision. Do not assume
   --  the color returned by Get_Pixelv to be identical to the one set here; any comparisons will likely need to
   --  use an approximation like Color.Is_Equal_Approx.
   --  Note: On grayscale image formats, only the red channel of Color is used (and alpha if relevant). The green
   --  and blue channels are ignored.
   procedure Set_Pixelv
     (Self        : Godot.Image.Image;
      Point       : Godot.Vector2i;
      Color_Value : Godot.Color);

   --  Sets the Color of the pixel at (x, y) to Color.
   --
   --    var img_width = 10
   --    var img_height = 5
   --    var img = Image.create(img_width, img_height, false, Image.FORMAT_RGBA8)
   --
   --    img.set_pixel(1, 2, Color.RED) # Sets the color at (1, 2) to red.
   --
   --  This is the same as Set_Pixelv, but with a two integer arguments instead of a Vector2i argument.
   --  Note: Depending on the image's format, the color set here may be clamped or lose precision. Do not assume
   --  the color returned by Get_Pixel to be identical to the one set here; any comparisons will likely need to
   --  use an approximation like Color.Is_Equal_Approx.
   --  Note: On grayscale image formats, only the red channel of Color is used (and alpha if relevant). The green
   --  and blue channels are ignored.
   procedure Set_Pixel
     (Self        : Godot.Image.Image;
      X           : Integer;
      Y           : Integer;
      Color_Value : Godot.Color);

   --  Adjusts this image's Brightness, Contrast, and Saturation by the given values. Does not work if the image
   --  is compressed (see Is_Compressed).
   procedure Adjust_Bcs
     (Self       : Godot.Image.Image;
      Brightness : Float;
      Contrast   : Float;
      Saturation : Float);

   --  Loads an image from the binary contents of a PNG file.
   function Load_Png_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Png_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Png_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a JPEG file.
   function Load_Jpg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Jpg_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Jpg_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a WebP file.
   function Load_Webp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Webp_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Webp_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a TGA file.
   --  Note: This method is only available in engine builds with the TGA module enabled. By default, the TGA
   --  module is enabled, but it can be disabled at build-time using the module_tga_enabled=no SCons option.
   function Load_Tga_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Tga_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Tga_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a BMP file.
   --  Note: Godot's BMP module doesn't support 16-bit per pixel images. Only 1-bit, 4-bit, 8-bit, 24-bit, and
   --  32-bit per pixel images are supported.
   --  Note: This method is only available in engine builds with the BMP module enabled. By default, the BMP
   --  module is enabled, but it can be disabled at build-time using the module_bmp_enabled=no SCons option.
   function Load_Bmp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Bmp_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Bmp_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a KTX (https://github.com/KhronosGroup/KTX-Software) file.
   --  Unlike most image formats, KTX can store VRAM-compressed data and embed mipmaps.
   --  Note: Godot's libktx implementation only supports 2D images. Cubemaps, texture arrays, and de-padding are
   --  not supported.
   --  Note: This method is only available in engine builds with the KTX module enabled. By default, the KTX
   --  module is enabled, but it can be disabled at build-time using the module_ktx_enabled=no SCons option.
   function Load_Ktx_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Ktx_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Ktx_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of a DDS file.
   --  Note: This method is only available in engine builds with the DDS module enabled. By default, the DDS
   --  module is enabled, but it can be disabled at build-time using the module_dds_enabled=no SCons option.
   function Load_Dds_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Dds_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Dds_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the binary contents of an OpenEXR file.
   function Load_Exr_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Load_Exr_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Exr_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray);

   --  Loads an image from the UTF-8 binary contents of an uncompressed SVG file (.svg).
   --  Note: Beware when using compressed SVG files (like .svgz), they need to be decompressed before loading.
   --  Note: This method is only available in engine builds with the SVG module enabled. By default, the SVG
   --  module is enabled, but it can be disabled at build-time using the module_svg_enabled=no SCons option.
   function Load_Svg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray;
      Scale  : Float := 1.0) return Godot.Global_Scope.Error;

   --  Load_Svg_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Load_Svg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray;
      Scale  : Float := 1.0);

   --  Loads an image from the string contents of an SVG file (.svg).
   --  Note: This method is only available in engine builds with the SVG module enabled. By default, the SVG
   --  module is enabled, but it can be disabled at build-time using the module_svg_enabled=no SCons option.
   function Load_Svg_From_String
     (Self    : Godot.Image.Image;
      Svg_Str : Godot.GString;
      Scale   : Float := 1.0) return Godot.Global_Scope.Error;

   --  Load_Svg_From_String, raising Godot_Error unless the result is OK.
   procedure Load_Svg_From_String
     (Self    : Godot.Image.Image;
      Svg_Str : Godot.GString;
      Scale   : Float := 1.0);

   --  Make Extended, an Ada type derived from Image, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Image.Image with private;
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
        (Extended, Name, "Image", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Image;
