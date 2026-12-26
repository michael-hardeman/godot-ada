--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Mesh;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.MeshTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MeshTexture.MeshTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MeshTexture'Class is
   begin
      return MeshTexture'Class (Runtime.Construct_Object ("MeshTexture", MeshTexture'Tag));
   end Create;

   Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Mesh (Self : Godot.MeshTexture.MeshTexture; Mesh_Value : Godot.Mesh.Mesh'Class) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
   begin
      Runtime.Call (Set_Mesh_Bind, "MeshTexture", "set_mesh", 194775623, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Value_Argument'Address], System.Null_Address);
   end Set_Mesh;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.MeshTexture.MeshTexture) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "MeshTexture", "get_mesh", 1808005922, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Owned => True));
   end Get_Mesh;

   Set_Image_Size_Bind : Runtime.Method_Cache;

   procedure Set_Image_Size (Self : Godot.MeshTexture.MeshTexture; Size : Godot.Vector2) is
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Set_Image_Size_Bind, "MeshTexture", "set_image_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Image_Size;

   Get_Image_Size_Bind : Runtime.Method_Cache;

   function Get_Image_Size (Self : Godot.MeshTexture.MeshTexture) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Image_Size_Bind, "MeshTexture", "get_image_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Image_Size;

   Set_Base_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Base_Texture (Self : Godot.MeshTexture.MeshTexture; Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Base_Texture_Bind, "MeshTexture", "set_base_texture", 4051416890,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Set_Base_Texture;

   Get_Base_Texture_Bind : Runtime.Method_Cache;

   function Get_Base_Texture (Self : Godot.MeshTexture.MeshTexture) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Base_Texture_Bind, "MeshTexture", "get_base_texture", 3635182373,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Base_Texture;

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
      Runtime.Register_Class ("MeshTexture", Godot.MeshTexture.MeshTexture'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MeshTexture;
