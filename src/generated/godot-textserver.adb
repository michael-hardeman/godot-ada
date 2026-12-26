--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TextServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextServer.TextServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature (Self : Godot.TextServer.TextServer; Feature_Value : Godot.TextServer.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "TextServer", "has_feature", 3967367083, Runtime.Not_Null (Godot.Handle (Self)),
         [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.TextServer.TextServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "TextServer", "get_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Get_Short_Name_Bind : Runtime.Method_Cache;

   function Get_Short_Name (Self : Godot.TextServer.TextServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Short_Name_Bind, "TextServer", "get_short_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Short_Name;

   Get_Features_Bind : Runtime.Method_Cache;

   function Get_Features (Self : Godot.TextServer.TextServer) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Features_Bind, "TextServer", "get_features", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Features;

   Load_Support_Data_Bind : Runtime.Method_Cache;

   function Load_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Load_Support_Data_Bind, "TextServer", "load_support_data", 2323990056,
         Runtime.Not_Null (Godot.Handle (Self)), [Filename.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Load_Support_Data;

   Get_Support_Data_Filename_Bind : Runtime.Method_Cache;

   function Get_Support_Data_Filename (Self : Godot.TextServer.TextServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Support_Data_Filename_Bind, "TextServer", "get_support_data_filename", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Support_Data_Filename;

   Get_Support_Data_Info_Bind : Runtime.Method_Cache;

   function Get_Support_Data_Info (Self : Godot.TextServer.TextServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Support_Data_Info_Bind, "TextServer", "get_support_data_info", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Support_Data_Info;

   Save_Support_Data_Bind : Runtime.Method_Cache;

   function Save_Support_Data (Self : Godot.TextServer.TextServer; Filename : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Save_Support_Data_Bind, "TextServer", "save_support_data", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Filename.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Save_Support_Data;

   Get_Support_Data_Bind : Runtime.Method_Cache;

   function Get_Support_Data (Self : Godot.TextServer.TextServer) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Support_Data_Bind, "TextServer", "get_support_data", 2362200018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Support_Data;

   Is_Locale_Using_Support_Data_Bind : Runtime.Method_Cache;

   function Is_Locale_Using_Support_Data (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Locale_Using_Support_Data_Bind, "TextServer", "is_locale_using_support_data", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Locale_Using_Support_Data;

   Is_Locale_Right_To_Left_Bind : Runtime.Method_Cache;

   function Is_Locale_Right_To_Left (Self : Godot.TextServer.TextServer; Locale : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Locale_Right_To_Left_Bind, "TextServer", "is_locale_right_to_left", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Locale.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Locale_Right_To_Left;

   Name_To_Tag_Bind : Runtime.Method_Cache;

   function Name_To_Tag (Self : Godot.TextServer.TextServer; Name : Godot.GString) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Name_To_Tag_Bind, "TextServer", "name_to_tag", 1321353865, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Name_To_Tag;

   Tag_To_Name_Bind : Runtime.Method_Cache;

   function Tag_To_Name (Self : Godot.TextServer.TextServer; Tag : Long_Long_Integer) return Godot.GString is
      Tag_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Tag);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tag_To_Name_Bind, "TextServer", "tag_to_name", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Tag_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Tag_To_Name;

   Has_Bind : Runtime.Method_Cache;

   function Has (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Bind, "TextServer", "has", 3521089500, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "TextServer", "free_rid", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Create_Font_Bind : Runtime.Method_Cache;

   function Create_Font (Self : Godot.TextServer.TextServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Font_Bind, "TextServer", "create_font", 529393457, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Create_Font;

   Create_Font_Linked_Variation_Bind : Runtime.Method_Cache;

   function Create_Font_Linked_Variation (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.RID is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Font_Linked_Variation_Bind, "TextServer", "create_font_linked_variation", 41030802,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result;
   end Create_Font_Linked_Variation;

   Font_Set_Data_Bind : Runtime.Method_Cache;

   procedure Font_Set_Data
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Data     : Godot.PackedByteArray) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Data_Bind, "TextServer", "font_set_data", 1355495400,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Font_Set_Data;

   Font_Set_Face_Index_Bind : Runtime.Method_Cache;

   procedure Font_Set_Face_Index
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Face_Index : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Face_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Face_Index);
   begin
      Runtime.Call (Font_Set_Face_Index_Bind, "TextServer", "font_set_face_index", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Face_Index_Argument'Address],
         System.Null_Address);
   end Font_Set_Face_Index;

   Font_Get_Face_Index_Bind : Runtime.Method_Cache;

   function Font_Get_Face_Index (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Face_Index_Bind, "TextServer", "font_get_face_index", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Face_Index;

   Font_Get_Face_Count_Bind : Runtime.Method_Cache;

   function Font_Get_Face_Count (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Face_Count_Bind, "TextServer", "font_get_face_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Face_Count;

   Font_Set_Style_Bind : Runtime.Method_Cache;

   procedure Font_Set_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Style    : Godot.TextServer.FontStyle) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Style_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Style));
   begin
      Runtime.Call (Font_Set_Style_Bind, "TextServer", "font_set_style", 898466325,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Style_Argument'Address],
         System.Null_Address);
   end Font_Set_Style;

   Font_Get_Style_Bind : Runtime.Method_Cache;

   function Font_Get_Style
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontStyle is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Style_Bind, "TextServer", "font_get_style", 3082502592,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Godot.TextServer.FontStyle (Runtime.To_Unsigned_64 (Result));
   end Font_Get_Style;

   Font_Set_Name_Bind : Runtime.Method_Cache;

   procedure Font_Set_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Name_Bind, "TextServer", "font_set_name", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Font_Set_Name;

   Font_Get_Name_Bind : Runtime.Method_Cache;

   function Font_Get_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Font_Get_Name_Bind, "TextServer", "font_get_name", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Name;

   Font_Get_Ot_Name_Strings_Bind : Runtime.Method_Cache;

   function Font_Get_Ot_Name_Strings
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Get_Ot_Name_Strings_Bind, "TextServer", "font_get_ot_name_strings", 1882737106,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Ot_Name_Strings;

   Font_Set_Style_Name_Bind : Runtime.Method_Cache;

   procedure Font_Set_Style_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Name     : Godot.GString) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Style_Name_Bind, "TextServer", "font_set_style_name", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Font_Set_Style_Name;

   Font_Get_Style_Name_Bind : Runtime.Method_Cache;

   function Font_Get_Style_Name (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Font_Get_Style_Name_Bind, "TextServer", "font_get_style_name", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Style_Name;

   Font_Set_Weight_Bind : Runtime.Method_Cache;

   procedure Font_Set_Weight
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
   begin
      Runtime.Call (Font_Set_Weight_Bind, "TextServer", "font_set_weight", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Weight_Argument'Address],
         System.Null_Address);
   end Font_Set_Weight;

   Font_Get_Weight_Bind : Runtime.Method_Cache;

   function Font_Get_Weight (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Weight_Bind, "TextServer", "font_get_weight", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Weight;

   Font_Set_Stretch_Bind : Runtime.Method_Cache;

   procedure Font_Set_Stretch
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Weight   : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
   begin
      Runtime.Call (Font_Set_Stretch_Bind, "TextServer", "font_set_stretch", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Weight_Argument'Address],
         System.Null_Address);
   end Font_Set_Stretch;

   Font_Get_Stretch_Bind : Runtime.Method_Cache;

   function Font_Get_Stretch (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Stretch_Bind, "TextServer", "font_get_stretch", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Stretch;

   Font_Set_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Font_Set_Antialiasing
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Antialiasing : Godot.TextServer.FontAntialiasing) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Antialiasing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FontAntialiasing'Enum_Rep (Antialiasing);
   begin
      Runtime.Call (Font_Set_Antialiasing_Bind, "TextServer", "font_set_antialiasing", 958337235,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Antialiasing_Argument'Address],
         System.Null_Address);
   end Font_Set_Antialiasing;

   Font_Get_Antialiasing_Bind : Runtime.Method_Cache;

   function Font_Get_Antialiasing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FontAntialiasing is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Antialiasing_Bind, "TextServer", "font_get_antialiasing", 3389420495,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Godot.TextServer.FontAntialiasing'Enum_Val (Result);
   end Font_Get_Antialiasing;

   Font_Set_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   procedure Font_Set_Disable_Embedded_Bitmaps
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Disable_Embedded_Bitmaps : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Disable_Embedded_Bitmaps_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Disable_Embedded_Bitmaps);
   begin
      Runtime.Call (Font_Set_Disable_Embedded_Bitmaps_Bind, "TextServer", "font_set_disable_embedded_bitmaps",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Disable_Embedded_Bitmaps_Argument'Address], System.Null_Address);
   end Font_Set_Disable_Embedded_Bitmaps;

   Font_Get_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   function Font_Get_Disable_Embedded_Bitmaps
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Get_Disable_Embedded_Bitmaps_Bind, "TextServer", "font_get_disable_embedded_bitmaps",
         4155700596, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Get_Disable_Embedded_Bitmaps;

   Font_Set_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Font_Set_Generate_Mipmaps
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Generate_Mipmaps : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Generate_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate_Mipmaps);
   begin
      Runtime.Call (Font_Set_Generate_Mipmaps_Bind, "TextServer", "font_set_generate_mipmaps", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Generate_Mipmaps_Argument'Address],
         System.Null_Address);
   end Font_Set_Generate_Mipmaps;

   Font_Get_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   function Font_Get_Generate_Mipmaps (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Get_Generate_Mipmaps_Bind, "TextServer", "font_get_generate_mipmaps", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Get_Generate_Mipmaps;

   Font_Set_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   procedure Font_Set_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Msdf     : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Msdf_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msdf);
   begin
      Runtime.Call (Font_Set_Multichannel_Signed_Distance_Field_Bind, "TextServer",
         "font_set_multichannel_signed_distance_field", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Rid_Argument'Address, Msdf_Argument'Address], System.Null_Address);
   end Font_Set_Multichannel_Signed_Distance_Field;

   Font_Is_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   function Font_Is_Multichannel_Signed_Distance_Field
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Multichannel_Signed_Distance_Field_Bind, "TextServer",
         "font_is_multichannel_signed_distance_field", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Is_Multichannel_Signed_Distance_Field;

   Font_Set_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   procedure Font_Set_Msdf_Pixel_Range
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Msdf_Pixel_Range : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Msdf_Pixel_Range_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Pixel_Range);
   begin
      Runtime.Call (Font_Set_Msdf_Pixel_Range_Bind, "TextServer", "font_set_msdf_pixel_range", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Msdf_Pixel_Range_Argument'Address],
         System.Null_Address);
   end Font_Set_Msdf_Pixel_Range;

   Font_Get_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   function Font_Get_Msdf_Pixel_Range
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Msdf_Pixel_Range_Bind, "TextServer", "font_get_msdf_pixel_range", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Msdf_Pixel_Range;

   Font_Set_Msdf_Size_Bind : Runtime.Method_Cache;

   procedure Font_Set_Msdf_Size
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Msdf_Size : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Msdf_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Size);
   begin
      Runtime.Call (Font_Set_Msdf_Size_Bind, "TextServer", "font_set_msdf_size", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Msdf_Size_Argument'Address],
         System.Null_Address);
   end Font_Set_Msdf_Size;

   Font_Get_Msdf_Size_Bind : Runtime.Method_Cache;

   function Font_Get_Msdf_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Msdf_Size_Bind, "TextServer", "font_get_msdf_size", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Msdf_Size;

   Font_Set_Fixed_Size_Bind : Runtime.Method_Cache;

   procedure Font_Set_Fixed_Size
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Fixed_Size : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Fixed_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fixed_Size);
   begin
      Runtime.Call (Font_Set_Fixed_Size_Bind, "TextServer", "font_set_fixed_size", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Fixed_Size_Argument'Address],
         System.Null_Address);
   end Font_Set_Fixed_Size;

   Font_Get_Fixed_Size_Bind : Runtime.Method_Cache;

   function Font_Get_Fixed_Size (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Fixed_Size_Bind, "TextServer", "font_get_fixed_size", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Fixed_Size;

   Font_Set_Fixed_Size_Scale_Mode_Bind : Runtime.Method_Cache;

   procedure Font_Set_Fixed_Size_Scale_Mode
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Fixed_Size_Scale_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FixedSizeScaleMode'Enum_Rep (Fixed_Size_Scale_Mode);
   begin
      Runtime.Call (Font_Set_Fixed_Size_Scale_Mode_Bind, "TextServer", "font_set_fixed_size_scale_mode", 1029390307,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Fixed_Size_Scale_Mode_Argument'Address],
         System.Null_Address);
   end Font_Set_Fixed_Size_Scale_Mode;

   Font_Get_Fixed_Size_Scale_Mode_Bind : Runtime.Method_Cache;

   function Font_Get_Fixed_Size_Scale_Mode
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.FixedSizeScaleMode is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Fixed_Size_Scale_Mode_Bind, "TextServer", "font_get_fixed_size_scale_mode", 4113120379,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Godot.TextServer.FixedSizeScaleMode'Enum_Val (Result);
   end Font_Get_Fixed_Size_Scale_Mode;

   Font_Set_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   procedure Font_Set_Allow_System_Fallback
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Allow_System_Fallback : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Allow_System_Fallback_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_System_Fallback);
   begin
      Runtime.Call (Font_Set_Allow_System_Fallback_Bind, "TextServer", "font_set_allow_system_fallback", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Allow_System_Fallback_Argument'Address],
         System.Null_Address);
   end Font_Set_Allow_System_Fallback;

   Font_Is_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   function Font_Is_Allow_System_Fallback (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Allow_System_Fallback_Bind, "TextServer", "font_is_allow_system_fallback", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Is_Allow_System_Fallback;

   Font_Clear_System_Fallback_Cache_Bind : Runtime.Method_Cache;

   procedure Font_Clear_System_Fallback_Cache (Self : Godot.TextServer.TextServer) is
   begin
      Runtime.Call (Font_Clear_System_Fallback_Cache_Bind, "TextServer", "font_clear_system_fallback_cache",
         3218959716, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Font_Clear_System_Fallback_Cache;

   Font_Set_Force_Autohinter_Bind : Runtime.Method_Cache;

   procedure Font_Set_Force_Autohinter
     (Self             : Godot.TextServer.TextServer;
      Font_Rid         : Godot.RID;
      Force_Autohinter : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Force_Autohinter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Autohinter);
   begin
      Runtime.Call (Font_Set_Force_Autohinter_Bind, "TextServer", "font_set_force_autohinter", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Force_Autohinter_Argument'Address],
         System.Null_Address);
   end Font_Set_Force_Autohinter;

   Font_Is_Force_Autohinter_Bind : Runtime.Method_Cache;

   function Font_Is_Force_Autohinter (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Force_Autohinter_Bind, "TextServer", "font_is_force_autohinter", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Is_Force_Autohinter;

   Font_Set_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   procedure Font_Set_Modulate_Color_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Modulate : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Modulate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Modulate);
   begin
      Runtime.Call (Font_Set_Modulate_Color_Glyphs_Bind, "TextServer", "font_set_modulate_color_glyphs", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Modulate_Argument'Address],
         System.Null_Address);
   end Font_Set_Modulate_Color_Glyphs;

   Font_Is_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   function Font_Is_Modulate_Color_Glyphs (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Modulate_Color_Glyphs_Bind, "TextServer", "font_is_modulate_color_glyphs", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Is_Modulate_Color_Glyphs;

   Font_Get_Palette_Count_Bind : Runtime.Method_Cache;

   function Font_Get_Palette_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Palette_Count_Bind, "TextServer", "font_get_palette_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Palette_Count;

   Font_Get_Palette_Name_Bind : Runtime.Method_Cache;

   function Font_Get_Palette_Name
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.GString is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Font_Get_Palette_Name_Bind, "TextServer", "font_get_palette_name", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Font_Get_Palette_Name;

   Font_Get_Palette_Colors_Bind : Runtime.Method_Cache;

   function Font_Get_Palette_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) return Godot.PackedColorArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Font_Get_Palette_Colors_Bind, "TextServer", "font_get_palette_colors", 1595517857,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Font_Get_Palette_Colors;

   Font_Set_Palette_Custom_Colors_Bind : Runtime.Method_Cache;

   procedure Font_Set_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Colors   : Godot.PackedColorArray) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Palette_Custom_Colors_Bind, "TextServer", "font_set_palette_custom_colors", 4037098590,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Colors.Value.Native'Address],
         System.Null_Address);
   end Font_Set_Palette_Custom_Colors;

   Font_Get_Palette_Custom_Colors_Bind : Runtime.Method_Cache;

   function Font_Get_Palette_Custom_Colors
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedColorArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Font_Get_Palette_Custom_Colors_Bind, "TextServer", "font_get_palette_custom_colors", 1569415609,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Palette_Custom_Colors;

   Font_Get_Used_Palette_Bind : Runtime.Method_Cache;

   function Font_Get_Used_Palette (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Used_Palette_Bind, "TextServer", "font_get_used_palette", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Used_Palette;

   Font_Set_Used_Palette_Bind : Runtime.Method_Cache;

   procedure Font_Set_Used_Palette
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Index    : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Font_Set_Used_Palette_Bind, "TextServer", "font_set_used_palette", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Index_Argument'Address],
         System.Null_Address);
   end Font_Set_Used_Palette;

   Font_Set_Hinting_Bind : Runtime.Method_Cache;

   procedure Font_Set_Hinting
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Hinting_Value : Godot.TextServer.Hinting) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Hinting_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Hinting'Enum_Rep (Hinting_Value);
   begin
      Runtime.Call (Font_Set_Hinting_Bind, "TextServer", "font_set_hinting", 1520010864,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Hinting_Value_Argument'Address],
         System.Null_Address);
   end Font_Set_Hinting;

   Font_Get_Hinting_Bind : Runtime.Method_Cache;

   function Font_Get_Hinting
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.Hinting is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Hinting_Bind, "TextServer", "font_get_hinting", 3971592737,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Godot.TextServer.Hinting'Enum_Val (Result);
   end Font_Get_Hinting;

   Font_Set_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   procedure Font_Set_Subpixel_Positioning
     (Self                 : Godot.TextServer.TextServer;
      Font_Rid             : Godot.RID;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Subpixel_Positioning_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.SubpixelPositioning'Enum_Rep (Subpixel_Positioning);
   begin
      Runtime.Call (Font_Set_Subpixel_Positioning_Bind, "TextServer", "font_set_subpixel_positioning", 3830459669,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Subpixel_Positioning_Argument'Address],
         System.Null_Address);
   end Font_Set_Subpixel_Positioning;

   Font_Get_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   function Font_Get_Subpixel_Positioning
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.TextServer.SubpixelPositioning is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Subpixel_Positioning_Bind, "TextServer", "font_get_subpixel_positioning", 2752233671,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Godot.TextServer.SubpixelPositioning'Enum_Val (Result);
   end Font_Get_Subpixel_Positioning;

   Font_Set_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   procedure Font_Set_Keep_Rounding_Remainders
     (Self                     : Godot.TextServer.TextServer;
      Font_Rid                 : Godot.RID;
      Keep_Rounding_Remainders : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Keep_Rounding_Remainders_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Keep_Rounding_Remainders);
   begin
      Runtime.Call (Font_Set_Keep_Rounding_Remainders_Bind, "TextServer", "font_set_keep_rounding_remainders",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Keep_Rounding_Remainders_Argument'Address], System.Null_Address);
   end Font_Set_Keep_Rounding_Remainders;

   Font_Get_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   function Font_Get_Keep_Rounding_Remainders
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Get_Keep_Rounding_Remainders_Bind, "TextServer", "font_get_keep_rounding_remainders",
         4155700596, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Get_Keep_Rounding_Remainders;

   Font_Set_Embolden_Bind : Runtime.Method_Cache;

   procedure Font_Set_Embolden
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Strength : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Strength_Argument : aliased constant Long_Float := Strength;
   begin
      Runtime.Call (Font_Set_Embolden_Bind, "TextServer", "font_set_embolden", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Strength_Argument'Address],
         System.Null_Address);
   end Font_Set_Embolden;

   Font_Get_Embolden_Bind : Runtime.Method_Cache;

   function Font_Get_Embolden (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Embolden_Bind, "TextServer", "font_get_embolden", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Embolden;

   Font_Set_Spacing_Bind : Runtime.Method_Cache;

   procedure Font_Set_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType;
      Value    : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Font_Set_Spacing_Bind, "TextServer", "font_set_spacing", 1307259930,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Spacing_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Font_Set_Spacing;

   Font_Get_Spacing_Bind : Runtime.Method_Cache;

   function Font_Get_Spacing
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Spacing  : Godot.TextServer.SpacingType) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Spacing_Bind, "TextServer", "font_get_spacing", 1213653558,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Spacing_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Spacing;

   Font_Set_Baseline_Offset_Bind : Runtime.Method_Cache;

   procedure Font_Set_Baseline_Offset
     (Self            : Godot.TextServer.TextServer;
      Font_Rid        : Godot.RID;
      Baseline_Offset : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Baseline_Offset_Argument : aliased constant Long_Float := Baseline_Offset;
   begin
      Runtime.Call (Font_Set_Baseline_Offset_Bind, "TextServer", "font_set_baseline_offset", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Baseline_Offset_Argument'Address],
         System.Null_Address);
   end Font_Set_Baseline_Offset;

   Font_Get_Baseline_Offset_Bind : Runtime.Method_Cache;

   function Font_Get_Baseline_Offset (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Baseline_Offset_Bind, "TextServer", "font_get_baseline_offset", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Baseline_Offset;

   Font_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Font_Set_Transform
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Transform : Godot.Transform2D) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Font_Set_Transform_Bind, "TextServer", "font_set_transform", 1246044741,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Font_Set_Transform;

   Font_Get_Transform_Bind : Runtime.Method_Cache;

   function Font_Get_Transform (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.Transform2D is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Font_Get_Transform_Bind, "TextServer", "font_get_transform", 213527486,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Transform;

   Font_Set_Variation_Coordinates_Bind : Runtime.Method_Cache;

   procedure Font_Set_Variation_Coordinates
     (Self                  : Godot.TextServer.TextServer;
      Font_Rid              : Godot.RID;
      Variation_Coordinates : Godot.Dictionary) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Variation_Coordinates_Bind, "TextServer", "font_set_variation_coordinates", 1217542888,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Variation_Coordinates.Value.Native'Address], System.Null_Address);
   end Font_Set_Variation_Coordinates;

   Font_Get_Variation_Coordinates_Bind : Runtime.Method_Cache;

   function Font_Get_Variation_Coordinates
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Get_Variation_Coordinates_Bind, "TextServer", "font_get_variation_coordinates", 1882737106,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Variation_Coordinates;

   Font_Set_Oversampling_Bind : Runtime.Method_Cache;

   procedure Font_Set_Oversampling
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Oversampling : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Oversampling_Argument : aliased constant Long_Float := Oversampling;
   begin
      Runtime.Call (Font_Set_Oversampling_Bind, "TextServer", "font_set_oversampling", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Font_Set_Oversampling;

   Font_Get_Oversampling_Bind : Runtime.Method_Cache;

   function Font_Get_Oversampling (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Oversampling_Bind, "TextServer", "font_get_oversampling", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Oversampling;

   Font_Get_Size_Cache_List_Bind : Runtime.Method_Cache;

   function Font_Get_Size_Cache_List (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Font_Get_Size_Cache_List_Bind, "TextServer", "font_get_size_cache_list", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Size_Cache_List;

   Font_Clear_Size_Cache_Bind : Runtime.Method_Cache;

   procedure Font_Clear_Size_Cache (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Clear_Size_Cache_Bind, "TextServer", "font_clear_size_cache", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], System.Null_Address);
   end Font_Clear_Size_Cache;

   Font_Remove_Size_Cache_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Size_Cache
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Font_Remove_Size_Cache_Bind, "TextServer", "font_remove_size_cache", 2450610377,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Font_Remove_Size_Cache;

   Font_Get_Size_Cache_Info_Bind : Runtime.Method_Cache;

   function Font_Get_Size_Cache_Info (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Font_Get_Size_Cache_Info_Bind, "TextServer", "font_get_size_cache_info", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Size_Cache_Info;

   Font_Set_Ascent_Bind : Runtime.Method_Cache;

   procedure Font_Set_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Ascent   : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Ascent_Argument : aliased constant Long_Float := Ascent;
   begin
      Runtime.Call (Font_Set_Ascent_Bind, "TextServer", "font_set_ascent", 1892459533,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Ascent_Argument'Address], System.Null_Address);
   end Font_Set_Ascent;

   Font_Get_Ascent_Bind : Runtime.Method_Cache;

   function Font_Get_Ascent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Ascent_Bind, "TextServer", "font_get_ascent", 755457166,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Ascent;

   Font_Set_Descent_Bind : Runtime.Method_Cache;

   procedure Font_Set_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Descent  : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Descent_Argument : aliased constant Long_Float := Descent;
   begin
      Runtime.Call (Font_Set_Descent_Bind, "TextServer", "font_set_descent", 1892459533,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Descent_Argument'Address], System.Null_Address);
   end Font_Set_Descent;

   Font_Get_Descent_Bind : Runtime.Method_Cache;

   function Font_Get_Descent
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Descent_Bind, "TextServer", "font_get_descent", 755457166,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Descent;

   Font_Set_Underline_Position_Bind : Runtime.Method_Cache;

   procedure Font_Set_Underline_Position
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Underline_Position : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Underline_Position_Argument : aliased constant Long_Float := Underline_Position;
   begin
      Runtime.Call (Font_Set_Underline_Position_Bind, "TextServer", "font_set_underline_position", 1892459533,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Underline_Position_Argument'Address], System.Null_Address);
   end Font_Set_Underline_Position;

   Font_Get_Underline_Position_Bind : Runtime.Method_Cache;

   function Font_Get_Underline_Position
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Underline_Position_Bind, "TextServer", "font_get_underline_position", 755457166,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Underline_Position;

   Font_Set_Underline_Thickness_Bind : Runtime.Method_Cache;

   procedure Font_Set_Underline_Thickness
     (Self                : Godot.TextServer.TextServer;
      Font_Rid            : Godot.RID;
      Size                : Long_Long_Integer;
      Underline_Thickness : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Underline_Thickness_Argument : aliased constant Long_Float := Underline_Thickness;
   begin
      Runtime.Call (Font_Set_Underline_Thickness_Bind, "TextServer", "font_set_underline_thickness", 1892459533,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Underline_Thickness_Argument'Address], System.Null_Address);
   end Font_Set_Underline_Thickness;

   Font_Get_Underline_Thickness_Bind : Runtime.Method_Cache;

   function Font_Get_Underline_Thickness
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Underline_Thickness_Bind, "TextServer", "font_get_underline_thickness", 755457166,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Underline_Thickness;

   Font_Set_Scale_Bind : Runtime.Method_Cache;

   procedure Font_Set_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Scale    : Long_Float) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Font_Set_Scale_Bind, "TextServer", "font_set_scale", 1892459533,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Scale_Argument'Address], System.Null_Address);
   end Font_Set_Scale;

   Font_Get_Scale_Bind : Runtime.Method_Cache;

   function Font_Get_Scale
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Long_Float is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Scale_Bind, "TextServer", "font_get_scale", 755457166,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Scale;

   Font_Get_Texture_Count_Bind : Runtime.Method_Cache;

   function Font_Get_Texture_Count
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Texture_Count_Bind, "TextServer", "font_get_texture_count", 1311001310,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Texture_Count;

   Font_Clear_Textures_Bind : Runtime.Method_Cache;

   procedure Font_Clear_Textures
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Font_Clear_Textures_Bind, "TextServer", "font_clear_textures", 2450610377,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Font_Clear_Textures;

   Font_Remove_Texture_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Texture
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
   begin
      Runtime.Call (Font_Remove_Texture_Bind, "TextServer", "font_remove_texture", 3810512262,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], System.Null_Address);
   end Font_Remove_Texture;

   Font_Set_Texture_Image_Bind : Runtime.Method_Cache;

   procedure Font_Set_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Image_Value   : Godot.Image.Image'Class) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
   begin
      Runtime.Call (Font_Set_Texture_Image_Bind, "TextServer", "font_set_texture_image", 2354485091,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address, Image_Value_Argument'Address], System.Null_Address);
   end Font_Set_Texture_Image;

   Font_Get_Texture_Image_Bind : Runtime.Method_Cache;

   function Font_Get_Texture_Image
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.Image.Image'Class is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Font_Get_Texture_Image_Bind, "TextServer", "font_get_texture_image", 2451761155,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Font_Get_Texture_Image;

   Font_Set_Texture_Offsets_Bind : Runtime.Method_Cache;

   procedure Font_Set_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer;
      Offset        : Godot.PackedInt32Array) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
   begin
      Runtime.Call (Font_Set_Texture_Offsets_Bind, "TextServer", "font_set_texture_offsets", 3005398047,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address, Offset.Value.Native'Address], System.Null_Address);
   end Font_Set_Texture_Offsets;

   Font_Get_Texture_Offsets_Bind : Runtime.Method_Cache;

   function Font_Get_Texture_Offsets
     (Self          : Godot.TextServer.TextServer;
      Font_Rid      : Godot.RID;
      Size          : Godot.Vector2i;
      Texture_Index : Long_Long_Integer) return Godot.PackedInt32Array is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Texture_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Index);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Font_Get_Texture_Offsets_Bind, "TextServer", "font_get_texture_offsets", 3420028887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Texture_Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Texture_Offsets;

   Font_Get_Glyph_List_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) return Godot.PackedInt32Array is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Font_Get_Glyph_List_Bind, "TextServer", "font_get_glyph_list", 46086620,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Font_Get_Glyph_List;

   Font_Clear_Glyphs_Bind : Runtime.Method_Cache;

   procedure Font_Clear_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Font_Clear_Glyphs_Bind, "TextServer", "font_clear_glyphs", 2450610377,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Font_Clear_Glyphs;

   Font_Remove_Glyph_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
   begin
      Runtime.Call (Font_Remove_Glyph_Bind, "TextServer", "font_remove_glyph", 3810512262,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], System.Null_Address);
   end Font_Remove_Glyph;

   Font_Get_Glyph_Advance_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer) return Godot.Vector2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Font_Get_Glyph_Advance_Bind, "TextServer", "font_get_glyph_advance", 2555689501,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Advance;

   Font_Set_Glyph_Advance_Bind : Runtime.Method_Cache;

   procedure Font_Set_Glyph_Advance
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer;
      Glyph    : Long_Long_Integer;
      Advance  : Godot.Vector2) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Advance_Argument : aliased constant Godot.Vector2 := Advance;
   begin
      Runtime.Call (Font_Set_Glyph_Advance_Bind, "TextServer", "font_set_glyph_advance", 3219397315,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Advance_Argument'Address], System.Null_Address);
   end Font_Set_Glyph_Advance;

   Font_Get_Glyph_Offset_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Font_Get_Glyph_Offset_Bind, "TextServer", "font_get_glyph_offset", 513728628,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Offset;

   Font_Set_Glyph_Offset_Bind : Runtime.Method_Cache;

   procedure Font_Set_Glyph_Offset
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Offset   : Godot.Vector2) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Font_Set_Glyph_Offset_Bind, "TextServer", "font_set_glyph_offset", 1812632090,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Font_Set_Glyph_Offset;

   Font_Get_Glyph_Size_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Font_Get_Glyph_Size_Bind, "TextServer", "font_get_glyph_size", 513728628,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Size;

   Font_Set_Glyph_Size_Bind : Runtime.Method_Cache;

   procedure Font_Set_Glyph_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Gl_Size  : Godot.Vector2) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Gl_Size_Argument : aliased constant Godot.Vector2 := Gl_Size;
   begin
      Runtime.Call (Font_Set_Glyph_Size_Bind, "TextServer", "font_set_glyph_size", 1812632090,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Gl_Size_Argument'Address], System.Null_Address);
   end Font_Set_Glyph_Size;

   Font_Get_Glyph_Uv_Rect_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Rect2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Font_Get_Glyph_Uv_Rect_Bind, "TextServer", "font_get_glyph_uv_rect", 2274268786,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Uv_Rect;

   Font_Set_Glyph_Uv_Rect_Bind : Runtime.Method_Cache;

   procedure Font_Set_Glyph_Uv_Rect
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer;
      Uv_Rect  : Godot.Rect2) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Uv_Rect_Argument : aliased constant Godot.Rect2 := Uv_Rect;
   begin
      Runtime.Call (Font_Set_Glyph_Uv_Rect_Bind, "TextServer", "font_set_glyph_uv_rect", 1973324081,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Uv_Rect_Argument'Address], System.Null_Address);
   end Font_Set_Glyph_Uv_Rect;

   Font_Get_Glyph_Texture_Idx_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Texture_Idx
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Glyph_Texture_Idx_Bind, "TextServer", "font_get_glyph_texture_idx", 4292800474,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Glyph_Texture_Idx;

   Font_Set_Glyph_Texture_Idx_Bind : Runtime.Method_Cache;

   procedure Font_Set_Glyph_Texture_Idx
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Godot.Vector2i;
      Glyph       : Long_Long_Integer;
      Texture_Idx : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Texture_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Texture_Idx);
   begin
      Runtime.Call (Font_Set_Glyph_Texture_Idx_Bind, "TextServer", "font_set_glyph_texture_idx", 4254580980,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address, Texture_Idx_Argument'Address], System.Null_Address);
   end Font_Set_Glyph_Texture_Idx;

   Font_Get_Glyph_Texture_Rid_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Texture_Rid
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.RID is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Font_Get_Glyph_Texture_Rid_Bind, "TextServer", "font_get_glyph_texture_rid", 1451696141,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Texture_Rid;

   Font_Get_Glyph_Texture_Size_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Texture_Size
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Glyph    : Long_Long_Integer) return Godot.Vector2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Glyph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Font_Get_Glyph_Texture_Size_Bind, "TextServer", "font_get_glyph_texture_size", 513728628,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Glyph_Texture_Size;

   Font_Get_Glyph_Contours_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Contours
     (Self  : Godot.TextServer.TextServer;
      Font  : Godot.RID;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Dictionary is
      Font_Argument : aliased constant Godot.RID := Font;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Get_Glyph_Contours_Bind, "TextServer", "font_get_glyph_contours", 2903964473,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Argument'Address, Size_Argument'Address,
         Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Glyph_Contours;

   Font_Get_Kerning_List_Bind : Runtime.Method_Cache;

   function Font_Get_Kerning_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) return Godot.GArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Font_Get_Kerning_List_Bind, "TextServer", "font_get_kerning_list", 1778388067,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Font_Get_Kerning_List;

   Font_Clear_Kerning_Map_Bind : Runtime.Method_Cache;

   procedure Font_Clear_Kerning_Map
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Font_Clear_Kerning_Map_Bind, "TextServer", "font_clear_kerning_map", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Font_Clear_Kerning_Map;

   Font_Remove_Kerning_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
   begin
      Runtime.Call (Font_Remove_Kerning_Bind, "TextServer", "font_remove_kerning", 2141860016,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Pair_Argument'Address], System.Null_Address);
   end Font_Remove_Kerning;

   Font_Set_Kerning_Bind : Runtime.Method_Cache;

   procedure Font_Set_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i;
      Kerning    : Godot.Vector2) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
      Kerning_Argument : aliased constant Godot.Vector2 := Kerning;
   begin
      Runtime.Call (Font_Set_Kerning_Bind, "TextServer", "font_set_kerning", 3630965883,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Pair_Argument'Address, Kerning_Argument'Address], System.Null_Address);
   end Font_Set_Kerning;

   Font_Get_Kerning_Bind : Runtime.Method_Cache;

   function Font_Get_Kerning
     (Self       : Godot.TextServer.TextServer;
      Font_Rid   : Godot.RID;
      Size       : Long_Long_Integer;
      Glyph_Pair : Godot.Vector2i) return Godot.Vector2 is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Pair_Argument : aliased constant Godot.Vector2i := Glyph_Pair;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Font_Get_Kerning_Bind, "TextServer", "font_get_kerning", 1019980169,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Pair_Argument'Address], Result'Address);
      return Result;
   end Font_Get_Kerning;

   Font_Get_Glyph_Index_Bind : Runtime.Method_Cache;

   function Font_Get_Glyph_Index
     (Self               : Godot.TextServer.TextServer;
      Font_Rid           : Godot.RID;
      Size               : Long_Long_Integer;
      Char               : Long_Long_Integer;
      Variation_Selector : Long_Long_Integer) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Char);
      Variation_Selector_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Variation_Selector);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Glyph_Index_Bind, "TextServer", "font_get_glyph_index", 1765635060,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Char_Argument'Address, Variation_Selector_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Glyph_Index;

   Font_Get_Char_From_Glyph_Index_Bind : Runtime.Method_Cache;

   function Font_Get_Char_From_Glyph_Index
     (Self        : Godot.TextServer.TextServer;
      Font_Rid    : Godot.RID;
      Size        : Long_Long_Integer;
      Glyph_Index : Long_Long_Integer) return Long_Long_Integer is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Glyph_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Glyph_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Font_Get_Char_From_Glyph_Index_Bind, "TextServer", "font_get_char_from_glyph_index", 2156738276,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Glyph_Index_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Font_Get_Char_From_Glyph_Index;

   Font_Has_Char_Bind : Runtime.Method_Cache;

   function Font_Has_Char
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Char     : Long_Long_Integer) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Char);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Has_Char_Bind, "TextServer", "font_has_char", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Char_Argument'Address], Result'Address);
      return Result /= 0;
   end Font_Has_Char;

   Font_Get_Supported_Chars_Bind : Runtime.Method_Cache;

   function Font_Get_Supported_Chars (Self : Godot.TextServer.TextServer; Font_Rid : Godot.RID) return Godot.GString is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Font_Get_Supported_Chars_Bind, "TextServer", "font_get_supported_chars", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Supported_Chars;

   Font_Get_Supported_Glyphs_Bind : Runtime.Method_Cache;

   function Font_Get_Supported_Glyphs
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedInt32Array is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Font_Get_Supported_Glyphs_Bind, "TextServer", "font_get_supported_glyphs", 788230395,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Supported_Glyphs;

   Font_Render_Range_Bind : Runtime.Method_Cache;

   procedure Font_Render_Range
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Size      : Godot.Vector2i;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
   begin
      Runtime.Call (Font_Render_Range_Bind, "TextServer", "font_render_range", 4254580980,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Start_Argument'Address, End_Value_Argument'Address], System.Null_Address);
   end Font_Render_Range;

   Font_Render_Glyph_Bind : Runtime.Method_Cache;

   procedure Font_Render_Glyph
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Size     : Godot.Vector2i;
      Index    : Long_Long_Integer) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Font_Render_Glyph_Bind, "TextServer", "font_render_glyph", 3810512262,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Size_Argument'Address,
         Index_Argument'Address], System.Null_Address);
   end Font_Render_Glyph;

   Font_Draw_Glyph_Bind : Runtime.Method_Cache;

   procedure Font_Draw_Glyph
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Font_Draw_Glyph_Bind, "TextServer", "font_draw_glyph", 3103234926,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Canvas_Argument'Address,
         Size_Argument'Address, Pos_Argument'Address, Index_Argument'Address, Color_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Font_Draw_Glyph;

   Font_Draw_Glyph_Outline_Bind : Runtime.Method_Cache;

   procedure Font_Draw_Glyph_Outline
     (Self         : Godot.TextServer.TextServer;
      Font_Rid     : Godot.RID;
      Canvas       : Godot.RID;
      Size         : Long_Long_Integer;
      Outline_Size : Long_Long_Integer;
      Pos          : Godot.Vector2;
      Index        : Long_Long_Integer;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Font_Draw_Glyph_Outline_Bind, "TextServer", "font_draw_glyph_outline", 1976041553,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Canvas_Argument'Address,
         Size_Argument'Address, Outline_Size_Argument'Address, Pos_Argument'Address, Index_Argument'Address,
         Color_Value_Argument'Address, Oversampling_Argument'Address], System.Null_Address);
   end Font_Draw_Glyph_Outline;

   Font_Is_Language_Supported_Bind : Runtime.Method_Cache;

   function Font_Is_Language_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Language_Supported_Bind, "TextServer", "font_is_language_supported", 3199320846,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Language.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Font_Is_Language_Supported;

   Font_Set_Language_Support_Override_Bind : Runtime.Method_Cache;

   procedure Font_Set_Language_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Language  : Godot.GString;
      Supported : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Supported_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Supported);
   begin
      Runtime.Call (Font_Set_Language_Support_Override_Bind, "TextServer", "font_set_language_support_override",
         2313957094, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Language.Value.Native'Address, Supported_Argument'Address], System.Null_Address);
   end Font_Set_Language_Support_Override;

   Font_Get_Language_Support_Override_Bind : Runtime.Method_Cache;

   function Font_Get_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Get_Language_Support_Override_Bind, "TextServer", "font_get_language_support_override",
         2829184646, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Language.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Font_Get_Language_Support_Override;

   Font_Remove_Language_Support_Override_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Language_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Language : Godot.GString) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Remove_Language_Support_Override_Bind, "TextServer", "font_remove_language_support_override",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Language.Value.Native'Address], System.Null_Address);
   end Font_Remove_Language_Support_Override;

   Font_Get_Language_Support_Overrides_Bind : Runtime.Method_Cache;

   function Font_Get_Language_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Font_Get_Language_Support_Overrides_Bind, "TextServer", "font_get_language_support_overrides",
         2801473409, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Language_Support_Overrides;

   Font_Is_Script_Supported_Bind : Runtime.Method_Cache;

   function Font_Is_Script_Supported
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Is_Script_Supported_Bind, "TextServer", "font_is_script_supported", 3199320846,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Script.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Font_Is_Script_Supported;

   Font_Set_Script_Support_Override_Bind : Runtime.Method_Cache;

   procedure Font_Set_Script_Support_Override
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Script    : Godot.GString;
      Supported : Boolean) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Supported_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Supported);
   begin
      Runtime.Call (Font_Set_Script_Support_Override_Bind, "TextServer", "font_set_script_support_override",
         2313957094, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Script.Value.Native'Address,
         Supported_Argument'Address], System.Null_Address);
   end Font_Set_Script_Support_Override;

   Font_Get_Script_Support_Override_Bind : Runtime.Method_Cache;

   function Font_Get_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) return Boolean is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Font_Get_Script_Support_Override_Bind, "TextServer", "font_get_script_support_override",
         2829184646, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Script.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Font_Get_Script_Support_Override;

   Font_Remove_Script_Support_Override_Bind : Runtime.Method_Cache;

   procedure Font_Remove_Script_Support_Override
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID;
      Script   : Godot.GString) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Remove_Script_Support_Override_Bind, "TextServer", "font_remove_script_support_override",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address, Script.Value.Native'Address],
         System.Null_Address);
   end Font_Remove_Script_Support_Override;

   Font_Get_Script_Support_Overrides_Bind : Runtime.Method_Cache;

   function Font_Get_Script_Support_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.PackedStringArray is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Font_Get_Script_Support_Overrides_Bind, "TextServer", "font_get_script_support_overrides",
         2801473409, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Script_Support_Overrides;

   Font_Set_Opentype_Feature_Overrides_Bind : Runtime.Method_Cache;

   procedure Font_Set_Opentype_Feature_Overrides
     (Self      : Godot.TextServer.TextServer;
      Font_Rid  : Godot.RID;
      Overrides : Godot.Dictionary) is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
   begin
      Runtime.Call (Font_Set_Opentype_Feature_Overrides_Bind, "TextServer", "font_set_opentype_feature_overrides",
         1217542888, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address,
         Overrides.Value.Native'Address], System.Null_Address);
   end Font_Set_Opentype_Feature_Overrides;

   Font_Get_Opentype_Feature_Overrides_Bind : Runtime.Method_Cache;

   function Font_Get_Opentype_Feature_Overrides
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Get_Opentype_Feature_Overrides_Bind, "TextServer", "font_get_opentype_feature_overrides",
         1882737106, Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Get_Opentype_Feature_Overrides;

   Font_Supported_Feature_List_Bind : Runtime.Method_Cache;

   function Font_Supported_Feature_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Supported_Feature_List_Bind, "TextServer", "font_supported_feature_list", 1882737106,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Supported_Feature_List;

   Font_Supported_Variation_List_Bind : Runtime.Method_Cache;

   function Font_Supported_Variation_List
     (Self     : Godot.TextServer.TextServer;
      Font_Rid : Godot.RID) return Godot.Dictionary is
      Font_Rid_Argument : aliased constant Godot.RID := Font_Rid;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Font_Supported_Variation_List_Bind, "TextServer", "font_supported_variation_list", 1882737106,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Rid_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Font_Supported_Variation_List;

   Font_Get_Global_Oversampling_Bind : Runtime.Method_Cache;

   function Font_Get_Global_Oversampling (Self : Godot.TextServer.TextServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Font_Get_Global_Oversampling_Bind, "TextServer", "font_get_global_oversampling", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Font_Get_Global_Oversampling;

   Font_Set_Global_Oversampling_Bind : Runtime.Method_Cache;

   procedure Font_Set_Global_Oversampling (Self : Godot.TextServer.TextServer; Oversampling : Long_Float) is
      Oversampling_Argument : aliased constant Long_Float := Oversampling;
   begin
      Runtime.Call (Font_Set_Global_Oversampling_Bind, "TextServer", "font_set_global_oversampling", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Oversampling_Argument'Address], System.Null_Address);
   end Font_Set_Global_Oversampling;

   Get_Hex_Code_Box_Size_Bind : Runtime.Method_Cache;

   function Get_Hex_Code_Box_Size
     (Self  : Godot.TextServer.TextServer;
      Size  : Long_Long_Integer;
      Index : Long_Long_Integer) return Godot.Vector2 is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Hex_Code_Box_Size_Bind, "TextServer", "get_hex_code_box_size", 3016396712,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Get_Hex_Code_Box_Size;

   Draw_Hex_Code_Box_Bind : Runtime.Method_Cache;

   procedure Draw_Hex_Code_Box
     (Self        : Godot.TextServer.TextServer;
      Canvas      : Godot.RID;
      Size        : Long_Long_Integer;
      Pos         : Godot.Vector2;
      Index       : Long_Long_Integer;
      Color_Value : Godot.Color) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Draw_Hex_Code_Box_Bind, "TextServer", "draw_hex_code_box", 1602046441,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Size_Argument'Address,
         Pos_Argument'Address, Index_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Draw_Hex_Code_Box;

   Create_Shaped_Text_Bind : Runtime.Method_Cache;

   function Create_Shaped_Text
     (Self              : Godot.TextServer.TextServer;
      Direction_Value   : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL) return Godot.RID is
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Shaped_Text_Bind, "TextServer", "create_shaped_text", 1231398698,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Value_Argument'Address,
         Orientation_Value_Argument'Address], Result'Address);
      return Result;
   end Create_Shaped_Text;

   Shaped_Text_Clear_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Clear (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Shaped_Text_Clear_Bind, "TextServer", "shaped_text_clear", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], System.Null_Address);
   end Shaped_Text_Clear;

   Shaped_Text_Duplicate_Bind : Runtime.Method_Cache;

   function Shaped_Text_Duplicate (Self : Godot.TextServer.TextServer; Rid_Value : Godot.RID) return Godot.RID is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shaped_Text_Duplicate_Bind, "TextServer", "shaped_text_duplicate", 41030802,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Duplicate;

   Shaped_Text_Set_Direction_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Direction
     (Self            : Godot.TextServer.TextServer;
      Shaped          : Godot.RID;
      Direction_Value : Godot.TextServer.Direction := Godot.TextServer.DIRECTION_AUTO) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
   begin
      Runtime.Call (Shaped_Text_Set_Direction_Bind, "TextServer", "shaped_text_set_direction", 1551430183,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Direction_Value_Argument'Address],
         System.Null_Address);
   end Shaped_Text_Set_Direction;

   Shaped_Text_Get_Direction_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Direction_Bind, "TextServer", "shaped_text_get_direction", 3065904362,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Shaped_Text_Get_Direction;

   Shaped_Text_Get_Inferred_Direction_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Inferred_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Direction is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Inferred_Direction_Bind, "TextServer", "shaped_text_get_inferred_direction",
         3065904362, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Shaped_Text_Get_Inferred_Direction;

   Shaped_Text_Set_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Bidi_Override
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Override : Godot.GArray) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
   begin
      Runtime.Call (Shaped_Text_Set_Bidi_Override_Bind, "TextServer", "shaped_text_set_bidi_override", 684822712,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Override.Value.Native'Address],
         System.Null_Address);
   end Shaped_Text_Set_Bidi_Override;

   Shaped_Text_Set_Custom_Punctuation_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Punct  : Godot.GString) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
   begin
      Runtime.Call (Shaped_Text_Set_Custom_Punctuation_Bind, "TextServer", "shaped_text_set_custom_punctuation",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Punct.Value.Native'Address],
         System.Null_Address);
   end Shaped_Text_Set_Custom_Punctuation;

   Shaped_Text_Get_Custom_Punctuation_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Custom_Punctuation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GString is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shaped_Text_Get_Custom_Punctuation_Bind, "TextServer", "shaped_text_get_custom_punctuation",
         642473191, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Custom_Punctuation;

   Shaped_Text_Set_Custom_Ellipsis_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Char   : Long_Long_Integer) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Char);
   begin
      Runtime.Call (Shaped_Text_Set_Custom_Ellipsis_Bind, "TextServer", "shaped_text_set_custom_ellipsis", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Char_Argument'Address], System.Null_Address);
   end Shaped_Text_Set_Custom_Ellipsis;

   Shaped_Text_Get_Custom_Ellipsis_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Custom_Ellipsis
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Custom_Ellipsis_Bind, "TextServer", "shaped_text_get_custom_ellipsis", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Custom_Ellipsis;

   Shaped_Text_Set_Orientation_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Orientation
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Orientation_Value : Godot.TextServer.Orientation := Godot.TextServer.ORIENTATION_HORIZONTAL) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
   begin
      Runtime.Call (Shaped_Text_Set_Orientation_Bind, "TextServer", "shaped_text_set_orientation", 3019609126,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Orientation_Value_Argument'Address],
         System.Null_Address);
   end Shaped_Text_Set_Orientation;

   Shaped_Text_Get_Orientation_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Orientation
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.TextServer.Orientation is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Orientation_Bind, "TextServer", "shaped_text_get_orientation", 3142708106,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Godot.TextServer.Orientation'Enum_Val (Result);
   end Shaped_Text_Get_Orientation;

   Shaped_Text_Set_Preserve_Invalid_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Preserve_Invalid
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Shaped_Text_Set_Preserve_Invalid_Bind, "TextServer", "shaped_text_set_preserve_invalid",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Shaped_Text_Set_Preserve_Invalid;

   Shaped_Text_Get_Preserve_Invalid_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Preserve_Invalid (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Preserve_Invalid_Bind, "TextServer", "shaped_text_get_preserve_invalid",
         4155700596, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Get_Preserve_Invalid;

   Shaped_Text_Set_Preserve_Control_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Preserve_Control
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Enabled : Boolean) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Shaped_Text_Set_Preserve_Control_Bind, "TextServer", "shaped_text_set_preserve_control",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Shaped_Text_Set_Preserve_Control;

   Shaped_Text_Get_Preserve_Control_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Preserve_Control (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Preserve_Control_Bind, "TextServer", "shaped_text_get_preserve_control",
         4155700596, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Get_Preserve_Control;

   Shaped_Text_Set_Spacing_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Set_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType;
      Value   : Long_Long_Integer) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Value);
   begin
      Runtime.Call (Shaped_Text_Set_Spacing_Bind, "TextServer", "shaped_text_set_spacing", 1307259930,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Spacing_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Shaped_Text_Set_Spacing;

   Shaped_Text_Get_Spacing_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Spacing
     (Self    : Godot.TextServer.TextServer;
      Shaped  : Godot.RID;
      Spacing : Godot.TextServer.SpacingType) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Spacing_Argument : aliased constant Interfaces.Integer_64 := Godot.TextServer.SpacingType'Enum_Rep (Spacing);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Spacing_Bind, "TextServer", "shaped_text_get_spacing", 1213653558,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Spacing_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Spacing;

   Shaped_Text_Add_String_Bind : Runtime.Method_Cache;

   function Shaped_Text_Add_String
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Text              : Godot.GString;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty;
      Language          : Godot.GString := "";
      Meta              : Godot.Variant := Godot.NIL) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Add_String_Bind, "TextServer", "shaped_text_add_string", 623473029,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Text.Value.Native'Address,
         Fonts.Value.Native'Address, Size_Argument'Address, Opentype_Features.Value.Native'Address,
         Language.Value.Native'Address, Meta.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Add_String;

   Shaped_Text_Add_Object_Bind : Runtime.Method_Cache;

   function Shaped_Text_Add_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Length       : Long_Long_Integer := 1;
      Baseline     : Long_Float := 0.0) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Size_Argument : aliased constant Godot.Vector2 := Size;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Baseline_Argument : aliased constant Long_Float := Baseline;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Add_Object_Bind, "TextServer", "shaped_text_add_object", 3664424789,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address,
         Size_Argument'Address, Inline_Align_Argument'Address, Length_Argument'Address, Baseline_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Shaped_Text_Add_Object;

   Shaped_Text_Resize_Object_Bind : Runtime.Method_Cache;

   function Shaped_Text_Resize_Object
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Key          : Godot.Variant;
      Size         : Godot.Vector2;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Baseline     : Long_Float := 0.0) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Size_Argument : aliased constant Godot.Vector2 := Size;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Baseline_Argument : aliased constant Long_Float := Baseline;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Resize_Object_Bind, "TextServer", "shaped_text_resize_object", 790361552,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address,
         Size_Argument'Address, Inline_Align_Argument'Address, Baseline_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Resize_Object;

   Shaped_Text_Has_Object_Bind : Runtime.Method_Cache;

   function Shaped_Text_Has_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Has_Object_Bind, "TextServer", "shaped_text_has_object", 2360964694,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Has_Object;

   Shaped_Get_Text_Bind : Runtime.Method_Cache;

   function Shaped_Get_Text (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GString is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shaped_Get_Text_Bind, "TextServer", "shaped_get_text", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Text;

   Shaped_Get_Span_Count_Bind : Runtime.Method_Cache;

   function Shaped_Get_Span_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Get_Span_Count_Bind, "TextServer", "shaped_get_span_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Get_Span_Count;

   Shaped_Get_Span_Meta_Bind : Runtime.Method_Cache;

   function Shaped_Get_Span_Meta
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shaped_Get_Span_Meta_Bind, "TextServer", "shaped_get_span_meta", 4069510997,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Span_Meta;

   Shaped_Get_Span_Embedded_Object_Bind : Runtime.Method_Cache;

   function Shaped_Get_Span_Embedded_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shaped_Get_Span_Embedded_Object_Bind, "TextServer", "shaped_get_span_embedded_object", 4069510997,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Span_Embedded_Object;

   Shaped_Get_Span_Text_Bind : Runtime.Method_Cache;

   function Shaped_Get_Span_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shaped_Get_Span_Text_Bind, "TextServer", "shaped_get_span_text", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Span_Text;

   Shaped_Get_Span_Object_Bind : Runtime.Method_Cache;

   function Shaped_Get_Span_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shaped_Get_Span_Object_Bind, "TextServer", "shaped_get_span_object", 4069510997,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Span_Object;

   Shaped_Set_Span_Update_Font_Bind : Runtime.Method_Cache;

   procedure Shaped_Set_Span_Update_Font
     (Self              : Godot.TextServer.TextServer;
      Shaped            : Godot.RID;
      Index             : Long_Long_Integer;
      Fonts             : Godot.GArray;
      Size              : Long_Long_Integer;
      Opentype_Features : Godot.Dictionary := Godot.Empty) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Shaped_Set_Span_Update_Font_Bind, "TextServer", "shaped_set_span_update_font", 2022725822,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address,
         Fonts.Value.Native'Address, Size_Argument'Address, Opentype_Features.Value.Native'Address],
         System.Null_Address);
   end Shaped_Set_Span_Update_Font;

   Shaped_Get_Run_Count_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Count (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Get_Run_Count_Bind, "TextServer", "shaped_get_run_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Get_Run_Count;

   Shaped_Get_Run_Text_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Text
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shaped_Get_Run_Text_Bind, "TextServer", "shaped_get_run_text", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Run_Text;

   Shaped_Get_Run_Range_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Shaped_Get_Run_Range_Bind, "TextServer", "shaped_get_run_range", 4069534484,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Shaped_Get_Run_Range;

   Shaped_Get_Run_Glyph_Range_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Glyph_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Vector2i is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Shaped_Get_Run_Glyph_Range_Bind, "TextServer", "shaped_get_run_glyph_range", 4069534484,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Shaped_Get_Run_Glyph_Range;

   Shaped_Get_Run_Font_Rid_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Font_Rid
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.RID is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shaped_Get_Run_Font_Rid_Bind, "TextServer", "shaped_get_run_font_rid", 1066463050,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Shaped_Get_Run_Font_Rid;

   Shaped_Get_Run_Font_Size_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Font_Size
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Get_Run_Font_Size_Bind, "TextServer", "shaped_get_run_font_size", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Shaped_Get_Run_Font_Size;

   Shaped_Get_Run_Language_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Language
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.GString is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shaped_Get_Run_Language_Bind, "TextServer", "shaped_get_run_language", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Run_Language;

   Shaped_Get_Run_Direction_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Direction
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.TextServer.Direction is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Get_Run_Direction_Bind, "TextServer", "shaped_get_run_direction", 2413896864,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address], Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Shaped_Get_Run_Direction;

   Shaped_Get_Run_Object_Bind : Runtime.Method_Cache;

   function Shaped_Get_Run_Object
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Index  : Long_Long_Integer) return Godot.Variant is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shaped_Get_Run_Object_Bind, "TextServer", "shaped_get_run_object", 4069510997,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Get_Run_Object;

   Shaped_Text_Substr_Bind : Runtime.Method_Cache;

   function Shaped_Text_Substr
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Start  : Long_Long_Integer;
      Length : Long_Long_Integer) return Godot.RID is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Length);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shaped_Text_Substr_Bind, "TextServer", "shaped_text_substr", 1937682086,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Start_Argument'Address,
         Length_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Substr;

   Shaped_Text_Get_Parent_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Parent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.RID is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shaped_Text_Get_Parent_Bind, "TextServer", "shaped_text_get_parent", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Parent;

   Shaped_Text_Fit_To_Width_Bind : Runtime.Method_Cache;

   function Shaped_Text_Fit_To_Width
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Width               : Long_Float;
      Justification_Flags : Godot.TextServer.JustificationFlag := Godot.TextServer.JustificationFlag (3))
     return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Width_Argument : aliased constant Long_Float := Width;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Fit_To_Width_Bind, "TextServer", "shaped_text_fit_to_width", 530670926,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Width_Argument'Address,
         Justification_Flags_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Fit_To_Width;

   Shaped_Text_Tab_Align_Bind : Runtime.Method_Cache;

   function Shaped_Text_Tab_Align
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Tab_Stops : Godot.PackedFloat32Array) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Tab_Align_Bind, "TextServer", "shaped_text_tab_align", 1283669550,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Tab_Stops.Value.Native'Address],
         Result'Address);
      return Result;
   end Shaped_Text_Tab_Align;

   Shaped_Text_Shape_Bind : Runtime.Method_Cache;

   function Shaped_Text_Shape (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Shape_Bind, "TextServer", "shaped_text_shape", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Shape;

   Shaped_Text_Is_Ready_Bind : Runtime.Method_Cache;

   function Shaped_Text_Is_Ready (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Is_Ready_Bind, "TextServer", "shaped_text_is_ready", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Is_Ready;

   Shaped_Text_Has_Visible_Chars_Bind : Runtime.Method_Cache;

   function Shaped_Text_Has_Visible_Chars (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Boolean is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Shaped_Text_Has_Visible_Chars_Bind, "TextServer", "shaped_text_has_visible_chars", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result /= 0;
   end Shaped_Text_Has_Visible_Chars;

   Shaped_Text_Get_Glyphs_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Glyphs (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Shaped_Text_Get_Glyphs_Bind, "TextServer", "shaped_text_get_glyphs", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Glyphs;

   Shaped_Text_Sort_Logical_Bind : Runtime.Method_Cache;

   function Shaped_Text_Sort_Logical (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Shaped_Text_Sort_Logical_Bind, "TextServer", "shaped_text_sort_logical", 2670461153,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Sort_Logical;

   Shaped_Text_Get_Glyph_Count_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Glyph_Count_Bind, "TextServer", "shaped_text_get_glyph_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Glyph_Count;

   Shaped_Text_Get_Range_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Range (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2i is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Shaped_Text_Get_Range_Bind, "TextServer", "shaped_text_get_range", 733700038,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Range;

   Shaped_Text_Get_Line_Breaks_Adv_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Line_Breaks_Adv
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Godot.PackedFloat32Array;
      Start       : Long_Long_Integer := 0;
      Once        : Boolean := True;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      Once_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Once);
      Break_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Break_Flags));
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Shaped_Text_Get_Line_Breaks_Adv_Bind, "TextServer", "shaped_text_get_line_breaks_adv", 2376991424,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Width.Value.Native'Address,
         Start_Argument'Address, Once_Argument'Address, Break_Flags_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Line_Breaks_Adv;

   Shaped_Text_Get_Line_Breaks_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Line_Breaks
     (Self        : Godot.TextServer.TextServer;
      Shaped      : Godot.RID;
      Width       : Long_Float;
      Start       : Long_Long_Integer := 0;
      Break_Flags : Godot.TextServer.LineBreakFlag := Godot.TextServer.LineBreakFlag (3))
     return Godot.PackedInt32Array is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Width_Argument : aliased constant Long_Float := Width;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      Break_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Break_Flags));
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Shaped_Text_Get_Line_Breaks_Bind, "TextServer", "shaped_text_get_line_breaks", 2651359741,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Width_Argument'Address,
         Start_Argument'Address, Break_Flags_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Line_Breaks;

   Shaped_Text_Get_Word_Breaks_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Word_Breaks
     (Self                : Godot.TextServer.TextServer;
      Shaped              : Godot.RID;
      Grapheme_Flags      : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (264);
      Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag := Godot.TextServer.GraphemeFlag (4))
     return Godot.PackedInt32Array is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Grapheme_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Grapheme_Flags));
      Skip_Grapheme_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Skip_Grapheme_Flags));
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Shaped_Text_Get_Word_Breaks_Bind, "TextServer", "shaped_text_get_word_breaks", 4099476853,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Grapheme_Flags_Argument'Address,
         Skip_Grapheme_Flags_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Word_Breaks;

   Shaped_Text_Get_Trim_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Trim_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Trim_Pos_Bind, "TextServer", "shaped_text_get_trim_pos", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Trim_Pos;

   Shaped_Text_Get_Ellipsis_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Ellipsis_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Ellipsis_Pos_Bind, "TextServer", "shaped_text_get_ellipsis_pos", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Ellipsis_Pos;

   Shaped_Text_Get_Ellipsis_Glyphs_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Ellipsis_Glyphs
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.GArray is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Shaped_Text_Get_Ellipsis_Glyphs_Bind, "TextServer", "shaped_text_get_ellipsis_glyphs", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Ellipsis_Glyphs;

   Shaped_Text_Get_Ellipsis_Glyph_Count_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Ellipsis_Glyph_Count
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Ellipsis_Glyph_Count_Bind, "TextServer", "shaped_text_get_ellipsis_glyph_count",
         2198884583, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Ellipsis_Glyph_Count;

   Shaped_Text_Overrun_Trim_To_Width_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Overrun_Trim_To_Width
     (Self               : Godot.TextServer.TextServer;
      Shaped             : Godot.RID;
      Width              : Long_Float := 0.0;
      Overrun_Trim_Flags : Godot.TextServer.TextOverrunFlag := Godot.TextServer.TextOverrunFlag (0)) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Width_Argument : aliased constant Long_Float := Width;
      Overrun_Trim_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Overrun_Trim_Flags));
   begin
      Runtime.Call (Shaped_Text_Overrun_Trim_To_Width_Bind, "TextServer", "shaped_text_overrun_trim_to_width",
         2723146520, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Width_Argument'Address,
         Overrun_Trim_Flags_Argument'Address], System.Null_Address);
   end Shaped_Text_Overrun_Trim_To_Width;

   Shaped_Text_Get_Objects_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Objects (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.GArray is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Shaped_Text_Get_Objects_Bind, "TextServer", "shaped_text_get_objects", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Objects;

   Shaped_Text_Get_Object_Rect_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Object_Rect
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Rect2 is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Shaped_Text_Get_Object_Rect_Bind, "TextServer", "shaped_text_get_object_rect", 447978354,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Object_Rect;

   Shaped_Text_Get_Object_Range_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Object_Range
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Godot.Vector2i is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Shaped_Text_Get_Object_Range_Bind, "TextServer", "shaped_text_get_object_range", 2524675647,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Object_Range;

   Shaped_Text_Get_Object_Glyph_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Object_Glyph
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Key    : Godot.Variant) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Object_Glyph_Bind, "TextServer", "shaped_text_get_object_glyph", 1260085030,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Key.Value.Native'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Get_Object_Glyph;

   Shaped_Text_Get_Size_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Size (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Godot.Vector2 is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Shaped_Text_Get_Size_Bind, "TextServer", "shaped_text_get_size", 2440833711,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Size;

   Shaped_Text_Get_Ascent_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Ascent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Get_Ascent_Bind, "TextServer", "shaped_text_get_ascent", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Ascent;

   Shaped_Text_Get_Descent_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Descent (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Get_Descent_Bind, "TextServer", "shaped_text_get_descent", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Descent;

   Shaped_Text_Get_Width_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Width (Self : Godot.TextServer.TextServer; Shaped : Godot.RID) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Get_Width_Bind, "TextServer", "shaped_text_get_width", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Width;

   Shaped_Text_Get_Underline_Position_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Underline_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Get_Underline_Position_Bind, "TextServer", "shaped_text_get_underline_position",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Underline_Position;

   Shaped_Text_Get_Underline_Thickness_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Underline_Thickness
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Long_Float is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Shaped_Text_Get_Underline_Thickness_Bind, "TextServer", "shaped_text_get_underline_thickness",
         866169185, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Underline_Thickness;

   Shaped_Text_Get_Carets_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Carets
     (Self     : Godot.TextServer.TextServer;
      Shaped   : Godot.RID;
      Position : Long_Long_Integer) return Godot.Dictionary is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Position_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Position);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Shaped_Text_Get_Carets_Bind, "TextServer", "shaped_text_get_carets", 1574219346,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Position_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Carets;

   Shaped_Text_Get_Selection_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Selection
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.PackedVector2Array is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Shaped_Text_Get_Selection_Bind, "TextServer", "shaped_text_get_selection", 3714187733,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Start_Argument'Address,
         End_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Selection;

   Shaped_Text_Hit_Test_Grapheme_Bind : Runtime.Method_Cache;

   function Shaped_Text_Hit_Test_Grapheme
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Coords_Argument : aliased constant Long_Float := Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Hit_Test_Grapheme_Bind, "TextServer", "shaped_text_hit_test_grapheme", 3149310417,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Coords_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Hit_Test_Grapheme;

   Shaped_Text_Hit_Test_Position_Bind : Runtime.Method_Cache;

   function Shaped_Text_Hit_Test_Position
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Coords : Long_Float) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Coords_Argument : aliased constant Long_Float := Coords;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Hit_Test_Position_Bind, "TextServer", "shaped_text_hit_test_position", 3149310417,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Coords_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Hit_Test_Position;

   Shaped_Text_Get_Grapheme_Bounds_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Grapheme_Bounds
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Godot.Vector2 is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Shaped_Text_Get_Grapheme_Bounds_Bind, "TextServer", "shaped_text_get_grapheme_bounds", 2546185844,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address], Result'Address);
      return Result;
   end Shaped_Text_Get_Grapheme_Bounds;

   Shaped_Text_Next_Grapheme_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Next_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Next_Grapheme_Pos_Bind, "TextServer", "shaped_text_next_grapheme_pos", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Next_Grapheme_Pos;

   Shaped_Text_Prev_Grapheme_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Prev_Grapheme_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Prev_Grapheme_Pos_Bind, "TextServer", "shaped_text_prev_grapheme_pos", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Prev_Grapheme_Pos;

   Shaped_Text_Get_Character_Breaks_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Character_Breaks
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID) return Godot.PackedInt32Array is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Shaped_Text_Get_Character_Breaks_Bind, "TextServer", "shaped_text_get_character_breaks",
         788230395, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shaped_Text_Get_Character_Breaks;

   Shaped_Text_Next_Character_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Next_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Next_Character_Pos_Bind, "TextServer", "shaped_text_next_character_pos", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Next_Character_Pos;

   Shaped_Text_Prev_Character_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Prev_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Prev_Character_Pos_Bind, "TextServer", "shaped_text_prev_character_pos", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Prev_Character_Pos;

   Shaped_Text_Closest_Character_Pos_Bind : Runtime.Method_Cache;

   function Shaped_Text_Closest_Character_Pos
     (Self   : Godot.TextServer.TextServer;
      Shaped : Godot.RID;
      Pos    : Long_Long_Integer) return Long_Long_Integer is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pos);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Closest_Character_Pos_Bind, "TextServer", "shaped_text_closest_character_pos",
         1120910005, Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Pos_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Shaped_Text_Closest_Character_Pos;

   Shaped_Text_Draw_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Draw
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Clip_L_Argument : aliased constant Long_Float := Clip_L;
      Clip_R_Argument : aliased constant Long_Float := Clip_R;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Shaped_Text_Draw_Bind, "TextServer", "shaped_text_draw", 1647687596,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Canvas_Argument'Address,
         Pos_Argument'Address, Clip_L_Argument'Address, Clip_R_Argument'Address, Color_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Shaped_Text_Draw;

   Shaped_Text_Draw_Outline_Bind : Runtime.Method_Cache;

   procedure Shaped_Text_Draw_Outline
     (Self         : Godot.TextServer.TextServer;
      Shaped       : Godot.RID;
      Canvas       : Godot.RID;
      Pos          : Godot.Vector2;
      Clip_L       : Long_Float := -1.0;
      Clip_R       : Long_Float := -1.0;
      Outline_Size : Long_Long_Integer := 1;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Clip_L_Argument : aliased constant Long_Float := Clip_L;
      Clip_R_Argument : aliased constant Long_Float := Clip_R;
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Shaped_Text_Draw_Outline_Bind, "TextServer", "shaped_text_draw_outline", 1217146601,
         Runtime.Not_Null (Godot.Handle (Self)), [Shaped_Argument'Address, Canvas_Argument'Address,
         Pos_Argument'Address, Clip_L_Argument'Address, Clip_R_Argument'Address, Outline_Size_Argument'Address,
         Color_Value_Argument'Address, Oversampling_Argument'Address], System.Null_Address);
   end Shaped_Text_Draw_Outline;

   Shaped_Text_Get_Dominant_Direction_In_Range_Bind : Runtime.Method_Cache;

   function Shaped_Text_Get_Dominant_Direction_In_Range
     (Self      : Godot.TextServer.TextServer;
      Shaped    : Godot.RID;
      Start     : Long_Long_Integer;
      End_Value : Long_Long_Integer) return Godot.TextServer.Direction is
      Shaped_Argument : aliased constant Godot.RID := Shaped;
      Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start);
      End_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Shaped_Text_Get_Dominant_Direction_In_Range_Bind, "TextServer",
         "shaped_text_get_dominant_direction_in_range", 3326907668, Runtime.Not_Null (Godot.Handle (Self)),
         [Shaped_Argument'Address, Start_Argument'Address, End_Value_Argument'Address], Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Shaped_Text_Get_Dominant_Direction_In_Range;

   Format_Number_Bind : Runtime.Method_Cache;

   function Format_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Format_Number_Bind, "TextServer", "format_number", 2664628024,
         Runtime.Not_Null (Godot.Handle (Self)), [Number.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Format_Number;

   Parse_Number_Bind : Runtime.Method_Cache;

   function Parse_Number
     (Self     : Godot.TextServer.TextServer;
      Number   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Parse_Number_Bind, "TextServer", "parse_number", 2664628024,
         Runtime.Not_Null (Godot.Handle (Self)), [Number.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Parse_Number;

   Percent_Sign_Bind : Runtime.Method_Cache;

   function Percent_Sign (Self : Godot.TextServer.TextServer; Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Percent_Sign_Bind, "TextServer", "percent_sign", 993269549,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Percent_Sign;

   String_Get_Word_Breaks_Bind : Runtime.Method_Cache;

   function String_Get_Word_Breaks
     (Self           : Godot.TextServer.TextServer;
      String         : Godot.GString;
      Language       : Godot.GString := "";
      Chars_Per_Line : Long_Long_Integer := 0) return Godot.PackedInt32Array is
      Chars_Per_Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Chars_Per_Line);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (String_Get_Word_Breaks_Bind, "TextServer", "string_get_word_breaks", 581857818,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Language.Value.Native'Address,
         Chars_Per_Line_Argument'Address], Result.Value.Native'Address);
      return Result;
   end String_Get_Word_Breaks;

   String_Get_Character_Breaks_Bind : Runtime.Method_Cache;

   function String_Get_Character_Breaks
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (String_Get_Character_Breaks_Bind, "TextServer", "string_get_character_breaks", 2333794773,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end String_Get_Character_Breaks;

   Is_Confusable_Bind : Runtime.Method_Cache;

   function Is_Confusable
     (Self   : Godot.TextServer.TextServer;
      String : Godot.GString;
      Dict   : Godot.PackedStringArray) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Is_Confusable_Bind, "TextServer", "is_confusable", 1433197768,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Dict.Value.Native'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Is_Confusable;

   Spoof_Check_Bind : Runtime.Method_Cache;

   function Spoof_Check (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Spoof_Check_Bind, "TextServer", "spoof_check", 3927539163, Runtime.Not_Null (Godot.Handle (Self)),
         [String.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Spoof_Check;

   Strip_Diacritics_Bind : Runtime.Method_Cache;

   function Strip_Diacritics (Self : Godot.TextServer.TextServer; String : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Strip_Diacritics_Bind, "TextServer", "strip_diacritics", 3135753539,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Strip_Diacritics;

   Is_Valid_Identifier_Bind : Runtime.Method_Cache;

   function Is_Valid_Identifier (Self : Godot.TextServer.TextServer; String : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Identifier_Bind, "TextServer", "is_valid_identifier", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Valid_Identifier;

   Is_Valid_Letter_Bind : Runtime.Method_Cache;

   function Is_Valid_Letter (Self : Godot.TextServer.TextServer; Unicode : Interfaces.Unsigned_64) return Boolean is
      Unicode_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Unicode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Valid_Letter_Bind, "TextServer", "is_valid_letter", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Unicode_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Valid_Letter;

   String_To_Upper_Bind : Runtime.Method_Cache;

   function String_To_Upper
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (String_To_Upper_Bind, "TextServer", "string_to_upper", 2664628024,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end String_To_Upper;

   String_To_Lower_Bind : Runtime.Method_Cache;

   function String_To_Lower
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (String_To_Lower_Bind, "TextServer", "string_to_lower", 2664628024,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end String_To_Lower;

   String_To_Title_Bind : Runtime.Method_Cache;

   function String_To_Title
     (Self     : Godot.TextServer.TextServer;
      String   : Godot.GString;
      Language : Godot.GString := "") return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (String_To_Title_Bind, "TextServer", "string_to_title", 2664628024,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Language.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end String_To_Title;

   Parse_Structured_Text_Bind : Runtime.Method_Cache;

   function Parse_Structured_Text
     (Self        : Godot.TextServer.TextServer;
      Parser_Type : Godot.TextServer.StructuredTextParser;
      Args        : Godot.GArray;
      Text        : Godot.GString) return Godot.GArray is
      Parser_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser_Type);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Parse_Structured_Text_Bind, "TextServer", "parse_structured_text", 3310685015,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Type_Argument'Address, Args.Value.Native'Address,
         Text.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Parse_Structured_Text;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TextServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("TextServer", Godot.TextServer.TextServer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TextServer;
