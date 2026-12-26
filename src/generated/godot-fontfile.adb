--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.FontFile is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.FontFile.FontFile do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return FontFile'Class is
   begin
      return FontFile'Class (Runtime.Construct_Object ("FontFile", FontFile'Tag));
   end Create;

   Load_Bitmap_Font_Bind : Runtime.Method_Cache;

   function Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Bitmap_Font_Bind, "FontFile", "load_bitmap_font", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Bitmap_Font;

   procedure Load_Bitmap_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Bitmap_Font (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FontFile.load_bitmap_font: " & Status_Of_Call'Image;
      end if;
   end Load_Bitmap_Font;

   Load_Dynamic_Font_Bind : Runtime.Method_Cache;

   function Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Dynamic_Font_Bind, "FontFile", "load_dynamic_font", 166001499,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Load_Dynamic_Font;

   procedure Load_Dynamic_Font (Self : Godot.FontFile.FontFile; Path : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Load_Dynamic_Font (Self => Self, Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "FontFile.load_dynamic_font: " & Status_Of_Call'Image;
      end if;
   end Load_Dynamic_Font;

   Set_Data_Bind : Runtime.Method_Cache;

   procedure Set_Data (Self : Godot.FontFile.FontFile; Data : Godot.PackedByteArray) is
   begin
      Runtime.Call (Set_Data_Bind, "FontFile", "set_data", 2971499966, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address], System.Null_Address);
   end Set_Data;

   Get_Data_Bind : Runtime.Method_Cache;

   function Get_Data (Self : Godot.FontFile.FontFile) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Data_Bind, "FontFile", "get_data", 2362200018, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Data;

   Set_Font_Name_Bind : Runtime.Method_Cache;

   procedure Set_Font_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Font_Name_Bind, "FontFile", "set_font_name", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], System.Null_Address);
   end Set_Font_Name;

   Set_Font_Style_Name_Bind : Runtime.Method_Cache;

   procedure Set_Font_Style_Name (Self : Godot.FontFile.FontFile; Name : Godot.GString) is
   begin
      Runtime.Call (Set_Font_Style_Name_Bind, "FontFile", "set_font_style_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Set_Font_Style_Name;

   Set_Font_Style_Bind : Runtime.Method_Cache;

   procedure Set_Font_Style (Self : Godot.FontFile.FontFile; Style : Godot.TextServer.FontStyle) is
      Style_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Style));
   begin
      Runtime.Call (Set_Font_Style_Bind, "FontFile", "set_font_style", 918070724,
         Runtime.Not_Null (Godot.Handle (Self)), [Style_Argument'Address], System.Null_Address);
   end Set_Font_Style;

   Set_Font_Weight_Bind : Runtime.Method_Cache;

   procedure Set_Font_Weight (Self : Godot.FontFile.FontFile; Weight : Integer) is
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
   begin
      Runtime.Call (Set_Font_Weight_Bind, "FontFile", "set_font_weight", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Weight_Argument'Address], System.Null_Address);
   end Set_Font_Weight;

   Set_Font_Stretch_Bind : Runtime.Method_Cache;

   procedure Set_Font_Stretch (Self : Godot.FontFile.FontFile; Stretch : Integer) is
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stretch);
   begin
      Runtime.Call (Set_Font_Stretch_Bind, "FontFile", "set_font_stretch", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Stretch_Argument'Address], System.Null_Address);
   end Set_Font_Stretch;

   Set_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Antialiasing (Self : Godot.FontFile.FontFile; Antialiasing : Godot.TextServer.FontAntialiasing) is
      Antialiasing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FontAntialiasing'Enum_Rep (Antialiasing);
   begin
      Runtime.Call (Set_Antialiasing_Bind, "FontFile", "set_antialiasing", 1669900,
         Runtime.Not_Null (Godot.Handle (Self)), [Antialiasing_Argument'Address], System.Null_Address);
   end Set_Antialiasing;

   Get_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Antialiasing (Self : Godot.FontFile.FontFile) return Godot.TextServer.FontAntialiasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Antialiasing_Bind, "FontFile", "get_antialiasing", 4262718649,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.FontAntialiasing'Enum_Val (Result);
   end Get_Antialiasing;

   Set_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile; Disable_Embedded_Bitmaps : Boolean) is
      Disable_Embedded_Bitmaps_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Disable_Embedded_Bitmaps);
   begin
      Runtime.Call (Set_Disable_Embedded_Bitmaps_Bind, "FontFile", "set_disable_embedded_bitmaps", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Embedded_Bitmaps_Argument'Address], System.Null_Address);
   end Set_Disable_Embedded_Bitmaps;

   Get_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   function Get_Disable_Embedded_Bitmaps (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Disable_Embedded_Bitmaps_Bind, "FontFile", "get_disable_embedded_bitmaps", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Disable_Embedded_Bitmaps;

   Set_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Generate_Mipmaps (Self : Godot.FontFile.FontFile; Generate_Mipmaps : Boolean) is
      Generate_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate_Mipmaps);
   begin
      Runtime.Call (Set_Generate_Mipmaps_Bind, "FontFile", "set_generate_mipmaps", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Generate_Mipmaps_Argument'Address], System.Null_Address);
   end Set_Generate_Mipmaps;

   Get_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   function Get_Generate_Mipmaps (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Generate_Mipmaps_Bind, "FontFile", "get_generate_mipmaps", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Generate_Mipmaps;

   Set_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile; Msdf : Boolean) is
      Msdf_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msdf);
   begin
      Runtime.Call (Set_Multichannel_Signed_Distance_Field_Bind, "FontFile", "set_multichannel_signed_distance_field",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Msdf_Argument'Address], System.Null_Address);
   end Set_Multichannel_Signed_Distance_Field;

   Is_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   function Is_Multichannel_Signed_Distance_Field (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multichannel_Signed_Distance_Field_Bind, "FontFile", "is_multichannel_signed_distance_field",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multichannel_Signed_Distance_Field;

   Set_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile; Msdf_Pixel_Range : Integer) is
      Msdf_Pixel_Range_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Pixel_Range);
   begin
      Runtime.Call (Set_Msdf_Pixel_Range_Bind, "FontFile", "set_msdf_pixel_range", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Msdf_Pixel_Range_Argument'Address], System.Null_Address);
   end Set_Msdf_Pixel_Range;

   Get_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   function Get_Msdf_Pixel_Range (Self : Godot.FontFile.FontFile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Pixel_Range_Bind, "FontFile", "get_msdf_pixel_range", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Pixel_Range;

   Set_Msdf_Size_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Size (Self : Godot.FontFile.FontFile; Msdf_Size : Integer) is
      Msdf_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Size);
   begin
      Runtime.Call (Set_Msdf_Size_Bind, "FontFile", "set_msdf_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Msdf_Size_Argument'Address], System.Null_Address);
   end Set_Msdf_Size;

   Get_Msdf_Size_Bind : Runtime.Method_Cache;

   function Get_Msdf_Size (Self : Godot.FontFile.FontFile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Size_Bind, "FontFile", "get_msdf_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Size;

   Set_Fixed_Size_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Size (Self : Godot.FontFile.FontFile; Fixed_Size : Integer) is
      Fixed_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fixed_Size);
   begin
      Runtime.Call (Set_Fixed_Size_Bind, "FontFile", "set_fixed_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Fixed_Size_Argument'Address], System.Null_Address);
   end Set_Fixed_Size;

   Get_Fixed_Size_Bind : Runtime.Method_Cache;

   function Get_Fixed_Size (Self : Godot.FontFile.FontFile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fixed_Size_Bind, "FontFile", "get_fixed_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fixed_Size;

   Set_Fixed_Size_Scale_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.FontFile.FontFile;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode) is
      Fixed_Size_Scale_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FixedSizeScaleMode'Enum_Rep (Fixed_Size_Scale_Mode);
   begin
      Runtime.Call (Set_Fixed_Size_Scale_Mode_Bind, "FontFile", "set_fixed_size_scale_mode", 1660989956,
         Runtime.Not_Null (Godot.Handle (Self)), [Fixed_Size_Scale_Mode_Argument'Address], System.Null_Address);
   end Set_Fixed_Size_Scale_Mode;

   Get_Fixed_Size_Scale_Mode_Bind : Runtime.Method_Cache;

   function Get_Fixed_Size_Scale_Mode (Self : Godot.FontFile.FontFile) return Godot.TextServer.FixedSizeScaleMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fixed_Size_Scale_Mode_Bind, "FontFile", "get_fixed_size_scale_mode", 753873478,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.FixedSizeScaleMode'Enum_Val (Result);
   end Get_Fixed_Size_Scale_Mode;

   Set_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   procedure Set_Allow_System_Fallback (Self : Godot.FontFile.FontFile; Allow_System_Fallback : Boolean) is
      Allow_System_Fallback_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_System_Fallback);
   begin
      Runtime.Call (Set_Allow_System_Fallback_Bind, "FontFile", "set_allow_system_fallback", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_System_Fallback_Argument'Address], System.Null_Address);
   end Set_Allow_System_Fallback;

   Is_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   function Is_Allow_System_Fallback (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Allow_System_Fallback_Bind, "FontFile", "is_allow_system_fallback", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Allow_System_Fallback;

   Set_Force_Autohinter_Bind : Runtime.Method_Cache;

   procedure Set_Force_Autohinter (Self : Godot.FontFile.FontFile; Force_Autohinter : Boolean) is
      Force_Autohinter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Autohinter);
   begin
      Runtime.Call (Set_Force_Autohinter_Bind, "FontFile", "set_force_autohinter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Force_Autohinter_Argument'Address], System.Null_Address);
   end Set_Force_Autohinter;

   Is_Force_Autohinter_Bind : Runtime.Method_Cache;

   function Is_Force_Autohinter (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Force_Autohinter_Bind, "FontFile", "is_force_autohinter", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Force_Autohinter;

   Set_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   procedure Set_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile; Modulate : Boolean) is
      Modulate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Modulate);
   begin
      Runtime.Call (Set_Modulate_Color_Glyphs_Bind, "FontFile", "set_modulate_color_glyphs", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate_Color_Glyphs;

   Is_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   function Is_Modulate_Color_Glyphs (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Modulate_Color_Glyphs_Bind, "FontFile", "is_modulate_color_glyphs", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Modulate_Color_Glyphs;

   Set_Hinting_Bind : Runtime.Method_Cache;

   procedure Set_Hinting (Self : Godot.FontFile.FontFile; Hinting_Value : Godot.TextServer.Hinting) is
      Hinting_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Hinting'Enum_Rep (Hinting_Value);
   begin
      Runtime.Call (Set_Hinting_Bind, "FontFile", "set_hinting", 1827459492, Runtime.Not_Null (Godot.Handle (Self)),
         [Hinting_Value_Argument'Address], System.Null_Address);
   end Set_Hinting;

   Get_Hinting_Bind : Runtime.Method_Cache;

   function Get_Hinting (Self : Godot.FontFile.FontFile) return Godot.TextServer.Hinting is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hinting_Bind, "FontFile", "get_hinting", 3683214614, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Hinting'Enum_Val (Result);
   end Get_Hinting;

   Set_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   procedure Set_Subpixel_Positioning
     (Self                 : Godot.FontFile.FontFile;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) is
      Subpixel_Positioning_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.SubpixelPositioning'Enum_Rep (Subpixel_Positioning);
   begin
      Runtime.Call (Set_Subpixel_Positioning_Bind, "FontFile", "set_subpixel_positioning", 4225742182,
         Runtime.Not_Null (Godot.Handle (Self)), [Subpixel_Positioning_Argument'Address], System.Null_Address);
   end Set_Subpixel_Positioning;

   Get_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   function Get_Subpixel_Positioning (Self : Godot.FontFile.FontFile) return Godot.TextServer.SubpixelPositioning is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subpixel_Positioning_Bind, "FontFile", "get_subpixel_positioning", 1069238588,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.SubpixelPositioning'Enum_Val (Result);
   end Get_Subpixel_Positioning;

   Set_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile; Keep_Rounding_Remainders : Boolean) is
      Keep_Rounding_Remainders_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Keep_Rounding_Remainders);
   begin
      Runtime.Call (Set_Keep_Rounding_Remainders_Bind, "FontFile", "set_keep_rounding_remainders", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Keep_Rounding_Remainders_Argument'Address], System.Null_Address);
   end Set_Keep_Rounding_Remainders;

   Get_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   function Get_Keep_Rounding_Remainders (Self : Godot.FontFile.FontFile) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Keep_Rounding_Remainders_Bind, "FontFile", "get_keep_rounding_remainders", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Keep_Rounding_Remainders;

   Set_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling (Self : Godot.FontFile.FontFile; Oversampling : Float) is
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Set_Oversampling_Bind, "FontFile", "set_oversampling", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Oversampling_Argument'Address], System.Null_Address);
   end Set_Oversampling;

   Get_Oversampling_Bind : Runtime.Method_Cache;

   function Get_Oversampling (Self : Godot.FontFile.FontFile) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversampling_Bind, "FontFile", "get_oversampling", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Oversampling;

   Get_Cache_Count_Bind : Runtime.Method_Cache;

   function Get_Cache_Count (Self : Godot.FontFile.FontFile) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cache_Count_Bind, "FontFile", "get_cache_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Cache_Count;

   Clear_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Cache (Self : Godot.FontFile.FontFile) is
   begin
      Runtime.Call (Clear_Cache_Bind, "FontFile", "clear_cache", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Cache;

   Remove_Cache_Bind : Runtime.Method_Cache;

   procedure Remove_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
   begin
      Runtime.Call (Remove_Cache_Bind, "FontFile", "remove_cache", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address], System.Null_Address);
   end Remove_Cache;

   Get_Size_Cache_List_Bind : Runtime.Method_Cache;

   function Get_Size_Cache_List (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.GArray is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Size_Cache_List_Bind, "FontFile", "get_size_cache_list", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Size_Cache_List;

   Clear_Size_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Size_Cache (Self : Godot.FontFile.FontFile; Cache_Index : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
   begin
      Runtime.Call (Clear_Size_Cache_Bind, "FontFile", "clear_size_cache", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], System.Null_Address);
   end Clear_Size_Cache;

   Remove_Size_Cache_Bind : Runtime.Method_Cache;

   procedure Remove_Size_Cache
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Remove_Size_Cache_Bind, "FontFile", "remove_size_cache", 2311374912,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Remove_Size_Cache;

   Set_Variation_Coordinates_Bind : Runtime.Method_Cache;

   procedure Set_Variation_Coordinates
     (Self                  : Godot.FontFile.FontFile;
      Cache_Index           : Integer;
      Variation_Coordinates : Godot.Dictionary) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
   begin
      Runtime.Call (Set_Variation_Coordinates_Bind, "FontFile", "set_variation_coordinates", 64545446,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address,
         Variation_Coordinates.Value.Native'Address], System.Null_Address);
   end Set_Variation_Coordinates;

   Get_Variation_Coordinates_Bind : Runtime.Method_Cache;

   function Get_Variation_Coordinates (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Dictionary is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Variation_Coordinates_Bind, "FontFile", "get_variation_coordinates", 3485342025,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Variation_Coordinates;

   Set_Embolden_Bind : Runtime.Method_Cache;

   procedure Set_Embolden
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Strength    : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Set_Embolden_Bind, "FontFile", "set_embolden", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Strength_Argument'Address], System.Null_Address);
   end Set_Embolden;

   Get_Embolden_Bind : Runtime.Method_Cache;

   function Get_Embolden (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Embolden_Bind, "FontFile", "get_embolden", 2339986948, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Embolden;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Transform   : Godot.Transform2D) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "FontFile", "set_transform", 30160968, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Godot.Transform2D is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Transform_Bind, "FontFile", "get_transform", 3836996910,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Transform;

   Set_Extra_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType;
      Value       : Long_Long_Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Set_Extra_Spacing_Bind, "FontFile", "set_extra_spacing", 62942285,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Spacing_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Set_Extra_Spacing;

   Get_Extra_Spacing_Bind : Runtime.Method_Cache;

   function Get_Extra_Spacing
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Spacing     : Godot.TextServer.SpacingType) return Long_Long_Integer is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Extra_Spacing_Bind, "FontFile", "get_extra_spacing", 1924257185,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Spacing_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Get_Extra_Spacing;

   Set_Extra_Baseline_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Extra_Baseline_Offset
     (Self            : Godot.FontFile.FontFile;
      Cache_Index     : Integer;
      Baseline_Offset : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Baseline_Offset_Argument : aliased constant Long_Float := Long_Float (Baseline_Offset);
   begin
      Runtime.Call (Set_Extra_Baseline_Offset_Bind, "FontFile", "set_extra_baseline_offset", 1602489585,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Baseline_Offset_Argument'Address],
         System.Null_Address);
   end Set_Extra_Baseline_Offset;

   Get_Extra_Baseline_Offset_Bind : Runtime.Method_Cache;

   function Get_Extra_Baseline_Offset (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Extra_Baseline_Offset_Bind, "FontFile", "get_extra_baseline_offset", 2339986948,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Extra_Baseline_Offset;

   Set_Face_Index_Bind : Runtime.Method_Cache;

   procedure Set_Face_Index
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Face_Index  : Long_Long_Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Face_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Face_Index);
   begin
      Runtime.Call (Set_Face_Index_Bind, "FontFile", "set_face_index", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Face_Index_Argument'Address],
         System.Null_Address);
   end Set_Face_Index;

   Get_Face_Index_Bind : Runtime.Method_Cache;

   function Get_Face_Index (Self : Godot.FontFile.FontFile; Cache_Index : Integer) return Long_Long_Integer is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Face_Index_Bind, "FontFile", "get_face_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Get_Face_Index;

   Set_Cache_Ascent_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Ascent      : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Ascent_Argument : aliased constant Long_Float := Long_Float (Ascent);
   begin
      Runtime.Call (Set_Cache_Ascent_Bind, "FontFile", "set_cache_ascent", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Ascent_Argument'Address], System.Null_Address);
   end Set_Cache_Ascent;

   Get_Cache_Ascent_Bind : Runtime.Method_Cache;

   function Get_Cache_Ascent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cache_Ascent_Bind, "FontFile", "get_cache_ascent", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Cache_Ascent;

   Set_Cache_Descent_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Descent     : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Descent_Argument : aliased constant Long_Float := Long_Float (Descent);
   begin
      Runtime.Call (Set_Cache_Descent_Bind, "FontFile", "set_cache_descent", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Descent_Argument'Address], System.Null_Address);
   end Set_Cache_Descent;

   Get_Cache_Descent_Bind : Runtime.Method_Cache;

   function Get_Cache_Descent
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cache_Descent_Bind, "FontFile", "get_cache_descent", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Cache_Descent;

   Set_Cache_Underline_Position_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Underline_Position
     (Self               : Godot.FontFile.FontFile;
      Cache_Index        : Integer;
      Size               : Integer;
      Underline_Position : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Underline_Position_Argument : aliased constant Long_Float := Long_Float (Underline_Position);
   begin
      Runtime.Call (Set_Cache_Underline_Position_Bind, "FontFile", "set_cache_underline_position", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Underline_Position_Argument'Address], System.Null_Address);
   end Set_Cache_Underline_Position;

   Get_Cache_Underline_Position_Bind : Runtime.Method_Cache;

   function Get_Cache_Underline_Position
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cache_Underline_Position_Bind, "FontFile", "get_cache_underline_position", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Cache_Underline_Position;

   Set_Cache_Underline_Thickness_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Underline_Thickness
     (Self                : Godot.FontFile.FontFile;
      Cache_Index         : Integer;
      Size                : Integer;
      Underline_Thickness : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Underline_Thickness_Argument : aliased constant Long_Float := Long_Float (Underline_Thickness);
   begin
      Runtime.Call (Set_Cache_Underline_Thickness_Bind, "FontFile", "set_cache_underline_thickness", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Underline_Thickness_Argument'Address], System.Null_Address);
   end Set_Cache_Underline_Thickness;

   Get_Cache_Underline_Thickness_Bind : Runtime.Method_Cache;

   function Get_Cache_Underline_Thickness
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cache_Underline_Thickness_Bind, "FontFile", "get_cache_underline_thickness", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Cache_Underline_Thickness;

   Set_Cache_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Scale       : Float) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Cache_Scale_Bind, "FontFile", "set_cache_scale", 3506521499,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Scale_Argument'Address], System.Null_Address);
   end Set_Cache_Scale;

   Get_Cache_Scale_Bind : Runtime.Method_Cache;

   function Get_Cache_Scale
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Float is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Cache_Scale_Bind, "FontFile", "get_cache_scale", 3085491603,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Cache_Scale;

   Get_Texture_Count_Bind : Runtime.Method_Cache;

   function Get_Texture_Count
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Integer is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Count_Bind, "FontFile", "get_texture_count", 1987661582,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Texture_Count;

   Clear_Textures_Bind : Runtime.Method_Cache;

   procedure Clear_Textures
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Clear_Textures_Bind, "FontFile", "clear_textures", 2311374912,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Clear_Textures;

   Remove_Texture_Bind : Runtime.Method_Cache;

   procedure Remove_Texture
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
   begin
      Runtime.Call (Remove_Texture_Bind, "FontFile", "remove_texture", 2328951467,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], System.Null_Address);
   end Remove_Texture;

   Set_Texture_Image_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Image_Value   : Godot.Image.Image'Class) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
   begin
      Runtime.Call (Set_Texture_Image_Bind, "FontFile", "set_texture_image", 4157974066,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address, Image_Value_Argument'Address], System.Null_Address);
   end Set_Texture_Image;

   Get_Texture_Image_Bind : Runtime.Method_Cache;

   function Get_Texture_Image
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.Image.Image'Class is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Image_Bind, "FontFile", "get_texture_image", 3878418953,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Get_Texture_Image;

   Set_Texture_Offsets_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer;
      Offset        : Godot.PackedInt32Array) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
   begin
      Runtime.Call (Set_Texture_Offsets_Bind, "FontFile", "set_texture_offsets", 2849993437,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address, Offset.Value.Native'Address], System.Null_Address);
   end Set_Texture_Offsets;

   Get_Texture_Offsets_Bind : Runtime.Method_Cache;

   function Get_Texture_Offsets
     (Self          : Godot.FontFile.FontFile;
      Cache_Index   : Integer;
      Size          : Godot.Vector2i;
      Texture_Index : Integer) return Godot.PackedInt32Array is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Texture_Offsets_Bind, "FontFile", "get_texture_offsets", 3703444828,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Texture_Offsets;

   Get_Glyph_List_Bind : Runtime.Method_Cache;

   function Get_Glyph_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) return Godot.PackedInt32Array is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Glyph_List_Bind, "FontFile", "get_glyph_list", 681709689,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Glyph_List;

   Clear_Glyphs_Bind : Runtime.Method_Cache;

   procedure Clear_Glyphs
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Clear_Glyphs_Bind, "FontFile", "clear_glyphs", 2311374912, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Clear_Glyphs;

   Remove_Glyph_Bind : Runtime.Method_Cache;

   procedure Remove_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
   begin
      Runtime.Call (Remove_Glyph_Bind, "FontFile", "remove_glyph", 2328951467, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address, Glyph_Argument'Address], System.Null_Address);
   end Remove_Glyph;

   Set_Glyph_Advance_Bind : Runtime.Method_Cache;

   procedure Set_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer;
      Advance     : Godot.Vector2) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Advance_Argument : aliased constant Godot.Vector2 := Advance;
   begin
      Runtime.Call (Set_Glyph_Advance_Bind, "FontFile", "set_glyph_advance", 947991729,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Advance_Argument'Address], System.Null_Address);
   end Set_Glyph_Advance;

   Get_Glyph_Advance_Bind : Runtime.Method_Cache;

   function Get_Glyph_Advance
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph       : Integer) return Godot.Vector2 is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Glyph_Advance_Bind, "FontFile", "get_glyph_advance", 1601573536,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Get_Glyph_Advance;

   Set_Glyph_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Offset      : Godot.Vector2) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Glyph_Offset_Bind, "FontFile", "set_glyph_offset", 921719850,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Glyph_Offset;

   Get_Glyph_Offset_Bind : Runtime.Method_Cache;

   function Get_Glyph_Offset
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2 is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Glyph_Offset_Bind, "FontFile", "get_glyph_offset", 3205412300,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Get_Glyph_Offset;

   Set_Glyph_Size_Bind : Runtime.Method_Cache;

   procedure Set_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Gl_Size     : Godot.Vector2) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Gl_Size_Argument : aliased constant Godot.Vector2 := Gl_Size;
   begin
      Runtime.Call (Set_Glyph_Size_Bind, "FontFile", "set_glyph_size", 921719850,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Gl_Size_Argument'Address], System.Null_Address);
   end Set_Glyph_Size;

   Get_Glyph_Size_Bind : Runtime.Method_Cache;

   function Get_Glyph_Size
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Vector2 is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Glyph_Size_Bind, "FontFile", "get_glyph_size", 3205412300,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Get_Glyph_Size;

   Set_Glyph_Uv_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Uv_Rect     : Godot.Rect2) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Uv_Rect_Argument : aliased constant Godot.Rect2 := Uv_Rect;
   begin
      Runtime.Call (Set_Glyph_Uv_Rect_Bind, "FontFile", "set_glyph_uv_rect", 3821620992,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Uv_Rect_Argument'Address], System.Null_Address);
   end Set_Glyph_Uv_Rect;

   Get_Glyph_Uv_Rect_Bind : Runtime.Method_Cache;

   function Get_Glyph_Uv_Rect
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Godot.Rect2 is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Glyph_Uv_Rect_Bind, "FontFile", "get_glyph_uv_rect", 3927917900,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Get_Glyph_Uv_Rect;

   Set_Glyph_Texture_Idx_Bind : Runtime.Method_Cache;

   procedure Set_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer;
      Texture_Idx : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Texture_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Idx);
   begin
      Runtime.Call (Set_Glyph_Texture_Idx_Bind, "FontFile", "set_glyph_texture_idx", 355564111,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Texture_Idx_Argument'Address], System.Null_Address);
   end Set_Glyph_Texture_Idx;

   Get_Glyph_Texture_Idx_Bind : Runtime.Method_Cache;

   function Get_Glyph_Texture_Idx
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Glyph       : Integer) return Integer is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Glyph_Texture_Idx_Bind, "FontFile", "get_glyph_texture_idx", 1629411054,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Glyph_Texture_Idx;

   Get_Kerning_List_Bind : Runtime.Method_Cache;

   function Get_Kerning_List
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) return Godot.GArray is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Kerning_List_Bind, "FontFile", "get_kerning_list", 2345056839,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Kerning_List;

   Clear_Kerning_Map_Bind : Runtime.Method_Cache;

   procedure Clear_Kerning_Map
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Clear_Kerning_Map_Bind, "FontFile", "clear_kerning_map", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Clear_Kerning_Map;

   Remove_Kerning_Bind : Runtime.Method_Cache;

   procedure Remove_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
   begin
      Runtime.Call (Remove_Kerning_Bind, "FontFile", "remove_kerning", 3930204747,
         Runtime.Not_Null (Godot.Handle (Self)), [Cache_Index_Argument'Address, Size_Argument'Address,
         Glyph_Pair_Argument'Address], System.Null_Address);
   end Remove_Kerning;

   Set_Kerning_Bind : Runtime.Method_Cache;

   procedure Set_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i;
      Kerning     : Godot.Vector2) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
      Kerning_Argument : aliased constant Godot.Vector2 := Kerning;
   begin
      Runtime.Call (Set_Kerning_Bind, "FontFile", "set_kerning", 3182200918, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address, Glyph_Pair_Argument'Address, Kerning_Argument'Address],
         System.Null_Address);
   end Set_Kerning;

   Get_Kerning_Bind : Runtime.Method_Cache;

   function Get_Kerning
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Integer;
      Glyph_Pair  : Godot.Vector2i) return Godot.Vector2 is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Kerning_Bind, "FontFile", "get_kerning", 1611912865, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address, Glyph_Pair_Argument'Address], Result'Address);
      return Result;
   end Get_Kerning;

   Render_Range_Bind : Runtime.Method_Cache;

   procedure Render_Range
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Start       : Wide_Wide_Character;
      End_Value   : Wide_Wide_Character) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Start_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Start);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (End_Value);
   begin
      Runtime.Call (Render_Range_Bind, "FontFile", "render_range", 355564111, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address, Start_Argument'Address, End_Value_Argument'Address],
         System.Null_Address);
   end Render_Range;

   Render_Glyph_Bind : Runtime.Method_Cache;

   procedure Render_Glyph
     (Self        : Godot.FontFile.FontFile;
      Cache_Index : Integer;
      Size        : Godot.Vector2i;
      Index       : Integer) is
      Cache_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cache_Index);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Render_Glyph_Bind, "FontFile", "render_glyph", 2328951467, Runtime.Not_Null (Godot.Handle (Self)),
         [Cache_Index_Argument'Address, Size_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Render_Glyph;

   Set_Language_Support_Override_Bind : Runtime.Method_Cache;

   procedure Set_Language_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Language  : Godot.GString;
      Supported : Boolean) is
      Supported_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Supported);
   begin
      Runtime.Call (Set_Language_Support_Override_Bind, "FontFile", "set_language_support_override", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address, Supported_Argument'Address],
         System.Null_Address);
   end Set_Language_Support_Override;

   Get_Language_Support_Override_Bind : Runtime.Method_Cache;

   function Get_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Language_Support_Override_Bind, "FontFile", "get_language_support_override", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Get_Language_Support_Override;

   Remove_Language_Support_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Language_Support_Override (Self : Godot.FontFile.FontFile; Language : Godot.GString) is
   begin
      Runtime.Call (Remove_Language_Support_Override_Bind, "FontFile", "remove_language_support_override", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], System.Null_Address);
   end Remove_Language_Support_Override;

   Get_Language_Support_Overrides_Bind : Runtime.Method_Cache;

   function Get_Language_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Language_Support_Overrides_Bind, "FontFile", "get_language_support_overrides", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language_Support_Overrides;

   Set_Script_Support_Override_Bind : Runtime.Method_Cache;

   procedure Set_Script_Support_Override
     (Self      : Godot.FontFile.FontFile;
      Script    : Godot.GString;
      Supported : Boolean) is
      Supported_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Supported);
   begin
      Runtime.Call (Set_Script_Support_Override_Bind, "FontFile", "set_script_support_override", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Script.Value.Native'Address, Supported_Argument'Address],
         System.Null_Address);
   end Set_Script_Support_Override;

   Get_Script_Support_Override_Bind : Runtime.Method_Cache;

   function Get_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Script_Support_Override_Bind, "FontFile", "get_script_support_override", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Script.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Get_Script_Support_Override;

   Remove_Script_Support_Override_Bind : Runtime.Method_Cache;

   procedure Remove_Script_Support_Override (Self : Godot.FontFile.FontFile; Script : Godot.GString) is
   begin
      Runtime.Call (Remove_Script_Support_Override_Bind, "FontFile", "remove_script_support_override", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Script.Value.Native'Address], System.Null_Address);
   end Remove_Script_Support_Override;

   Get_Script_Support_Overrides_Bind : Runtime.Method_Cache;

   function Get_Script_Support_Overrides (Self : Godot.FontFile.FontFile) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Script_Support_Overrides_Bind, "FontFile", "get_script_support_overrides", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Script_Support_Overrides;

   Set_Opentype_Feature_Overrides_Bind : Runtime.Method_Cache;

   procedure Set_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile; Overrides : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Opentype_Feature_Overrides_Bind, "FontFile", "set_opentype_feature_overrides", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Overrides.Value.Native'Address], System.Null_Address);
   end Set_Opentype_Feature_Overrides;

   Get_Opentype_Feature_Overrides_Bind : Runtime.Method_Cache;

   function Get_Opentype_Feature_Overrides (Self : Godot.FontFile.FontFile) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Opentype_Feature_Overrides_Bind, "FontFile", "get_opentype_feature_overrides", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Opentype_Feature_Overrides;

   Get_Glyph_Index_Bind : Runtime.Method_Cache;

   function Get_Glyph_Index
     (Self               : Godot.FontFile.FontFile;
      Size               : Integer;
      Char               : Wide_Wide_Character;
      Variation_Selector : Wide_Wide_Character) return Integer is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Char_Argument : aliased constant Interfaces.Integer_64 := Wide_Wide_Character'Pos (Char);
      Variation_Selector_Argument : aliased constant Interfaces.Integer_64 :=
        Wide_Wide_Character'Pos (Variation_Selector);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Glyph_Index_Bind, "FontFile", "get_glyph_index", 864943070,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Char_Argument'Address,
         Variation_Selector_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Glyph_Index;

   Get_Char_From_Glyph_Index_Bind : Runtime.Method_Cache;

   function Get_Char_From_Glyph_Index
     (Self        : Godot.FontFile.FontFile;
      Size        : Integer;
      Glyph_Index : Integer) return Wide_Wide_Character is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Char_From_Glyph_Index_Bind, "FontFile", "get_char_from_glyph_index", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Glyph_Index_Argument'Address], Result'Address);
      return Wide_Wide_Character'Val (Result);
   end Get_Char_From_Glyph_Index;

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
         Class := Registry.New_Class (Name, "FontFile", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("FontFile", Godot.FontFile.FontFile'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.FontFile;
