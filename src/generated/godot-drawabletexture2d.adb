--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Material;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.DrawableTexture2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.DrawableTexture2D.DrawableTexture2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return DrawableTexture2D'Class is
   begin
      return DrawableTexture2D'Class (Runtime.Construct_Object ("DrawableTexture2D", DrawableTexture2D'Tag));
   end Create;

   Set_Format_Bind : Runtime.Method_Cache;

   procedure Set_Format
     (Self   : Godot.DrawableTexture2D.DrawableTexture2D;
      Format : Godot.DrawableTexture2D.DrawableFormat) is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DrawableTexture2D.DrawableFormat'Enum_Rep (Format);
   begin
      Runtime.Call (Set_Format_Bind, "DrawableTexture2D", "set_format", 2875673594,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Argument'Address], System.Null_Address);
   end Set_Format;

   Set_Use_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Set_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D; Mipmaps : Boolean) is
      Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Mipmaps);
   begin
      Runtime.Call (Set_Use_Mipmaps_Bind, "DrawableTexture2D", "set_use_mipmaps", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Mipmaps_Argument'Address], System.Null_Address);
   end Set_Use_Mipmaps;

   Get_Use_Mipmaps_Bind : Runtime.Method_Cache;

   function Get_Use_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Mipmaps_Bind, "DrawableTexture2D", "get_use_mipmaps", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Mipmaps;

   Setup_Bind : Runtime.Method_Cache;

   procedure Setup
     (Self        : Godot.DrawableTexture2D.DrawableTexture2D;
      Width       : Integer;
      Height      : Integer;
      Format      : Godot.DrawableTexture2D.DrawableFormat;
      Color_Value : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Use_Mipmaps : Boolean := False) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DrawableTexture2D.DrawableFormat'Enum_Rep (Format);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Use_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Mipmaps);
   begin
      Runtime.Call (Setup_Bind, "DrawableTexture2D", "setup", 674365339, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Format_Argument'Address, Color_Value_Argument'Address,
         Use_Mipmaps_Argument'Address], System.Null_Address);
   end Setup;

   Blit_Rect_Bind : Runtime.Method_Cache;

   procedure Blit_Rect
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Source         : Godot.Texture2D.Texture2D'Class;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Source_Argument : aliased constant System.Address := Godot.Handle (Source);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Blit_Rect_Bind, "DrawableTexture2D", "blit_rect", 319217173,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Source_Argument'Address,
         Modulate_Argument'Address, Mipmap_Argument'Address, Material_Value_Argument'Address], System.Null_Address);
   end Blit_Rect;

   procedure Blit_Rect
     (Self     : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect     : Godot.Rect2i;
      Source   : Godot.Texture2D.Texture2D'Class;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap   : Integer := 0) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Source_Argument : aliased constant System.Address := Godot.Handle (Source);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Blit_Rect_Bind, "DrawableTexture2D", "blit_rect", 319217173,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Source_Argument'Address,
         Modulate_Argument'Address, Mipmap_Argument'Address, Material_Value_Argument'Address], System.Null_Address);
   end Blit_Rect;

   Blit_Rect_Multi_Bind : Runtime.Method_Cache;

   procedure Blit_Rect_Multi
     (Self           : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect           : Godot.Rect2i;
      Sources        : Godot.GArray;
      Extra_Targets  : Godot.GArray;
      Modulate       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap         : Integer := 0;
      Material_Value : Godot.Material.Material'Class) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Blit_Rect_Multi_Bind, "DrawableTexture2D", "blit_rect_multi", 3074783066,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Sources.Value.Native'Address,
         Extra_Targets.Value.Native'Address, Modulate_Argument'Address, Mipmap_Argument'Address,
         Material_Value_Argument'Address], System.Null_Address);
   end Blit_Rect_Multi;

   procedure Blit_Rect_Multi
     (Self          : Godot.DrawableTexture2D.DrawableTexture2D;
      Rect          : Godot.Rect2i;
      Sources       : Godot.GArray;
      Extra_Targets : Godot.GArray;
      Modulate      : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Mipmap        : Integer := 0) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mipmap);
      Material_Value_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Blit_Rect_Multi_Bind, "DrawableTexture2D", "blit_rect_multi", 3074783066,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Sources.Value.Native'Address,
         Extra_Targets.Value.Native'Address, Modulate_Argument'Address, Mipmap_Argument'Address,
         Material_Value_Argument'Address], System.Null_Address);
   end Blit_Rect_Multi;

   Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Generate_Mipmaps (Self : Godot.DrawableTexture2D.DrawableTexture2D) is
   begin
      Runtime.Call (Generate_Mipmaps_Bind, "DrawableTexture2D", "generate_mipmaps", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Generate_Mipmaps;

   package body Extension is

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
         Shared.Start_Class;
         if Get_Image /= null then
            Shared.Add_Virtual ("_get_image", Get_Image_Thunk'Unrestricted_Access);
         end if;
         if Get_Format /= null then
            Shared.Add_Virtual ("_get_format", Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Get_Mipmap_Count /= null then
            Shared.Add_Virtual ("_get_mipmap_count", Get_Mipmap_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Width /= null then
            Shared.Add_Virtual ("_get_width", Get_Width_Thunk'Unrestricted_Access);
         end if;
         if Get_Height /= null then
            Shared.Add_Virtual ("_get_height", Get_Height_Thunk'Unrestricted_Access);
         end if;
         if Is_Pixel_Opaque /= null then
            Shared.Add_Virtual ("_is_pixel_opaque", Is_Pixel_Opaque_Thunk'Unrestricted_Access);
         end if;
         if Has_Alpha /= null then
            Shared.Add_Virtual ("_has_alpha", Has_Alpha_Thunk'Unrestricted_Access);
         end if;
         if Has_Mipmaps /= null then
            Shared.Add_Virtual ("_has_mipmaps", Has_Mipmaps_Thunk'Unrestricted_Access);
         end if;
         if Draw /= null then
            Shared.Add_Virtual ("_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Draw_Rect /= null then
            Shared.Add_Virtual ("_draw_rect", Draw_Rect_Thunk'Unrestricted_Access);
         end if;
         if Draw_Rect_Region /= null then
            Shared.Add_Virtual ("_draw_rect_region", Draw_Rect_Region_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("DrawableTexture2D", Godot.DrawableTexture2D.DrawableTexture2D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.DrawableTexture2D;
