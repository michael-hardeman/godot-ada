--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.DPITexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.DPITexture.DPITexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return DPITexture'Class is
   begin
      return DPITexture'Class (Runtime.Construct_Object ("DPITexture", DPITexture'Tag));
   end Create;

   Create_From_String_Bind : Runtime.Method_Cache;

   function Create_From_String
     (Source     : Godot.GString;
      Scale      : Float := 1.0;
      Saturation : Float := 1.0;
      Color_Map  : Godot.Dictionary := Godot.Empty) return Godot.DPITexture.DPITexture'Class is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
      Saturation_Argument : aliased constant Long_Float := Long_Float (Saturation);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_From_String_Bind, "DPITexture", "create_from_string", 755140520, System.Null_Address,
         [Source.Value.Native'Address, Scale_Argument'Address, Saturation_Argument'Address,
         Color_Map.Value.Native'Address], Result'Address);
      return Godot.DPITexture.DPITexture'Class (Runtime.Wrap (Result, Godot.DPITexture.DPITexture'Tag, Owned => True));
   end Create_From_String;

   Set_Source_Bind : Runtime.Method_Cache;

   procedure Set_Source (Self : Godot.DPITexture.DPITexture; Source : Godot.GString) is
   begin
      Runtime.Call (Set_Source_Bind, "DPITexture", "set_source", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Source.Value.Native'Address], System.Null_Address);
   end Set_Source;

   Get_Source_Bind : Runtime.Method_Cache;

   function Get_Source (Self : Godot.DPITexture.DPITexture) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Source_Bind, "DPITexture", "get_source", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Source;

   Set_Fix_Alpha_Border_Bind : Runtime.Method_Cache;

   procedure Set_Fix_Alpha_Border (Self : Godot.DPITexture.DPITexture; Fix_Alpha_Border : Boolean) is
      Fix_Alpha_Border_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Fix_Alpha_Border);
   begin
      Runtime.Call (Set_Fix_Alpha_Border_Bind, "DPITexture", "set_fix_alpha_border", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Fix_Alpha_Border_Argument'Address], System.Null_Address);
   end Set_Fix_Alpha_Border;

   Get_Fix_Alpha_Border_Bind : Runtime.Method_Cache;

   function Get_Fix_Alpha_Border (Self : Godot.DPITexture.DPITexture) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Fix_Alpha_Border_Bind, "DPITexture", "get_fix_alpha_border", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Fix_Alpha_Border;

   Set_Premult_Alpha_Bind : Runtime.Method_Cache;

   procedure Set_Premult_Alpha (Self : Godot.DPITexture.DPITexture; Premult_Alpha : Boolean) is
      Premult_Alpha_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Premult_Alpha);
   begin
      Runtime.Call (Set_Premult_Alpha_Bind, "DPITexture", "set_premult_alpha", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Premult_Alpha_Argument'Address], System.Null_Address);
   end Set_Premult_Alpha;

   Get_Premult_Alpha_Bind : Runtime.Method_Cache;

   function Get_Premult_Alpha (Self : Godot.DPITexture.DPITexture) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Premult_Alpha_Bind, "DPITexture", "get_premult_alpha", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Premult_Alpha;

   Set_Base_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Base_Scale (Self : Godot.DPITexture.DPITexture; Base_Scale : Float) is
      Base_Scale_Argument : aliased constant Long_Float := Long_Float (Base_Scale);
   begin
      Runtime.Call (Set_Base_Scale_Bind, "DPITexture", "set_base_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Scale_Argument'Address], System.Null_Address);
   end Set_Base_Scale;

   Get_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Base_Scale (Self : Godot.DPITexture.DPITexture) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Base_Scale_Bind, "DPITexture", "get_base_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Base_Scale;

   Set_Saturation_Bind : Runtime.Method_Cache;

   procedure Set_Saturation (Self : Godot.DPITexture.DPITexture; Saturation : Float) is
      Saturation_Argument : aliased constant Long_Float := Long_Float (Saturation);
   begin
      Runtime.Call (Set_Saturation_Bind, "DPITexture", "set_saturation", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Saturation_Argument'Address], System.Null_Address);
   end Set_Saturation;

   Get_Saturation_Bind : Runtime.Method_Cache;

   function Get_Saturation (Self : Godot.DPITexture.DPITexture) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Saturation_Bind, "DPITexture", "get_saturation", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Saturation;

   Set_Color_Map_Bind : Runtime.Method_Cache;

   procedure Set_Color_Map (Self : Godot.DPITexture.DPITexture; Color_Map : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Color_Map_Bind, "DPITexture", "set_color_map", 4155329257,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Map.Value.Native'Address], System.Null_Address);
   end Set_Color_Map;

   Get_Color_Map_Bind : Runtime.Method_Cache;

   function Get_Color_Map (Self : Godot.DPITexture.DPITexture) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Color_Map_Bind, "DPITexture", "get_color_map", 3102165223,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Map;

   Set_Size_Override_Bind : Runtime.Method_Cache;

   procedure Set_Size_Override (Self : Godot.DPITexture.DPITexture; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Size_Override_Bind, "DPITexture", "set_size_override", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Size_Override;

   Get_Scaled_Rid_Bind : Runtime.Method_Cache;

   function Get_Scaled_Rid (Self : Godot.DPITexture.DPITexture) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Scaled_Rid_Bind, "DPITexture", "get_scaled_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scaled_Rid;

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
      Runtime.Register_Class ("DPITexture", Godot.DPITexture.DPITexture'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.DPITexture;
