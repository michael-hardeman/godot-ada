--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.Texture2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Texture2D.Texture2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Texture2D'Class is
   begin
      return Texture2D'Class (Runtime.Construct_Object ("Texture2D", Texture2D'Tag));
   end Create;

   Get_Format_Bind : Runtime.Method_Cache;

   function Get_Format (Self : Godot.Texture2D.Texture2D) return Godot.Image.Format is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Format_Bind, "Texture2D", "get_format", 3847873762, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Format'Enum_Val (Result);
   end Get_Format;

   Get_Mipmap_Count_Bind : Runtime.Method_Cache;

   function Get_Mipmap_Count (Self : Godot.Texture2D.Texture2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mipmap_Count_Bind, "Texture2D", "get_mipmap_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Mipmap_Count;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.Texture2D.Texture2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Width_Bind, "Texture2D", "get_width", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Width;

   Get_Height_Bind : Runtime.Method_Cache;

   function Get_Height (Self : Godot.Texture2D.Texture2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Height_Bind, "Texture2D", "get_height", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Height;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.Texture2D.Texture2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "Texture2D", "get_size", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Size;

   Has_Alpha_Bind : Runtime.Method_Cache;

   function Has_Alpha (Self : Godot.Texture2D.Texture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Alpha_Bind, "Texture2D", "has_alpha", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Alpha;

   Has_Mipmaps_Bind : Runtime.Method_Cache;

   function Has_Mipmaps (Self : Godot.Texture2D.Texture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Mipmaps_Bind, "Texture2D", "has_mipmaps", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Mipmaps;

   Draw_Bind : Runtime.Method_Cache;

   procedure Draw
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Position    : Godot.Vector2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
   begin
      Runtime.Call (Draw_Bind, "Texture2D", "draw", 2729649137, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Item_Argument'Address, Position_Argument'Address, Modulate_Argument'Address,
         Transpose_Argument'Address], System.Null_Address);
   end Draw;

   Draw_Rect_Bind : Runtime.Method_Cache;

   procedure Draw_Rect
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2;
      Tile        : Boolean;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Tile_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Tile);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
   begin
      Runtime.Call (Draw_Rect_Bind, "Texture2D", "draw_rect", 3499451691, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Item_Argument'Address, Rect_Argument'Address, Tile_Argument'Address, Modulate_Argument'Address,
         Transpose_Argument'Address], System.Null_Address);
   end Draw_Rect;

   Draw_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Draw_Rect_Region
     (Self        : Godot.Texture2D.Texture2D;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2;
      Src_Rect    : Godot.Rect2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose   : Boolean := False;
      Clip_Uv     : Boolean := True) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Clip_Uv_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clip_Uv);
   begin
      Runtime.Call (Draw_Rect_Region_Bind, "Texture2D", "draw_rect_region", 2963678660,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Item_Argument'Address, Rect_Argument'Address,
         Src_Rect_Argument'Address, Modulate_Argument'Address, Transpose_Argument'Address, Clip_Uv_Argument'Address],
         System.Null_Address);
   end Draw_Rect_Region;

   Get_Image_Bind : Runtime.Method_Cache;

   function Get_Image (Self : Godot.Texture2D.Texture2D) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Image_Bind, "Texture2D", "get_image", 4190603485, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Get_Image;

   Create_Placeholder_Bind : Runtime.Method_Cache;

   function Create_Placeholder (Self : Godot.Texture2D.Texture2D) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Placeholder_Bind, "Texture2D", "create_placeholder", 121922552,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Owned => True));
   end Create_Placeholder;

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
      Runtime.Register_Class ("Texture2D", Godot.Texture2D.Texture2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Texture2D;
