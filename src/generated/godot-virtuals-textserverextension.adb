--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.TextServerExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Has_Feature (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Feature_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.TextServer.Feature'Enum_Val (Feature_Value_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has_Feature;

   procedure Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Name;

   procedure Get_Short_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Short_Name;

   procedure Get_Features (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Get_Features;

   procedure Free_Rid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Rid_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Rid_Value_Value);
   end Free_Rid;

   procedure Has (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Rid_Value_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Rid_Value_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Has;

   procedure Load_Support_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Load_Support_Data;

   procedure Get_Support_Data_Filename (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Support_Data_Filename;

   procedure Get_Support_Data_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Support_Data_Info;

   procedure Save_Support_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Save_Support_Data;

   procedure Get_Support_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Support_Data;

   procedure Is_Locale_Using_Support_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Locale_Using_Support_Data;

   procedure Is_Locale_Right_To_Left (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Locale_Right_To_Left;

   procedure Name_To_Tag (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Name_To_Tag;

   procedure Tag_To_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Tag_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Long_Long_Integer (Tag_Value)));
   end Tag_To_Name;

   procedure Create_Font (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self);
      begin
         Stored := Value;
      end;
   end Create_Font;

   procedure Create_Font_Linked_Variation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Font_Rid_Value);
      begin
         Stored := Value;
      end;
   end Create_Font_Linked_Variation;

   procedure Font_Set_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.PackedByteArray_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Data;

   procedure Font_Set_Data_Ptr (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Data_Ptr_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Data_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Data_Ptr_Value, Long_Long_Integer (Data_Size_Value));
   end Font_Set_Data_Ptr;

   procedure Font_Validate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Validate;

   procedure Font_Set_Face_Index (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Face_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Face_Index_Value));
   end Font_Set_Face_Index;

   procedure Font_Get_Face_Index (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Face_Index;

   procedure Font_Get_Face_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Face_Count;

   procedure Font_Set_Style (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Style_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.FontStyle (Runtime.To_Unsigned_64 (Style_Value)));
   end Font_Set_Style;

   procedure Font_Get_Style (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.FontStyle := Callback (Self, Font_Rid_Value);
      begin
         Stored := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Value));
      end;
   end Font_Get_Style;

   procedure Font_Set_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Name;

   procedure Font_Get_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Name;

   procedure Font_Get_Ot_Name_Strings (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Ot_Name_Strings;

   procedure Font_Set_Style_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Style_Name;

   procedure Font_Get_Style_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Style_Name;

   procedure Font_Set_Weight (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Weight_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Weight_Value));
   end Font_Set_Weight;

   procedure Font_Get_Weight (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Weight;

   procedure Font_Set_Stretch (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Stretch_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Stretch_Value));
   end Font_Set_Stretch;

   procedure Font_Get_Stretch (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Stretch;

   procedure Font_Set_Antialiasing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Antialiasing_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.FontAntialiasing'Enum_Val (Antialiasing_Value));
   end Font_Set_Antialiasing;

   procedure Font_Get_Antialiasing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.FontAntialiasing := Callback (Self, Font_Rid_Value);
      begin
         Stored := Godot.TextServer.FontAntialiasing'Enum_Rep (Value);
      end;
   end Font_Get_Antialiasing;

   procedure Font_Set_Disable_Embedded_Bitmaps (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Disable_Embedded_Bitmaps_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Disable_Embedded_Bitmaps_Value /= 0);
   end Font_Set_Disable_Embedded_Bitmaps;

   procedure Font_Get_Disable_Embedded_Bitmaps (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Get_Disable_Embedded_Bitmaps;

   procedure Font_Set_Generate_Mipmaps (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Generate_Mipmaps_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Generate_Mipmaps_Value /= 0);
   end Font_Set_Generate_Mipmaps;

   procedure Font_Get_Generate_Mipmaps (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Get_Generate_Mipmaps;

   procedure Font_Set_Multichannel_Signed_Distance_Field (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Msdf_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Msdf_Value /= 0);
   end Font_Set_Multichannel_Signed_Distance_Field;

   procedure Font_Is_Multichannel_Signed_Distance_Field (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Multichannel_Signed_Distance_Field;

   procedure Font_Set_Msdf_Pixel_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Msdf_Pixel_Range_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Msdf_Pixel_Range_Value));
   end Font_Set_Msdf_Pixel_Range;

   procedure Font_Get_Msdf_Pixel_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Msdf_Pixel_Range;

   procedure Font_Set_Msdf_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Msdf_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Msdf_Size_Value));
   end Font_Set_Msdf_Size;

   procedure Font_Get_Msdf_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Msdf_Size;

   procedure Font_Set_Fixed_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Fixed_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Fixed_Size_Value));
   end Font_Set_Fixed_Size;

   procedure Font_Get_Fixed_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Fixed_Size;

   procedure Font_Set_Fixed_Size_Scale_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Fixed_Size_Scale_Mode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.FixedSizeScaleMode'Enum_Val (Fixed_Size_Scale_Mode_Value));
   end Font_Set_Fixed_Size_Scale_Mode;

   procedure Font_Get_Fixed_Size_Scale_Mode (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.FixedSizeScaleMode := Callback (Self, Font_Rid_Value);
      begin
         Stored := Godot.TextServer.FixedSizeScaleMode'Enum_Rep (Value);
      end;
   end Font_Get_Fixed_Size_Scale_Mode;

   procedure Font_Set_Allow_System_Fallback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Allow_System_Fallback_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Allow_System_Fallback_Value /= 0);
   end Font_Set_Allow_System_Fallback;

   procedure Font_Is_Allow_System_Fallback (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Allow_System_Fallback;

   procedure Font_Clear_System_Fallback_Cache (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Font_Clear_System_Fallback_Cache;

   procedure Font_Set_Force_Autohinter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Force_Autohinter_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Force_Autohinter_Value /= 0);
   end Font_Set_Force_Autohinter;

   procedure Font_Is_Force_Autohinter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Force_Autohinter;

   procedure Font_Set_Modulate_Color_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Modulate_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Modulate_Value /= 0);
   end Font_Set_Modulate_Color_Glyphs;

   procedure Font_Is_Modulate_Color_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Modulate_Color_Glyphs;

   procedure Font_Get_Palette_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Palette_Count;

   procedure Font_Get_Palette_Name (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Long_Long_Integer (Index_Value)));
   end Font_Get_Palette_Name;

   procedure Font_Get_Palette_Colors (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Long_Long_Integer (Index_Value)));
   end Font_Get_Palette_Colors;

   procedure Font_Set_Palette_Custom_Colors (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.PackedColorArray_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Palette_Custom_Colors;

   procedure Font_Get_Palette_Custom_Colors (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Palette_Custom_Colors;

   procedure Font_Get_Used_Palette (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Used_Palette;

   procedure Font_Set_Used_Palette (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Index_Value));
   end Font_Set_Used_Palette;

   procedure Font_Set_Hinting (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Hinting_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.Hinting'Enum_Val (Hinting_Value_Value));
   end Font_Set_Hinting;

   procedure Font_Get_Hinting (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.Hinting := Callback (Self, Font_Rid_Value);
      begin
         Stored := Godot.TextServer.Hinting'Enum_Rep (Value);
      end;
   end Font_Get_Hinting;

   procedure Font_Set_Subpixel_Positioning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Subpixel_Positioning_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.SubpixelPositioning'Enum_Val (Subpixel_Positioning_Value));
   end Font_Set_Subpixel_Positioning;

   procedure Font_Get_Subpixel_Positioning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.SubpixelPositioning := Callback (Self, Font_Rid_Value);
      begin
         Stored := Godot.TextServer.SubpixelPositioning'Enum_Rep (Value);
      end;
   end Font_Get_Subpixel_Positioning;

   procedure Font_Set_Keep_Rounding_Remainders (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Keep_Rounding_Remainders_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Keep_Rounding_Remainders_Value /= 0);
   end Font_Set_Keep_Rounding_Remainders;

   procedure Font_Get_Keep_Rounding_Remainders (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Get_Keep_Rounding_Remainders;

   procedure Font_Set_Embolden (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Strength_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Strength_Value);
   end Font_Set_Embolden;

   procedure Font_Get_Embolden (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value);
      begin
         Stored := Value;
      end;
   end Font_Get_Embolden;

   procedure Font_Set_Spacing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Spacing_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.TextServer.SpacingType'Enum_Val (Spacing_Value),
        Long_Long_Integer (Value_Value));
   end Font_Set_Spacing;

   procedure Font_Get_Spacing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Spacing_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value,
           Godot.TextServer.SpacingType'Enum_Val (Spacing_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Spacing;

   procedure Font_Set_Baseline_Offset (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Baseline_Offset_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Baseline_Offset_Value);
   end Font_Set_Baseline_Offset;

   procedure Font_Get_Baseline_Offset (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value);
      begin
         Stored := Value;
      end;
   end Font_Get_Baseline_Offset;

   procedure Font_Set_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Transform_Value : Godot.Transform2D with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Transform_Value);
   end Font_Set_Transform;

   procedure Font_Get_Transform (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Transform2D with Import, Address => Result;
         Value  : constant Godot.Transform2D := Callback (Self, Font_Rid_Value);
      begin
         Stored := Value;
      end;
   end Font_Get_Transform;

   procedure Font_Set_Variation_Coordinates (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.Dictionary_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Variation_Coordinates;

   procedure Font_Get_Variation_Coordinates (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Variation_Coordinates;

   procedure Font_Set_Oversampling (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Oversampling_Value);
   end Font_Set_Oversampling;

   procedure Font_Get_Oversampling (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value);
      begin
         Stored := Value;
      end;
   end Font_Get_Oversampling;

   procedure Font_Get_Size_Cache_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Size_Cache_List;

   procedure Font_Clear_Size_Cache (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value);
   end Font_Clear_Size_Cache;

   procedure Font_Remove_Size_Cache (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value);
   end Font_Remove_Size_Cache;

   procedure Font_Get_Size_Cache_Info (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Size_Cache_Info;

   procedure Font_Set_Ascent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Ascent_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Ascent_Value);
   end Font_Set_Ascent;

   procedure Font_Get_Ascent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Ascent;

   procedure Font_Set_Descent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Descent_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Descent_Value);
   end Font_Set_Descent;

   procedure Font_Get_Descent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Descent;

   procedure Font_Set_Underline_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Underline_Position_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Underline_Position_Value);
   end Font_Set_Underline_Position;

   procedure Font_Get_Underline_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Underline_Position;

   procedure Font_Set_Underline_Thickness (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Underline_Thickness_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Underline_Thickness_Value);
   end Font_Set_Underline_Thickness;

   procedure Font_Get_Underline_Thickness (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Underline_Thickness;

   procedure Font_Set_Scale (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Scale_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Scale_Value);
   end Font_Set_Scale;

   procedure Font_Get_Scale (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Scale;

   procedure Font_Get_Texture_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value, Size_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Texture_Count;

   procedure Font_Clear_Textures (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value);
   end Font_Clear_Textures;

   procedure Font_Remove_Texture (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Texture_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Texture_Index_Value));
   end Font_Remove_Texture;

   procedure Font_Set_Texture_Image (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Texture_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Image_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Texture_Index_Value),
        Godot.Image.Image'Class (Runtime.Wrap (Image_Value_Value, Godot.Image.Image'Tag, Counted => True,
        Owned => False)));
   end Font_Set_Texture_Image;

   procedure Font_Get_Texture_Image (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Texture_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Image.Image'Class := Callback (Self, Font_Rid_Value, Size_Value,
           Long_Long_Integer (Texture_Index_Value));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Font_Get_Texture_Image;

   procedure Font_Set_Texture_Offsets (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Texture_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Texture_Index_Value),
        Godot.PackedInt32Array_At (Registry.Argument (Arguments, 4)));
   end Font_Set_Texture_Offsets;

   procedure Font_Get_Texture_Offsets (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Texture_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Texture_Index_Value)));
   end Font_Get_Texture_Offsets;

   procedure Font_Get_Glyph_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Size_Value));
   end Font_Get_Glyph_List;

   procedure Font_Clear_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value);
   end Font_Clear_Glyphs;

   procedure Font_Remove_Glyph (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value));
   end Font_Remove_Glyph;

   procedure Font_Get_Glyph_Advance (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value),
           Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Advance;

   procedure Font_Set_Glyph_Advance (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Advance_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Long_Long_Integer (Glyph_Value), Advance_Value);
   end Font_Set_Glyph_Advance;

   procedure Font_Get_Glyph_Offset (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Font_Rid_Value, Size_Value,
           Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Offset;

   procedure Font_Set_Glyph_Offset (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Offset_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value), Offset_Value);
   end Font_Set_Glyph_Offset;

   procedure Font_Get_Glyph_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Font_Rid_Value, Size_Value,
           Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Size;

   procedure Font_Set_Glyph_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Gl_Size_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value), Gl_Size_Value);
   end Font_Set_Glyph_Size;

   procedure Font_Get_Glyph_Uv_Rect (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Rect2 with Import, Address => Result;
         Value  : constant Godot.Rect2 := Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Uv_Rect;

   procedure Font_Set_Glyph_Uv_Rect (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Uv_Rect_Value : Godot.Rect2 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value), Uv_Rect_Value);
   end Font_Set_Glyph_Uv_Rect;

   procedure Font_Get_Glyph_Texture_Idx (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value, Size_Value,
           Long_Long_Integer (Glyph_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Glyph_Texture_Idx;

   procedure Font_Set_Glyph_Texture_Idx (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Texture_Idx_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value),
        Long_Long_Integer (Texture_Idx_Value));
   end Font_Set_Glyph_Texture_Idx;

   procedure Font_Get_Glyph_Texture_Rid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Texture_Rid;

   procedure Font_Get_Glyph_Texture_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Font_Rid_Value, Size_Value,
           Long_Long_Integer (Glyph_Value));
      begin
         Stored := Value;
      end;
   end Font_Get_Glyph_Texture_Size;

   procedure Font_Get_Glyph_Contours (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value),
        Long_Long_Integer (Index_Value)));
   end Font_Get_Glyph_Contours;

   procedure Font_Get_Kerning_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value)));
   end Font_Get_Kerning_List;

   procedure Font_Clear_Kerning_Map (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value));
   end Font_Clear_Kerning_Map;

   procedure Font_Remove_Kerning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Pair_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Glyph_Pair_Value);
   end Font_Remove_Kerning;

   procedure Font_Set_Kerning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Pair_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 3);
      Kerning_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value), Glyph_Pair_Value, Kerning_Value);
   end Font_Set_Kerning;

   procedure Font_Get_Kerning (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Pair_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value),
           Glyph_Pair_Value);
      begin
         Stored := Value;
      end;
   end Font_Get_Kerning;

   procedure Font_Get_Glyph_Index (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Char_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Variation_Selector_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value),
           Long_Long_Integer (Char_Value), Long_Long_Integer (Variation_Selector_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Glyph_Index;

   procedure Font_Get_Char_From_Glyph_Index (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Glyph_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Font_Rid_Value, Long_Long_Integer (Size_Value),
           Long_Long_Integer (Glyph_Index_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Font_Get_Char_From_Glyph_Index;

   procedure Font_Has_Char (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Char_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value, Long_Long_Integer (Char_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Has_Char;

   procedure Font_Get_Supported_Chars (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Supported_Chars;

   procedure Font_Get_Supported_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Supported_Glyphs;

   procedure Font_Render_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      End_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Start_Value), Long_Long_Integer (End_Value_Value));
   end Font_Render_Range;

   procedure Font_Render_Glyph (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2i with Import, Address => Registry.Argument (Arguments, 2);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Size_Value, Long_Long_Integer (Index_Value));
   end Font_Render_Glyph;

   procedure Font_Draw_Glyph (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Canvas_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 4);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 6);
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Canvas_Value, Long_Long_Integer (Size_Value), Pos_Value,
        Long_Long_Integer (Index_Value), Color_Value_Value, Float (Oversampling_Value));
   end Font_Draw_Glyph;

   procedure Font_Draw_Glyph_Outline (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Canvas_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Outline_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 5);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 6);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 7);
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 8);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Canvas_Value, Long_Long_Integer (Size_Value),
        Long_Long_Integer (Outline_Size_Value), Pos_Value, Long_Long_Integer (Index_Value), Color_Value_Value,
        Float (Oversampling_Value));
   end Font_Draw_Glyph_Outline;

   procedure Font_Is_Language_Supported (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Language_Supported;

   procedure Font_Set_Language_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Supported_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)), Supported_Value /= 0);
   end Font_Set_Language_Support_Override;

   procedure Font_Get_Language_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Get_Language_Support_Override;

   procedure Font_Remove_Language_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Font_Remove_Language_Support_Override;

   procedure Font_Get_Language_Support_Overrides (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Language_Support_Overrides;

   procedure Font_Is_Script_Supported (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Is_Script_Supported;

   procedure Font_Set_Script_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Supported_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)), Supported_Value /= 0);
   end Font_Set_Script_Support_Override;

   procedure Font_Get_Script_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Font_Get_Script_Support_Override;

   procedure Font_Remove_Script_Support_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Font_Remove_Script_Support_Override;

   procedure Font_Get_Script_Support_Overrides (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Script_Support_Overrides;

   procedure Font_Set_Opentype_Feature_Overrides (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Font_Rid_Value, Godot.Dictionary_At (Registry.Argument (Arguments, 2)));
   end Font_Set_Opentype_Feature_Overrides;

   procedure Font_Get_Opentype_Feature_Overrides (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Get_Opentype_Feature_Overrides;

   procedure Font_Supported_Feature_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Supported_Feature_List;

   procedure Font_Supported_Variation_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Font_Rid_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Font_Rid_Value));
   end Font_Supported_Variation_List;

   procedure Font_Get_Global_Oversampling (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self);
      begin
         Stored := Value;
      end;
   end Font_Get_Global_Oversampling;

   procedure Font_Set_Global_Oversampling (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Oversampling_Value);
   end Font_Set_Global_Oversampling;

   procedure Reference_Oversampling_Level (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Oversampling_Value);
   end Reference_Oversampling_Level;

   procedure Unreference_Oversampling_Level (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Oversampling_Value);
   end Unreference_Oversampling_Level;

   procedure Get_Hex_Code_Box_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Long_Long_Integer (Size_Value),
           Long_Long_Integer (Index_Value));
      begin
         Stored := Value;
      end;
   end Get_Hex_Code_Box_Size;

   procedure Draw_Hex_Code_Box (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Canvas_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Canvas_Value, Long_Long_Integer (Size_Value), Pos_Value, Long_Long_Integer (Index_Value),
        Color_Value_Value);
   end Draw_Hex_Code_Box;

   procedure Create_Shaped_Text (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Direction_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
      Orientation_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Godot.TextServer.Direction'Enum_Val (Direction_Value_Value),
           Godot.TextServer.Orientation'Enum_Val (Orientation_Value_Value));
      begin
         Stored := Value;
      end;
   end Create_Shaped_Text;

   procedure Shaped_Text_Clear (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value);
   end Shaped_Text_Clear;

   procedure Shaped_Text_Duplicate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Duplicate;

   procedure Shaped_Text_Set_Direction (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Direction_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Godot.TextServer.Direction'Enum_Val (Direction_Value_Value));
   end Shaped_Text_Set_Direction;

   procedure Shaped_Text_Get_Direction (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.Direction := Callback (Self, Shaped_Value);
      begin
         Stored := Godot.TextServer.Direction'Enum_Rep (Value);
      end;
   end Shaped_Text_Get_Direction;

   procedure Shaped_Text_Get_Inferred_Direction (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.Direction := Callback (Self, Shaped_Value);
      begin
         Stored := Godot.TextServer.Direction'Enum_Rep (Value);
      end;
   end Shaped_Text_Get_Inferred_Direction;

   procedure Shaped_Text_Set_Bidi_Override (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Godot.GArray_At (Registry.Argument (Arguments, 2)));
   end Shaped_Text_Set_Bidi_Override;

   procedure Shaped_Text_Set_Custom_Punctuation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Godot.GString_At (Registry.Argument (Arguments, 2)));
   end Shaped_Text_Set_Custom_Punctuation;

   procedure Shaped_Text_Get_Custom_Punctuation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value));
   end Shaped_Text_Get_Custom_Punctuation;

   procedure Shaped_Text_Set_Custom_Ellipsis (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Char_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Long_Long_Integer (Char_Value));
   end Shaped_Text_Set_Custom_Ellipsis;

   procedure Shaped_Text_Get_Custom_Ellipsis (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Custom_Ellipsis;

   procedure Shaped_Text_Set_Orientation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Orientation_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Godot.TextServer.Orientation'Enum_Val (Orientation_Value_Value));
   end Shaped_Text_Set_Orientation;

   procedure Shaped_Text_Get_Orientation (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.Orientation := Callback (Self, Shaped_Value);
      begin
         Stored := Godot.TextServer.Orientation'Enum_Rep (Value);
      end;
   end Shaped_Text_Get_Orientation;

   procedure Shaped_Text_Set_Preserve_Invalid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Enabled_Value /= 0);
   end Shaped_Text_Set_Preserve_Invalid;

   procedure Shaped_Text_Get_Preserve_Invalid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Get_Preserve_Invalid;

   procedure Shaped_Text_Set_Preserve_Control (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Enabled_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Enabled_Value /= 0);
   end Shaped_Text_Set_Preserve_Control;

   procedure Shaped_Text_Get_Preserve_Control (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Get_Preserve_Control;

   procedure Shaped_Text_Set_Spacing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Spacing_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Godot.TextServer.SpacingType'Enum_Val (Spacing_Value),
        Long_Long_Integer (Value_Value));
   end Shaped_Text_Set_Spacing;

   procedure Shaped_Text_Get_Spacing (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Spacing_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value,
           Godot.TextServer.SpacingType'Enum_Val (Spacing_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Spacing;

   procedure Shaped_Text_Add_String (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value, Godot.GString_At (Registry.Argument (Arguments,
           2)), Godot.GArray_At (Registry.Argument (Arguments, 3)), Long_Long_Integer (Size_Value),
           Godot.Dictionary_At (Registry.Argument (Arguments, 5)), Godot.GString_At (Registry.Argument (Arguments, 6)),
           Godot.Variant_At (Registry.Argument (Arguments, 7)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Add_String;

   procedure Shaped_Text_Add_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Inline_Align_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Length_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
      Baseline_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value, Godot.Variant_At (Registry.Argument (Arguments,
           2)), Size_Value, Godot.Global_Scope.InlineAlignment'Enum_Val (Inline_Align_Value),
           Long_Long_Integer (Length_Value), Baseline_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Add_Object;

   procedure Shaped_Text_Resize_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Size_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Inline_Align_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Baseline_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value, Godot.Variant_At (Registry.Argument (Arguments,
           2)), Size_Value, Godot.Global_Scope.InlineAlignment'Enum_Val (Inline_Align_Value), Baseline_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Resize_Object;

   procedure Shaped_Text_Has_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value, Godot.Variant_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Has_Object;

   procedure Shaped_Get_Text (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value));
   end Shaped_Get_Text;

   procedure Shaped_Get_Span_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Get_Span_Count;

   procedure Shaped_Get_Span_Meta (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Span_Meta;

   procedure Shaped_Get_Span_Embedded_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Span_Embedded_Object;

   procedure Shaped_Get_Span_Text (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Span_Text;

   procedure Shaped_Get_Span_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Span_Object;

   procedure Shaped_Set_Span_Update_Font (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value), Godot.GArray_At (Registry.Argument (Arguments,
        3)), Long_Long_Integer (Size_Value), Godot.Dictionary_At (Registry.Argument (Arguments, 5)));
   end Shaped_Set_Span_Update_Font;

   procedure Shaped_Get_Run_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Get_Run_Count;

   procedure Shaped_Get_Run_Text (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Run_Text;

   procedure Shaped_Get_Run_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2i with Import, Address => Result;
         Value  : constant Godot.Vector2i := Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value));
      begin
         Stored := Value;
      end;
   end Shaped_Get_Run_Range;

   procedure Shaped_Get_Run_Glyph_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2i with Import, Address => Result;
         Value  : constant Godot.Vector2i := Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value));
      begin
         Stored := Value;
      end;
   end Shaped_Get_Run_Glyph_Range;

   procedure Shaped_Get_Run_Font_Rid (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value));
      begin
         Stored := Value;
      end;
   end Shaped_Get_Run_Font_Rid;

   procedure Shaped_Get_Run_Font_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Get_Run_Font_Size;

   procedure Shaped_Get_Run_Language (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Run_Language;

   procedure Shaped_Get_Run_Direction (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.TextServer.Direction := Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value));
      begin
         Stored := Godot.TextServer.Direction'Enum_Rep (Value);
      end;
   end Shaped_Get_Run_Direction;

   procedure Shaped_Get_Run_Object (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Index_Value)));
   end Shaped_Get_Run_Object;

   procedure Shaped_Text_Substr (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Length_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Shaped_Value, Long_Long_Integer (Start_Value),
           Long_Long_Integer (Length_Value));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Substr;

   procedure Shaped_Text_Get_Parent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.RID with Import, Address => Result;
         Value  : constant Godot.RID := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Parent;

   procedure Shaped_Text_Fit_To_Width (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Width_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Justification_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value, Width_Value,
           Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Justification_Flags_Value)));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Fit_To_Width;

   procedure Shaped_Text_Tab_Align (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value,
           Godot.PackedFloat32Array_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Tab_Align;

   procedure Shaped_Text_Shape (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Shape;

   procedure Shaped_Text_Update_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Update_Breaks;

   procedure Shaped_Text_Update_Justification_Ops (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Update_Justification_Ops;

   procedure Shaped_Text_Is_Ready (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Shaped_Value);
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Shaped_Text_Is_Ready;

   procedure Shaped_Text_Get_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant System.Address := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Glyphs;

   procedure Shaped_Text_Sort_Logical (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant System.Address := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Sort_Logical;

   procedure Shaped_Text_Get_Glyph_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Glyph_Count;

   procedure Shaped_Text_Get_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2i with Import, Address => Result;
         Value  : constant Godot.Vector2i := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Range;

   procedure Shaped_Text_Get_Line_Breaks_Adv (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Once_Value : Interfaces.Unsigned_8 with Import, Address => Registry.Argument (Arguments, 4);
      Break_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Godot.PackedFloat32Array_At (Registry.Argument (Arguments,
        2)), Long_Long_Integer (Start_Value), Once_Value /= 0,
        Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Break_Flags_Value))));
   end Shaped_Text_Get_Line_Breaks_Adv;

   procedure Shaped_Text_Get_Line_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Width_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
      Break_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Width_Value, Long_Long_Integer (Start_Value),
        Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Break_Flags_Value))));
   end Shaped_Text_Get_Line_Breaks;

   procedure Shaped_Text_Get_Word_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Grapheme_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      Skip_Grapheme_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value,
        Godot.TextServer.GraphemeFlag (Runtime.To_Unsigned_64 (Grapheme_Flags_Value)),
        Godot.TextServer.GraphemeFlag (Runtime.To_Unsigned_64 (Skip_Grapheme_Flags_Value))));
   end Shaped_Text_Get_Word_Breaks;

   procedure Shaped_Text_Get_Trim_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Trim_Pos;

   procedure Shaped_Text_Get_Ellipsis_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Ellipsis_Pos;

   procedure Shaped_Text_Get_Ellipsis_Glyph_Count (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Ellipsis_Glyph_Count;

   procedure Shaped_Text_Get_Ellipsis_Glyphs (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant System.Address := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Ellipsis_Glyphs;

   procedure Shaped_Text_Overrun_Trim_To_Width (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Width_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
      Trim_Flags_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Width_Value,
        Godot.TextServer.TextOverrunFlag (Runtime.To_Unsigned_64 (Trim_Flags_Value)));
   end Shaped_Text_Overrun_Trim_To_Width;

   procedure Shaped_Text_Get_Objects (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value));
   end Shaped_Text_Get_Objects;

   procedure Shaped_Text_Get_Object_Rect (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Rect2 with Import, Address => Result;
         Value  : constant Godot.Rect2 := Callback (Self, Shaped_Value, Godot.Variant_At (Registry.Argument (Arguments,
           2)));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Object_Rect;

   procedure Shaped_Text_Get_Object_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2i with Import, Address => Result;
         Value  : constant Godot.Vector2i := Callback (Self, Shaped_Value,
           Godot.Variant_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Object_Range;

   procedure Shaped_Text_Get_Object_Glyph (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value,
           Godot.Variant_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Object_Glyph;

   procedure Shaped_Text_Get_Size (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Size;

   procedure Shaped_Text_Get_Ascent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Ascent;

   procedure Shaped_Text_Get_Descent (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Descent;

   procedure Shaped_Text_Get_Width (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Width;

   procedure Shaped_Text_Get_Underline_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Underline_Position;

   procedure Shaped_Text_Get_Underline_Thickness (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Long_Float with Import, Address => Result;
         Value  : constant Long_Float := Callback (Self, Shaped_Value);
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Underline_Thickness;

   procedure Shaped_Text_Get_Dominant_Direction_In_Range (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      End_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Start_Value),
           Long_Long_Integer (End_Value_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Get_Dominant_Direction_In_Range;

   procedure Shaped_Text_Get_Carets (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Position_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      R_Caret_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Long_Long_Integer (Position_Value), R_Caret_Value);
   end Shaped_Text_Get_Carets;

   procedure Shaped_Text_Get_Selection (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Start_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
      End_Value_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value, Long_Long_Integer (Start_Value),
        Long_Long_Integer (End_Value_Value)));
   end Shaped_Text_Get_Selection;

   procedure Shaped_Text_Hit_Test_Grapheme (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Coord_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Coord_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Hit_Test_Grapheme;

   procedure Shaped_Text_Hit_Test_Position (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Coord_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Coord_Value);
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Hit_Test_Position;

   procedure Shaped_Text_Draw (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Canvas_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Clip_L_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Clip_R_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 6);
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 7);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Canvas_Value, Pos_Value, Clip_L_Value, Clip_R_Value, Color_Value_Value,
        Float (Oversampling_Value));
   end Shaped_Text_Draw;

   procedure Shaped_Text_Draw_Outline (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Canvas_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 2);
      Pos_Value : Godot.Vector2 with Import, Address => Registry.Argument (Arguments, 3);
      Clip_L_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 4);
      Clip_R_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
      Outline_Size_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 6);
      Color_Value_Value : Godot.Color with Import, Address => Registry.Argument (Arguments, 7);
      Oversampling_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 8);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Shaped_Value, Canvas_Value, Pos_Value, Clip_L_Value, Clip_R_Value,
        Long_Long_Integer (Outline_Size_Value), Color_Value_Value, Float (Oversampling_Value));
   end Shaped_Text_Draw_Outline;

   procedure Shaped_Text_Get_Grapheme_Bounds (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Godot.Vector2 with Import, Address => Result;
         Value  : constant Godot.Vector2 := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Value;
      end;
   end Shaped_Text_Get_Grapheme_Bounds;

   procedure Shaped_Text_Next_Grapheme_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Next_Grapheme_Pos;

   procedure Shaped_Text_Prev_Grapheme_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Prev_Grapheme_Pos;

   procedure Shaped_Text_Get_Character_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Shaped_Value));
   end Shaped_Text_Get_Character_Breaks;

   procedure Shaped_Text_Next_Character_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Next_Character_Pos;

   procedure Shaped_Text_Prev_Character_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Prev_Character_Pos;

   procedure Shaped_Text_Closest_Character_Pos (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Shaped_Value : Godot.RID with Import, Address => Registry.Argument (Arguments, 1);
      Pos_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Shaped_Value, Long_Long_Integer (Pos_Value));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Shaped_Text_Closest_Character_Pos;

   procedure Format_Number (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end Format_Number;

   procedure Parse_Number (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end Parse_Number;

   procedure Percent_Sign (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1))));
   end Percent_Sign;

   procedure Strip_Diacritics (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1))));
   end Strip_Diacritics;

   procedure Is_Valid_Identifier (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Valid_Identifier;

   procedure Is_Valid_Letter (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Unicode_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Runtime.To_Unsigned_64 (Unicode_Value));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Is_Valid_Letter;

   procedure String_Get_Word_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Chars_Per_Line_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2)), Long_Long_Integer (Chars_Per_Line_Value)));
   end String_Get_Word_Breaks;

   procedure String_Get_Character_Breaks (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end String_Get_Character_Breaks;

   procedure Is_Confusable (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Long_Long_Integer := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
           Godot.PackedStringArray_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Interfaces.Integer_64 (Value);
      end;
   end Is_Confusable;

   procedure Spoof_Check (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Unsigned_8 with Import, Address => Result;
         Value  : constant Boolean := Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)));
      begin
         Stored := Boolean'Pos (Value);
      end;
   end Spoof_Check;

   procedure String_To_Upper (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end String_To_Upper;

   procedure String_To_Lower (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end String_To_Lower;

   procedure String_To_Title (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GString_At (Registry.Argument (Arguments, 1)),
        Godot.GString_At (Registry.Argument (Arguments, 2))));
   end String_To_Title;

   procedure Parse_Structured_Text (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Parser_Type_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.TextServer.StructuredTextParser'Enum_Val (Parser_Type_Value),
        Godot.GArray_At (Registry.Argument (Arguments, 2)), Godot.GString_At (Registry.Argument (Arguments, 3))));
   end Parse_Structured_Text;

   procedure Cleanup (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self);
   end Cleanup;

end Godot.Virtuals.TextServerExtension;
