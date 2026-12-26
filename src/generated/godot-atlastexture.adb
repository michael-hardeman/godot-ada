--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.AtlasTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AtlasTexture.AtlasTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return AtlasTexture'Class is
   begin
      return AtlasTexture'Class (Runtime.Construct_Object ("AtlasTexture", AtlasTexture'Tag));
   end Create;

   Set_Atlas_Bind : Runtime.Method_Cache;

   procedure Set_Atlas (Self : Godot.AtlasTexture.AtlasTexture; Atlas : Godot.Texture2D.Texture2D'Class) is
      Atlas_Argument : aliased constant System.Address := Godot.Handle (Atlas);
   begin
      Runtime.Call (Set_Atlas_Bind, "AtlasTexture", "set_atlas", 4051416890, Runtime.Not_Null (Godot.Handle (Self)),
         [Atlas_Argument'Address], System.Null_Address);
   end Set_Atlas;

   Get_Atlas_Bind : Runtime.Method_Cache;

   function Get_Atlas (Self : Godot.AtlasTexture.AtlasTexture) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Atlas_Bind, "AtlasTexture", "get_atlas", 3635182373, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Atlas;

   Set_Region_Bind : Runtime.Method_Cache;

   procedure Set_Region (Self : Godot.AtlasTexture.AtlasTexture; Region : Godot.Rect2) is
      Region_Argument : aliased constant Godot.Rect2 := Region;
   begin
      Runtime.Call (Set_Region_Bind, "AtlasTexture", "set_region", 2046264180, Runtime.Not_Null (Godot.Handle (Self)),
         [Region_Argument'Address], System.Null_Address);
   end Set_Region;

   Get_Region_Bind : Runtime.Method_Cache;

   function Get_Region (Self : Godot.AtlasTexture.AtlasTexture) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Region_Bind, "AtlasTexture", "get_region", 1639390495, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Region;

   Set_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Margin (Self : Godot.AtlasTexture.AtlasTexture; Margin : Godot.Rect2) is
      Margin_Argument : aliased constant Godot.Rect2 := Margin;
   begin
      Runtime.Call (Set_Margin_Bind, "AtlasTexture", "set_margin", 2046264180, Runtime.Not_Null (Godot.Handle (Self)),
         [Margin_Argument'Address], System.Null_Address);
   end Set_Margin;

   Get_Margin_Bind : Runtime.Method_Cache;

   function Get_Margin (Self : Godot.AtlasTexture.AtlasTexture) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Margin_Bind, "AtlasTexture", "get_margin", 1639390495, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Margin;

   Set_Filter_Clip_Bind : Runtime.Method_Cache;

   procedure Set_Filter_Clip (Self : Godot.AtlasTexture.AtlasTexture; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Filter_Clip_Bind, "AtlasTexture", "set_filter_clip", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Filter_Clip;

   Has_Filter_Clip_Bind : Runtime.Method_Cache;

   function Has_Filter_Clip (Self : Godot.AtlasTexture.AtlasTexture) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Filter_Clip_Bind, "AtlasTexture", "has_filter_clip", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Filter_Clip;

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
      Runtime.Register_Class ("AtlasTexture", Godot.AtlasTexture.AtlasTexture'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.AtlasTexture;
