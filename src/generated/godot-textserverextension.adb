--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.TextServerExtension;

package body Godot.TextServerExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextServerExtension.TextServerExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TextServerExtension'Class is
   begin
      return TextServerExtension'Class (Runtime.Construct_Object ("TextServerExtension", TextServerExtension'Tag));
   end Create;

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
      Has_Feature_Callback :
        access function
          (Self          : in out Extended;
           Feature_Value : Godot.TextServer.Feature)
          return Boolean := Has_Feature;
      procedure Has_Feature_Thunk
        is new Godot.Virtuals.TextServerExtension.Has_Feature
          (Extended, Has_Feature_Callback);
      Get_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Name;
      procedure Get_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Name
          (Extended, Get_Name_Callback);
      Get_Short_Name_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Short_Name;
      procedure Get_Short_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Short_Name
          (Extended, Get_Short_Name_Callback);
      Get_Features_Callback :
        access function
          (Self : in out Extended)
          return Long_Long_Integer := Get_Features;
      procedure Get_Features_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Features
          (Extended, Get_Features_Callback);
      Free_Rid_Callback :
        access procedure
          (Self      : in out Extended;
           Rid_Value : Godot.RID) := Free_Rid;
      procedure Free_Rid_Thunk
        is new Godot.Virtuals.TextServerExtension.Free_Rid
          (Extended, Free_Rid_Callback);
      Has_Callback :
        access function
          (Self      : in out Extended;
           Rid_Value : Godot.RID)
          return Boolean := Has;
      procedure Has_Thunk
        is new Godot.Virtuals.TextServerExtension.Has
          (Extended, Has_Callback);
      Load_Support_Data_Callback :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := Load_Support_Data;
      procedure Load_Support_Data_Thunk
        is new Godot.Virtuals.TextServerExtension.Load_Support_Data
          (Extended, Load_Support_Data_Callback);
      Get_Support_Data_Filename_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Support_Data_Filename;
      procedure Get_Support_Data_Filename_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Support_Data_Filename
          (Extended, Get_Support_Data_Filename_Callback);
      Get_Support_Data_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Support_Data_Info;
      procedure Get_Support_Data_Info_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Support_Data_Info
          (Extended, Get_Support_Data_Info_Callback);
      Save_Support_Data_Callback :
        access function
          (Self     : in out Extended;
           Filename : Godot.GString)
          return Boolean := Save_Support_Data;
      procedure Save_Support_Data_Thunk
        is new Godot.Virtuals.TextServerExtension.Save_Support_Data
          (Extended, Save_Support_Data_Callback);
      Get_Support_Data_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := Get_Support_Data;
      procedure Get_Support_Data_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Support_Data
          (Extended, Get_Support_Data_Callback);
      Is_Locale_Using_Support_Data_Callback :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := Is_Locale_Using_Support_Data;
      procedure Is_Locale_Using_Support_Data_Thunk
        is new Godot.Virtuals.TextServerExtension.Is_Locale_Using_Support_Data
          (Extended, Is_Locale_Using_Support_Data_Callback);
      Is_Locale_Right_To_Left_Callback :
        access function
          (Self   : in out Extended;
           Locale : Godot.GString)
          return Boolean := Is_Locale_Right_To_Left;
      procedure Is_Locale_Right_To_Left_Thunk
        is new Godot.Virtuals.TextServerExtension.Is_Locale_Right_To_Left
          (Extended, Is_Locale_Right_To_Left_Callback);
      Name_To_Tag_Callback :
        access function
          (Self : in out Extended;
           Name : Godot.GString)
          return Long_Long_Integer := Name_To_Tag;
      procedure Name_To_Tag_Thunk
        is new Godot.Virtuals.TextServerExtension.Name_To_Tag
          (Extended, Name_To_Tag_Callback);
      Tag_To_Name_Callback :
        access function
          (Self : in out Extended;
           Tag  : Long_Long_Integer)
          return Godot.GString := Tag_To_Name;
      procedure Tag_To_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Tag_To_Name
          (Extended, Tag_To_Name_Callback);
      Create_Font_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Create_Font;
      procedure Create_Font_Thunk
        is new Godot.Virtuals.TextServerExtension.Create_Font
          (Extended, Create_Font_Callback);
      Create_Font_Linked_Variation_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.RID := Create_Font_Linked_Variation;
      procedure Create_Font_Linked_Variation_Thunk
        is new Godot.Virtuals.TextServerExtension.Create_Font_Linked_Variation
          (Extended, Create_Font_Linked_Variation_Callback);
      Font_Set_Data_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Data     : Godot.PackedByteArray) := Font_Set_Data;
      procedure Font_Set_Data_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Data
          (Extended, Font_Set_Data_Callback);
      Font_Set_Data_Ptr_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Data_Ptr  : System.Address;
           Data_Size : Long_Long_Integer) := Font_Set_Data_Ptr;
      procedure Font_Set_Data_Ptr_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Data_Ptr
          (Extended, Font_Set_Data_Ptr_Callback);
      Font_Validate_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Validate;
      procedure Font_Validate_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Validate
          (Extended, Font_Validate_Callback);
      Font_Set_Face_Index_Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Face_Index : Long_Long_Integer) := Font_Set_Face_Index;
      procedure Font_Set_Face_Index_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Face_Index
          (Extended, Font_Set_Face_Index_Callback);
      Font_Get_Face_Index_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Face_Index;
      procedure Font_Get_Face_Index_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Face_Index
          (Extended, Font_Get_Face_Index_Callback);
      Font_Get_Face_Count_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Face_Count;
      procedure Font_Get_Face_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Face_Count
          (Extended, Font_Get_Face_Count_Callback);
      Font_Set_Style_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Style    : Godot.TextServer.FontStyle) := Font_Set_Style;
      procedure Font_Set_Style_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Style
          (Extended, Font_Set_Style_Callback);
      Font_Get_Style_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontStyle := Font_Get_Style;
      procedure Font_Get_Style_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Style
          (Extended, Font_Get_Style_Callback);
      Font_Set_Name_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Name     : Godot.GString) := Font_Set_Name;
      procedure Font_Set_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Name
          (Extended, Font_Set_Name_Callback);
      Font_Get_Name_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := Font_Get_Name;
      procedure Font_Get_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Name
          (Extended, Font_Get_Name_Callback);
      Font_Get_Ot_Name_Strings_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := Font_Get_Ot_Name_Strings;
      procedure Font_Get_Ot_Name_Strings_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Ot_Name_Strings
          (Extended, Font_Get_Ot_Name_Strings_Callback);
      Font_Set_Style_Name_Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Name_Style : Godot.GString) := Font_Set_Style_Name;
      procedure Font_Set_Style_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Style_Name
          (Extended, Font_Set_Style_Name_Callback);
      Font_Get_Style_Name_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := Font_Get_Style_Name;
      procedure Font_Get_Style_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Style_Name
          (Extended, Font_Get_Style_Name_Callback);
      Font_Set_Weight_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Weight   : Long_Long_Integer) := Font_Set_Weight;
      procedure Font_Set_Weight_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Weight
          (Extended, Font_Set_Weight_Callback);
      Font_Get_Weight_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Weight;
      procedure Font_Get_Weight_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Weight
          (Extended, Font_Get_Weight_Callback);
      Font_Set_Stretch_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Stretch  : Long_Long_Integer) := Font_Set_Stretch;
      procedure Font_Set_Stretch_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Stretch
          (Extended, Font_Set_Stretch_Callback);
      Font_Get_Stretch_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Stretch;
      procedure Font_Get_Stretch_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Stretch
          (Extended, Font_Get_Stretch_Callback);
      Font_Set_Antialiasing_Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Antialiasing : Godot.TextServer.FontAntialiasing) := Font_Set_Antialiasing;
      procedure Font_Set_Antialiasing_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Antialiasing
          (Extended, Font_Set_Antialiasing_Callback);
      Font_Get_Antialiasing_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FontAntialiasing := Font_Get_Antialiasing;
      procedure Font_Get_Antialiasing_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Antialiasing
          (Extended, Font_Get_Antialiasing_Callback);
      Font_Set_Disable_Embedded_Bitmaps_Callback :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Disable_Embedded_Bitmaps : Boolean) := Font_Set_Disable_Embedded_Bitmaps;
      procedure Font_Set_Disable_Embedded_Bitmaps_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Disable_Embedded_Bitmaps
          (Extended, Font_Set_Disable_Embedded_Bitmaps_Callback);
      Font_Get_Disable_Embedded_Bitmaps_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Get_Disable_Embedded_Bitmaps;
      procedure Font_Get_Disable_Embedded_Bitmaps_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Disable_Embedded_Bitmaps
          (Extended, Font_Get_Disable_Embedded_Bitmaps_Callback);
      Font_Set_Generate_Mipmaps_Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Generate_Mipmaps : Boolean) := Font_Set_Generate_Mipmaps;
      procedure Font_Set_Generate_Mipmaps_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Generate_Mipmaps
          (Extended, Font_Set_Generate_Mipmaps_Callback);
      Font_Get_Generate_Mipmaps_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Get_Generate_Mipmaps;
      procedure Font_Get_Generate_Mipmaps_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Generate_Mipmaps
          (Extended, Font_Get_Generate_Mipmaps_Callback);
      Font_Set_Multichannel_Signed_Distance_Field_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Msdf     : Boolean) := Font_Set_Multichannel_Signed_Distance_Field;
      procedure Font_Set_Multichannel_Signed_Distance_Field_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Multichannel_Signed_Distance_Field
          (Extended, Font_Set_Multichannel_Signed_Distance_Field_Callback);
      Font_Is_Multichannel_Signed_Distance_Field_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Is_Multichannel_Signed_Distance_Field;
      procedure Font_Is_Multichannel_Signed_Distance_Field_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Multichannel_Signed_Distance_Field
          (Extended, Font_Is_Multichannel_Signed_Distance_Field_Callback);
      Font_Set_Msdf_Pixel_Range_Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Msdf_Pixel_Range : Long_Long_Integer) := Font_Set_Msdf_Pixel_Range;
      procedure Font_Set_Msdf_Pixel_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Msdf_Pixel_Range
          (Extended, Font_Set_Msdf_Pixel_Range_Callback);
      Font_Get_Msdf_Pixel_Range_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Msdf_Pixel_Range;
      procedure Font_Get_Msdf_Pixel_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Msdf_Pixel_Range
          (Extended, Font_Get_Msdf_Pixel_Range_Callback);
      Font_Set_Msdf_Size_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Msdf_Size : Long_Long_Integer) := Font_Set_Msdf_Size;
      procedure Font_Set_Msdf_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Msdf_Size
          (Extended, Font_Set_Msdf_Size_Callback);
      Font_Get_Msdf_Size_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Msdf_Size;
      procedure Font_Get_Msdf_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Msdf_Size
          (Extended, Font_Get_Msdf_Size_Callback);
      Font_Set_Fixed_Size_Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Fixed_Size : Long_Long_Integer) := Font_Set_Fixed_Size;
      procedure Font_Set_Fixed_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Fixed_Size
          (Extended, Font_Set_Fixed_Size_Callback);
      Font_Get_Fixed_Size_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Fixed_Size;
      procedure Font_Get_Fixed_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Fixed_Size
          (Extended, Font_Get_Fixed_Size_Callback);
      Font_Set_Fixed_Size_Scale_Mode_Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Fixed_Size_Scale_Mode : Godot.TextServer.FixedSizeScaleMode) := Font_Set_Fixed_Size_Scale_Mode;
      procedure Font_Set_Fixed_Size_Scale_Mode_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Fixed_Size_Scale_Mode
          (Extended, Font_Set_Fixed_Size_Scale_Mode_Callback);
      Font_Get_Fixed_Size_Scale_Mode_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.FixedSizeScaleMode := Font_Get_Fixed_Size_Scale_Mode;
      procedure Font_Get_Fixed_Size_Scale_Mode_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Fixed_Size_Scale_Mode
          (Extended, Font_Get_Fixed_Size_Scale_Mode_Callback);
      Font_Set_Allow_System_Fallback_Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Allow_System_Fallback : Boolean) := Font_Set_Allow_System_Fallback;
      procedure Font_Set_Allow_System_Fallback_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Allow_System_Fallback
          (Extended, Font_Set_Allow_System_Fallback_Callback);
      Font_Is_Allow_System_Fallback_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Is_Allow_System_Fallback;
      procedure Font_Is_Allow_System_Fallback_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Allow_System_Fallback
          (Extended, Font_Is_Allow_System_Fallback_Callback);
      Font_Clear_System_Fallback_Cache_Callback :
        access procedure
          (Self : in out Extended) := Font_Clear_System_Fallback_Cache;
      procedure Font_Clear_System_Fallback_Cache_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Clear_System_Fallback_Cache
          (Extended, Font_Clear_System_Fallback_Cache_Callback);
      Font_Set_Force_Autohinter_Callback :
        access procedure
          (Self             : in out Extended;
           Font_Rid         : Godot.RID;
           Force_Autohinter : Boolean) := Font_Set_Force_Autohinter;
      procedure Font_Set_Force_Autohinter_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Force_Autohinter
          (Extended, Font_Set_Force_Autohinter_Callback);
      Font_Is_Force_Autohinter_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Is_Force_Autohinter;
      procedure Font_Is_Force_Autohinter_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Force_Autohinter
          (Extended, Font_Is_Force_Autohinter_Callback);
      Font_Set_Modulate_Color_Glyphs_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Modulate : Boolean) := Font_Set_Modulate_Color_Glyphs;
      procedure Font_Set_Modulate_Color_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Modulate_Color_Glyphs
          (Extended, Font_Set_Modulate_Color_Glyphs_Callback);
      Font_Is_Modulate_Color_Glyphs_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Is_Modulate_Color_Glyphs;
      procedure Font_Is_Modulate_Color_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Modulate_Color_Glyphs
          (Extended, Font_Is_Modulate_Color_Glyphs_Callback);
      Font_Get_Palette_Count_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Palette_Count;
      procedure Font_Get_Palette_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Palette_Count
          (Extended, Font_Get_Palette_Count_Callback);
      Font_Get_Palette_Name_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.GString := Font_Get_Palette_Name;
      procedure Font_Get_Palette_Name_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Palette_Name
          (Extended, Font_Get_Palette_Name_Callback);
      Font_Get_Palette_Colors_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer)
          return Godot.PackedColorArray := Font_Get_Palette_Colors;
      procedure Font_Get_Palette_Colors_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Palette_Colors
          (Extended, Font_Get_Palette_Colors_Callback);
      Font_Set_Palette_Custom_Colors_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Colors   : Godot.PackedColorArray) := Font_Set_Palette_Custom_Colors;
      procedure Font_Set_Palette_Custom_Colors_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Palette_Custom_Colors
          (Extended, Font_Set_Palette_Custom_Colors_Callback);
      Font_Get_Palette_Custom_Colors_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedColorArray := Font_Get_Palette_Custom_Colors;
      procedure Font_Get_Palette_Custom_Colors_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Palette_Custom_Colors
          (Extended, Font_Get_Palette_Custom_Colors_Callback);
      Font_Get_Used_Palette_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Long_Integer := Font_Get_Used_Palette;
      procedure Font_Get_Used_Palette_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Used_Palette
          (Extended, Font_Get_Used_Palette_Callback);
      Font_Set_Used_Palette_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Index    : Long_Long_Integer) := Font_Set_Used_Palette;
      procedure Font_Set_Used_Palette_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Used_Palette
          (Extended, Font_Set_Used_Palette_Callback);
      Font_Set_Hinting_Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Hinting_Value : Godot.TextServer.Hinting) := Font_Set_Hinting;
      procedure Font_Set_Hinting_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Hinting
          (Extended, Font_Set_Hinting_Callback);
      Font_Get_Hinting_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.Hinting := Font_Get_Hinting;
      procedure Font_Get_Hinting_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Hinting
          (Extended, Font_Get_Hinting_Callback);
      Font_Set_Subpixel_Positioning_Callback :
        access procedure
          (Self                 : in out Extended;
           Font_Rid             : Godot.RID;
           Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) := Font_Set_Subpixel_Positioning;
      procedure Font_Set_Subpixel_Positioning_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Subpixel_Positioning
          (Extended, Font_Set_Subpixel_Positioning_Callback);
      Font_Get_Subpixel_Positioning_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.TextServer.SubpixelPositioning := Font_Get_Subpixel_Positioning;
      procedure Font_Get_Subpixel_Positioning_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Subpixel_Positioning
          (Extended, Font_Get_Subpixel_Positioning_Callback);
      Font_Set_Keep_Rounding_Remainders_Callback :
        access procedure
          (Self                     : in out Extended;
           Font_Rid                 : Godot.RID;
           Keep_Rounding_Remainders : Boolean) := Font_Set_Keep_Rounding_Remainders;
      procedure Font_Set_Keep_Rounding_Remainders_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Keep_Rounding_Remainders
          (Extended, Font_Set_Keep_Rounding_Remainders_Callback);
      Font_Get_Keep_Rounding_Remainders_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Boolean := Font_Get_Keep_Rounding_Remainders;
      procedure Font_Get_Keep_Rounding_Remainders_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Keep_Rounding_Remainders
          (Extended, Font_Get_Keep_Rounding_Remainders_Callback);
      Font_Set_Embolden_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Strength : Long_Float) := Font_Set_Embolden;
      procedure Font_Set_Embolden_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Embolden
          (Extended, Font_Set_Embolden_Callback);
      Font_Get_Embolden_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := Font_Get_Embolden;
      procedure Font_Get_Embolden_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Embolden
          (Extended, Font_Get_Embolden_Callback);
      Font_Set_Spacing_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType;
           Value    : Long_Long_Integer) := Font_Set_Spacing;
      procedure Font_Set_Spacing_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Spacing
          (Extended, Font_Set_Spacing_Callback);
      Font_Get_Spacing_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Spacing  : Godot.TextServer.SpacingType)
          return Long_Long_Integer := Font_Get_Spacing;
      procedure Font_Get_Spacing_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Spacing
          (Extended, Font_Get_Spacing_Callback);
      Font_Set_Baseline_Offset_Callback :
        access procedure
          (Self            : in out Extended;
           Font_Rid        : Godot.RID;
           Baseline_Offset : Long_Float) := Font_Set_Baseline_Offset;
      procedure Font_Set_Baseline_Offset_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Baseline_Offset
          (Extended, Font_Set_Baseline_Offset_Callback);
      Font_Get_Baseline_Offset_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := Font_Get_Baseline_Offset;
      procedure Font_Get_Baseline_Offset_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Baseline_Offset
          (Extended, Font_Get_Baseline_Offset_Callback);
      Font_Set_Transform_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Transform : Godot.Transform2D) := Font_Set_Transform;
      procedure Font_Set_Transform_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Transform
          (Extended, Font_Set_Transform_Callback);
      Font_Get_Transform_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Transform2D := Font_Get_Transform;
      procedure Font_Get_Transform_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Transform
          (Extended, Font_Get_Transform_Callback);
      Font_Set_Variation_Coordinates_Callback :
        access procedure
          (Self                  : in out Extended;
           Font_Rid              : Godot.RID;
           Variation_Coordinates : Godot.Dictionary) := Font_Set_Variation_Coordinates;
      procedure Font_Set_Variation_Coordinates_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Variation_Coordinates
          (Extended, Font_Set_Variation_Coordinates_Callback);
      Font_Get_Variation_Coordinates_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := Font_Get_Variation_Coordinates;
      procedure Font_Get_Variation_Coordinates_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Variation_Coordinates
          (Extended, Font_Get_Variation_Coordinates_Callback);
      Font_Set_Oversampling_Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Oversampling : Long_Float) := Font_Set_Oversampling;
      procedure Font_Set_Oversampling_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Oversampling
          (Extended, Font_Set_Oversampling_Callback);
      Font_Get_Oversampling_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Long_Float := Font_Get_Oversampling;
      procedure Font_Get_Oversampling_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Oversampling
          (Extended, Font_Get_Oversampling_Callback);
      Font_Get_Size_Cache_List_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := Font_Get_Size_Cache_List;
      procedure Font_Get_Size_Cache_List_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Size_Cache_List
          (Extended, Font_Get_Size_Cache_List_Callback);
      Font_Clear_Size_Cache_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID) := Font_Clear_Size_Cache;
      procedure Font_Clear_Size_Cache_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Clear_Size_Cache
          (Extended, Font_Clear_Size_Cache_Callback);
      Font_Remove_Size_Cache_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := Font_Remove_Size_Cache;
      procedure Font_Remove_Size_Cache_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Size_Cache
          (Extended, Font_Remove_Size_Cache_Callback);
      Font_Get_Size_Cache_Info_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GArray := Font_Get_Size_Cache_Info;
      procedure Font_Get_Size_Cache_Info_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Size_Cache_Info
          (Extended, Font_Get_Size_Cache_Info_Callback);
      Font_Set_Ascent_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Ascent   : Long_Float) := Font_Set_Ascent;
      procedure Font_Set_Ascent_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Ascent
          (Extended, Font_Set_Ascent_Callback);
      Font_Get_Ascent_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := Font_Get_Ascent;
      procedure Font_Get_Ascent_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Ascent
          (Extended, Font_Get_Ascent_Callback);
      Font_Set_Descent_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Descent  : Long_Float) := Font_Set_Descent;
      procedure Font_Set_Descent_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Descent
          (Extended, Font_Set_Descent_Callback);
      Font_Get_Descent_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := Font_Get_Descent;
      procedure Font_Get_Descent_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Descent
          (Extended, Font_Get_Descent_Callback);
      Font_Set_Underline_Position_Callback :
        access procedure
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Underline_Position : Long_Float) := Font_Set_Underline_Position;
      procedure Font_Set_Underline_Position_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Underline_Position
          (Extended, Font_Set_Underline_Position_Callback);
      Font_Get_Underline_Position_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := Font_Get_Underline_Position;
      procedure Font_Get_Underline_Position_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Underline_Position
          (Extended, Font_Get_Underline_Position_Callback);
      Font_Set_Underline_Thickness_Callback :
        access procedure
          (Self                : in out Extended;
           Font_Rid            : Godot.RID;
           Size                : Long_Long_Integer;
           Underline_Thickness : Long_Float) := Font_Set_Underline_Thickness;
      procedure Font_Set_Underline_Thickness_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Underline_Thickness
          (Extended, Font_Set_Underline_Thickness_Callback);
      Font_Get_Underline_Thickness_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := Font_Get_Underline_Thickness;
      procedure Font_Get_Underline_Thickness_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Underline_Thickness
          (Extended, Font_Get_Underline_Thickness_Callback);
      Font_Set_Scale_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Scale    : Long_Float) := Font_Set_Scale;
      procedure Font_Set_Scale_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Scale
          (Extended, Font_Set_Scale_Callback);
      Font_Get_Scale_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Long_Float := Font_Get_Scale;
      procedure Font_Get_Scale_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Scale
          (Extended, Font_Get_Scale_Callback);
      Font_Get_Texture_Count_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Long_Long_Integer := Font_Get_Texture_Count;
      procedure Font_Get_Texture_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Texture_Count
          (Extended, Font_Get_Texture_Count_Callback);
      Font_Clear_Textures_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := Font_Clear_Textures;
      procedure Font_Clear_Textures_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Clear_Textures
          (Extended, Font_Clear_Textures_Callback);
      Font_Remove_Texture_Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer) := Font_Remove_Texture;
      procedure Font_Remove_Texture_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Texture
          (Extended, Font_Remove_Texture_Callback);
      Font_Set_Texture_Image_Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Image_Value   : Godot.Image.Image'Class) := Font_Set_Texture_Image;
      procedure Font_Set_Texture_Image_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Texture_Image
          (Extended, Font_Set_Texture_Image_Callback);
      Font_Get_Texture_Image_Callback :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.Image.Image'Class := Font_Get_Texture_Image;
      procedure Font_Get_Texture_Image_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Texture_Image
          (Extended, Font_Get_Texture_Image_Callback);
      Font_Set_Texture_Offsets_Callback :
        access procedure
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer;
           Offset        : Godot.PackedInt32Array) := Font_Set_Texture_Offsets;
      procedure Font_Set_Texture_Offsets_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Texture_Offsets
          (Extended, Font_Set_Texture_Offsets_Callback);
      Font_Get_Texture_Offsets_Callback :
        access function
          (Self          : in out Extended;
           Font_Rid      : Godot.RID;
           Size          : Godot.Vector2i;
           Texture_Index : Long_Long_Integer)
          return Godot.PackedInt32Array := Font_Get_Texture_Offsets;
      procedure Font_Get_Texture_Offsets_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Texture_Offsets
          (Extended, Font_Get_Texture_Offsets_Callback);
      Font_Get_Glyph_List_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i)
          return Godot.PackedInt32Array := Font_Get_Glyph_List;
      procedure Font_Get_Glyph_List_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_List
          (Extended, Font_Get_Glyph_List_Callback);
      Font_Clear_Glyphs_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i) := Font_Clear_Glyphs;
      procedure Font_Clear_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Clear_Glyphs
          (Extended, Font_Clear_Glyphs_Callback);
      Font_Remove_Glyph_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer) := Font_Remove_Glyph;
      procedure Font_Remove_Glyph_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Glyph
          (Extended, Font_Remove_Glyph_Callback);
      Font_Get_Glyph_Advance_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := Font_Get_Glyph_Advance;
      procedure Font_Get_Glyph_Advance_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Advance
          (Extended, Font_Get_Glyph_Advance_Callback);
      Font_Set_Glyph_Advance_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Glyph    : Long_Long_Integer;
           Advance  : Godot.Vector2) := Font_Set_Glyph_Advance;
      procedure Font_Set_Glyph_Advance_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Glyph_Advance
          (Extended, Font_Set_Glyph_Advance_Callback);
      Font_Get_Glyph_Offset_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := Font_Get_Glyph_Offset;
      procedure Font_Get_Glyph_Offset_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Offset
          (Extended, Font_Get_Glyph_Offset_Callback);
      Font_Set_Glyph_Offset_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Offset   : Godot.Vector2) := Font_Set_Glyph_Offset;
      procedure Font_Set_Glyph_Offset_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Glyph_Offset
          (Extended, Font_Set_Glyph_Offset_Callback);
      Font_Get_Glyph_Size_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := Font_Get_Glyph_Size;
      procedure Font_Get_Glyph_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Size
          (Extended, Font_Get_Glyph_Size_Callback);
      Font_Set_Glyph_Size_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Gl_Size  : Godot.Vector2) := Font_Set_Glyph_Size;
      procedure Font_Set_Glyph_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Glyph_Size
          (Extended, Font_Set_Glyph_Size_Callback);
      Font_Get_Glyph_Uv_Rect_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Rect2 := Font_Get_Glyph_Uv_Rect;
      procedure Font_Get_Glyph_Uv_Rect_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Uv_Rect
          (Extended, Font_Get_Glyph_Uv_Rect_Callback);
      Font_Set_Glyph_Uv_Rect_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer;
           Uv_Rect  : Godot.Rect2) := Font_Set_Glyph_Uv_Rect;
      procedure Font_Set_Glyph_Uv_Rect_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Glyph_Uv_Rect
          (Extended, Font_Set_Glyph_Uv_Rect_Callback);
      Font_Get_Glyph_Texture_Idx_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Long_Long_Integer := Font_Get_Glyph_Texture_Idx;
      procedure Font_Get_Glyph_Texture_Idx_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Texture_Idx
          (Extended, Font_Get_Glyph_Texture_Idx_Callback);
      Font_Set_Glyph_Texture_Idx_Callback :
        access procedure
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Godot.Vector2i;
           Glyph       : Long_Long_Integer;
           Texture_Idx : Long_Long_Integer) := Font_Set_Glyph_Texture_Idx;
      procedure Font_Set_Glyph_Texture_Idx_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Glyph_Texture_Idx
          (Extended, Font_Set_Glyph_Texture_Idx_Callback);
      Font_Get_Glyph_Texture_Rid_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.RID := Font_Get_Glyph_Texture_Rid;
      procedure Font_Get_Glyph_Texture_Rid_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Texture_Rid
          (Extended, Font_Get_Glyph_Texture_Rid_Callback);
      Font_Get_Glyph_Texture_Size_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Glyph    : Long_Long_Integer)
          return Godot.Vector2 := Font_Get_Glyph_Texture_Size;
      procedure Font_Get_Glyph_Texture_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Texture_Size
          (Extended, Font_Get_Glyph_Texture_Size_Callback);
      Font_Get_Glyph_Contours_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer;
           Index    : Long_Long_Integer)
          return Godot.Dictionary := Font_Get_Glyph_Contours;
      procedure Font_Get_Glyph_Contours_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Contours
          (Extended, Font_Get_Glyph_Contours_Callback);
      Font_Get_Kerning_List_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer)
          return Godot.GArray := Font_Get_Kerning_List;
      procedure Font_Get_Kerning_List_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Kerning_List
          (Extended, Font_Get_Kerning_List_Callback);
      Font_Clear_Kerning_Map_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Long_Long_Integer) := Font_Clear_Kerning_Map;
      procedure Font_Clear_Kerning_Map_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Clear_Kerning_Map
          (Extended, Font_Clear_Kerning_Map_Callback);
      Font_Remove_Kerning_Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i) := Font_Remove_Kerning;
      procedure Font_Remove_Kerning_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Kerning
          (Extended, Font_Remove_Kerning_Callback);
      Font_Set_Kerning_Callback :
        access procedure
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i;
           Kerning    : Godot.Vector2) := Font_Set_Kerning;
      procedure Font_Set_Kerning_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Kerning
          (Extended, Font_Set_Kerning_Callback);
      Font_Get_Kerning_Callback :
        access function
          (Self       : in out Extended;
           Font_Rid   : Godot.RID;
           Size       : Long_Long_Integer;
           Glyph_Pair : Godot.Vector2i)
          return Godot.Vector2 := Font_Get_Kerning;
      procedure Font_Get_Kerning_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Kerning
          (Extended, Font_Get_Kerning_Callback);
      Font_Get_Glyph_Index_Callback :
        access function
          (Self               : in out Extended;
           Font_Rid           : Godot.RID;
           Size               : Long_Long_Integer;
           Char               : Long_Long_Integer;
           Variation_Selector : Long_Long_Integer)
          return Long_Long_Integer := Font_Get_Glyph_Index;
      procedure Font_Get_Glyph_Index_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Glyph_Index
          (Extended, Font_Get_Glyph_Index_Callback);
      Font_Get_Char_From_Glyph_Index_Callback :
        access function
          (Self        : in out Extended;
           Font_Rid    : Godot.RID;
           Size        : Long_Long_Integer;
           Glyph_Index : Long_Long_Integer)
          return Long_Long_Integer := Font_Get_Char_From_Glyph_Index;
      procedure Font_Get_Char_From_Glyph_Index_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Char_From_Glyph_Index
          (Extended, Font_Get_Char_From_Glyph_Index_Callback);
      Font_Has_Char_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Char     : Long_Long_Integer)
          return Boolean := Font_Has_Char;
      procedure Font_Has_Char_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Has_Char
          (Extended, Font_Has_Char_Callback);
      Font_Get_Supported_Chars_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.GString := Font_Get_Supported_Chars;
      procedure Font_Get_Supported_Chars_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Supported_Chars
          (Extended, Font_Get_Supported_Chars_Callback);
      Font_Get_Supported_Glyphs_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedInt32Array := Font_Get_Supported_Glyphs;
      procedure Font_Get_Supported_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Supported_Glyphs
          (Extended, Font_Get_Supported_Glyphs_Callback);
      Font_Render_Range_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Size      : Godot.Vector2i;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer) := Font_Render_Range;
      procedure Font_Render_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Render_Range
          (Extended, Font_Render_Range_Callback);
      Font_Render_Glyph_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Size     : Godot.Vector2i;
           Index    : Long_Long_Integer) := Font_Render_Glyph;
      procedure Font_Render_Glyph_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Render_Glyph
          (Extended, Font_Render_Glyph_Callback);
      Font_Draw_Glyph_Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := Font_Draw_Glyph;
      procedure Font_Draw_Glyph_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Draw_Glyph
          (Extended, Font_Draw_Glyph_Callback);
      Font_Draw_Glyph_Outline_Callback :
        access procedure
          (Self         : in out Extended;
           Font_Rid     : Godot.RID;
           Canvas       : Godot.RID;
           Size         : Long_Long_Integer;
           Outline_Size : Long_Long_Integer;
           Pos          : Godot.Vector2;
           Index        : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := Font_Draw_Glyph_Outline;
      procedure Font_Draw_Glyph_Outline_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Draw_Glyph_Outline
          (Extended, Font_Draw_Glyph_Outline_Callback);
      Font_Is_Language_Supported_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := Font_Is_Language_Supported;
      procedure Font_Is_Language_Supported_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Language_Supported
          (Extended, Font_Is_Language_Supported_Callback);
      Font_Set_Language_Support_Override_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Language  : Godot.GString;
           Supported : Boolean) := Font_Set_Language_Support_Override;
      procedure Font_Set_Language_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Language_Support_Override
          (Extended, Font_Set_Language_Support_Override_Callback);
      Font_Get_Language_Support_Override_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString)
          return Boolean := Font_Get_Language_Support_Override;
      procedure Font_Get_Language_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Language_Support_Override
          (Extended, Font_Get_Language_Support_Override_Callback);
      Font_Remove_Language_Support_Override_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Language : Godot.GString) := Font_Remove_Language_Support_Override;
      procedure Font_Remove_Language_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Language_Support_Override
          (Extended, Font_Remove_Language_Support_Override_Callback);
      Font_Get_Language_Support_Overrides_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := Font_Get_Language_Support_Overrides;
      procedure Font_Get_Language_Support_Overrides_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Language_Support_Overrides
          (Extended, Font_Get_Language_Support_Overrides_Callback);
      Font_Is_Script_Supported_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := Font_Is_Script_Supported;
      procedure Font_Is_Script_Supported_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Is_Script_Supported
          (Extended, Font_Is_Script_Supported_Callback);
      Font_Set_Script_Support_Override_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Script    : Godot.GString;
           Supported : Boolean) := Font_Set_Script_Support_Override;
      procedure Font_Set_Script_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Script_Support_Override
          (Extended, Font_Set_Script_Support_Override_Callback);
      Font_Get_Script_Support_Override_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString)
          return Boolean := Font_Get_Script_Support_Override;
      procedure Font_Get_Script_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Script_Support_Override
          (Extended, Font_Get_Script_Support_Override_Callback);
      Font_Remove_Script_Support_Override_Callback :
        access procedure
          (Self     : in out Extended;
           Font_Rid : Godot.RID;
           Script   : Godot.GString) := Font_Remove_Script_Support_Override;
      procedure Font_Remove_Script_Support_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Remove_Script_Support_Override
          (Extended, Font_Remove_Script_Support_Override_Callback);
      Font_Get_Script_Support_Overrides_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.PackedStringArray := Font_Get_Script_Support_Overrides;
      procedure Font_Get_Script_Support_Overrides_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Script_Support_Overrides
          (Extended, Font_Get_Script_Support_Overrides_Callback);
      Font_Set_Opentype_Feature_Overrides_Callback :
        access procedure
          (Self      : in out Extended;
           Font_Rid  : Godot.RID;
           Overrides : Godot.Dictionary) := Font_Set_Opentype_Feature_Overrides;
      procedure Font_Set_Opentype_Feature_Overrides_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Opentype_Feature_Overrides
          (Extended, Font_Set_Opentype_Feature_Overrides_Callback);
      Font_Get_Opentype_Feature_Overrides_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := Font_Get_Opentype_Feature_Overrides;
      procedure Font_Get_Opentype_Feature_Overrides_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Opentype_Feature_Overrides
          (Extended, Font_Get_Opentype_Feature_Overrides_Callback);
      Font_Supported_Feature_List_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := Font_Supported_Feature_List;
      procedure Font_Supported_Feature_List_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Supported_Feature_List
          (Extended, Font_Supported_Feature_List_Callback);
      Font_Supported_Variation_List_Callback :
        access function
          (Self     : in out Extended;
           Font_Rid : Godot.RID)
          return Godot.Dictionary := Font_Supported_Variation_List;
      procedure Font_Supported_Variation_List_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Supported_Variation_List
          (Extended, Font_Supported_Variation_List_Callback);
      Font_Get_Global_Oversampling_Callback :
        access function
          (Self : in out Extended)
          return Long_Float := Font_Get_Global_Oversampling;
      procedure Font_Get_Global_Oversampling_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Get_Global_Oversampling
          (Extended, Font_Get_Global_Oversampling_Callback);
      Font_Set_Global_Oversampling_Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := Font_Set_Global_Oversampling;
      procedure Font_Set_Global_Oversampling_Thunk
        is new Godot.Virtuals.TextServerExtension.Font_Set_Global_Oversampling
          (Extended, Font_Set_Global_Oversampling_Callback);
      Reference_Oversampling_Level_Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := Reference_Oversampling_Level;
      procedure Reference_Oversampling_Level_Thunk
        is new Godot.Virtuals.TextServerExtension.Reference_Oversampling_Level
          (Extended, Reference_Oversampling_Level_Callback);
      Unreference_Oversampling_Level_Callback :
        access procedure
          (Self         : in out Extended;
           Oversampling : Long_Float) := Unreference_Oversampling_Level;
      procedure Unreference_Oversampling_Level_Thunk
        is new Godot.Virtuals.TextServerExtension.Unreference_Oversampling_Level
          (Extended, Unreference_Oversampling_Level_Callback);
      Get_Hex_Code_Box_Size_Callback :
        access function
          (Self  : in out Extended;
           Size  : Long_Long_Integer;
           Index : Long_Long_Integer)
          return Godot.Vector2 := Get_Hex_Code_Box_Size;
      procedure Get_Hex_Code_Box_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Get_Hex_Code_Box_Size
          (Extended, Get_Hex_Code_Box_Size_Callback);
      Draw_Hex_Code_Box_Callback :
        access procedure
          (Self        : in out Extended;
           Canvas      : Godot.RID;
           Size        : Long_Long_Integer;
           Pos         : Godot.Vector2;
           Index       : Long_Long_Integer;
           Color_Value : Godot.Color) := Draw_Hex_Code_Box;
      procedure Draw_Hex_Code_Box_Thunk
        is new Godot.Virtuals.TextServerExtension.Draw_Hex_Code_Box
          (Extended, Draw_Hex_Code_Box_Callback);
      Create_Shaped_Text_Callback :
        access function
          (Self              : in out Extended;
           Direction_Value   : Godot.TextServer.Direction;
           Orientation_Value : Godot.TextServer.Orientation)
          return Godot.RID := Create_Shaped_Text;
      procedure Create_Shaped_Text_Thunk
        is new Godot.Virtuals.TextServerExtension.Create_Shaped_Text
          (Extended, Create_Shaped_Text_Callback);
      Shaped_Text_Clear_Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID) := Shaped_Text_Clear;
      procedure Shaped_Text_Clear_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Clear
          (Extended, Shaped_Text_Clear_Callback);
      Shaped_Text_Duplicate_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := Shaped_Text_Duplicate;
      procedure Shaped_Text_Duplicate_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Duplicate
          (Extended, Shaped_Text_Duplicate_Callback);
      Shaped_Text_Set_Direction_Callback :
        access procedure
          (Self            : in out Extended;
           Shaped          : Godot.RID;
           Direction_Value : Godot.TextServer.Direction) := Shaped_Text_Set_Direction;
      procedure Shaped_Text_Set_Direction_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Direction
          (Extended, Shaped_Text_Set_Direction_Callback);
      Shaped_Text_Get_Direction_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := Shaped_Text_Get_Direction;
      procedure Shaped_Text_Get_Direction_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Direction
          (Extended, Shaped_Text_Get_Direction_Callback);
      Shaped_Text_Get_Inferred_Direction_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Direction := Shaped_Text_Get_Inferred_Direction;
      procedure Shaped_Text_Get_Inferred_Direction_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Inferred_Direction
          (Extended, Shaped_Text_Get_Inferred_Direction_Callback);
      Shaped_Text_Set_Bidi_Override_Callback :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Override : Godot.GArray) := Shaped_Text_Set_Bidi_Override;
      procedure Shaped_Text_Set_Bidi_Override_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Bidi_Override
          (Extended, Shaped_Text_Set_Bidi_Override_Callback);
      Shaped_Text_Set_Custom_Punctuation_Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Punct  : Godot.GString) := Shaped_Text_Set_Custom_Punctuation;
      procedure Shaped_Text_Set_Custom_Punctuation_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Custom_Punctuation
          (Extended, Shaped_Text_Set_Custom_Punctuation_Callback);
      Shaped_Text_Get_Custom_Punctuation_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := Shaped_Text_Get_Custom_Punctuation;
      procedure Shaped_Text_Get_Custom_Punctuation_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Custom_Punctuation
          (Extended, Shaped_Text_Get_Custom_Punctuation_Callback);
      Shaped_Text_Set_Custom_Ellipsis_Callback :
        access procedure
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Char   : Long_Long_Integer) := Shaped_Text_Set_Custom_Ellipsis;
      procedure Shaped_Text_Set_Custom_Ellipsis_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Custom_Ellipsis
          (Extended, Shaped_Text_Set_Custom_Ellipsis_Callback);
      Shaped_Text_Get_Custom_Ellipsis_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Text_Get_Custom_Ellipsis;
      procedure Shaped_Text_Get_Custom_Ellipsis_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Custom_Ellipsis
          (Extended, Shaped_Text_Get_Custom_Ellipsis_Callback);
      Shaped_Text_Set_Orientation_Callback :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Orientation_Value : Godot.TextServer.Orientation) := Shaped_Text_Set_Orientation;
      procedure Shaped_Text_Set_Orientation_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Orientation
          (Extended, Shaped_Text_Set_Orientation_Callback);
      Shaped_Text_Get_Orientation_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.TextServer.Orientation := Shaped_Text_Get_Orientation;
      procedure Shaped_Text_Get_Orientation_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Orientation
          (Extended, Shaped_Text_Get_Orientation_Callback);
      Shaped_Text_Set_Preserve_Invalid_Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := Shaped_Text_Set_Preserve_Invalid;
      procedure Shaped_Text_Set_Preserve_Invalid_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Preserve_Invalid
          (Extended, Shaped_Text_Set_Preserve_Invalid_Callback);
      Shaped_Text_Get_Preserve_Invalid_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Get_Preserve_Invalid;
      procedure Shaped_Text_Get_Preserve_Invalid_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Preserve_Invalid
          (Extended, Shaped_Text_Get_Preserve_Invalid_Callback);
      Shaped_Text_Set_Preserve_Control_Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Enabled : Boolean) := Shaped_Text_Set_Preserve_Control;
      procedure Shaped_Text_Set_Preserve_Control_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Preserve_Control
          (Extended, Shaped_Text_Set_Preserve_Control_Callback);
      Shaped_Text_Get_Preserve_Control_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Get_Preserve_Control;
      procedure Shaped_Text_Get_Preserve_Control_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Preserve_Control
          (Extended, Shaped_Text_Get_Preserve_Control_Callback);
      Shaped_Text_Set_Spacing_Callback :
        access procedure
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType;
           Value   : Long_Long_Integer) := Shaped_Text_Set_Spacing;
      procedure Shaped_Text_Set_Spacing_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Set_Spacing
          (Extended, Shaped_Text_Set_Spacing_Callback);
      Shaped_Text_Get_Spacing_Callback :
        access function
          (Self    : in out Extended;
           Shaped  : Godot.RID;
           Spacing : Godot.TextServer.SpacingType)
          return Long_Long_Integer := Shaped_Text_Get_Spacing;
      procedure Shaped_Text_Get_Spacing_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Spacing
          (Extended, Shaped_Text_Get_Spacing_Callback);
      Shaped_Text_Add_String_Callback :
        access function
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Text              : Godot.GString;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary;
           Language          : Godot.GString;
           Meta              : Godot.Variant)
          return Boolean := Shaped_Text_Add_String;
      procedure Shaped_Text_Add_String_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Add_String
          (Extended, Shaped_Text_Add_String_Callback);
      Shaped_Text_Add_Object_Callback :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Length       : Long_Long_Integer;
           Baseline     : Long_Float)
          return Boolean := Shaped_Text_Add_Object;
      procedure Shaped_Text_Add_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Add_Object
          (Extended, Shaped_Text_Add_Object_Callback);
      Shaped_Text_Resize_Object_Callback :
        access function
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Key          : Godot.Variant;
           Size         : Godot.Vector2;
           Inline_Align : Godot.Global_Scope.InlineAlignment;
           Baseline     : Long_Float)
          return Boolean := Shaped_Text_Resize_Object;
      procedure Shaped_Text_Resize_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Resize_Object
          (Extended, Shaped_Text_Resize_Object_Callback);
      Shaped_Text_Has_Object_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Boolean := Shaped_Text_Has_Object;
      procedure Shaped_Text_Has_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Has_Object
          (Extended, Shaped_Text_Has_Object_Callback);
      Shaped_Get_Text_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GString := Shaped_Get_Text;
      procedure Shaped_Get_Text_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Text
          (Extended, Shaped_Get_Text_Callback);
      Shaped_Get_Span_Count_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Get_Span_Count;
      procedure Shaped_Get_Span_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Span_Count
          (Extended, Shaped_Get_Span_Count_Callback);
      Shaped_Get_Span_Meta_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := Shaped_Get_Span_Meta;
      procedure Shaped_Get_Span_Meta_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Span_Meta
          (Extended, Shaped_Get_Span_Meta_Callback);
      Shaped_Get_Span_Embedded_Object_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := Shaped_Get_Span_Embedded_Object;
      procedure Shaped_Get_Span_Embedded_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Span_Embedded_Object
          (Extended, Shaped_Get_Span_Embedded_Object_Callback);
      Shaped_Get_Span_Text_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := Shaped_Get_Span_Text;
      procedure Shaped_Get_Span_Text_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Span_Text
          (Extended, Shaped_Get_Span_Text_Callback);
      Shaped_Get_Span_Object_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := Shaped_Get_Span_Object;
      procedure Shaped_Get_Span_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Span_Object
          (Extended, Shaped_Get_Span_Object_Callback);
      Shaped_Set_Span_Update_Font_Callback :
        access procedure
          (Self              : in out Extended;
           Shaped            : Godot.RID;
           Index             : Long_Long_Integer;
           Fonts             : Godot.GArray;
           Size              : Long_Long_Integer;
           Opentype_Features : Godot.Dictionary) := Shaped_Set_Span_Update_Font;
      procedure Shaped_Set_Span_Update_Font_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Set_Span_Update_Font
          (Extended, Shaped_Set_Span_Update_Font_Callback);
      Shaped_Get_Run_Count_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Get_Run_Count;
      procedure Shaped_Get_Run_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Count
          (Extended, Shaped_Get_Run_Count_Callback);
      Shaped_Get_Run_Text_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := Shaped_Get_Run_Text;
      procedure Shaped_Get_Run_Text_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Text
          (Extended, Shaped_Get_Run_Text_Callback);
      Shaped_Get_Run_Range_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := Shaped_Get_Run_Range;
      procedure Shaped_Get_Run_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Range
          (Extended, Shaped_Get_Run_Range_Callback);
      Shaped_Get_Run_Glyph_Range_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Vector2i := Shaped_Get_Run_Glyph_Range;
      procedure Shaped_Get_Run_Glyph_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Glyph_Range
          (Extended, Shaped_Get_Run_Glyph_Range_Callback);
      Shaped_Get_Run_Font_Rid_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.RID := Shaped_Get_Run_Font_Rid;
      procedure Shaped_Get_Run_Font_Rid_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Font_Rid
          (Extended, Shaped_Get_Run_Font_Rid_Callback);
      Shaped_Get_Run_Font_Size_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Integer := Shaped_Get_Run_Font_Size;
      procedure Shaped_Get_Run_Font_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Font_Size
          (Extended, Shaped_Get_Run_Font_Size_Callback);
      Shaped_Get_Run_Language_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.GString := Shaped_Get_Run_Language;
      procedure Shaped_Get_Run_Language_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Language
          (Extended, Shaped_Get_Run_Language_Callback);
      Shaped_Get_Run_Direction_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.TextServer.Direction := Shaped_Get_Run_Direction;
      procedure Shaped_Get_Run_Direction_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Direction
          (Extended, Shaped_Get_Run_Direction_Callback);
      Shaped_Get_Run_Object_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Index  : Long_Long_Integer)
          return Godot.Variant := Shaped_Get_Run_Object;
      procedure Shaped_Get_Run_Object_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Get_Run_Object
          (Extended, Shaped_Get_Run_Object_Callback);
      Shaped_Text_Substr_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Start  : Long_Long_Integer;
           Length : Long_Long_Integer)
          return Godot.RID := Shaped_Text_Substr;
      procedure Shaped_Text_Substr_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Substr
          (Extended, Shaped_Text_Substr_Callback);
      Shaped_Text_Get_Parent_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.RID := Shaped_Text_Get_Parent;
      procedure Shaped_Text_Get_Parent_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Parent
          (Extended, Shaped_Text_Get_Parent_Callback);
      Shaped_Text_Fit_To_Width_Callback :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Width               : Long_Float;
           Justification_Flags : Godot.TextServer.JustificationFlag)
          return Long_Float := Shaped_Text_Fit_To_Width;
      procedure Shaped_Text_Fit_To_Width_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Fit_To_Width
          (Extended, Shaped_Text_Fit_To_Width_Callback);
      Shaped_Text_Tab_Align_Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Tab_Stops : Godot.PackedFloat32Array)
          return Long_Float := Shaped_Text_Tab_Align;
      procedure Shaped_Text_Tab_Align_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Tab_Align
          (Extended, Shaped_Text_Tab_Align_Callback);
      Shaped_Text_Shape_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Shape;
      procedure Shaped_Text_Shape_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Shape
          (Extended, Shaped_Text_Shape_Callback);
      Shaped_Text_Update_Breaks_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Update_Breaks;
      procedure Shaped_Text_Update_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Update_Breaks
          (Extended, Shaped_Text_Update_Breaks_Callback);
      Shaped_Text_Update_Justification_Ops_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Update_Justification_Ops;
      procedure Shaped_Text_Update_Justification_Ops_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Update_Justification_Ops
          (Extended, Shaped_Text_Update_Justification_Ops_Callback);
      Shaped_Text_Is_Ready_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Boolean := Shaped_Text_Is_Ready;
      procedure Shaped_Text_Is_Ready_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Is_Ready
          (Extended, Shaped_Text_Is_Ready_Callback);
      Shaped_Text_Get_Glyphs_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := Shaped_Text_Get_Glyphs;
      procedure Shaped_Text_Get_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Glyphs
          (Extended, Shaped_Text_Get_Glyphs_Callback);
      Shaped_Text_Sort_Logical_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := Shaped_Text_Sort_Logical;
      procedure Shaped_Text_Sort_Logical_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Sort_Logical
          (Extended, Shaped_Text_Sort_Logical_Callback);
      Shaped_Text_Get_Glyph_Count_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Text_Get_Glyph_Count;
      procedure Shaped_Text_Get_Glyph_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Glyph_Count
          (Extended, Shaped_Text_Get_Glyph_Count_Callback);
      Shaped_Text_Get_Range_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2i := Shaped_Text_Get_Range;
      procedure Shaped_Text_Get_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Range
          (Extended, Shaped_Text_Get_Range_Callback);
      Shaped_Text_Get_Line_Breaks_Adv_Callback :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Godot.PackedFloat32Array;
           Start       : Long_Long_Integer;
           Once        : Boolean;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := Shaped_Text_Get_Line_Breaks_Adv;
      procedure Shaped_Text_Get_Line_Breaks_Adv_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Line_Breaks_Adv
          (Extended, Shaped_Text_Get_Line_Breaks_Adv_Callback);
      Shaped_Text_Get_Line_Breaks_Callback :
        access function
          (Self        : in out Extended;
           Shaped      : Godot.RID;
           Width       : Long_Float;
           Start       : Long_Long_Integer;
           Break_Flags : Godot.TextServer.LineBreakFlag)
          return Godot.PackedInt32Array := Shaped_Text_Get_Line_Breaks;
      procedure Shaped_Text_Get_Line_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Line_Breaks
          (Extended, Shaped_Text_Get_Line_Breaks_Callback);
      Shaped_Text_Get_Word_Breaks_Callback :
        access function
          (Self                : in out Extended;
           Shaped              : Godot.RID;
           Grapheme_Flags      : Godot.TextServer.GraphemeFlag;
           Skip_Grapheme_Flags : Godot.TextServer.GraphemeFlag)
          return Godot.PackedInt32Array := Shaped_Text_Get_Word_Breaks;
      procedure Shaped_Text_Get_Word_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Word_Breaks
          (Extended, Shaped_Text_Get_Word_Breaks_Callback);
      Shaped_Text_Get_Trim_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Text_Get_Trim_Pos;
      procedure Shaped_Text_Get_Trim_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Trim_Pos
          (Extended, Shaped_Text_Get_Trim_Pos_Callback);
      Shaped_Text_Get_Ellipsis_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Text_Get_Ellipsis_Pos;
      procedure Shaped_Text_Get_Ellipsis_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Ellipsis_Pos
          (Extended, Shaped_Text_Get_Ellipsis_Pos_Callback);
      Shaped_Text_Get_Ellipsis_Glyph_Count_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Long_Integer := Shaped_Text_Get_Ellipsis_Glyph_Count;
      procedure Shaped_Text_Get_Ellipsis_Glyph_Count_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Ellipsis_Glyph_Count
          (Extended, Shaped_Text_Get_Ellipsis_Glyph_Count_Callback);
      Shaped_Text_Get_Ellipsis_Glyphs_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return System.Address := Shaped_Text_Get_Ellipsis_Glyphs;
      procedure Shaped_Text_Get_Ellipsis_Glyphs_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Ellipsis_Glyphs
          (Extended, Shaped_Text_Get_Ellipsis_Glyphs_Callback);
      Shaped_Text_Overrun_Trim_To_Width_Callback :
        access procedure
          (Self       : in out Extended;
           Shaped     : Godot.RID;
           Width      : Long_Float;
           Trim_Flags : Godot.TextServer.TextOverrunFlag) := Shaped_Text_Overrun_Trim_To_Width;
      procedure Shaped_Text_Overrun_Trim_To_Width_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Overrun_Trim_To_Width
          (Extended, Shaped_Text_Overrun_Trim_To_Width_Callback);
      Shaped_Text_Get_Objects_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.GArray := Shaped_Text_Get_Objects;
      procedure Shaped_Text_Get_Objects_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Objects
          (Extended, Shaped_Text_Get_Objects_Callback);
      Shaped_Text_Get_Object_Rect_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Rect2 := Shaped_Text_Get_Object_Rect;
      procedure Shaped_Text_Get_Object_Rect_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Object_Rect
          (Extended, Shaped_Text_Get_Object_Rect_Callback);
      Shaped_Text_Get_Object_Range_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Godot.Vector2i := Shaped_Text_Get_Object_Range;
      procedure Shaped_Text_Get_Object_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Object_Range
          (Extended, Shaped_Text_Get_Object_Range_Callback);
      Shaped_Text_Get_Object_Glyph_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Key    : Godot.Variant)
          return Long_Long_Integer := Shaped_Text_Get_Object_Glyph;
      procedure Shaped_Text_Get_Object_Glyph_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Object_Glyph
          (Extended, Shaped_Text_Get_Object_Glyph_Callback);
      Shaped_Text_Get_Size_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.Vector2 := Shaped_Text_Get_Size;
      procedure Shaped_Text_Get_Size_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Size
          (Extended, Shaped_Text_Get_Size_Callback);
      Shaped_Text_Get_Ascent_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := Shaped_Text_Get_Ascent;
      procedure Shaped_Text_Get_Ascent_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Ascent
          (Extended, Shaped_Text_Get_Ascent_Callback);
      Shaped_Text_Get_Descent_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := Shaped_Text_Get_Descent;
      procedure Shaped_Text_Get_Descent_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Descent
          (Extended, Shaped_Text_Get_Descent_Callback);
      Shaped_Text_Get_Width_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := Shaped_Text_Get_Width;
      procedure Shaped_Text_Get_Width_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Width
          (Extended, Shaped_Text_Get_Width_Callback);
      Shaped_Text_Get_Underline_Position_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := Shaped_Text_Get_Underline_Position;
      procedure Shaped_Text_Get_Underline_Position_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Underline_Position
          (Extended, Shaped_Text_Get_Underline_Position_Callback);
      Shaped_Text_Get_Underline_Thickness_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Long_Float := Shaped_Text_Get_Underline_Thickness;
      procedure Shaped_Text_Get_Underline_Thickness_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Underline_Thickness
          (Extended, Shaped_Text_Get_Underline_Thickness_Callback);
      Shaped_Text_Get_Dominant_Direction_In_Range_Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Get_Dominant_Direction_In_Range;
      procedure Shaped_Text_Get_Dominant_Direction_In_Range_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Dominant_Direction_In_Range
          (Extended, Shaped_Text_Get_Dominant_Direction_In_Range_Callback);
      Shaped_Text_Get_Carets_Callback :
        access procedure
          (Self     : in out Extended;
           Shaped   : Godot.RID;
           Position : Long_Long_Integer;
           R_Caret  : System.Address) := Shaped_Text_Get_Carets;
      procedure Shaped_Text_Get_Carets_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Carets
          (Extended, Shaped_Text_Get_Carets_Callback);
      Shaped_Text_Get_Selection_Callback :
        access function
          (Self      : in out Extended;
           Shaped    : Godot.RID;
           Start     : Long_Long_Integer;
           End_Value : Long_Long_Integer)
          return Godot.PackedVector2Array := Shaped_Text_Get_Selection;
      procedure Shaped_Text_Get_Selection_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Selection
          (Extended, Shaped_Text_Get_Selection_Callback);
      Shaped_Text_Hit_Test_Grapheme_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := Shaped_Text_Hit_Test_Grapheme;
      procedure Shaped_Text_Hit_Test_Grapheme_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Hit_Test_Grapheme
          (Extended, Shaped_Text_Hit_Test_Grapheme_Callback);
      Shaped_Text_Hit_Test_Position_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Coord  : Long_Float)
          return Long_Long_Integer := Shaped_Text_Hit_Test_Position;
      procedure Shaped_Text_Hit_Test_Position_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Hit_Test_Position
          (Extended, Shaped_Text_Hit_Test_Position_Callback);
      Shaped_Text_Draw_Callback :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Color_Value  : Godot.Color;
           Oversampling : Float) := Shaped_Text_Draw;
      procedure Shaped_Text_Draw_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Draw
          (Extended, Shaped_Text_Draw_Callback);
      Shaped_Text_Draw_Outline_Callback :
        access procedure
          (Self         : in out Extended;
           Shaped       : Godot.RID;
           Canvas       : Godot.RID;
           Pos          : Godot.Vector2;
           Clip_L       : Long_Float;
           Clip_R       : Long_Float;
           Outline_Size : Long_Long_Integer;
           Color_Value  : Godot.Color;
           Oversampling : Float) := Shaped_Text_Draw_Outline;
      procedure Shaped_Text_Draw_Outline_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Draw_Outline
          (Extended, Shaped_Text_Draw_Outline_Callback);
      Shaped_Text_Get_Grapheme_Bounds_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Godot.Vector2 := Shaped_Text_Get_Grapheme_Bounds;
      procedure Shaped_Text_Get_Grapheme_Bounds_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Grapheme_Bounds
          (Extended, Shaped_Text_Get_Grapheme_Bounds_Callback);
      Shaped_Text_Next_Grapheme_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Next_Grapheme_Pos;
      procedure Shaped_Text_Next_Grapheme_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Next_Grapheme_Pos
          (Extended, Shaped_Text_Next_Grapheme_Pos_Callback);
      Shaped_Text_Prev_Grapheme_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Prev_Grapheme_Pos;
      procedure Shaped_Text_Prev_Grapheme_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Prev_Grapheme_Pos
          (Extended, Shaped_Text_Prev_Grapheme_Pos_Callback);
      Shaped_Text_Get_Character_Breaks_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID)
          return Godot.PackedInt32Array := Shaped_Text_Get_Character_Breaks;
      procedure Shaped_Text_Get_Character_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Get_Character_Breaks
          (Extended, Shaped_Text_Get_Character_Breaks_Callback);
      Shaped_Text_Next_Character_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Next_Character_Pos;
      procedure Shaped_Text_Next_Character_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Next_Character_Pos
          (Extended, Shaped_Text_Next_Character_Pos_Callback);
      Shaped_Text_Prev_Character_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Prev_Character_Pos;
      procedure Shaped_Text_Prev_Character_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Prev_Character_Pos
          (Extended, Shaped_Text_Prev_Character_Pos_Callback);
      Shaped_Text_Closest_Character_Pos_Callback :
        access function
          (Self   : in out Extended;
           Shaped : Godot.RID;
           Pos    : Long_Long_Integer)
          return Long_Long_Integer := Shaped_Text_Closest_Character_Pos;
      procedure Shaped_Text_Closest_Character_Pos_Thunk
        is new Godot.Virtuals.TextServerExtension.Shaped_Text_Closest_Character_Pos
          (Extended, Shaped_Text_Closest_Character_Pos_Callback);
      Format_Number_Callback :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := Format_Number;
      procedure Format_Number_Thunk
        is new Godot.Virtuals.TextServerExtension.Format_Number
          (Extended, Format_Number_Callback);
      Parse_Number_Callback :
        access function
          (Self     : in out Extended;
           Number   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := Parse_Number;
      procedure Parse_Number_Thunk
        is new Godot.Virtuals.TextServerExtension.Parse_Number
          (Extended, Parse_Number_Callback);
      Percent_Sign_Callback :
        access function
          (Self     : in out Extended;
           Language : Godot.GString)
          return Godot.GString := Percent_Sign;
      procedure Percent_Sign_Thunk
        is new Godot.Virtuals.TextServerExtension.Percent_Sign
          (Extended, Percent_Sign_Callback);
      Strip_Diacritics_Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Godot.GString := Strip_Diacritics;
      procedure Strip_Diacritics_Thunk
        is new Godot.Virtuals.TextServerExtension.Strip_Diacritics
          (Extended, Strip_Diacritics_Callback);
      Is_Valid_Identifier_Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := Is_Valid_Identifier;
      procedure Is_Valid_Identifier_Thunk
        is new Godot.Virtuals.TextServerExtension.Is_Valid_Identifier
          (Extended, Is_Valid_Identifier_Callback);
      Is_Valid_Letter_Callback :
        access function
          (Self    : in out Extended;
           Unicode : Interfaces.Unsigned_64)
          return Boolean := Is_Valid_Letter;
      procedure Is_Valid_Letter_Thunk
        is new Godot.Virtuals.TextServerExtension.Is_Valid_Letter
          (Extended, Is_Valid_Letter_Callback);
      String_Get_Word_Breaks_Callback :
        access function
          (Self           : in out Extended;
           String         : Godot.GString;
           Language       : Godot.GString;
           Chars_Per_Line : Long_Long_Integer)
          return Godot.PackedInt32Array := String_Get_Word_Breaks;
      procedure String_Get_Word_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.String_Get_Word_Breaks
          (Extended, String_Get_Word_Breaks_Callback);
      String_Get_Character_Breaks_Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.PackedInt32Array := String_Get_Character_Breaks;
      procedure String_Get_Character_Breaks_Thunk
        is new Godot.Virtuals.TextServerExtension.String_Get_Character_Breaks
          (Extended, String_Get_Character_Breaks_Callback);
      Is_Confusable_Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString;
           Dict   : Godot.PackedStringArray)
          return Long_Long_Integer := Is_Confusable;
      procedure Is_Confusable_Thunk
        is new Godot.Virtuals.TextServerExtension.Is_Confusable
          (Extended, Is_Confusable_Callback);
      Spoof_Check_Callback :
        access function
          (Self   : in out Extended;
           String : Godot.GString)
          return Boolean := Spoof_Check;
      procedure Spoof_Check_Thunk
        is new Godot.Virtuals.TextServerExtension.Spoof_Check
          (Extended, Spoof_Check_Callback);
      String_To_Upper_Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := String_To_Upper;
      procedure String_To_Upper_Thunk
        is new Godot.Virtuals.TextServerExtension.String_To_Upper
          (Extended, String_To_Upper_Callback);
      String_To_Lower_Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := String_To_Lower;
      procedure String_To_Lower_Thunk
        is new Godot.Virtuals.TextServerExtension.String_To_Lower
          (Extended, String_To_Lower_Callback);
      String_To_Title_Callback :
        access function
          (Self     : in out Extended;
           String   : Godot.GString;
           Language : Godot.GString)
          return Godot.GString := String_To_Title;
      procedure String_To_Title_Thunk
        is new Godot.Virtuals.TextServerExtension.String_To_Title
          (Extended, String_To_Title_Callback);
      Parse_Structured_Text_Callback :
        access function
          (Self        : in out Extended;
           Parser_Type : Godot.TextServer.StructuredTextParser;
           Args        : Godot.GArray;
           Text        : Godot.GString)
          return Godot.GArray := Parse_Structured_Text;
      procedure Parse_Structured_Text_Thunk
        is new Godot.Virtuals.TextServerExtension.Parse_Structured_Text
          (Extended, Parse_Structured_Text_Callback);
      Cleanup_Callback :
        access procedure
          (Self : in out Extended) := Cleanup;
      procedure Cleanup_Thunk
        is new Godot.Virtuals.TextServerExtension.Cleanup
          (Extended, Cleanup_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "TextServerExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Feature /= null then
            Registry.Add_Virtual (Class, "_has_feature", Has_Feature_Thunk'Unrestricted_Access);
         end if;
         if Get_Name /= null then
            Registry.Add_Virtual (Class, "_get_name", Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Short_Name /= null then
            Registry.Add_Virtual (Class, "_get_short_name", Get_Short_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Features /= null then
            Registry.Add_Virtual (Class, "_get_features", Get_Features_Thunk'Unrestricted_Access);
         end if;
         if Free_Rid /= null then
            Registry.Add_Virtual (Class, "_free_rid", Free_Rid_Thunk'Unrestricted_Access);
         end if;
         if Has /= null then
            Registry.Add_Virtual (Class, "_has", Has_Thunk'Unrestricted_Access);
         end if;
         if Load_Support_Data /= null then
            Registry.Add_Virtual (Class, "_load_support_data", Load_Support_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Support_Data_Filename /= null then
            Registry.Add_Virtual (Class, "_get_support_data_filename",
              Get_Support_Data_Filename_Thunk'Unrestricted_Access);
         end if;
         if Get_Support_Data_Info /= null then
            Registry.Add_Virtual (Class, "_get_support_data_info", Get_Support_Data_Info_Thunk'Unrestricted_Access);
         end if;
         if Save_Support_Data /= null then
            Registry.Add_Virtual (Class, "_save_support_data", Save_Support_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Support_Data /= null then
            Registry.Add_Virtual (Class, "_get_support_data", Get_Support_Data_Thunk'Unrestricted_Access);
         end if;
         if Is_Locale_Using_Support_Data /= null then
            Registry.Add_Virtual (Class, "_is_locale_using_support_data",
              Is_Locale_Using_Support_Data_Thunk'Unrestricted_Access);
         end if;
         if Is_Locale_Right_To_Left /= null then
            Registry.Add_Virtual (Class, "_is_locale_right_to_left", Is_Locale_Right_To_Left_Thunk'Unrestricted_Access);
         end if;
         if Name_To_Tag /= null then
            Registry.Add_Virtual (Class, "_name_to_tag", Name_To_Tag_Thunk'Unrestricted_Access);
         end if;
         if Tag_To_Name /= null then
            Registry.Add_Virtual (Class, "_tag_to_name", Tag_To_Name_Thunk'Unrestricted_Access);
         end if;
         if Create_Font /= null then
            Registry.Add_Virtual (Class, "_create_font", Create_Font_Thunk'Unrestricted_Access);
         end if;
         if Create_Font_Linked_Variation /= null then
            Registry.Add_Virtual (Class, "_create_font_linked_variation",
              Create_Font_Linked_Variation_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Data /= null then
            Registry.Add_Virtual (Class, "_font_set_data", Font_Set_Data_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Data_Ptr /= null then
            Registry.Add_Virtual (Class, "_font_set_data_ptr", Font_Set_Data_Ptr_Thunk'Unrestricted_Access);
         end if;
         if Font_Validate /= null then
            Registry.Add_Virtual (Class, "_font_validate", Font_Validate_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Face_Index /= null then
            Registry.Add_Virtual (Class, "_font_set_face_index", Font_Set_Face_Index_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Face_Index /= null then
            Registry.Add_Virtual (Class, "_font_get_face_index", Font_Get_Face_Index_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Face_Count /= null then
            Registry.Add_Virtual (Class, "_font_get_face_count", Font_Get_Face_Count_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Style /= null then
            Registry.Add_Virtual (Class, "_font_set_style", Font_Set_Style_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Style /= null then
            Registry.Add_Virtual (Class, "_font_get_style", Font_Get_Style_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Name /= null then
            Registry.Add_Virtual (Class, "_font_set_name", Font_Set_Name_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Name /= null then
            Registry.Add_Virtual (Class, "_font_get_name", Font_Get_Name_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Ot_Name_Strings /= null then
            Registry.Add_Virtual (Class, "_font_get_ot_name_strings",
              Font_Get_Ot_Name_Strings_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Style_Name /= null then
            Registry.Add_Virtual (Class, "_font_set_style_name", Font_Set_Style_Name_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Style_Name /= null then
            Registry.Add_Virtual (Class, "_font_get_style_name", Font_Get_Style_Name_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Weight /= null then
            Registry.Add_Virtual (Class, "_font_set_weight", Font_Set_Weight_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Weight /= null then
            Registry.Add_Virtual (Class, "_font_get_weight", Font_Get_Weight_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Stretch /= null then
            Registry.Add_Virtual (Class, "_font_set_stretch", Font_Set_Stretch_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Stretch /= null then
            Registry.Add_Virtual (Class, "_font_get_stretch", Font_Get_Stretch_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Antialiasing /= null then
            Registry.Add_Virtual (Class, "_font_set_antialiasing", Font_Set_Antialiasing_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Antialiasing /= null then
            Registry.Add_Virtual (Class, "_font_get_antialiasing", Font_Get_Antialiasing_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Disable_Embedded_Bitmaps /= null then
            Registry.Add_Virtual (Class, "_font_set_disable_embedded_bitmaps",
              Font_Set_Disable_Embedded_Bitmaps_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Disable_Embedded_Bitmaps /= null then
            Registry.Add_Virtual (Class, "_font_get_disable_embedded_bitmaps",
              Font_Get_Disable_Embedded_Bitmaps_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Generate_Mipmaps /= null then
            Registry.Add_Virtual (Class, "_font_set_generate_mipmaps",
              Font_Set_Generate_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Generate_Mipmaps /= null then
            Registry.Add_Virtual (Class, "_font_get_generate_mipmaps",
              Font_Get_Generate_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Multichannel_Signed_Distance_Field /= null then
            Registry.Add_Virtual (Class, "_font_set_multichannel_signed_distance_field",
              Font_Set_Multichannel_Signed_Distance_Field_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Multichannel_Signed_Distance_Field /= null then
            Registry.Add_Virtual (Class, "_font_is_multichannel_signed_distance_field",
              Font_Is_Multichannel_Signed_Distance_Field_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Msdf_Pixel_Range /= null then
            Registry.Add_Virtual (Class, "_font_set_msdf_pixel_range",
              Font_Set_Msdf_Pixel_Range_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Msdf_Pixel_Range /= null then
            Registry.Add_Virtual (Class, "_font_get_msdf_pixel_range",
              Font_Get_Msdf_Pixel_Range_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Msdf_Size /= null then
            Registry.Add_Virtual (Class, "_font_set_msdf_size", Font_Set_Msdf_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Msdf_Size /= null then
            Registry.Add_Virtual (Class, "_font_get_msdf_size", Font_Get_Msdf_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Fixed_Size /= null then
            Registry.Add_Virtual (Class, "_font_set_fixed_size", Font_Set_Fixed_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Fixed_Size /= null then
            Registry.Add_Virtual (Class, "_font_get_fixed_size", Font_Get_Fixed_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Fixed_Size_Scale_Mode /= null then
            Registry.Add_Virtual (Class, "_font_set_fixed_size_scale_mode",
              Font_Set_Fixed_Size_Scale_Mode_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Fixed_Size_Scale_Mode /= null then
            Registry.Add_Virtual (Class, "_font_get_fixed_size_scale_mode",
              Font_Get_Fixed_Size_Scale_Mode_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Allow_System_Fallback /= null then
            Registry.Add_Virtual (Class, "_font_set_allow_system_fallback",
              Font_Set_Allow_System_Fallback_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Allow_System_Fallback /= null then
            Registry.Add_Virtual (Class, "_font_is_allow_system_fallback",
              Font_Is_Allow_System_Fallback_Thunk'Unrestricted_Access);
         end if;
         if Font_Clear_System_Fallback_Cache /= null then
            Registry.Add_Virtual (Class, "_font_clear_system_fallback_cache",
              Font_Clear_System_Fallback_Cache_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Force_Autohinter /= null then
            Registry.Add_Virtual (Class, "_font_set_force_autohinter",
              Font_Set_Force_Autohinter_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Force_Autohinter /= null then
            Registry.Add_Virtual (Class, "_font_is_force_autohinter",
              Font_Is_Force_Autohinter_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Modulate_Color_Glyphs /= null then
            Registry.Add_Virtual (Class, "_font_set_modulate_color_glyphs",
              Font_Set_Modulate_Color_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Modulate_Color_Glyphs /= null then
            Registry.Add_Virtual (Class, "_font_is_modulate_color_glyphs",
              Font_Is_Modulate_Color_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Palette_Count /= null then
            Registry.Add_Virtual (Class, "_font_get_palette_count", Font_Get_Palette_Count_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Palette_Name /= null then
            Registry.Add_Virtual (Class, "_font_get_palette_name", Font_Get_Palette_Name_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Palette_Colors /= null then
            Registry.Add_Virtual (Class, "_font_get_palette_colors", Font_Get_Palette_Colors_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Palette_Custom_Colors /= null then
            Registry.Add_Virtual (Class, "_font_set_palette_custom_colors",
              Font_Set_Palette_Custom_Colors_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Palette_Custom_Colors /= null then
            Registry.Add_Virtual (Class, "_font_get_palette_custom_colors",
              Font_Get_Palette_Custom_Colors_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Used_Palette /= null then
            Registry.Add_Virtual (Class, "_font_get_used_palette", Font_Get_Used_Palette_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Used_Palette /= null then
            Registry.Add_Virtual (Class, "_font_set_used_palette", Font_Set_Used_Palette_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Hinting /= null then
            Registry.Add_Virtual (Class, "_font_set_hinting", Font_Set_Hinting_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Hinting /= null then
            Registry.Add_Virtual (Class, "_font_get_hinting", Font_Get_Hinting_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Subpixel_Positioning /= null then
            Registry.Add_Virtual (Class, "_font_set_subpixel_positioning",
              Font_Set_Subpixel_Positioning_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Subpixel_Positioning /= null then
            Registry.Add_Virtual (Class, "_font_get_subpixel_positioning",
              Font_Get_Subpixel_Positioning_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Keep_Rounding_Remainders /= null then
            Registry.Add_Virtual (Class, "_font_set_keep_rounding_remainders",
              Font_Set_Keep_Rounding_Remainders_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Keep_Rounding_Remainders /= null then
            Registry.Add_Virtual (Class, "_font_get_keep_rounding_remainders",
              Font_Get_Keep_Rounding_Remainders_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Embolden /= null then
            Registry.Add_Virtual (Class, "_font_set_embolden", Font_Set_Embolden_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Embolden /= null then
            Registry.Add_Virtual (Class, "_font_get_embolden", Font_Get_Embolden_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Spacing /= null then
            Registry.Add_Virtual (Class, "_font_set_spacing", Font_Set_Spacing_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Spacing /= null then
            Registry.Add_Virtual (Class, "_font_get_spacing", Font_Get_Spacing_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Baseline_Offset /= null then
            Registry.Add_Virtual (Class, "_font_set_baseline_offset",
              Font_Set_Baseline_Offset_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Baseline_Offset /= null then
            Registry.Add_Virtual (Class, "_font_get_baseline_offset",
              Font_Get_Baseline_Offset_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Transform /= null then
            Registry.Add_Virtual (Class, "_font_set_transform", Font_Set_Transform_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Transform /= null then
            Registry.Add_Virtual (Class, "_font_get_transform", Font_Get_Transform_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Variation_Coordinates /= null then
            Registry.Add_Virtual (Class, "_font_set_variation_coordinates",
              Font_Set_Variation_Coordinates_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Variation_Coordinates /= null then
            Registry.Add_Virtual (Class, "_font_get_variation_coordinates",
              Font_Get_Variation_Coordinates_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Oversampling /= null then
            Registry.Add_Virtual (Class, "_font_set_oversampling", Font_Set_Oversampling_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Oversampling /= null then
            Registry.Add_Virtual (Class, "_font_get_oversampling", Font_Get_Oversampling_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Size_Cache_List /= null then
            Registry.Add_Virtual (Class, "_font_get_size_cache_list",
              Font_Get_Size_Cache_List_Thunk'Unrestricted_Access);
         end if;
         if Font_Clear_Size_Cache /= null then
            Registry.Add_Virtual (Class, "_font_clear_size_cache", Font_Clear_Size_Cache_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Size_Cache /= null then
            Registry.Add_Virtual (Class, "_font_remove_size_cache", Font_Remove_Size_Cache_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Size_Cache_Info /= null then
            Registry.Add_Virtual (Class, "_font_get_size_cache_info",
              Font_Get_Size_Cache_Info_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Ascent /= null then
            Registry.Add_Virtual (Class, "_font_set_ascent", Font_Set_Ascent_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Ascent /= null then
            Registry.Add_Virtual (Class, "_font_get_ascent", Font_Get_Ascent_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Descent /= null then
            Registry.Add_Virtual (Class, "_font_set_descent", Font_Set_Descent_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Descent /= null then
            Registry.Add_Virtual (Class, "_font_get_descent", Font_Get_Descent_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Underline_Position /= null then
            Registry.Add_Virtual (Class, "_font_set_underline_position",
              Font_Set_Underline_Position_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Underline_Position /= null then
            Registry.Add_Virtual (Class, "_font_get_underline_position",
              Font_Get_Underline_Position_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Underline_Thickness /= null then
            Registry.Add_Virtual (Class, "_font_set_underline_thickness",
              Font_Set_Underline_Thickness_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Underline_Thickness /= null then
            Registry.Add_Virtual (Class, "_font_get_underline_thickness",
              Font_Get_Underline_Thickness_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Scale /= null then
            Registry.Add_Virtual (Class, "_font_set_scale", Font_Set_Scale_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Scale /= null then
            Registry.Add_Virtual (Class, "_font_get_scale", Font_Get_Scale_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Texture_Count /= null then
            Registry.Add_Virtual (Class, "_font_get_texture_count", Font_Get_Texture_Count_Thunk'Unrestricted_Access);
         end if;
         if Font_Clear_Textures /= null then
            Registry.Add_Virtual (Class, "_font_clear_textures", Font_Clear_Textures_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Texture /= null then
            Registry.Add_Virtual (Class, "_font_remove_texture", Font_Remove_Texture_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Texture_Image /= null then
            Registry.Add_Virtual (Class, "_font_set_texture_image", Font_Set_Texture_Image_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Texture_Image /= null then
            Registry.Add_Virtual (Class, "_font_get_texture_image", Font_Get_Texture_Image_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Texture_Offsets /= null then
            Registry.Add_Virtual (Class, "_font_set_texture_offsets",
              Font_Set_Texture_Offsets_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Texture_Offsets /= null then
            Registry.Add_Virtual (Class, "_font_get_texture_offsets",
              Font_Get_Texture_Offsets_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_List /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_list", Font_Get_Glyph_List_Thunk'Unrestricted_Access);
         end if;
         if Font_Clear_Glyphs /= null then
            Registry.Add_Virtual (Class, "_font_clear_glyphs", Font_Clear_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Glyph /= null then
            Registry.Add_Virtual (Class, "_font_remove_glyph", Font_Remove_Glyph_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Advance /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_advance", Font_Get_Glyph_Advance_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Glyph_Advance /= null then
            Registry.Add_Virtual (Class, "_font_set_glyph_advance", Font_Set_Glyph_Advance_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Offset /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_offset", Font_Get_Glyph_Offset_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Glyph_Offset /= null then
            Registry.Add_Virtual (Class, "_font_set_glyph_offset", Font_Set_Glyph_Offset_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Size /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_size", Font_Get_Glyph_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Glyph_Size /= null then
            Registry.Add_Virtual (Class, "_font_set_glyph_size", Font_Set_Glyph_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Uv_Rect /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_uv_rect", Font_Get_Glyph_Uv_Rect_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Glyph_Uv_Rect /= null then
            Registry.Add_Virtual (Class, "_font_set_glyph_uv_rect", Font_Set_Glyph_Uv_Rect_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Texture_Idx /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_texture_idx",
              Font_Get_Glyph_Texture_Idx_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Glyph_Texture_Idx /= null then
            Registry.Add_Virtual (Class, "_font_set_glyph_texture_idx",
              Font_Set_Glyph_Texture_Idx_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Texture_Rid /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_texture_rid",
              Font_Get_Glyph_Texture_Rid_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Texture_Size /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_texture_size",
              Font_Get_Glyph_Texture_Size_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Contours /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_contours", Font_Get_Glyph_Contours_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Kerning_List /= null then
            Registry.Add_Virtual (Class, "_font_get_kerning_list", Font_Get_Kerning_List_Thunk'Unrestricted_Access);
         end if;
         if Font_Clear_Kerning_Map /= null then
            Registry.Add_Virtual (Class, "_font_clear_kerning_map", Font_Clear_Kerning_Map_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Kerning /= null then
            Registry.Add_Virtual (Class, "_font_remove_kerning", Font_Remove_Kerning_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Kerning /= null then
            Registry.Add_Virtual (Class, "_font_set_kerning", Font_Set_Kerning_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Kerning /= null then
            Registry.Add_Virtual (Class, "_font_get_kerning", Font_Get_Kerning_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Glyph_Index /= null then
            Registry.Add_Virtual (Class, "_font_get_glyph_index", Font_Get_Glyph_Index_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Char_From_Glyph_Index /= null then
            Registry.Add_Virtual (Class, "_font_get_char_from_glyph_index",
              Font_Get_Char_From_Glyph_Index_Thunk'Unrestricted_Access);
         end if;
         if Font_Has_Char /= null then
            Registry.Add_Virtual (Class, "_font_has_char", Font_Has_Char_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Supported_Chars /= null then
            Registry.Add_Virtual (Class, "_font_get_supported_chars",
              Font_Get_Supported_Chars_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Supported_Glyphs /= null then
            Registry.Add_Virtual (Class, "_font_get_supported_glyphs",
              Font_Get_Supported_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Font_Render_Range /= null then
            Registry.Add_Virtual (Class, "_font_render_range", Font_Render_Range_Thunk'Unrestricted_Access);
         end if;
         if Font_Render_Glyph /= null then
            Registry.Add_Virtual (Class, "_font_render_glyph", Font_Render_Glyph_Thunk'Unrestricted_Access);
         end if;
         if Font_Draw_Glyph /= null then
            Registry.Add_Virtual (Class, "_font_draw_glyph", Font_Draw_Glyph_Thunk'Unrestricted_Access);
         end if;
         if Font_Draw_Glyph_Outline /= null then
            Registry.Add_Virtual (Class, "_font_draw_glyph_outline", Font_Draw_Glyph_Outline_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Language_Supported /= null then
            Registry.Add_Virtual (Class, "_font_is_language_supported",
              Font_Is_Language_Supported_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Language_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_set_language_support_override",
              Font_Set_Language_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Language_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_get_language_support_override",
              Font_Get_Language_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Language_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_remove_language_support_override",
              Font_Remove_Language_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Language_Support_Overrides /= null then
            Registry.Add_Virtual (Class, "_font_get_language_support_overrides",
              Font_Get_Language_Support_Overrides_Thunk'Unrestricted_Access);
         end if;
         if Font_Is_Script_Supported /= null then
            Registry.Add_Virtual (Class, "_font_is_script_supported",
              Font_Is_Script_Supported_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Script_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_set_script_support_override",
              Font_Set_Script_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Script_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_get_script_support_override",
              Font_Get_Script_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Remove_Script_Support_Override /= null then
            Registry.Add_Virtual (Class, "_font_remove_script_support_override",
              Font_Remove_Script_Support_Override_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Script_Support_Overrides /= null then
            Registry.Add_Virtual (Class, "_font_get_script_support_overrides",
              Font_Get_Script_Support_Overrides_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Opentype_Feature_Overrides /= null then
            Registry.Add_Virtual (Class, "_font_set_opentype_feature_overrides",
              Font_Set_Opentype_Feature_Overrides_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Opentype_Feature_Overrides /= null then
            Registry.Add_Virtual (Class, "_font_get_opentype_feature_overrides",
              Font_Get_Opentype_Feature_Overrides_Thunk'Unrestricted_Access);
         end if;
         if Font_Supported_Feature_List /= null then
            Registry.Add_Virtual (Class, "_font_supported_feature_list",
              Font_Supported_Feature_List_Thunk'Unrestricted_Access);
         end if;
         if Font_Supported_Variation_List /= null then
            Registry.Add_Virtual (Class, "_font_supported_variation_list",
              Font_Supported_Variation_List_Thunk'Unrestricted_Access);
         end if;
         if Font_Get_Global_Oversampling /= null then
            Registry.Add_Virtual (Class, "_font_get_global_oversampling",
              Font_Get_Global_Oversampling_Thunk'Unrestricted_Access);
         end if;
         if Font_Set_Global_Oversampling /= null then
            Registry.Add_Virtual (Class, "_font_set_global_oversampling",
              Font_Set_Global_Oversampling_Thunk'Unrestricted_Access);
         end if;
         if Reference_Oversampling_Level /= null then
            Registry.Add_Virtual (Class, "_reference_oversampling_level",
              Reference_Oversampling_Level_Thunk'Unrestricted_Access);
         end if;
         if Unreference_Oversampling_Level /= null then
            Registry.Add_Virtual (Class, "_unreference_oversampling_level",
              Unreference_Oversampling_Level_Thunk'Unrestricted_Access);
         end if;
         if Get_Hex_Code_Box_Size /= null then
            Registry.Add_Virtual (Class, "_get_hex_code_box_size", Get_Hex_Code_Box_Size_Thunk'Unrestricted_Access);
         end if;
         if Draw_Hex_Code_Box /= null then
            Registry.Add_Virtual (Class, "_draw_hex_code_box", Draw_Hex_Code_Box_Thunk'Unrestricted_Access);
         end if;
         if Create_Shaped_Text /= null then
            Registry.Add_Virtual (Class, "_create_shaped_text", Create_Shaped_Text_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Clear /= null then
            Registry.Add_Virtual (Class, "_shaped_text_clear", Shaped_Text_Clear_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Duplicate /= null then
            Registry.Add_Virtual (Class, "_shaped_text_duplicate", Shaped_Text_Duplicate_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Direction /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_direction",
              Shaped_Text_Set_Direction_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Direction /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_direction",
              Shaped_Text_Get_Direction_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Inferred_Direction /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_inferred_direction",
              Shaped_Text_Get_Inferred_Direction_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Bidi_Override /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_bidi_override",
              Shaped_Text_Set_Bidi_Override_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Custom_Punctuation /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_custom_punctuation",
              Shaped_Text_Set_Custom_Punctuation_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Custom_Punctuation /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_custom_punctuation",
              Shaped_Text_Get_Custom_Punctuation_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Custom_Ellipsis /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_custom_ellipsis",
              Shaped_Text_Set_Custom_Ellipsis_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Custom_Ellipsis /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_custom_ellipsis",
              Shaped_Text_Get_Custom_Ellipsis_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Orientation /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_orientation",
              Shaped_Text_Set_Orientation_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Orientation /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_orientation",
              Shaped_Text_Get_Orientation_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Preserve_Invalid /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_preserve_invalid",
              Shaped_Text_Set_Preserve_Invalid_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Preserve_Invalid /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_preserve_invalid",
              Shaped_Text_Get_Preserve_Invalid_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Preserve_Control /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_preserve_control",
              Shaped_Text_Set_Preserve_Control_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Preserve_Control /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_preserve_control",
              Shaped_Text_Get_Preserve_Control_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Set_Spacing /= null then
            Registry.Add_Virtual (Class, "_shaped_text_set_spacing", Shaped_Text_Set_Spacing_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Spacing /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_spacing", Shaped_Text_Get_Spacing_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Add_String /= null then
            Registry.Add_Virtual (Class, "_shaped_text_add_string", Shaped_Text_Add_String_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Add_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_text_add_object", Shaped_Text_Add_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Resize_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_text_resize_object",
              Shaped_Text_Resize_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Has_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_text_has_object", Shaped_Text_Has_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Text /= null then
            Registry.Add_Virtual (Class, "_shaped_get_text", Shaped_Get_Text_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Span_Count /= null then
            Registry.Add_Virtual (Class, "_shaped_get_span_count", Shaped_Get_Span_Count_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Span_Meta /= null then
            Registry.Add_Virtual (Class, "_shaped_get_span_meta", Shaped_Get_Span_Meta_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Span_Embedded_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_get_span_embedded_object",
              Shaped_Get_Span_Embedded_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Span_Text /= null then
            Registry.Add_Virtual (Class, "_shaped_get_span_text", Shaped_Get_Span_Text_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Span_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_get_span_object", Shaped_Get_Span_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Set_Span_Update_Font /= null then
            Registry.Add_Virtual (Class, "_shaped_set_span_update_font",
              Shaped_Set_Span_Update_Font_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Count /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_count", Shaped_Get_Run_Count_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Text /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_text", Shaped_Get_Run_Text_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Range /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_range", Shaped_Get_Run_Range_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Glyph_Range /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_glyph_range",
              Shaped_Get_Run_Glyph_Range_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Font_Rid /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_font_rid", Shaped_Get_Run_Font_Rid_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Font_Size /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_font_size",
              Shaped_Get_Run_Font_Size_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Language /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_language", Shaped_Get_Run_Language_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Direction /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_direction",
              Shaped_Get_Run_Direction_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Get_Run_Object /= null then
            Registry.Add_Virtual (Class, "_shaped_get_run_object", Shaped_Get_Run_Object_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Substr /= null then
            Registry.Add_Virtual (Class, "_shaped_text_substr", Shaped_Text_Substr_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Parent /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_parent", Shaped_Text_Get_Parent_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Fit_To_Width /= null then
            Registry.Add_Virtual (Class, "_shaped_text_fit_to_width",
              Shaped_Text_Fit_To_Width_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Tab_Align /= null then
            Registry.Add_Virtual (Class, "_shaped_text_tab_align", Shaped_Text_Tab_Align_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Shape /= null then
            Registry.Add_Virtual (Class, "_shaped_text_shape", Shaped_Text_Shape_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Update_Breaks /= null then
            Registry.Add_Virtual (Class, "_shaped_text_update_breaks",
              Shaped_Text_Update_Breaks_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Update_Justification_Ops /= null then
            Registry.Add_Virtual (Class, "_shaped_text_update_justification_ops",
              Shaped_Text_Update_Justification_Ops_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Is_Ready /= null then
            Registry.Add_Virtual (Class, "_shaped_text_is_ready", Shaped_Text_Is_Ready_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Glyphs /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_glyphs", Shaped_Text_Get_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Sort_Logical /= null then
            Registry.Add_Virtual (Class, "_shaped_text_sort_logical",
              Shaped_Text_Sort_Logical_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Glyph_Count /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_glyph_count",
              Shaped_Text_Get_Glyph_Count_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Range /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_range", Shaped_Text_Get_Range_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Line_Breaks_Adv /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_line_breaks_adv",
              Shaped_Text_Get_Line_Breaks_Adv_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Line_Breaks /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_line_breaks",
              Shaped_Text_Get_Line_Breaks_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Word_Breaks /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_word_breaks",
              Shaped_Text_Get_Word_Breaks_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Trim_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_trim_pos",
              Shaped_Text_Get_Trim_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Ellipsis_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_ellipsis_pos",
              Shaped_Text_Get_Ellipsis_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Ellipsis_Glyph_Count /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_ellipsis_glyph_count",
              Shaped_Text_Get_Ellipsis_Glyph_Count_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Ellipsis_Glyphs /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_ellipsis_glyphs",
              Shaped_Text_Get_Ellipsis_Glyphs_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Overrun_Trim_To_Width /= null then
            Registry.Add_Virtual (Class, "_shaped_text_overrun_trim_to_width",
              Shaped_Text_Overrun_Trim_To_Width_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Objects /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_objects", Shaped_Text_Get_Objects_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Object_Rect /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_object_rect",
              Shaped_Text_Get_Object_Rect_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Object_Range /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_object_range",
              Shaped_Text_Get_Object_Range_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Object_Glyph /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_object_glyph",
              Shaped_Text_Get_Object_Glyph_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Size /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_size", Shaped_Text_Get_Size_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Ascent /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_ascent", Shaped_Text_Get_Ascent_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Descent /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_descent", Shaped_Text_Get_Descent_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Width /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_width", Shaped_Text_Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Underline_Position /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_underline_position",
              Shaped_Text_Get_Underline_Position_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Underline_Thickness /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_underline_thickness",
              Shaped_Text_Get_Underline_Thickness_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Dominant_Direction_In_Range /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_dominant_direction_in_range",
              Shaped_Text_Get_Dominant_Direction_In_Range_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Carets /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_carets", Shaped_Text_Get_Carets_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Selection /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_selection",
              Shaped_Text_Get_Selection_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Hit_Test_Grapheme /= null then
            Registry.Add_Virtual (Class, "_shaped_text_hit_test_grapheme",
              Shaped_Text_Hit_Test_Grapheme_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Hit_Test_Position /= null then
            Registry.Add_Virtual (Class, "_shaped_text_hit_test_position",
              Shaped_Text_Hit_Test_Position_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Draw /= null then
            Registry.Add_Virtual (Class, "_shaped_text_draw", Shaped_Text_Draw_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Draw_Outline /= null then
            Registry.Add_Virtual (Class, "_shaped_text_draw_outline",
              Shaped_Text_Draw_Outline_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Grapheme_Bounds /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_grapheme_bounds",
              Shaped_Text_Get_Grapheme_Bounds_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Next_Grapheme_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_next_grapheme_pos",
              Shaped_Text_Next_Grapheme_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Prev_Grapheme_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_prev_grapheme_pos",
              Shaped_Text_Prev_Grapheme_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Get_Character_Breaks /= null then
            Registry.Add_Virtual (Class, "_shaped_text_get_character_breaks",
              Shaped_Text_Get_Character_Breaks_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Next_Character_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_next_character_pos",
              Shaped_Text_Next_Character_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Prev_Character_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_prev_character_pos",
              Shaped_Text_Prev_Character_Pos_Thunk'Unrestricted_Access);
         end if;
         if Shaped_Text_Closest_Character_Pos /= null then
            Registry.Add_Virtual (Class, "_shaped_text_closest_character_pos",
              Shaped_Text_Closest_Character_Pos_Thunk'Unrestricted_Access);
         end if;
         if Format_Number /= null then
            Registry.Add_Virtual (Class, "_format_number", Format_Number_Thunk'Unrestricted_Access);
         end if;
         if Parse_Number /= null then
            Registry.Add_Virtual (Class, "_parse_number", Parse_Number_Thunk'Unrestricted_Access);
         end if;
         if Percent_Sign /= null then
            Registry.Add_Virtual (Class, "_percent_sign", Percent_Sign_Thunk'Unrestricted_Access);
         end if;
         if Strip_Diacritics /= null then
            Registry.Add_Virtual (Class, "_strip_diacritics", Strip_Diacritics_Thunk'Unrestricted_Access);
         end if;
         if Is_Valid_Identifier /= null then
            Registry.Add_Virtual (Class, "_is_valid_identifier", Is_Valid_Identifier_Thunk'Unrestricted_Access);
         end if;
         if Is_Valid_Letter /= null then
            Registry.Add_Virtual (Class, "_is_valid_letter", Is_Valid_Letter_Thunk'Unrestricted_Access);
         end if;
         if String_Get_Word_Breaks /= null then
            Registry.Add_Virtual (Class, "_string_get_word_breaks", String_Get_Word_Breaks_Thunk'Unrestricted_Access);
         end if;
         if String_Get_Character_Breaks /= null then
            Registry.Add_Virtual (Class, "_string_get_character_breaks",
              String_Get_Character_Breaks_Thunk'Unrestricted_Access);
         end if;
         if Is_Confusable /= null then
            Registry.Add_Virtual (Class, "_is_confusable", Is_Confusable_Thunk'Unrestricted_Access);
         end if;
         if Spoof_Check /= null then
            Registry.Add_Virtual (Class, "_spoof_check", Spoof_Check_Thunk'Unrestricted_Access);
         end if;
         if String_To_Upper /= null then
            Registry.Add_Virtual (Class, "_string_to_upper", String_To_Upper_Thunk'Unrestricted_Access);
         end if;
         if String_To_Lower /= null then
            Registry.Add_Virtual (Class, "_string_to_lower", String_To_Lower_Thunk'Unrestricted_Access);
         end if;
         if String_To_Title /= null then
            Registry.Add_Virtual (Class, "_string_to_title", String_To_Title_Thunk'Unrestricted_Access);
         end if;
         if Parse_Structured_Text /= null then
            Registry.Add_Virtual (Class, "_parse_structured_text", Parse_Structured_Text_Thunk'Unrestricted_Access);
         end if;
         if Cleanup /= null then
            Registry.Add_Virtual (Class, "_cleanup", Cleanup_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("TextServerExtension", Godot.TextServerExtension.TextServerExtension'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.TextServerExtension;
