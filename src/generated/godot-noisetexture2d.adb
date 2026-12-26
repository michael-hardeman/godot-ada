--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Gradient;
with Godot.Image;
with Godot.Noise;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.NoiseTexture2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NoiseTexture2D.NoiseTexture2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return NoiseTexture2D'Class is
   begin
      return NoiseTexture2D'Class (Runtime.Construct_Object ("NoiseTexture2D", NoiseTexture2D'Tag, Counted => True));
   end Create;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.NoiseTexture2D.NoiseTexture2D; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Width_Bind, "NoiseTexture2D", "set_width", 1286410249, Godot.Handle (Self),
         [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.NoiseTexture2D.NoiseTexture2D; Height : Integer) is
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_Height_Bind, "NoiseTexture2D", "set_height", 1286410249, Godot.Handle (Self),
         [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Set_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Generate_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean) is
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
   begin
      Runtime.Call (Set_Generate_Mipmaps_Bind, "NoiseTexture2D", "set_generate_mipmaps", 2586408642,
         Godot.Handle (Self), [Invert_Argument'Address], System.Null_Address);
   end Set_Generate_Mipmaps;

   Is_Generating_Mipmaps_Bind : Runtime.Method_Cache;

   function Is_Generating_Mipmaps (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Generating_Mipmaps_Bind, "NoiseTexture2D", "is_generating_mipmaps", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Generating_Mipmaps;

   Set_Noise_Bind : Runtime.Method_Cache;

   procedure Set_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D; Noise_Value : Godot.Noise.Noise'Class) is
      Noise_Value_Argument : aliased constant System.Address := Godot.Handle (Noise_Value);
   begin
      Runtime.Call (Set_Noise_Bind, "NoiseTexture2D", "set_noise", 4135492439, Godot.Handle (Self),
         [Noise_Value_Argument'Address], System.Null_Address);
   end Set_Noise;

   Get_Noise_Bind : Runtime.Method_Cache;

   function Get_Noise (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Noise.Noise'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Noise_Bind, "NoiseTexture2D", "get_noise", 185851837, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Noise.Noise'Class (Runtime.Wrap (Result, Godot.Noise.Noise'Tag, Counted => True, Owned => True));
   end Get_Noise;

   Set_Color_Ramp_Bind : Runtime.Method_Cache;

   procedure Set_Color_Ramp
     (Self           : Godot.NoiseTexture2D.NoiseTexture2D;
      Gradient_Value : Godot.Gradient.Gradient'Class) is
      Gradient_Value_Argument : aliased constant System.Address := Godot.Handle (Gradient_Value);
   begin
      Runtime.Call (Set_Color_Ramp_Bind, "NoiseTexture2D", "set_color_ramp", 2756054477, Godot.Handle (Self),
         [Gradient_Value_Argument'Address], System.Null_Address);
   end Set_Color_Ramp;

   Get_Color_Ramp_Bind : Runtime.Method_Cache;

   function Get_Color_Ramp (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Color_Ramp_Bind, "NoiseTexture2D", "get_color_ramp", 132272999, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Counted => True,
         Owned => True));
   end Get_Color_Ramp;

   Set_Seamless_Bind : Runtime.Method_Cache;

   procedure Set_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless : Boolean) is
      Seamless_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Seamless);
   begin
      Runtime.Call (Set_Seamless_Bind, "NoiseTexture2D", "set_seamless", 2586408642, Godot.Handle (Self),
         [Seamless_Argument'Address], System.Null_Address);
   end Set_Seamless;

   Get_Seamless_Bind : Runtime.Method_Cache;

   function Get_Seamless (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Seamless_Bind, "NoiseTexture2D", "get_seamless", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Seamless;

   Set_Invert_Bind : Runtime.Method_Cache;

   procedure Set_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D; Invert : Boolean) is
      Invert_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Invert);
   begin
      Runtime.Call (Set_Invert_Bind, "NoiseTexture2D", "set_invert", 2586408642, Godot.Handle (Self),
         [Invert_Argument'Address], System.Null_Address);
   end Set_Invert;

   Get_Invert_Bind : Runtime.Method_Cache;

   function Get_Invert (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Invert_Bind, "NoiseTexture2D", "get_invert", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Invert;

   Set_In_3d_Space_Bind : Runtime.Method_Cache;

   procedure Set_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_In_3d_Space_Bind, "NoiseTexture2D", "set_in_3d_space", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_In_3d_Space;

   Is_In_3d_Space_Bind : Runtime.Method_Cache;

   function Is_In_3d_Space (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_3d_Space_Bind, "NoiseTexture2D", "is_in_3d_space", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_In_3d_Space;

   Set_As_Normal_Map_Bind : Runtime.Method_Cache;

   procedure Set_As_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D; As_Normal_Map : Boolean) is
      As_Normal_Map_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (As_Normal_Map);
   begin
      Runtime.Call (Set_As_Normal_Map_Bind, "NoiseTexture2D", "set_as_normal_map", 2586408642, Godot.Handle (Self),
         [As_Normal_Map_Argument'Address], System.Null_Address);
   end Set_As_Normal_Map;

   Is_Normal_Map_Bind : Runtime.Method_Cache;

   function Is_Normal_Map (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Normal_Map_Bind, "NoiseTexture2D", "is_normal_map", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normal_Map;

   Set_Normalize_Bind : Runtime.Method_Cache;

   procedure Set_Normalize (Self : Godot.NoiseTexture2D.NoiseTexture2D; Normalize : Boolean) is
      Normalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize);
   begin
      Runtime.Call (Set_Normalize_Bind, "NoiseTexture2D", "set_normalize", 2586408642, Godot.Handle (Self),
         [Normalize_Argument'Address], System.Null_Address);
   end Set_Normalize;

   Is_Normalized_Bind : Runtime.Method_Cache;

   function Is_Normalized (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Normalized_Bind, "NoiseTexture2D", "is_normalized", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Normalized;

   Set_Seamless_Blend_Skirt_Bind : Runtime.Method_Cache;

   procedure Set_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D; Seamless_Blend_Skirt : Float) is
      Seamless_Blend_Skirt_Argument : aliased constant Long_Float := Long_Float (Seamless_Blend_Skirt);
   begin
      Runtime.Call (Set_Seamless_Blend_Skirt_Bind, "NoiseTexture2D", "set_seamless_blend_skirt", 373806689,
         Godot.Handle (Self), [Seamless_Blend_Skirt_Argument'Address], System.Null_Address);
   end Set_Seamless_Blend_Skirt;

   Get_Seamless_Blend_Skirt_Bind : Runtime.Method_Cache;

   function Get_Seamless_Blend_Skirt (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Seamless_Blend_Skirt_Bind, "NoiseTexture2D", "get_seamless_blend_skirt", 191475506,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Seamless_Blend_Skirt;

   Set_Bump_Strength_Bind : Runtime.Method_Cache;

   procedure Set_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D; Bump_Strength : Float) is
      Bump_Strength_Argument : aliased constant Long_Float := Long_Float (Bump_Strength);
   begin
      Runtime.Call (Set_Bump_Strength_Bind, "NoiseTexture2D", "set_bump_strength", 373806689, Godot.Handle (Self),
         [Bump_Strength_Argument'Address], System.Null_Address);
   end Set_Bump_Strength;

   Get_Bump_Strength_Bind : Runtime.Method_Cache;

   function Get_Bump_Strength (Self : Godot.NoiseTexture2D.NoiseTexture2D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bump_Strength_Bind, "NoiseTexture2D", "get_bump_strength", 191475506, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Bump_Strength;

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
      Get_Image_Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Image'Class := Get_Image;
      procedure Get_Image_Thunk
        is new Godot.Virtuals.Texture2D.Get_Image
          (Extended, Get_Image_Callback);
      Get_Format_Callback :
        access function
          (Self : in out Extended)
          return Godot.Image.Format := Get_Format;
      procedure Get_Format_Thunk
        is new Godot.Virtuals.Texture2D.Get_Format
          (Extended, Get_Format_Callback);
      Get_Mipmap_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Mipmap_Count;
      procedure Get_Mipmap_Count_Thunk
        is new Godot.Virtuals.Texture2D.Get_Mipmap_Count
          (Extended, Get_Mipmap_Count_Callback);
      Get_Width_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Width;
      procedure Get_Width_Thunk
        is new Godot.Virtuals.Texture2D.Get_Width
          (Extended, Get_Width_Callback);
      Get_Height_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Height;
      procedure Get_Height_Thunk
        is new Godot.Virtuals.Texture2D.Get_Height
          (Extended, Get_Height_Callback);
      Is_Pixel_Opaque_Callback :
        access function
          (Self : in out Extended;
           X    : Integer;
           Y    : Integer)
          return Boolean := Is_Pixel_Opaque;
      procedure Is_Pixel_Opaque_Thunk
        is new Godot.Virtuals.Texture2D.Is_Pixel_Opaque
          (Extended, Is_Pixel_Opaque_Callback);
      Has_Alpha_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Alpha;
      procedure Has_Alpha_Thunk
        is new Godot.Virtuals.Texture2D.Has_Alpha
          (Extended, Has_Alpha_Callback);
      Has_Mipmaps_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Has_Mipmaps;
      procedure Has_Mipmaps_Thunk
        is new Godot.Virtuals.Texture2D.Has_Mipmaps
          (Extended, Has_Mipmaps_Callback);
      Draw_Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Pos            : Godot.Vector2;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.Texture2D.Draw
          (Extended, Draw_Callback);
      Draw_Rect_Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Tile           : Boolean;
           Modulate       : Godot.Color;
           Transpose      : Boolean) := Draw_Rect;
      procedure Draw_Rect_Thunk
        is new Godot.Virtuals.Texture2D.Draw_Rect
          (Extended, Draw_Rect_Callback);
      Draw_Rect_Region_Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2;
           Src_Rect       : Godot.Rect2;
           Modulate       : Godot.Color;
           Transpose      : Boolean;
           Clip_Uv        : Boolean) := Draw_Rect_Region;
      procedure Draw_Rect_Region_Thunk
        is new Godot.Virtuals.Texture2D.Draw_Rect_Region
          (Extended, Draw_Rect_Region_Callback);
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
         Class := Registry.New_Class (Name, "NoiseTexture2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Image /= null then
            Registry.Add_Virtual (Class, "_get_image", Get_Image_Thunk'Unrestricted_Access);
         end if;
         if Get_Format /= null then
            Registry.Add_Virtual (Class, "_get_format", Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Mipmap_Count /= null then
            Registry.Add_Virtual (Class, "_get_mipmap_count", Get_Mipmap_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Width /= null then
            Registry.Add_Virtual (Class, "_get_width", Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Get_Height /= null then
            Registry.Add_Virtual (Class, "_get_height", Get_Height_Thunk'Unrestricted_Access);
         end if;
         if Is_Pixel_Opaque /= null then
            Registry.Add_Virtual (Class, "_is_pixel_opaque", Is_Pixel_Opaque_Thunk'Unrestricted_Access);
         end if;
         if Has_Alpha /= null then
            Registry.Add_Virtual (Class, "_has_alpha", Has_Alpha_Thunk'Unrestricted_Access);
         end if;
         if Has_Mipmaps /= null then
            Registry.Add_Virtual (Class, "_has_mipmaps", Has_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Draw_Rect /= null then
            Registry.Add_Virtual (Class, "_draw_rect", Draw_Rect_Thunk'Unrestricted_Access);
         end if;
         if Draw_Rect_Region /= null then
            Registry.Add_Virtual (Class, "_draw_rect_region", Draw_Rect_Region_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("NoiseTexture2D", Godot.NoiseTexture2D.NoiseTexture2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NoiseTexture2D;
