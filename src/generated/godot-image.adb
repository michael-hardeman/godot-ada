--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Image is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Image.Image do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Image'Class is
   begin
      return Image'Class (Runtime.Construct_Object ("Image", Image'Tag));
   end Create;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Image.Image) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Width_Bind, "Image", "get_width", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Width;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.Image.Image) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Height_Bind, "Image", "get_height", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Height;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.Image.Image) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Size_Bind, "Image", "get_size", 3690982128, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Has_Mipmaps_Bind : Runtime.Method_Cache;

   function Has_Mipmaps (Self : Godot.Image.Image) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Mipmaps_Bind, "Image", "has_mipmaps", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Mipmaps;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.Image.Image) return Godot.Image.Format is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "Image", "get_format", 3847873762, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Format'Enum_Val (Result);
   end Get_Format;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.Image.Image) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Data_Bind, "Image", "get_data", 2362200018, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Get_Data_Size_Bind : Runtime.Method_Cache;

   function Get_Data_Size (Self : Godot.Image.Image) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Data_Size_Bind, "Image", "get_data_size", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Data_Size;

   Convert_Bind : Runtime.Method_Cache;

   procedure Convert (Self : Godot.Image.Image; Format_Value : Godot.Image.Format) is
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
   begin
      Runtime.Call (Convert_Bind, "Image", "convert", 2120693146, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Value_Argument'Address], System.Null_Address);
   end Convert;

   Get_Mipmap_Count_Bind : Runtime.Method_Cache;

   function Get_Mipmap_Count (Self : Godot.Image.Image) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mipmap_Count_Bind, "Image", "get_mipmap_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mipmap_Count;

   Get_Mipmap_Offset_Bind : Runtime.Method_Cache;

   function Get_Mipmap_Offset (Self : Godot.Image.Image; Mipmap : Integer) return Long_Long_Integer is
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mipmap_Offset_Bind, "Image", "get_mipmap_offset", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Mipmap_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Mipmap_Offset;

   Resize_To_Po_2_Bind : Runtime.Method_Cache;

   procedure Resize_To_Po_2
     (Self                : Godot.Image.Image;
      Square              : Boolean := False;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR) is
      Square_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Square);
      Interpolation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Image.Interpolation'Enum_Rep (Interpolation_Value);
   begin
      Runtime.Call (Resize_To_Po_2_Bind, "Image", "resize_to_po2", 4189212329, Runtime.Not_Null (Godot.Handle (Self)),
         [Square_Argument'Address, Interpolation_Value_Argument'Address], System.Null_Address);
   end Resize_To_Po_2;

   Resize_Bind : Runtime.Method_Cache;

   procedure Resize
     (Self                : Godot.Image.Image;
      Width               : Integer;
      Height              : Integer;
      Interpolation_Value : Godot.Image.Interpolation := Godot.Image.INTERPOLATE_BILINEAR) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Interpolation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Image.Interpolation'Enum_Rep (Interpolation_Value);
   begin
      Runtime.Call (Resize_Bind, "Image", "resize", 994498151, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Interpolation_Value_Argument'Address], System.Null_Address);
   end Resize;

   Shrink_X_2_Bind : Runtime.Method_Cache;

   procedure Shrink_X_2 (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Shrink_X_2_Bind, "Image", "shrink_x2", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Shrink_X_2;

   Crop_Bind : Runtime.Method_Cache;

   procedure Crop
     (Self   : Godot.Image.Image;
      Width  : Integer;
      Height : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Crop_Bind, "Image", "crop", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address], System.Null_Address);
   end Crop;

   Flip_X_Bind : Runtime.Method_Cache;

   procedure Flip_X (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Flip_X_Bind, "Image", "flip_x", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flip_X;

   Flip_Y_Bind : Runtime.Method_Cache;

   procedure Flip_Y (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Flip_Y_Bind, "Image", "flip_y", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flip_Y;

   Generate_Mipmaps_Bind : Runtime.Method_Cache;

   function Generate_Mipmaps
     (Self                         : Godot.Image.Image;
      Renormalize                  : Boolean := False;
      Preserve_Alpha_Test_Coverage : Boolean := False;
      Alpha_Test_Threshold         : Float := 0.5) return Godot.Global_Scope.Error is
      Renormalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Renormalize);
      Preserve_Alpha_Test_Coverage_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Preserve_Alpha_Test_Coverage);
      Alpha_Test_Threshold_Argument : aliased constant Long_Float := Long_Float (Alpha_Test_Threshold);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Generate_Mipmaps_Bind, "Image", "generate_mipmaps", 991832544,
         Runtime.Not_Null (Godot.Handle (Self)), [Renormalize_Argument'Address,
         Preserve_Alpha_Test_Coverage_Argument'Address, Alpha_Test_Threshold_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Generate_Mipmaps;

   procedure Generate_Mipmaps
     (Self                         : Godot.Image.Image;
      Renormalize                  : Boolean := False;
      Preserve_Alpha_Test_Coverage : Boolean := False;
      Alpha_Test_Threshold         : Float := 0.5) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Generate_Mipmaps (Self => Self, Renormalize => Renormalize,
        Preserve_Alpha_Test_Coverage => Preserve_Alpha_Test_Coverage, Alpha_Test_Threshold => Alpha_Test_Threshold);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.generate_mipmaps: " & Status_Of_Call'Image;
      end if;
   end Generate_Mipmaps;

   Clear_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Clear_Mipmaps (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Clear_Mipmaps_Bind, "Image", "clear_mipmaps", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Mipmaps;

   Create_Bind : Runtime.Method_Cache;

   function Create
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Bind, "Image", "create", 986942177, System.Null_Address, [Width_Argument'Address,
         Height_Argument'Address, Use_Mipmaps_Argument'Address, Format_Value_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Create;

   Create_Empty_Bind : Runtime.Method_Cache;

   function Create_Empty
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format) return Godot.Image.Image'Class is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Empty_Bind, "Image", "create_empty", 986942177, System.Null_Address,
         [Width_Argument'Address, Height_Argument'Address, Use_Mipmaps_Argument'Address,
         Format_Value_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Create_Empty;

   Create_From_Data_Bind : Runtime.Method_Cache;

   function Create_From_Data
     (Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray) return Godot.Image.Image'Class is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_From_Data_Bind, "Image", "create_from_data", 299398494, System.Null_Address,
         [Width_Argument'Address, Height_Argument'Address, Use_Mipmaps_Argument'Address,
         Format_Value_Argument'Address, Data.Value.Native'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Create_From_Data;

   Set_Data_Bind : Runtime.Method_Cache;

   procedure Set_Data
     (Self         : Godot.Image.Image;
      Width        : Integer;
      Height       : Integer;
      Use_Mipmaps  : Boolean;
      Format_Value : Godot.Image.Format;
      Data         : Godot.PackedByteArray) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
   begin
      Runtime.Call (Set_Data_Bind, "Image", "set_data", 2740482212, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Use_Mipmaps_Argument'Address,
         Format_Value_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Set_Data;

   Is_Empty_Bind : Runtime.Method_Cache;

   function Is_Empty (Self : Godot.Image.Image) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Empty_Bind, "Image", "is_empty", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Empty;

   Load_Bind : Runtime.Method_Cache;

   function Load (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bind, "Image", "load", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load;

   procedure Load (Self : Godot.Image.Image; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load: " & Status_Of_Call'Image;
      end if;
   end Load;

   Load_From_File_Bind : Runtime.Method_Cache;

   function Load_From_File (Path : Godot.GString) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Load_From_File_Bind, "Image", "load_from_file", 736337515, System.Null_Address,
         [Path.Value.Native'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Load_From_File;

   Save_Png_Bind : Runtime.Method_Cache;

   function Save_Png (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Png_Bind, "Image", "save_png", 2113323047, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Png;

   procedure Save_Png (Self : Godot.Image.Image; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Png (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.save_png: " & Status_Of_Call'Image;
      end if;
   end Save_Png;

   Save_Png_To_Buffer_Bind : Runtime.Method_Cache;

   function Save_Png_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Save_Png_To_Buffer_Bind, "Image", "save_png_to_buffer", 2362200018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Save_Png_To_Buffer;

   Save_Jpg_Bind : Runtime.Method_Cache;

   function Save_Jpg
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Quality : Float := 0.75) return Godot.Global_Scope.Error is
      Quality_Argument : aliased constant Long_Float := Long_Float (Quality);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Jpg_Bind, "Image", "save_jpg", 2800019068, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Quality_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Jpg;

   procedure Save_Jpg
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Quality : Float := 0.75) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Jpg (Self => Self, Path => Path, Quality => Quality);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.save_jpg: " & Status_Of_Call'Image;
      end if;
   end Save_Jpg;

   Save_Jpg_To_Buffer_Bind : Runtime.Method_Cache;

   function Save_Jpg_To_Buffer (Self : Godot.Image.Image; Quality : Float := 0.75) return Godot.PackedByteArray is
      Quality_Argument : aliased constant Long_Float := Long_Float (Quality);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Save_Jpg_To_Buffer_Bind, "Image", "save_jpg_to_buffer", 592235273,
         Runtime.Not_Null (Godot.Handle (Self)), [Quality_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Save_Jpg_To_Buffer;

   Save_Exr_Bind : Runtime.Method_Cache;

   function Save_Exr
     (Self             : Godot.Image.Image;
      Path             : Godot.GString;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.Global_Scope.Error is
      Grayscale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Grayscale);
      Color_Image_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Color_Image);
      Max_Linear_Value_Argument : aliased constant Long_Float := Long_Float (Max_Linear_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Exr_Bind, "Image", "save_exr", 2018602448, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Grayscale_Argument'Address, Color_Image_Argument'Address,
         Max_Linear_Value_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Exr;

   procedure Save_Exr
     (Self             : Godot.Image.Image;
      Path             : Godot.GString;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Exr (Self => Self, Path => Path,
        Grayscale => Grayscale, Color_Image => Color_Image, Max_Linear_Value => Max_Linear_Value);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.save_exr: " & Status_Of_Call'Image;
      end if;
   end Save_Exr;

   Save_Exr_To_Buffer_Bind : Runtime.Method_Cache;

   function Save_Exr_To_Buffer
     (Self             : Godot.Image.Image;
      Grayscale        : Boolean := False;
      Color_Image      : Boolean := False;
      Max_Linear_Value : Float := -1.0) return Godot.PackedByteArray is
      Grayscale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Grayscale);
      Color_Image_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Color_Image);
      Max_Linear_Value_Argument : aliased constant Long_Float := Long_Float (Max_Linear_Value);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Save_Exr_To_Buffer_Bind, "Image", "save_exr_to_buffer", 1477518536,
         Runtime.Not_Null (Godot.Handle (Self)), [Grayscale_Argument'Address, Color_Image_Argument'Address,
         Max_Linear_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Save_Exr_To_Buffer;

   Save_Dds_Bind : Runtime.Method_Cache;

   function Save_Dds (Self : Godot.Image.Image; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Dds_Bind, "Image", "save_dds", 2113323047, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Dds;

   procedure Save_Dds (Self : Godot.Image.Image; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Dds (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.save_dds: " & Status_Of_Call'Image;
      end if;
   end Save_Dds;

   Save_Dds_To_Buffer_Bind : Runtime.Method_Cache;

   function Save_Dds_To_Buffer (Self : Godot.Image.Image) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Save_Dds_To_Buffer_Bind, "Image", "save_dds_to_buffer", 2362200018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Save_Dds_To_Buffer;

   Save_Webp_Bind : Runtime.Method_Cache;

   function Save_Webp
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.Global_Scope.Error is
      Lossy_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Lossy);
      Quality_Argument : aliased constant Long_Float := Long_Float (Quality);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Save_Webp_Bind, "Image", "save_webp", 2781156876, Runtime.Not_Null (Godot.Handle (Self)),
         [Path.Value.Native'Address, Lossy_Argument'Address, Quality_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Save_Webp;

   procedure Save_Webp
     (Self    : Godot.Image.Image;
      Path    : Godot.GString;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Save_Webp (Self => Self, Path => Path, Lossy => Lossy,
        Quality => Quality);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.save_webp: " & Status_Of_Call'Image;
      end if;
   end Save_Webp;

   Save_Webp_To_Buffer_Bind : Runtime.Method_Cache;

   function Save_Webp_To_Buffer
     (Self    : Godot.Image.Image;
      Lossy   : Boolean := False;
      Quality : Float := 0.75) return Godot.PackedByteArray is
      Lossy_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Lossy);
      Quality_Argument : aliased constant Long_Float := Long_Float (Quality);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Save_Webp_To_Buffer_Bind, "Image", "save_webp_to_buffer", 1214628238,
         Runtime.Not_Null (Godot.Handle (Self)), [Lossy_Argument'Address, Quality_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Save_Webp_To_Buffer;

   Detect_Alpha_Bind : Runtime.Method_Cache;

   function Detect_Alpha (Self : Godot.Image.Image) return Godot.Image.AlphaMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Detect_Alpha_Bind, "Image", "detect_alpha", 2030116505, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.AlphaMode'Enum_Val (Result);
   end Detect_Alpha;

   Is_Invisible_Bind : Runtime.Method_Cache;

   function Is_Invisible (Self : Godot.Image.Image) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Invisible_Bind, "Image", "is_invisible", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Invisible;

   Detect_Used_Channels_Bind : Runtime.Method_Cache;

   function Detect_Used_Channels
     (Self   : Godot.Image.Image;
      Source : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC) return Godot.Image.UsedChannels is
      Source_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressSource'Enum_Rep (Source);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Detect_Used_Channels_Bind, "Image", "detect_used_channels", 2703139984,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Argument'Address], Result'Address);
      return Godot.Image.UsedChannels'Enum_Val (Result);
   end Detect_Used_Channels;

   Compress_Bind : Runtime.Method_Cache;

   function Compress
     (Self    : Godot.Image.Image;
      Mode    : Godot.Image.CompressMode;
      Source  : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC;
      Profile : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressMode'Enum_Rep (Mode);
      Source_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressSource'Enum_Rep (Source);
      Profile_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressProfile'Enum_Rep (Profile);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compress_Bind, "Image", "compress", 3872125418, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Argument'Address, Source_Argument'Address, Profile_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Compress;

   procedure Compress
     (Self    : Godot.Image.Image;
      Mode    : Godot.Image.CompressMode;
      Source  : Godot.Image.CompressSource := Godot.Image.COMPRESS_SOURCE_GENERIC;
      Profile : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Compress (Self => Self, Mode => Mode, Source => Source,
        Profile => Profile);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.compress: " & Status_Of_Call'Image;
      end if;
   end Compress;

   Compress_From_Channels_Bind : Runtime.Method_Cache;

   function Compress_From_Channels
     (Self     : Godot.Image.Image;
      Mode     : Godot.Image.CompressMode;
      Channels : Godot.Image.UsedChannels;
      Profile  : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC)
     return Godot.Global_Scope.Error is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressMode'Enum_Rep (Mode);
      Channels_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.UsedChannels'Enum_Rep (Channels);
      Profile_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.CompressProfile'Enum_Rep (Profile);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Compress_From_Channels_Bind, "Image", "compress_from_channels", 2576825933,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address, Channels_Argument'Address,
         Profile_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Compress_From_Channels;

   procedure Compress_From_Channels
     (Self     : Godot.Image.Image;
      Mode     : Godot.Image.CompressMode;
      Channels : Godot.Image.UsedChannels;
      Profile  : Godot.Image.CompressProfile := Godot.Image.COMPRESS_PROFILE_AUTOMATIC) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Compress_From_Channels (Self => Self, Mode => Mode,
        Channels => Channels, Profile => Profile);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.compress_from_channels: " & Status_Of_Call'Image;
      end if;
   end Compress_From_Channels;

   Decompress_Bind : Runtime.Method_Cache;

   function Decompress (Self : Godot.Image.Image) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Decompress_Bind, "Image", "decompress", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Decompress;

   procedure Decompress (Self : Godot.Image.Image) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Decompress (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.decompress: " & Status_Of_Call'Image;
      end if;
   end Decompress;

   Is_Compressed_Bind : Runtime.Method_Cache;

   function Is_Compressed (Self : Godot.Image.Image) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Compressed_Bind, "Image", "is_compressed", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Compressed;

   Rotate_90_Bind : Runtime.Method_Cache;

   procedure Rotate_90 (Self : Godot.Image.Image; Direction : Godot.Global_Scope.ClockDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.ClockDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Rotate_90_Bind, "Image", "rotate_90", 1901204267, Runtime.Not_Null (Godot.Handle (Self)),
         [Direction_Argument'Address], System.Null_Address);
   end Rotate_90;

   Rotate_180_Bind : Runtime.Method_Cache;

   procedure Rotate_180 (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Rotate_180_Bind, "Image", "rotate_180", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Rotate_180;

   Fix_Alpha_Edges_Bind : Runtime.Method_Cache;

   procedure Fix_Alpha_Edges (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Fix_Alpha_Edges_Bind, "Image", "fix_alpha_edges", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Fix_Alpha_Edges;

   Premultiply_Alpha_Bind : Runtime.Method_Cache;

   procedure Premultiply_Alpha (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Premultiply_Alpha_Bind, "Image", "premultiply_alpha", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Premultiply_Alpha;

   Srgb_To_Linear_Bind : Runtime.Method_Cache;

   procedure Srgb_To_Linear (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Srgb_To_Linear_Bind, "Image", "srgb_to_linear", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Srgb_To_Linear;

   Linear_To_Srgb_Bind : Runtime.Method_Cache;

   procedure Linear_To_Srgb (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Linear_To_Srgb_Bind, "Image", "linear_to_srgb", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Linear_To_Srgb;

   Normal_Map_To_Xy_Bind : Runtime.Method_Cache;

   procedure Normal_Map_To_Xy (Self : Godot.Image.Image) is
   begin
      Runtime.Call (Normal_Map_To_Xy_Bind, "Image", "normal_map_to_xy", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Normal_Map_To_Xy;

   Rgbe_To_Srgb_Bind : Runtime.Method_Cache;

   function Rgbe_To_Srgb (Self : Godot.Image.Image) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Rgbe_To_Srgb_Bind, "Image", "rgbe_to_srgb", 564927088, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Rgbe_To_Srgb;

   Bump_Map_To_Normal_Map_Bind : Runtime.Method_Cache;

   procedure Bump_Map_To_Normal_Map (Self : Godot.Image.Image; Bump_Scale : Float := 1.0) is
      Bump_Scale_Argument : aliased constant Long_Float := Long_Float (Bump_Scale);
   begin
      Runtime.Call (Bump_Map_To_Normal_Map_Bind, "Image", "bump_map_to_normal_map", 3423495036,
         Runtime.Not_Null (Godot.Handle (Self)), [Bump_Scale_Argument'Address], System.Null_Address);
   end Bump_Map_To_Normal_Map;

   Compute_Image_Metrics_Bind : Runtime.Method_Cache;

   function Compute_Image_Metrics
     (Self           : Godot.Image.Image;
      Compared_Image : Godot.Image.Image'Class;
      Use_Luma       : Boolean) return Godot.Dictionary is
      Compared_Image_Argument : aliased constant System.Address := Godot.Handle (Compared_Image);
      Use_Luma_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Luma);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Compute_Image_Metrics_Bind, "Image", "compute_image_metrics", 3080961247,
         Runtime.Not_Null (Godot.Handle (Self)), [Compared_Image_Argument'Address, Use_Luma_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Compute_Image_Metrics;

   Blit_Rect_Bind : Runtime.Method_Cache;

   procedure Blit_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i) is
      Src_Argument : aliased constant System.Address := Godot.Handle (Src);
      Src_Rect_Argument : aliased constant Godot.Rect2i := Src_Rect;
      Dst_Argument : aliased constant Godot.Vector2i := Dst;
   begin
      Runtime.Call (Blit_Rect_Bind, "Image", "blit_rect", 2903928755, Runtime.Not_Null (Godot.Handle (Self)),
         [Src_Argument'Address, Src_Rect_Argument'Address, Dst_Argument'Address], System.Null_Address);
   end Blit_Rect;

   Blit_Rect_Mask_Bind : Runtime.Method_Cache;

   procedure Blit_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i) is
      Src_Argument : aliased constant System.Address := Godot.Handle (Src);
      Mask_Argument : aliased constant System.Address := Godot.Handle (Mask);
      Src_Rect_Argument : aliased constant Godot.Rect2i := Src_Rect;
      Dst_Argument : aliased constant Godot.Vector2i := Dst;
   begin
      Runtime.Call (Blit_Rect_Mask_Bind, "Image", "blit_rect_mask", 3383581145,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Argument'Address, Mask_Argument'Address,
         Src_Rect_Argument'Address, Dst_Argument'Address], System.Null_Address);
   end Blit_Rect_Mask;

   Blend_Rect_Bind : Runtime.Method_Cache;

   procedure Blend_Rect
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i) is
      Src_Argument : aliased constant System.Address := Godot.Handle (Src);
      Src_Rect_Argument : aliased constant Godot.Rect2i := Src_Rect;
      Dst_Argument : aliased constant Godot.Vector2i := Dst;
   begin
      Runtime.Call (Blend_Rect_Bind, "Image", "blend_rect", 2903928755, Runtime.Not_Null (Godot.Handle (Self)),
         [Src_Argument'Address, Src_Rect_Argument'Address, Dst_Argument'Address], System.Null_Address);
   end Blend_Rect;

   Blend_Rect_Mask_Bind : Runtime.Method_Cache;

   procedure Blend_Rect_Mask
     (Self     : Godot.Image.Image;
      Src      : Godot.Image.Image'Class;
      Mask     : Godot.Image.Image'Class;
      Src_Rect : Godot.Rect2i;
      Dst      : Godot.Vector2i) is
      Src_Argument : aliased constant System.Address := Godot.Handle (Src);
      Mask_Argument : aliased constant System.Address := Godot.Handle (Mask);
      Src_Rect_Argument : aliased constant Godot.Rect2i := Src_Rect;
      Dst_Argument : aliased constant Godot.Vector2i := Dst;
   begin
      Runtime.Call (Blend_Rect_Mask_Bind, "Image", "blend_rect_mask", 3383581145,
         Runtime.Not_Null (Godot.Handle (Self)), [Src_Argument'Address, Mask_Argument'Address,
         Src_Rect_Argument'Address, Dst_Argument'Address], System.Null_Address);
   end Blend_Rect_Mask;

   Fill_Bind : Runtime.Method_Cache;

   procedure Fill (Self : Godot.Image.Image; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Fill_Bind, "Image", "fill", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Color_Value_Argument'Address], System.Null_Address);
   end Fill;

   Fill_Rect_Bind : Runtime.Method_Cache;

   procedure Fill_Rect
     (Self        : Godot.Image.Image;
      Rect        : Godot.Rect2i;
      Color_Value : Godot.Color) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Fill_Rect_Bind, "Image", "fill_rect", 514693913, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Fill_Rect;

   Get_Used_Rect_Bind : Runtime.Method_Cache;

   function Get_Used_Rect (Self : Godot.Image.Image) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Used_Rect_Bind, "Image", "get_used_rect", 410525958, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Used_Rect;

   Get_Region_Bind : Runtime.Method_Cache;

   function Get_Region (Self : Godot.Image.Image; Region : Godot.Rect2i) return Godot.Image.Image'Class is
      Region_Argument : aliased constant Godot.Rect2i := Region;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Region_Bind, "Image", "get_region", 2601441065, Runtime.Not_Null (Godot.Handle (Self)),
         [Region_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Get_Region;

   Copy_From_Bind : Runtime.Method_Cache;

   procedure Copy_From (Self : Godot.Image.Image; Src : Godot.Image.Image'Class) is
      Src_Argument : aliased constant System.Address := Godot.Handle (Src);
   begin
      Runtime.Call (Copy_From_Bind, "Image", "copy_from", 532598488, Runtime.Not_Null (Godot.Handle (Self)),
         [Src_Argument'Address], System.Null_Address);
   end Copy_From;

   Get_Pixelv_Bind : Runtime.Method_Cache;

   function Get_Pixelv (Self : Godot.Image.Image; Point : Godot.Vector2i) return Godot.Color is
      Point_Argument : aliased constant Godot.Vector2i := Point;
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Pixelv_Bind, "Image", "get_pixelv", 1532707496, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address], Result'Address);
      return Result;
   end Get_Pixelv;

   Get_Pixel_Bind : Runtime.Method_Cache;

   function Get_Pixel
     (Self : Godot.Image.Image;
      X    : Integer;
      Y    : Integer) return Godot.Color is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Pixel_Bind, "Image", "get_pixel", 2165839948, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address], Result'Address);
      return Result;
   end Get_Pixel;

   Set_Pixelv_Bind : Runtime.Method_Cache;

   procedure Set_Pixelv
     (Self        : Godot.Image.Image;
      Point       : Godot.Vector2i;
      Color_Value : Godot.Color) is
      Point_Argument : aliased constant Godot.Vector2i := Point;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Pixelv_Bind, "Image", "set_pixelv", 287851464, Runtime.Not_Null (Godot.Handle (Self)),
         [Point_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Pixelv;

   Set_Pixel_Bind : Runtime.Method_Cache;

   procedure Set_Pixel
     (Self        : Godot.Image.Image;
      X           : Integer;
      Y           : Integer;
      Color_Value : Godot.Color) is
      X_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (X);
      Y_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Y);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Pixel_Bind, "Image", "set_pixel", 3733378741, Runtime.Not_Null (Godot.Handle (Self)),
         [X_Argument'Address, Y_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Pixel;

   Adjust_Bcs_Bind : Runtime.Method_Cache;

   procedure Adjust_Bcs
     (Self       : Godot.Image.Image;
      Brightness : Float;
      Contrast   : Float;
      Saturation : Float) is
      Brightness_Argument : aliased constant Long_Float := Long_Float (Brightness);
      Contrast_Argument : aliased constant Long_Float := Long_Float (Contrast);
      Saturation_Argument : aliased constant Long_Float := Long_Float (Saturation);
   begin
      Runtime.Call (Adjust_Bcs_Bind, "Image", "adjust_bcs", 2385087082, Runtime.Not_Null (Godot.Handle (Self)),
         [Brightness_Argument'Address, Contrast_Argument'Address, Saturation_Argument'Address], System.Null_Address);
   end Adjust_Bcs;

   Load_Png_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Png_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Png_From_Buffer_Bind, "Image", "load_png_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Png_From_Buffer;

   procedure Load_Png_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Png_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_png_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Png_From_Buffer;

   Load_Jpg_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Jpg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Jpg_From_Buffer_Bind, "Image", "load_jpg_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Jpg_From_Buffer;

   procedure Load_Jpg_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Jpg_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_jpg_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Jpg_From_Buffer;

   Load_Webp_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Webp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Webp_From_Buffer_Bind, "Image", "load_webp_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Webp_From_Buffer;

   procedure Load_Webp_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Webp_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_webp_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Webp_From_Buffer;

   Load_Tga_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Tga_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Tga_From_Buffer_Bind, "Image", "load_tga_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Tga_From_Buffer;

   procedure Load_Tga_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Tga_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_tga_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Tga_From_Buffer;

   Load_Bmp_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Bmp_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bmp_From_Buffer_Bind, "Image", "load_bmp_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Bmp_From_Buffer;

   procedure Load_Bmp_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Bmp_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_bmp_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Bmp_From_Buffer;

   Load_Ktx_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Ktx_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Ktx_From_Buffer_Bind, "Image", "load_ktx_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Ktx_From_Buffer;

   procedure Load_Ktx_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Ktx_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_ktx_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Ktx_From_Buffer;

   Load_Dds_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Dds_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Dds_From_Buffer_Bind, "Image", "load_dds_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Dds_From_Buffer;

   procedure Load_Dds_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Dds_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_dds_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Dds_From_Buffer;

   Load_Exr_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Exr_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Exr_From_Buffer_Bind, "Image", "load_exr_from_buffer", 680677267,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Exr_From_Buffer;

   procedure Load_Exr_From_Buffer (Self : Godot.Image.Image; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Exr_From_Buffer (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_exr_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Exr_From_Buffer;

   Load_Svg_From_Buffer_Bind : Runtime.Method_Cache;

   function Load_Svg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray;
      Scale  : Float := 1.0) return Godot.Global_Scope.Error is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Svg_From_Buffer_Bind, "Image", "load_svg_from_buffer", 311853421,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer.Value.Native'Address, Scale_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Svg_From_Buffer;

   procedure Load_Svg_From_Buffer
     (Self   : Godot.Image.Image;
      Buffer : Godot.PackedByteArray;
      Scale  : Float := 1.0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Svg_From_Buffer (Self => Self, Buffer => Buffer,
        Scale => Scale);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_svg_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Load_Svg_From_Buffer;

   Load_Svg_From_String_Bind : Runtime.Method_Cache;

   function Load_Svg_From_String
     (Self    : Godot.Image.Image;
      Svg_Str : Godot.GString;
      Scale   : Float := 1.0) return Godot.Global_Scope.Error is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Svg_From_String_Bind, "Image", "load_svg_from_string", 3254053600,
         Runtime.Not_Null (Godot.Handle (Self)), [Svg_Str.Value.Native'Address, Scale_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Svg_From_String;

   procedure Load_Svg_From_String
     (Self    : Godot.Image.Image;
      Svg_Str : Godot.GString;
      Scale   : Float := 1.0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Svg_From_String (Self => Self, Svg_Str => Svg_Str,
        Scale => Scale);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "Image.load_svg_from_string: " & Status_Of_Call'Image;
      end if;
   end Load_Svg_From_String;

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
         Class := Registry.New_Class (Name, "Image", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("Image", Godot.Image.Image'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Image;
