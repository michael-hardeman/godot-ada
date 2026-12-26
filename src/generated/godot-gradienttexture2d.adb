--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Gradient;
with Godot.Image;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.Texture2D;

package body Godot.GradientTexture2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GradientTexture2D.GradientTexture2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GradientTexture2D'Class is
   begin
      return GradientTexture2D'Class (Runtime.Construct_Object ("GradientTexture2D", GradientTexture2D'Tag));
   end Create;

   Set_Gradient_Bind : Runtime.Method_Cache;

   procedure Set_Gradient
     (Self           : Godot.GradientTexture2D.GradientTexture2D;
      Gradient_Value : Godot.Gradient.Gradient'Class) is
      Gradient_Value_Argument : aliased constant System.Address := Godot.Handle (Gradient_Value);
   begin
      Runtime.Call (Set_Gradient_Bind, "GradientTexture2D", "set_gradient", 2756054477,
         Runtime.Not_Null (Godot.Handle (Self)), [Gradient_Value_Argument'Address], System.Null_Address);
   end Set_Gradient;

   Get_Gradient_Bind : Runtime.Method_Cache;

   function Get_Gradient (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Gradient.Gradient'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Gradient_Bind, "GradientTexture2D", "get_gradient", 132272999,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Gradient.Gradient'Class (Runtime.Wrap (Result, Godot.Gradient.Gradient'Tag, Owned => True));
   end Get_Gradient;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.GradientTexture2D.GradientTexture2D; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Width_Bind, "GradientTexture2D", "set_width", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Set_Height_Bind : Runtime.Method_Cache;

   procedure Set_Height (Self : Godot.GradientTexture2D.GradientTexture2D; Height : Integer) is
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_Height_Bind, "GradientTexture2D", "set_height", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Height;

   Set_Use_Hdr_Bind : Runtime.Method_Cache;

   procedure Set_Use_Hdr (Self : Godot.GradientTexture2D.GradientTexture2D; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Use_Hdr_Bind, "GradientTexture2D", "set_use_hdr", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Use_Hdr;

   Is_Using_Hdr_Bind : Runtime.Method_Cache;

   function Is_Using_Hdr (Self : Godot.GradientTexture2D.GradientTexture2D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Hdr_Bind, "GradientTexture2D", "is_using_hdr", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Hdr;

   Set_Fill_Bind : Runtime.Method_Cache;

   procedure Set_Fill (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_Value : Godot.GradientTexture2D.Fill) is
      Fill_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GradientTexture2D.Fill'Enum_Rep (Fill_Value);
   begin
      Runtime.Call (Set_Fill_Bind, "GradientTexture2D", "set_fill", 3623927636,
         Runtime.Not_Null (Godot.Handle (Self)), [Fill_Value_Argument'Address], System.Null_Address);
   end Set_Fill;

   Get_Fill_Bind : Runtime.Method_Cache;

   function Get_Fill (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.GradientTexture2D.Fill is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fill_Bind, "GradientTexture2D", "get_fill", 1876227217,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GradientTexture2D.Fill'Enum_Val (Result);
   end Get_Fill;

   Set_Fill_From_Bind : Runtime.Method_Cache;

   procedure Set_Fill_From (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_From : Godot.Vector2) is
      Fill_From_Argument : aliased constant Godot.Vector2 := Fill_From;
   begin
      Runtime.Call (Set_Fill_From_Bind, "GradientTexture2D", "set_fill_from", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Fill_From_Argument'Address], System.Null_Address);
   end Set_Fill_From;

   Get_Fill_From_Bind : Runtime.Method_Cache;

   function Get_Fill_From (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Fill_From_Bind, "GradientTexture2D", "get_fill_from", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Fill_From;

   Set_Fill_To_Bind : Runtime.Method_Cache;

   procedure Set_Fill_To (Self : Godot.GradientTexture2D.GradientTexture2D; Fill_To : Godot.Vector2) is
      Fill_To_Argument : aliased constant Godot.Vector2 := Fill_To;
   begin
      Runtime.Call (Set_Fill_To_Bind, "GradientTexture2D", "set_fill_to", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Fill_To_Argument'Address], System.Null_Address);
   end Set_Fill_To;

   Get_Fill_To_Bind : Runtime.Method_Cache;

   function Get_Fill_To (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Fill_To_Bind, "GradientTexture2D", "get_fill_to", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Fill_To;

   Set_Repeat_Bind : Runtime.Method_Cache;

   procedure Set_Repeat
     (Self   : Godot.GradientTexture2D.GradientTexture2D;
      Repeat : Godot.GradientTexture2D.Repeat_Kind) is
      Repeat_Argument : aliased constant Interfaces.Integer_64 := Godot.GradientTexture2D.Repeat_Kind'Enum_Rep (Repeat);
   begin
      Runtime.Call (Set_Repeat_Bind, "GradientTexture2D", "set_repeat", 1357597002,
         Runtime.Not_Null (Godot.Handle (Self)), [Repeat_Argument'Address], System.Null_Address);
   end Set_Repeat;

   Get_Repeat_Bind : Runtime.Method_Cache;

   function Get_Repeat (Self : Godot.GradientTexture2D.GradientTexture2D) return Godot.GradientTexture2D.Repeat_Kind is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Repeat_Bind, "GradientTexture2D", "get_repeat", 3351758665,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GradientTexture2D.Repeat_Kind'Enum_Val (Result);
   end Get_Repeat;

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
      Runtime.Register_Class ("GradientTexture2D", Godot.GradientTexture2D.GradientTexture2D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GradientTexture2D;
