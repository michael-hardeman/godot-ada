--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Curve;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.CurveXYZTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CurveXYZTexture.CurveXYZTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return CurveXYZTexture'Class is
   begin
      return CurveXYZTexture'Class (Runtime.Construct_Object ("CurveXYZTexture", CurveXYZTexture'Tag, Counted => True));
   end Create;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.CurveXYZTexture.CurveXYZTexture; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Width_Bind, "CurveXYZTexture", "set_width", 1286410249, Godot.Handle (Self),
         [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Set_Curve_X_Bind : Runtime.Method_Cache;

   procedure Set_Curve_X (Self : Godot.CurveXYZTexture.CurveXYZTexture; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Curve_X_Bind, "CurveXYZTexture", "set_curve_x", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Curve_X;

   Get_Curve_X_Bind : Runtime.Method_Cache;

   function Get_Curve_X (Self : Godot.CurveXYZTexture.CurveXYZTexture) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Curve_X_Bind, "CurveXYZTexture", "get_curve_x", 2460114913, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Curve_X;

   Set_Curve_Y_Bind : Runtime.Method_Cache;

   procedure Set_Curve_Y (Self : Godot.CurveXYZTexture.CurveXYZTexture; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Curve_Y_Bind, "CurveXYZTexture", "set_curve_y", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Curve_Y;

   Get_Curve_Y_Bind : Runtime.Method_Cache;

   function Get_Curve_Y (Self : Godot.CurveXYZTexture.CurveXYZTexture) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Curve_Y_Bind, "CurveXYZTexture", "get_curve_y", 2460114913, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Curve_Y;

   Set_Curve_Z_Bind : Runtime.Method_Cache;

   procedure Set_Curve_Z (Self : Godot.CurveXYZTexture.CurveXYZTexture; Curve_Value : Godot.Curve.Curve'Class) is
      Curve_Value_Argument : aliased constant System.Address := Godot.Handle (Curve_Value);
   begin
      Runtime.Call (Set_Curve_Z_Bind, "CurveXYZTexture", "set_curve_z", 270443179, Godot.Handle (Self),
         [Curve_Value_Argument'Address], System.Null_Address);
   end Set_Curve_Z;

   Get_Curve_Z_Bind : Runtime.Method_Cache;

   function Get_Curve_Z (Self : Godot.CurveXYZTexture.CurveXYZTexture) return Godot.Curve.Curve'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Curve_Z_Bind, "CurveXYZTexture", "get_curve_z", 2460114913, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Curve.Curve'Class (Runtime.Wrap (Result, Godot.Curve.Curve'Tag, Counted => True, Owned => True));
   end Get_Curve_Z;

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
         Class := Registry.New_Class (Name, "CurveXYZTexture", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("CurveXYZTexture", Godot.CurveXYZTexture.CurveXYZTexture'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.CurveXYZTexture;
