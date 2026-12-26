--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
limited with Godot.Image;

package Godot.PortableCompressedTexture2D is

   type PortableCompressedTexture2D is new Godot.Texture2D.Texture2D with null record;

   type CompressionMode is
     (COMPRESSION_MODE_LOSSLESS,
      COMPRESSION_MODE_LOSSY,
      COMPRESSION_MODE_BASIS_UNIVERSAL,
      COMPRESSION_MODE_S3TC,
      COMPRESSION_MODE_ETC2,
      COMPRESSION_MODE_BPTC,
      COMPRESSION_MODE_ASTC);
   for CompressionMode use
     (COMPRESSION_MODE_LOSSLESS => 0,
      COMPRESSION_MODE_LOSSY => 1,
      COMPRESSION_MODE_BASIS_UNIVERSAL => 2,
      COMPRESSION_MODE_S3TC => 3,
      COMPRESSION_MODE_ETC2 => 4,
      COMPRESSION_MODE_BPTC => 5,
      COMPRESSION_MODE_ASTC => 6);
   for CompressionMode'Size use 64;

   --  A new PortableCompressedTexture2D, like PortableCompressedTexture2D.new () in GDScript.
   function Create return PortableCompressedTexture2D'Class;

   procedure Create_From_Image
     (Self             : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Image_Value      : Godot.Image.Image'Class;
      Compression_Mode : Godot.PortableCompressedTexture2D.CompressionMode;
      Normal_Map       : Boolean := False;
      Lossy_Quality    : Float := 0.8);

   function Get_Compression_Mode
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D)
     return Godot.PortableCompressedTexture2D.CompressionMode;

   procedure Set_Size_Override
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Size : Godot.Vector2);

   function Get_Size_Override
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D) return Godot.Vector2;

   procedure Set_Keep_Compressed_Buffer
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Keep : Boolean);

   function Is_Keeping_Compressed_Buffer
     (Self : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D) return Boolean;

   procedure Set_Basisu_Compressor_Params
     (Self             : Godot.PortableCompressedTexture2D.PortableCompressedTexture2D;
      Uastc_Level      : Integer;
      Rdo_Quality_Loss : Float);

   procedure Set_Keep_All_Compressed_Buffers (Keep : Boolean);

   function Is_Keeping_All_Compressed_Buffers return Boolean;

   --  Make Extended, an Ada type derived from PortableCompressedTexture2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PortableCompressedTexture2D.PortableCompressedTexture2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Image :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := null;
      Get_Format :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := null;
      Get_Mipmap_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Width :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Height :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Pixel_Opaque :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := null;
      Has_Alpha :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Has_Mipmaps :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Draw :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := null;
      Draw_Rect_Region :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := null;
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

end Godot.PortableCompressedTexture2D;
