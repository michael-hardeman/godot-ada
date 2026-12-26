--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Resource;

package Godot.Image is

   type Image is new Godot.Resource.Resource with null record;

   MAX_WIDTH : constant := 16777216;
   MAX_HEIGHT : constant := 16777216;

   type Format is
     (FORMAT_L8,
      FORMAT_LA8,
      FORMAT_R8,
      FORMAT_RG8,
      FORMAT_RGB8,
      FORMAT_RGBA8,
      FORMAT_RGBA4444,
      FORMAT_RGB565,
      FORMAT_RF,
      FORMAT_RGF,
      FORMAT_RGBF,
      FORMAT_RGBAF,
      FORMAT_RH,
      FORMAT_RGH,
      FORMAT_RGBH,
      FORMAT_RGBAH,
      FORMAT_RGBE9995,
      FORMAT_DXT1,
      FORMAT_DXT3,
      FORMAT_DXT5,
      FORMAT_RGTC_R,
      FORMAT_RGTC_RG,
      FORMAT_BPTC_RGBA,
      FORMAT_BPTC_RGBF,
      FORMAT_BPTC_RGBFU,
      FORMAT_ETC,
      FORMAT_ETC2_R11,
      FORMAT_ETC2_R11S,
      FORMAT_ETC2_RG11,
      FORMAT_ETC2_RG11S,
      FORMAT_ETC2_RGB8,
      FORMAT_ETC2_RGBA8,
      FORMAT_ETC2_RGB8A1,
      FORMAT_ETC2_RA_AS_RG,
      FORMAT_DXT5_RA_AS_RG,
      FORMAT_ASTC_4x4,
      FORMAT_ASTC_4x4_HDR,
      FORMAT_ASTC_8x8,
      FORMAT_ASTC_8x8_HDR,
      FORMAT_R16,
      FORMAT_RG16,
      FORMAT_RGB16,
      FORMAT_RGBA16,
      FORMAT_R16I,
      FORMAT_RG16I,
      FORMAT_RGB16I,
      FORMAT_RGBA16I,
      FORMAT_ASTC_6x6,
      FORMAT_ASTC_6x6_HDR,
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
     (INTERPOLATE_NEAREST,
      INTERPOLATE_BILINEAR,
      INTERPOLATE_CUBIC,
      INTERPOLATE_TRILINEAR,
      INTERPOLATE_LANCZOS);
   for Interpolation use
     (INTERPOLATE_NEAREST => 0,
      INTERPOLATE_BILINEAR => 1,
      INTERPOLATE_CUBIC => 2,
      INTERPOLATE_TRILINEAR => 3,
      INTERPOLATE_LANCZOS => 4);
   for Interpolation'Size use 64;

   type AlphaMode is
     (ALPHA_NONE,
      ALPHA_BIT,
      ALPHA_BLEND);
   for AlphaMode use
     (ALPHA_NONE => 0,
      ALPHA_BIT => 1,
      ALPHA_BLEND => 2);
   for AlphaMode'Size use 64;

   type CompressMode is
     (COMPRESS_S3TC,
      COMPRESS_ETC,
      COMPRESS_ETC2,
      COMPRESS_BPTC,
      COMPRESS_ASTC,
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
     (USED_CHANNELS_L,
      USED_CHANNELS_LA,
      USED_CHANNELS_R,
      USED_CHANNELS_RG,
      USED_CHANNELS_RGB,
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
     (COMPRESS_SOURCE_GENERIC,
      COMPRESS_SOURCE_SRGB,
      COMPRESS_SOURCE_NORMAL);
   for CompressSource use
     (COMPRESS_SOURCE_GENERIC => 0,
      COMPRESS_SOURCE_SRGB => 1,
      COMPRESS_SOURCE_NORMAL => 2);
   for CompressSource'Size use 64;

   type CompressProfile is
     (COMPRESS_PROFILE_AUTOMATIC,
      COMPRESS_PROFILE_MAX_QUALITY,
      COMPRESS_PROFILE_COMPRESSED,
      COMPRESS_PROFILE_MAX_COMPRESSION,
      COMPRESS_PROFILE_MAX);
   for CompressProfile use
     (COMPRESS_PROFILE_AUTOMATIC => 0,
      COMPRESS_PROFILE_MAX_QUALITY => 1,
      COMPRESS_PROFILE_COMPRESSED => 2,
      COMPRESS_PROFILE_MAX_COMPRESSION => 3,
      COMPRESS_PROFILE_MAX => 4);
   for CompressProfile'Size use 64;

   type ASTCFormat is
     (ASTC_FORMAT_4x4,
      ASTC_FORMAT_8x8);
   for ASTCFormat use
     (ASTC_FORMAT_4x4 => 0,
      ASTC_FORMAT_8x8 => 1);
   for ASTCFormat'Size use 64;

   --  A new Image, like Image.new () in GDScript.
   function Create return Image'Class;

   function Get_Width (Self : Godot.Image.Image) return Integer;

   function Get_Height (Self : Godot.Image.Image) return Integer;

   function Get_Size (Self : Godot.Image.Image) return Godot.Vector2i;

   function Has_Mipmaps (Self : Godot.Image.Image) return Boolean;

   function Get_Format (Self : Godot.Image.Image) return Godot.Image.Format;

   function Get_Data (Self : Godot.Image.Image) return Godot.PackedByteArray;

   function Get_Data_Size (Self : Godot.Image.Image) return Long_Long_Integer;

   procedure Convert (Self : Godot.Image.Image; Format_Value : Godot.Image.Format);

   function Get_Mipmap_Count (Self : Godot.Image.Image) return Integer;

   function Get_Mipmap_Offset (Self : Godot.Image.Image; Mipmap : Integer) return Long_Long_Integer;

   procedure Resize_To_Po_2
     (Self                : Godot.Image.Image;
      Square              : Boolean := False;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR);

   procedure Resize
     (Self                : Godot.Image.Image;
      Width               : Integer;
      Height              : Integer;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR);

   procedure Shrink_X_2 (Self : Godot.Image.Image);

   procedure Crop
     (Self   : Godot.Image.Image;
      Width  : Integer;
      Height : Integer);

   procedure Flip_X (Self : Godot.Image.Image);

   procedure Flip_Y (Self : Godot.Image.Image);

   function Generate_Mipmaps
     (Self                         : Godot.Image.Image;
      Renormalize                  : Boolean := False;
      Preserve_Alpha_Test_Coverage : Boolean := False;
      Alpha_Test_Threshold         : Float := 0.5) return Godot.Global_Scope.Error;

   procedure Clear_Mipmaps (Self : Godot.Image.Image);

   function Create
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class;

   function Create_Empty
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class;

   function Create_From_Data
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray) return Godot.Image.Image'Class;

   procedure Set_Data
     (Self         : Godot.Image.Image;
      Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray);

   function Is_Empty (Self : Godot.Image.Image) return Boolean;

   function Load (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Load_From_File (Path : Godot.GString) return Godot.Image.Image'Class;

   function Save_Png (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Save_Png_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray;

   function Save_Jpg
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Quality : Float := 0.75) return Godot.Global_Scope.Error;

   function Save_Jpg_To_Buffer (Self : Godot.Image.Image; Quality : Float := 0.75) return Godot.PackedByteArray;

   function Save_Exr
     (Self             : Godot.Image.Image;
      Path             : Godot.GString;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.Global_Scope.Error;

   function Save_Exr_To_Buffer
     (Self             : Godot.Image.Image;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.PackedByteArray;

   function Save_Dds (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Save_Dds_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray;

   function Save_Webp
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.Global_Scope.Error;

   function Save_Webp_To_Buffer
     (Self    : Godot.Image.Image;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.PackedByteArray;

   function Detect_Alpha (Self : Godot.Image.Image) return Godot.Image.AlphaMode;

   function Is_Invisible (Self : Godot.Image.Image) return Boolean;

   function Detect_Used_Channels
     (Self   : Godot.Image.Image;
      Source : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC) return Godot.Image.UsedChannels;

   function Compress
     (Self    : Godot.Image.Image;
      Mode    : Godot.Image.CompressMode;
      Source  : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC;
      Profile : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error;

   function Compress_From_Channels
     (Self     : Godot.Image.Image;
      Mode     : Godot.Image.CompressMode;
      Channels : Godot.Image.UsedChannels;
      Profile  : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error;

   function Decompress (Self : Godot.Image.Image) return Godot.Global_Scope.Error;

   function Is_Compressed (Self : Godot.Image.Image) return Boolean;

   procedure Rotate_90 (Self : Godot.Image.Image; Direction : Godot.Global_Scope.ClockDirection);

   procedure Rotate_180 (Self : Godot.Image.Image);

   procedure Fix_Alpha_Edges (Self : Godot.Image.Image);

   procedure Premultiply_Alpha (Self : Godot.Image.Image);

   procedure Srgb_To_Linear (Self : Godot.Image.Image);

   procedure Linear_To_Srgb (Self : Godot.Image.Image);

   procedure Normal_Map_To_Xy (Self : Godot.Image.Image);

   function Rgbe_To_Srgb (Self : Godot.Image.Image) return Godot.Image.Image'Class;

   procedure Bump_Map_To_Normal_Map (Self : Godot.Image.Image; Bump_Scale : Float := 1.0);

   function Compute_Image_Metrics
     (Self           : Godot.Image.Image;
      Compared_Image : Godot.Image.Image'Class;
      Use_Luma       : Boolean) return Godot.Dictionary;

   procedure Blit_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   procedure Blit_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   procedure Blend_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   procedure Blend_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i);

   procedure Fill (Self : Godot.Image.Image; Color_Value : Godot.Color);

   procedure Fill_Rect
     (Self        : Godot.Image.Image;
      Rect        : Godot.Rect2i;
      Color_Value : Godot.Color);

   function Get_Used_Rect (Self : Godot.Image.Image) return Godot.Rect2i;

   function Get_Region (Self : Godot.Image.Image; Region : Godot.Rect2i) return Godot.Image.Image'Class;

   procedure Copy_From (Self : Godot.Image.Image; Src : Godot.Image.Image'Class);

   function Get_Pixelv (Self : Godot.Image.Image; Point : Godot.Vector2i) return Godot.Color;

   function Get_Pixel
     (Self : Godot.Image.Image;
      X    : Integer;
      Y    : Integer) return Godot.Color;

   procedure Set_Pixelv
     (Self        : Godot.Image.Image;
      Point       : Godot.Vector2i;
      Color_Value : Godot.Color);

   procedure Set_Pixel
     (Self        : Godot.Image.Image;
      X           : Integer;
      Y           : Integer;
      Color_Value : Godot.Color);

   procedure Adjust_Bcs
     (Self       : Godot.Image.Image;
      Brightness : Float;
      Contrast   : Float;
      Saturation : Float);

   function Load_Png_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Jpg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Webp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Tga_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Bmp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Ktx_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Dds_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Exr_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Load_Svg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray;
      Scale  : Float := 1.0) return Godot.Global_Scope.Error;

   function Load_Svg_From_String
     (Self    : Godot.Image.Image;
      Svg_Str : Godot.GString;
      Scale   : Float := 1.0) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from Image, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Image.Image with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Image;
