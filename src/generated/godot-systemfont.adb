--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.SystemFont is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SystemFont.SystemFont do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SystemFont'Class is
   begin
      return SystemFont'Class (Runtime.Construct_Object ("SystemFont", SystemFont'Tag, Counted => True));
   end Create;

   Set_Antialiasing_Bind : Runtime.Method_Cache;

   procedure Set_Antialiasing (Self : Godot.SystemFont.SystemFont; Antialiasing : Godot.TextServer.FontAntialiasing) is
      Antialiasing_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.FontAntialiasing'Enum_Rep (Antialiasing);
   begin
      Runtime.Call (Set_Antialiasing_Bind, "SystemFont", "set_antialiasing", 1669900, Godot.Handle (Self),
         [Antialiasing_Argument'Address], System.Null_Address);
   end Set_Antialiasing;

   Get_Antialiasing_Bind : Runtime.Method_Cache;

   function Get_Antialiasing (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.FontAntialiasing is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Antialiasing_Bind, "SystemFont", "get_antialiasing", 4262718649, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.FontAntialiasing'Enum_Val (Result);
   end Get_Antialiasing;

   Set_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont; Disable_Embedded_Bitmaps : Boolean) is
      Disable_Embedded_Bitmaps_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Disable_Embedded_Bitmaps);
   begin
      Runtime.Call (Set_Disable_Embedded_Bitmaps_Bind, "SystemFont", "set_disable_embedded_bitmaps", 2586408642,
         Godot.Handle (Self), [Disable_Embedded_Bitmaps_Argument'Address], System.Null_Address);
   end Set_Disable_Embedded_Bitmaps;

   Get_Disable_Embedded_Bitmaps_Bind : Runtime.Method_Cache;

   function Get_Disable_Embedded_Bitmaps (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Disable_Embedded_Bitmaps_Bind, "SystemFont", "get_disable_embedded_bitmaps", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Disable_Embedded_Bitmaps;

   Set_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont; Generate_Mipmaps : Boolean) is
      Generate_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate_Mipmaps);
   begin
      Runtime.Call (Set_Generate_Mipmaps_Bind, "SystemFont", "set_generate_mipmaps", 2586408642, Godot.Handle (Self),
         [Generate_Mipmaps_Argument'Address], System.Null_Address);
   end Set_Generate_Mipmaps;

   Get_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   function Get_Generate_Mipmaps (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Generate_Mipmaps_Bind, "SystemFont", "get_generate_mipmaps", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Generate_Mipmaps;

   Set_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   procedure Set_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont; Allow_System_Fallback : Boolean) is
      Allow_System_Fallback_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_System_Fallback);
   begin
      Runtime.Call (Set_Allow_System_Fallback_Bind, "SystemFont", "set_allow_system_fallback", 2586408642,
         Godot.Handle (Self), [Allow_System_Fallback_Argument'Address], System.Null_Address);
   end Set_Allow_System_Fallback;

   Is_Allow_System_Fallback_Bind : Runtime.Method_Cache;

   function Is_Allow_System_Fallback (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Allow_System_Fallback_Bind, "SystemFont", "is_allow_system_fallback", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Allow_System_Fallback;

   Set_Force_Autohinter_Bind : Runtime.Method_Cache;

   procedure Set_Force_Autohinter (Self : Godot.SystemFont.SystemFont; Force_Autohinter : Boolean) is
      Force_Autohinter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Autohinter);
   begin
      Runtime.Call (Set_Force_Autohinter_Bind, "SystemFont", "set_force_autohinter", 2586408642, Godot.Handle (Self),
         [Force_Autohinter_Argument'Address], System.Null_Address);
   end Set_Force_Autohinter;

   Is_Force_Autohinter_Bind : Runtime.Method_Cache;

   function Is_Force_Autohinter (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Force_Autohinter_Bind, "SystemFont", "is_force_autohinter", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Force_Autohinter;

   Set_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   procedure Set_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont; Modulate : Boolean) is
      Modulate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Modulate);
   begin
      Runtime.Call (Set_Modulate_Color_Glyphs_Bind, "SystemFont", "set_modulate_color_glyphs", 2586408642,
         Godot.Handle (Self), [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate_Color_Glyphs;

   Is_Modulate_Color_Glyphs_Bind : Runtime.Method_Cache;

   function Is_Modulate_Color_Glyphs (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Modulate_Color_Glyphs_Bind, "SystemFont", "is_modulate_color_glyphs", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Modulate_Color_Glyphs;

   Set_Hinting_Bind : Runtime.Method_Cache;

   procedure Set_Hinting (Self : Godot.SystemFont.SystemFont; Hinting_Value : Godot.TextServer.Hinting) is
      Hinting_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Hinting'Enum_Rep (Hinting_Value);
   begin
      Runtime.Call (Set_Hinting_Bind, "SystemFont", "set_hinting", 1827459492, Godot.Handle (Self),
         [Hinting_Value_Argument'Address], System.Null_Address);
   end Set_Hinting;

   Get_Hinting_Bind : Runtime.Method_Cache;

   function Get_Hinting (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.Hinting is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hinting_Bind, "SystemFont", "get_hinting", 3683214614, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Hinting'Enum_Val (Result);
   end Get_Hinting;

   Set_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   procedure Set_Subpixel_Positioning
     (Self                 : Godot.SystemFont.SystemFont;
      Subpixel_Positioning : Godot.TextServer.SubpixelPositioning) is
      Subpixel_Positioning_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.SubpixelPositioning'Enum_Rep (Subpixel_Positioning);
   begin
      Runtime.Call (Set_Subpixel_Positioning_Bind, "SystemFont", "set_subpixel_positioning", 4225742182,
         Godot.Handle (Self), [Subpixel_Positioning_Argument'Address], System.Null_Address);
   end Set_Subpixel_Positioning;

   Get_Subpixel_Positioning_Bind : Runtime.Method_Cache;

   function Get_Subpixel_Positioning (Self : Godot.SystemFont.SystemFont) return Godot.TextServer.SubpixelPositioning is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Subpixel_Positioning_Bind, "SystemFont", "get_subpixel_positioning", 1069238588,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.SubpixelPositioning'Enum_Val (Result);
   end Get_Subpixel_Positioning;

   Set_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   procedure Set_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont; Keep_Rounding_Remainders : Boolean) is
      Keep_Rounding_Remainders_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Keep_Rounding_Remainders);
   begin
      Runtime.Call (Set_Keep_Rounding_Remainders_Bind, "SystemFont", "set_keep_rounding_remainders", 2586408642,
         Godot.Handle (Self), [Keep_Rounding_Remainders_Argument'Address], System.Null_Address);
   end Set_Keep_Rounding_Remainders;

   Get_Keep_Rounding_Remainders_Bind : Runtime.Method_Cache;

   function Get_Keep_Rounding_Remainders (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Keep_Rounding_Remainders_Bind, "SystemFont", "get_keep_rounding_remainders", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Keep_Rounding_Remainders;

   Set_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   procedure Set_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont; Msdf : Boolean) is
      Msdf_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Msdf);
   begin
      Runtime.Call (Set_Multichannel_Signed_Distance_Field_Bind, "SystemFont",
         "set_multichannel_signed_distance_field", 2586408642, Godot.Handle (Self), [Msdf_Argument'Address],
         System.Null_Address);
   end Set_Multichannel_Signed_Distance_Field;

   Is_Multichannel_Signed_Distance_Field_Bind : Runtime.Method_Cache;

   function Is_Multichannel_Signed_Distance_Field (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Multichannel_Signed_Distance_Field_Bind, "SystemFont", "is_multichannel_signed_distance_field",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Multichannel_Signed_Distance_Field;

   Set_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont; Msdf_Pixel_Range : Integer) is
      Msdf_Pixel_Range_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Pixel_Range);
   begin
      Runtime.Call (Set_Msdf_Pixel_Range_Bind, "SystemFont", "set_msdf_pixel_range", 1286410249, Godot.Handle (Self),
         [Msdf_Pixel_Range_Argument'Address], System.Null_Address);
   end Set_Msdf_Pixel_Range;

   Get_Msdf_Pixel_Range_Bind : Runtime.Method_Cache;

   function Get_Msdf_Pixel_Range (Self : Godot.SystemFont.SystemFont) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Pixel_Range_Bind, "SystemFont", "get_msdf_pixel_range", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Pixel_Range;

   Set_Msdf_Size_Bind : Runtime.Method_Cache;

   procedure Set_Msdf_Size (Self : Godot.SystemFont.SystemFont; Msdf_Size : Integer) is
      Msdf_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Msdf_Size);
   begin
      Runtime.Call (Set_Msdf_Size_Bind, "SystemFont", "set_msdf_size", 1286410249, Godot.Handle (Self),
         [Msdf_Size_Argument'Address], System.Null_Address);
   end Set_Msdf_Size;

   Get_Msdf_Size_Bind : Runtime.Method_Cache;

   function Get_Msdf_Size (Self : Godot.SystemFont.SystemFont) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Msdf_Size_Bind, "SystemFont", "get_msdf_size", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Msdf_Size;

   Set_Oversampling_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling (Self : Godot.SystemFont.SystemFont; Oversampling : Float) is
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Set_Oversampling_Bind, "SystemFont", "set_oversampling", 373806689, Godot.Handle (Self),
         [Oversampling_Argument'Address], System.Null_Address);
   end Set_Oversampling;

   Get_Oversampling_Bind : Runtime.Method_Cache;

   function Get_Oversampling (Self : Godot.SystemFont.SystemFont) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Oversampling_Bind, "SystemFont", "get_oversampling", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Oversampling;

   Get_Font_Names_Bind : Runtime.Method_Cache;

   function Get_Font_Names (Self : Godot.SystemFont.SystemFont) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_Names_Bind, "SystemFont", "get_font_names", 1139954409, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Names;

   Set_Font_Names_Bind : Runtime.Method_Cache;

   procedure Set_Font_Names (Self : Godot.SystemFont.SystemFont; Names : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Font_Names_Bind, "SystemFont", "set_font_names", 4015028928, Godot.Handle (Self),
         [Names.Value.Native'Address], System.Null_Address);
   end Set_Font_Names;

   Get_Font_Italic_Bind : Runtime.Method_Cache;

   function Get_Font_Italic (Self : Godot.SystemFont.SystemFont) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Font_Italic_Bind, "SystemFont", "get_font_italic", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Font_Italic;

   Set_Font_Italic_Bind : Runtime.Method_Cache;

   procedure Set_Font_Italic (Self : Godot.SystemFont.SystemFont; Italic : Boolean) is
      Italic_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Italic);
   begin
      Runtime.Call (Set_Font_Italic_Bind, "SystemFont", "set_font_italic", 2586408642, Godot.Handle (Self),
         [Italic_Argument'Address], System.Null_Address);
   end Set_Font_Italic;

   Set_Font_Weight_Bind : Runtime.Method_Cache;

   procedure Set_Font_Weight (Self : Godot.SystemFont.SystemFont; Weight : Integer) is
      Weight_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Weight);
   begin
      Runtime.Call (Set_Font_Weight_Bind, "SystemFont", "set_font_weight", 1286410249, Godot.Handle (Self),
         [Weight_Argument'Address], System.Null_Address);
   end Set_Font_Weight;

   Set_Font_Stretch_Bind : Runtime.Method_Cache;

   procedure Set_Font_Stretch (Self : Godot.SystemFont.SystemFont; Stretch : Integer) is
      Stretch_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Stretch);
   begin
      Runtime.Call (Set_Font_Stretch_Bind, "SystemFont", "set_font_stretch", 1286410249, Godot.Handle (Self),
         [Stretch_Argument'Address], System.Null_Address);
   end Set_Font_Stretch;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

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
         Class := Registry.New_Class (Name, "SystemFont", New_Instance'Unrestricted_Access,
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SystemFont", Godot.SystemFont.SystemFont'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.SystemFont;
