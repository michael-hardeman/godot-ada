--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RenderingServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RenderingServer.RenderingServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return RenderingServer is
   begin
      return RenderingServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "RenderingServer"),
        RenderingServer'Tag, Owned => False));
   end Singleton;

   Texture_2d_Create_Bind : Runtime.Method_Cache;

   function Texture_2d_Create
     (Self        : Godot.RenderingServer.RenderingServer;
      Image_Value : Godot.Image.Image'Class) return Godot.RID is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_2d_Create_Bind, "RenderingServer", "texture_2d_create", 2010018390,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Value_Argument'Address], Result'Address);
      return Result;
   end Texture_2d_Create;

   Texture_2d_Layered_Create_Bind : Runtime.Method_Cache;

   function Texture_2d_Layered_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Layers       : Godot.GArray;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID is
      Layered_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureLayeredType'Enum_Rep (Layered_Type);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_2d_Layered_Create_Bind, "RenderingServer", "texture_2d_layered_create", 913689023,
         Runtime.Not_Null (Godot.Handle (Self)), [Layers.Value.Native'Address, Layered_Type_Argument'Address],
         Result'Address);
      return Result;
   end Texture_2d_Layered_Create;

   Texture_3d_Create_Bind : Runtime.Method_Cache;

   function Texture_3d_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Mipmaps      : Boolean;
      Data         : Godot.GArray) return Godot.RID is
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
      Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Mipmaps);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_3d_Create_Bind, "RenderingServer", "texture_3d_create", 4036838706,
         Runtime.Not_Null (Godot.Handle (Self)), [Format_Value_Argument'Address, Width_Argument'Address,
         Height_Argument'Address, Depth_Argument'Address, Mipmaps_Argument'Address, Data.Value.Native'Address],
         Result'Address);
      return Result;
   end Texture_3d_Create;

   Texture_Proxy_Create_Bind : Runtime.Method_Cache;

   function Texture_Proxy_Create (Self : Godot.RenderingServer.RenderingServer; Base : Godot.RID) return Godot.RID is
      Base_Argument : aliased constant Godot.RID := Base;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Proxy_Create_Bind, "RenderingServer", "texture_proxy_create", 41030802,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Argument'Address], Result'Address);
      return Result;
   end Texture_Proxy_Create;

   Texture_Create_From_Native_Handle_Bind : Runtime.Method_Cache;

   function Texture_Create_From_Native_Handle
     (Self          : Godot.RenderingServer.RenderingServer;
      Type_Value    : Godot.RenderingServer.TextureType;
      Format_Value  : Godot.Image.Format;
      Native_Handle : Interfaces.Unsigned_64;
      Width         : Integer;
      Height        : Integer;
      Depth         : Integer;
      Layers        : Integer := 1;
      Layered_Type  : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureType'Enum_Rep (Type_Value);
      Format_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.Image.Format'Enum_Rep (Format_Value);
      Native_Handle_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Native_Handle);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
      Layered_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureLayeredType'Enum_Rep (Layered_Type);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Create_From_Native_Handle_Bind, "RenderingServer", "texture_create_from_native_handle",
         1682977582, Runtime.Not_Null (Godot.Handle (Self)), [Type_Value_Argument'Address,
         Format_Value_Argument'Address, Native_Handle_Argument'Address, Width_Argument'Address,
         Height_Argument'Address, Depth_Argument'Address, Layers_Argument'Address, Layered_Type_Argument'Address],
         Result'Address);
      return Result;
   end Texture_Create_From_Native_Handle;

   Texture_Drawable_Create_Bind : Runtime.Method_Cache;

   function Texture_Drawable_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Width        : Integer;
      Height       : Integer;
      Format       : Godot.RenderingServer.TextureDrawableFormat;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      With_Mipmaps : Boolean := False) return Godot.RID is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureDrawableFormat'Enum_Rep (Format);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      With_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (With_Mipmaps);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Drawable_Create_Bind, "RenderingServer", "texture_drawable_create", 1993613667,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address, Height_Argument'Address,
         Format_Argument'Address, Color_Value_Argument'Address, With_Mipmaps_Argument'Address], Result'Address);
      return Result;
   end Texture_Drawable_Create;

   Texture_2d_Update_Bind : Runtime.Method_Cache;

   procedure Texture_2d_Update
     (Self        : Godot.RenderingServer.RenderingServer;
      Texture     : Godot.RID;
      Image_Value : Godot.Image.Image'Class;
      Layer       : Integer) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Texture_2d_Update_Bind, "RenderingServer", "texture_2d_update", 999539803,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Image_Value_Argument'Address,
         Layer_Argument'Address], System.Null_Address);
   end Texture_2d_Update;

   Texture_3d_Update_Bind : Runtime.Method_Cache;

   procedure Texture_3d_Update
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Data    : Godot.GArray) is
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Texture_3d_Update_Bind, "RenderingServer", "texture_3d_update", 684822712,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Texture_3d_Update;

   Texture_Proxy_Update_Bind : Runtime.Method_Cache;

   procedure Texture_Proxy_Update
     (Self     : Godot.RenderingServer.RenderingServer;
      Texture  : Godot.RID;
      Proxy_To : Godot.RID) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Proxy_To_Argument : aliased constant Godot.RID := Proxy_To;
   begin
      Runtime.Call (Texture_Proxy_Update_Bind, "RenderingServer", "texture_proxy_update", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Proxy_To_Argument'Address],
         System.Null_Address);
   end Texture_Proxy_Update;

   Texture_Drawable_Blit_Rect_Bind : Runtime.Method_Cache;

   procedure Texture_Drawable_Blit_Rect
     (Self            : Godot.RenderingServer.RenderingServer;
      Textures        : Godot.GArray;
      Rect            : Godot.Rect2i;
      Material        : Godot.RID;
      Modulate        : Godot.Color;
      Source_Textures : Godot.GArray;
      To_Mipmap       : Integer := 0) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Material_Argument : aliased constant Godot.RID := Material;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      To_Mipmap_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Mipmap);
   begin
      Runtime.Call (Texture_Drawable_Blit_Rect_Bind, "RenderingServer", "texture_drawable_blit_rect", 4077763890,
         Runtime.Not_Null (Godot.Handle (Self)), [Textures.Value.Native'Address, Rect_Argument'Address,
         Material_Argument'Address, Modulate_Argument'Address, Source_Textures.Value.Native'Address,
         To_Mipmap_Argument'Address], System.Null_Address);
   end Texture_Drawable_Blit_Rect;

   Texture_2d_Placeholder_Create_Bind : Runtime.Method_Cache;

   function Texture_2d_Placeholder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_2d_Placeholder_Create_Bind, "RenderingServer", "texture_2d_placeholder_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Texture_2d_Placeholder_Create;

   Texture_2d_Layered_Placeholder_Create_Bind : Runtime.Method_Cache;

   function Texture_2d_Layered_Placeholder_Create
     (Self         : Godot.RenderingServer.RenderingServer;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID is
      Layered_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureLayeredType'Enum_Rep (Layered_Type);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_2d_Layered_Placeholder_Create_Bind, "RenderingServer",
         "texture_2d_layered_placeholder_create", 1394585590, Runtime.Not_Null (Godot.Handle (Self)),
         [Layered_Type_Argument'Address], Result'Address);
      return Result;
   end Texture_2d_Layered_Placeholder_Create;

   Texture_3d_Placeholder_Create_Bind : Runtime.Method_Cache;

   function Texture_3d_Placeholder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_3d_Placeholder_Create_Bind, "RenderingServer", "texture_3d_placeholder_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Texture_3d_Placeholder_Create;

   Texture_2d_Get_Bind : Runtime.Method_Cache;

   function Texture_2d_Get
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID) return Godot.Image.Image'Class is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Texture_2d_Get_Bind, "RenderingServer", "texture_2d_get", 4206205781,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Texture_2d_Get;

   Texture_2d_Layer_Get_Bind : Runtime.Method_Cache;

   function Texture_2d_Layer_Get
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Layer   : Integer) return Godot.Image.Image'Class is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Texture_2d_Layer_Get_Bind, "RenderingServer", "texture_2d_layer_get", 2705440895,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Layer_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Texture_2d_Layer_Get;

   Texture_3d_Get_Bind : Runtime.Method_Cache;

   function Texture_3d_Get (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID) return Godot.GArray is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Texture_3d_Get_Bind, "RenderingServer", "texture_3d_get", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Texture_3d_Get;

   Texture_Drawable_Generate_Mipmaps_Bind : Runtime.Method_Cache;

   procedure Texture_Drawable_Generate_Mipmaps (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID) is
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Texture_Drawable_Generate_Mipmaps_Bind, "RenderingServer", "texture_drawable_generate_mipmaps",
         2722037293, Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], System.Null_Address);
   end Texture_Drawable_Generate_Mipmaps;

   Texture_Drawable_Get_Default_Material_Bind : Runtime.Method_Cache;

   function Texture_Drawable_Get_Default_Material (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Drawable_Get_Default_Material_Bind, "RenderingServer",
         "texture_drawable_get_default_material", 2944877500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Texture_Drawable_Get_Default_Material;

   Texture_Replace_Bind : Runtime.Method_Cache;

   procedure Texture_Replace
     (Self       : Godot.RenderingServer.RenderingServer;
      Texture    : Godot.RID;
      By_Texture : Godot.RID) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      By_Texture_Argument : aliased constant Godot.RID := By_Texture;
   begin
      Runtime.Call (Texture_Replace_Bind, "RenderingServer", "texture_replace", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, By_Texture_Argument'Address],
         System.Null_Address);
   end Texture_Replace;

   Texture_Replace_Compatible_Bind : Runtime.Method_Cache;

   procedure Texture_Replace_Compatible
     (Self       : Godot.RenderingServer.RenderingServer;
      Texture    : Godot.RID;
      By_Texture : Godot.RID) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      By_Texture_Argument : aliased constant Godot.RID := By_Texture;
   begin
      Runtime.Call (Texture_Replace_Compatible_Bind, "RenderingServer", "texture_replace_compatible", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, By_Texture_Argument'Address],
         System.Null_Address);
   end Texture_Replace_Compatible;

   Texture_Set_Size_Override_Bind : Runtime.Method_Cache;

   procedure Texture_Set_Size_Override
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Width   : Integer;
      Height  : Integer) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Texture_Set_Size_Override_Bind, "RenderingServer", "texture_set_size_override", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Width_Argument'Address,
         Height_Argument'Address], System.Null_Address);
   end Texture_Set_Size_Override;

   Texture_Set_Path_Bind : Runtime.Method_Cache;

   procedure Texture_Set_Path
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Path    : Godot.GString) is
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Texture_Set_Path_Bind, "RenderingServer", "texture_set_path", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Path.Value.Native'Address],
         System.Null_Address);
   end Texture_Set_Path;

   Texture_Get_Path_Bind : Runtime.Method_Cache;

   function Texture_Get_Path (Self : Godot.RenderingServer.RenderingServer; Texture : Godot.RID) return Godot.GString is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Texture_Get_Path_Bind, "RenderingServer", "texture_get_path", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Texture_Get_Path;

   Texture_Get_Format_Bind : Runtime.Method_Cache;

   function Texture_Get_Format
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID) return Godot.Image.Format is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Get_Format_Bind, "RenderingServer", "texture_get_format", 1932918979,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address], Result'Address);
      return Godot.Image.Format'Enum_Val (Result);
   end Texture_Get_Format;

   Texture_Set_Force_Redraw_If_Visible_Bind : Runtime.Method_Cache;

   procedure Texture_Set_Force_Redraw_If_Visible
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Enable  : Boolean) is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Texture_Set_Force_Redraw_If_Visible_Bind, "RenderingServer",
         "texture_set_force_redraw_if_visible", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Texture_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Texture_Set_Force_Redraw_If_Visible;

   Texture_Rd_Create_Bind : Runtime.Method_Cache;

   function Texture_Rd_Create
     (Self       : Godot.RenderingServer.RenderingServer;
      Rd_Texture : Godot.RID;
      Layer_Type : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID is
      Rd_Texture_Argument : aliased constant Godot.RID := Rd_Texture;
      Layer_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.TextureLayeredType'Enum_Rep (Layer_Type);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Rd_Create_Bind, "RenderingServer", "texture_rd_create", 1434128712,
         Runtime.Not_Null (Godot.Handle (Self)), [Rd_Texture_Argument'Address, Layer_Type_Argument'Address],
         Result'Address);
      return Result;
   end Texture_Rd_Create;

   Texture_Get_Rd_Texture_Bind : Runtime.Method_Cache;

   function Texture_Get_Rd_Texture
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Srgb    : Boolean := False) return Godot.RID is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Srgb_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Srgb);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Texture_Get_Rd_Texture_Bind, "RenderingServer", "texture_get_rd_texture", 2790148051,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Srgb_Argument'Address], Result'Address);
      return Result;
   end Texture_Get_Rd_Texture;

   Texture_Get_Native_Handle_Bind : Runtime.Method_Cache;

   function Texture_Get_Native_Handle
     (Self    : Godot.RenderingServer.RenderingServer;
      Texture : Godot.RID;
      Srgb    : Boolean := False) return Interfaces.Unsigned_64 is
      Texture_Argument : aliased constant Godot.RID := Texture;
      Srgb_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Srgb);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Texture_Get_Native_Handle_Bind, "RenderingServer", "texture_get_native_handle", 1834114100,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Srgb_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Texture_Get_Native_Handle;

   Shader_Create_Bind : Runtime.Method_Cache;

   function Shader_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shader_Create_Bind, "RenderingServer", "shader_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Shader_Create;

   Shader_Set_Code_Bind : Runtime.Method_Cache;

   procedure Shader_Set_Code
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Code   : Godot.GString) is
      Shader_Argument : aliased constant Godot.RID := Shader;
   begin
      Runtime.Call (Shader_Set_Code_Bind, "RenderingServer", "shader_set_code", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address, Code.Value.Native'Address],
         System.Null_Address);
   end Shader_Set_Code;

   Shader_Set_Path_Hint_Bind : Runtime.Method_Cache;

   procedure Shader_Set_Path_Hint
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Path   : Godot.GString) is
      Shader_Argument : aliased constant Godot.RID := Shader;
   begin
      Runtime.Call (Shader_Set_Path_Hint_Bind, "RenderingServer", "shader_set_path_hint", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address, Path.Value.Native'Address],
         System.Null_Address);
   end Shader_Set_Path_Hint;

   Shader_Get_Code_Bind : Runtime.Method_Cache;

   function Shader_Get_Code (Self : Godot.RenderingServer.RenderingServer; Shader : Godot.RID) return Godot.GString is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Shader_Get_Code_Bind, "RenderingServer", "shader_get_code", 642473191,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Shader_Get_Code;

   Get_Shader_Parameter_List_Bind : Runtime.Method_Cache;

   function Get_Shader_Parameter_List
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID) return Godot.GArray is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Shader_Parameter_List_Bind, "RenderingServer", "get_shader_parameter_list", 2684255073,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Shader_Parameter_List;

   Shader_Get_Parameter_Default_Bind : Runtime.Method_Cache;

   function Shader_Get_Parameter_Default
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Name   : Godot.StringName) return Godot.Variant is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Shader_Get_Parameter_Default_Bind, "RenderingServer", "shader_get_parameter_default", 2621281810,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Argument'Address, Name.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Shader_Get_Parameter_Default;

   Shader_Set_Default_Texture_Parameter_Bind : Runtime.Method_Cache;

   procedure Shader_Set_Default_Texture_Parameter
     (Self    : Godot.RenderingServer.RenderingServer;
      Shader  : Godot.RID;
      Name    : Godot.StringName;
      Texture : Godot.RID;
      Index   : Integer := 0) is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Shader_Set_Default_Texture_Parameter_Bind, "RenderingServer",
         "shader_set_default_texture_parameter", 4094001817, Runtime.Not_Null (Godot.Handle (Self)),
         [Shader_Argument'Address, Name.Value.Native'Address, Texture_Argument'Address, Index_Argument'Address],
         System.Null_Address);
   end Shader_Set_Default_Texture_Parameter;

   Shader_Get_Default_Texture_Parameter_Bind : Runtime.Method_Cache;

   function Shader_Get_Default_Texture_Parameter
     (Self   : Godot.RenderingServer.RenderingServer;
      Shader : Godot.RID;
      Name   : Godot.StringName;
      Index  : Integer := 0) return Godot.RID is
      Shader_Argument : aliased constant Godot.RID := Shader;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Shader_Get_Default_Texture_Parameter_Bind, "RenderingServer",
         "shader_get_default_texture_parameter", 1464608890, Runtime.Not_Null (Godot.Handle (Self)),
         [Shader_Argument'Address, Name.Value.Native'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Shader_Get_Default_Texture_Parameter;

   Material_Create_Bind : Runtime.Method_Cache;

   function Material_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Material_Create_Bind, "RenderingServer", "material_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Material_Create;

   Material_Set_Shader_Bind : Runtime.Method_Cache;

   procedure Material_Set_Shader
     (Self            : Godot.RenderingServer.RenderingServer;
      Shader_Material : Godot.RID;
      Shader          : Godot.RID) is
      Shader_Material_Argument : aliased constant Godot.RID := Shader_Material;
      Shader_Argument : aliased constant Godot.RID := Shader;
   begin
      Runtime.Call (Material_Set_Shader_Bind, "RenderingServer", "material_set_shader", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Shader_Material_Argument'Address, Shader_Argument'Address],
         System.Null_Address);
   end Material_Set_Shader;

   Material_Set_Param_Bind : Runtime.Method_Cache;

   procedure Material_Set_Param
     (Self      : Godot.RenderingServer.RenderingServer;
      Material  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Material_Set_Param_Bind, "RenderingServer", "material_set_param", 3477296213,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Argument'Address, Parameter.Value.Native'Address,
         Value.Value.Native'Address], System.Null_Address);
   end Material_Set_Param;

   Material_Get_Param_Bind : Runtime.Method_Cache;

   function Material_Get_Param
     (Self      : Godot.RenderingServer.RenderingServer;
      Material  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
      Material_Argument : aliased constant Godot.RID := Material;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Material_Get_Param_Bind, "RenderingServer", "material_get_param", 2621281810,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Argument'Address, Parameter.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Material_Get_Param;

   Material_Set_Render_Priority_Bind : Runtime.Method_Cache;

   procedure Material_Set_Render_Priority
     (Self     : Godot.RenderingServer.RenderingServer;
      Material : Godot.RID;
      Priority : Integer) is
      Material_Argument : aliased constant Godot.RID := Material;
      Priority_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Priority);
   begin
      Runtime.Call (Material_Set_Render_Priority_Bind, "RenderingServer", "material_set_render_priority", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Argument'Address, Priority_Argument'Address],
         System.Null_Address);
   end Material_Set_Render_Priority;

   Material_Set_Next_Pass_Bind : Runtime.Method_Cache;

   procedure Material_Set_Next_Pass
     (Self          : Godot.RenderingServer.RenderingServer;
      Material      : Godot.RID;
      Next_Material : Godot.RID) is
      Material_Argument : aliased constant Godot.RID := Material;
      Next_Material_Argument : aliased constant Godot.RID := Next_Material;
   begin
      Runtime.Call (Material_Set_Next_Pass_Bind, "RenderingServer", "material_set_next_pass", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Argument'Address, Next_Material_Argument'Address],
         System.Null_Address);
   end Material_Set_Next_Pass;

   Material_Set_Use_Debanding_Bind : Runtime.Method_Cache;

   procedure Material_Set_Use_Debanding (Self : Godot.RenderingServer.RenderingServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Material_Set_Use_Debanding_Bind, "RenderingServer", "material_set_use_debanding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Material_Set_Use_Debanding;

   Mesh_Create_From_Surfaces_Bind : Runtime.Method_Cache;

   function Mesh_Create_From_Surfaces
     (Self              : Godot.RenderingServer.RenderingServer;
      Surfaces          : Godot.GArray;
      Blend_Shape_Count : Integer := 0) return Godot.RID is
      Blend_Shape_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blend_Shape_Count);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Create_From_Surfaces_Bind, "RenderingServer", "mesh_create_from_surfaces", 4291747531,
         Runtime.Not_Null (Godot.Handle (Self)), [Surfaces.Value.Native'Address, Blend_Shape_Count_Argument'Address],
         Result'Address);
      return Result;
   end Mesh_Create_From_Surfaces;

   Mesh_Create_Bind : Runtime.Method_Cache;

   function Mesh_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Create_Bind, "RenderingServer", "mesh_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Mesh_Create;

   Mesh_Surface_Get_Format_Offset_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Offset
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer;
      Array_Index  : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Array_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Array_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Offset_Bind, "RenderingServer", "mesh_surface_get_format_offset",
         2981368685, Runtime.Not_Null (Godot.Handle (Self)), [Format_Argument'Address, Vertex_Count_Argument'Address,
         Array_Index_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Offset;

   Mesh_Surface_Get_Format_Vertex_Stride_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Vertex_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Vertex_Stride_Bind, "RenderingServer",
         "mesh_surface_get_format_vertex_stride", 3188363337, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Vertex_Count_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Vertex_Stride;

   Mesh_Surface_Get_Format_Normal_Tangent_Stride_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Normal_Tangent_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Normal_Tangent_Stride_Bind, "RenderingServer",
         "mesh_surface_get_format_normal_tangent_stride", 3188363337, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Vertex_Count_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Normal_Tangent_Stride;

   Mesh_Surface_Get_Format_Attribute_Stride_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Attribute_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Attribute_Stride_Bind, "RenderingServer",
         "mesh_surface_get_format_attribute_stride", 3188363337, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Vertex_Count_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Attribute_Stride;

   Mesh_Surface_Get_Format_Skin_Stride_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Skin_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Skin_Stride_Bind, "RenderingServer",
         "mesh_surface_get_format_skin_stride", 3188363337, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Vertex_Count_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Skin_Stride;

   Mesh_Surface_Get_Format_Index_Stride_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Format_Index_Stride
     (Self         : Godot.RenderingServer.RenderingServer;
      Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
      Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Format));
      Vertex_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vertex_Count);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Surface_Get_Format_Index_Stride_Bind, "RenderingServer",
         "mesh_surface_get_format_index_stride", 3188363337, Runtime.Not_Null (Godot.Handle (Self)),
         [Format_Argument'Address, Vertex_Count_Argument'Address], Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Mesh_Surface_Get_Format_Index_Stride;

   Mesh_Add_Surface_Bind : Runtime.Method_Cache;

   procedure Mesh_Add_Surface
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Godot.Dictionary) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
   begin
      Runtime.Call (Mesh_Add_Surface_Bind, "RenderingServer", "mesh_add_surface", 1217542888,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface.Value.Native'Address],
         System.Null_Address);
   end Mesh_Add_Surface;

   Mesh_Add_Surface_From_Arrays_Bind : Runtime.Method_Cache;

   procedure Mesh_Add_Surface_From_Arrays
     (Self            : Godot.RenderingServer.RenderingServer;
      Mesh            : Godot.RID;
      Primitive       : Godot.RenderingServer.PrimitiveType;
      Arrays          : Godot.GArray;
      Blend_Shapes    : Godot.GArray := Godot.Empty;
      Lods            : Godot.Dictionary := Godot.Empty;
      Compress_Format : Godot.RenderingServer.ArrayFormat := Godot.RenderingServer.ArrayFormat (0)) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Primitive_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.PrimitiveType'Enum_Rep (Primitive);
      Compress_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Compress_Format));
   begin
      Runtime.Call (Mesh_Add_Surface_From_Arrays_Bind, "RenderingServer", "mesh_add_surface_from_arrays", 2342446560,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Primitive_Argument'Address,
         Arrays.Value.Native'Address, Blend_Shapes.Value.Native'Address, Lods.Value.Native'Address,
         Compress_Format_Argument'Address], System.Null_Address);
   end Mesh_Add_Surface_From_Arrays;

   Mesh_Get_Blend_Shape_Count_Bind : Runtime.Method_Cache;

   function Mesh_Get_Blend_Shape_Count
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID) return Integer is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Get_Blend_Shape_Count_Bind, "RenderingServer", "mesh_get_blend_shape_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address], Result'Address);
      return Integer (Result);
   end Mesh_Get_Blend_Shape_Count;

   Mesh_Set_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   procedure Mesh_Set_Blend_Shape_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID;
      Mode : Godot.RenderingServer.BlendShapeMode) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.BlendShapeMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Mesh_Set_Blend_Shape_Mode_Bind, "RenderingServer", "mesh_set_blend_shape_mode", 1294662092,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Mesh_Set_Blend_Shape_Mode;

   Mesh_Get_Blend_Shape_Mode_Bind : Runtime.Method_Cache;

   function Mesh_Get_Blend_Shape_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Mesh : Godot.RID) return Godot.RenderingServer.BlendShapeMode is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Get_Blend_Shape_Mode_Bind, "RenderingServer", "mesh_get_blend_shape_mode", 4282291819,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address], Result'Address);
      return Godot.RenderingServer.BlendShapeMode'Enum_Val (Result);
   end Mesh_Get_Blend_Shape_Mode;

   Mesh_Surface_Set_Material_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Mesh     : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Mesh_Surface_Set_Material_Bind, "RenderingServer", "mesh_surface_set_material", 2310537182,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address,
         Material_Argument'Address], System.Null_Address);
   end Mesh_Surface_Set_Material;

   Mesh_Surface_Get_Material_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Material
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Surface_Get_Material_Bind, "RenderingServer", "mesh_surface_get_material", 1066463050,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Result;
   end Mesh_Surface_Get_Material;

   Mesh_Get_Surface_Bind : Runtime.Method_Cache;

   function Mesh_Get_Surface
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.Dictionary is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Mesh_Get_Surface_Bind, "RenderingServer", "mesh_get_surface", 186674697,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Mesh_Get_Surface;

   Mesh_Surface_Get_Arrays_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Arrays
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.GArray is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Mesh_Surface_Get_Arrays_Bind, "RenderingServer", "mesh_surface_get_arrays", 1778388067,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Mesh_Surface_Get_Arrays;

   Mesh_Surface_Get_Blend_Shape_Arrays_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Blend_Shape_Arrays
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.GArray is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Mesh_Surface_Get_Blend_Shape_Arrays_Bind, "RenderingServer",
         "mesh_surface_get_blend_shape_arrays", 1778388067, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Mesh_Surface_Get_Blend_Shape_Arrays;

   Mesh_Get_Surface_Count_Bind : Runtime.Method_Cache;

   function Mesh_Get_Surface_Count (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID) return Integer is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mesh_Get_Surface_Count_Bind, "RenderingServer", "mesh_get_surface_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address], Result'Address);
      return Integer (Result);
   end Mesh_Get_Surface_Count;

   Mesh_Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Mesh_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Mesh       : Godot.RID;
      Aabb_Value : Godot.AABB) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Mesh_Set_Custom_Aabb_Bind, "RenderingServer", "mesh_set_custom_aabb", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Aabb_Value_Argument'Address],
         System.Null_Address);
   end Mesh_Set_Custom_Aabb;

   Mesh_Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Mesh_Get_Custom_Aabb (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID) return Godot.AABB is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Mesh_Get_Custom_Aabb_Bind, "RenderingServer", "mesh_get_custom_aabb", 974181306,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address], Result'Address);
      return Result;
   end Mesh_Get_Custom_Aabb;

   Mesh_Surface_Remove_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Remove
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
   begin
      Runtime.Call (Mesh_Surface_Remove_Bind, "RenderingServer", "mesh_surface_remove", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address],
         System.Null_Address);
   end Mesh_Surface_Remove;

   Mesh_Clear_Bind : Runtime.Method_Cache;

   procedure Mesh_Clear (Self : Godot.RenderingServer.RenderingServer; Mesh : Godot.RID) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
   begin
      Runtime.Call (Mesh_Clear_Bind, "RenderingServer", "mesh_clear", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address], System.Null_Address);
   end Mesh_Clear;

   Mesh_Surface_Update_Vertex_Region_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Update_Vertex_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Mesh_Surface_Update_Vertex_Region_Bind, "RenderingServer", "mesh_surface_update_vertex_region",
         2900195149, Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address,
         Offset_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Mesh_Surface_Update_Vertex_Region;

   Mesh_Surface_Update_Attribute_Region_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Update_Attribute_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Mesh_Surface_Update_Attribute_Region_Bind, "RenderingServer",
         "mesh_surface_update_attribute_region", 2900195149, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address, Offset_Argument'Address, Data.Value.Native'Address],
         System.Null_Address);
   end Mesh_Surface_Update_Attribute_Region;

   Mesh_Surface_Update_Skin_Region_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Update_Skin_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Mesh_Surface_Update_Skin_Region_Bind, "RenderingServer", "mesh_surface_update_skin_region",
         2900195149, Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address,
         Offset_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Mesh_Surface_Update_Skin_Region;

   Mesh_Surface_Update_Index_Region_Bind : Runtime.Method_Cache;

   procedure Mesh_Surface_Update_Index_Region
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Offset_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Offset);
   begin
      Runtime.Call (Mesh_Surface_Update_Index_Region_Bind, "RenderingServer", "mesh_surface_update_index_region",
         2900195149, Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Surface_Argument'Address,
         Offset_Argument'Address, Data.Value.Native'Address], System.Null_Address);
   end Mesh_Surface_Update_Index_Region;

   Mesh_Surface_Get_Vertex_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Vertex_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Surface_Get_Vertex_Buffer_Rd_Rid_Bind, "RenderingServer",
         "mesh_surface_get_vertex_buffer_rd_rid", 1066463050, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Result;
   end Mesh_Surface_Get_Vertex_Buffer_Rd_Rid;

   Mesh_Surface_Get_Attribute_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Attribute_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Surface_Get_Attribute_Buffer_Rd_Rid_Bind, "RenderingServer",
         "mesh_surface_get_attribute_buffer_rd_rid", 1066463050, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Result;
   end Mesh_Surface_Get_Attribute_Buffer_Rd_Rid;

   Mesh_Surface_Get_Skin_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Skin_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Surface_Get_Skin_Buffer_Rd_Rid_Bind, "RenderingServer",
         "mesh_surface_get_skin_buffer_rd_rid", 1066463050, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Result;
   end Mesh_Surface_Get_Skin_Buffer_Rd_Rid;

   Mesh_Surface_Get_Index_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Mesh_Surface_Get_Index_Buffer_Rd_Rid
     (Self    : Godot.RenderingServer.RenderingServer;
      Mesh    : Godot.RID;
      Surface : Integer) return Godot.RID is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Mesh_Surface_Get_Index_Buffer_Rd_Rid_Bind, "RenderingServer",
         "mesh_surface_get_index_buffer_rd_rid", 1066463050, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Argument'Address, Surface_Argument'Address], Result'Address);
      return Result;
   end Mesh_Surface_Get_Index_Buffer_Rd_Rid;

   Mesh_Set_Shadow_Mesh_Bind : Runtime.Method_Cache;

   procedure Mesh_Set_Shadow_Mesh
     (Self        : Godot.RenderingServer.RenderingServer;
      Mesh        : Godot.RID;
      Shadow_Mesh : Godot.RID) is
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Shadow_Mesh_Argument : aliased constant Godot.RID := Shadow_Mesh;
   begin
      Runtime.Call (Mesh_Set_Shadow_Mesh_Bind, "RenderingServer", "mesh_set_shadow_mesh", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Mesh_Argument'Address, Shadow_Mesh_Argument'Address],
         System.Null_Address);
   end Mesh_Set_Shadow_Mesh;

   Multimesh_Create_Bind : Runtime.Method_Cache;

   function Multimesh_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Multimesh_Create_Bind, "RenderingServer", "multimesh_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Multimesh_Create;

   Multimesh_Allocate_Data_Bind : Runtime.Method_Cache;

   procedure Multimesh_Allocate_Data
     (Self               : Godot.RenderingServer.RenderingServer;
      Multimesh          : Godot.RID;
      Instances          : Integer;
      Transform_Format   : Godot.RenderingServer.MultimeshTransformFormat;
      Color_Format       : Boolean := False;
      Custom_Data_Format : Boolean := False;
      Use_Indirect       : Boolean := False) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Instances_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Instances);
      Transform_Format_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.MultimeshTransformFormat'Enum_Rep (Transform_Format);
      Color_Format_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Color_Format);
      Custom_Data_Format_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Custom_Data_Format);
      Use_Indirect_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Indirect);
   begin
      Runtime.Call (Multimesh_Allocate_Data_Bind, "RenderingServer", "multimesh_allocate_data", 557240154,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Instances_Argument'Address,
         Transform_Format_Argument'Address, Color_Format_Argument'Address, Custom_Data_Format_Argument'Address,
         Use_Indirect_Argument'Address], System.Null_Address);
   end Multimesh_Allocate_Data;

   Multimesh_Get_Instance_Count_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Instance_Count
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Integer is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Multimesh_Get_Instance_Count_Bind, "RenderingServer", "multimesh_get_instance_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Integer (Result);
   end Multimesh_Get_Instance_Count;

   Multimesh_Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Mesh      : Godot.RID) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Mesh_Argument : aliased constant Godot.RID := Mesh;
   begin
      Runtime.Call (Multimesh_Set_Mesh_Bind, "RenderingServer", "multimesh_set_mesh", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Mesh_Argument'Address],
         System.Null_Address);
   end Multimesh_Set_Mesh;

   Multimesh_Instance_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instance_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform3D) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Multimesh_Instance_Set_Transform_Bind, "RenderingServer", "multimesh_instance_set_transform",
         675327471, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Multimesh_Instance_Set_Transform;

   Multimesh_Instance_Set_Transform_2d_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instance_Set_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform2D) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Multimesh_Instance_Set_Transform_2d_Bind, "RenderingServer",
         "multimesh_instance_set_transform_2d", 736082694, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address, Index_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Multimesh_Instance_Set_Transform_2d;

   Multimesh_Instance_Set_Color_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instance_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Multimesh   : Godot.RID;
      Index       : Integer;
      Color_Value : Godot.Color) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Multimesh_Instance_Set_Color_Bind, "RenderingServer", "multimesh_instance_set_color", 176975443,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Multimesh_Instance_Set_Color;

   Multimesh_Instance_Set_Custom_Data_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instance_Set_Custom_Data
     (Self        : Godot.RenderingServer.RenderingServer;
      Multimesh   : Godot.RID;
      Index       : Integer;
      Custom_Data : Godot.Color) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Custom_Data_Argument : aliased constant Godot.Color := Custom_Data;
   begin
      Runtime.Call (Multimesh_Instance_Set_Custom_Data_Bind, "RenderingServer", "multimesh_instance_set_custom_data",
         176975443, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address,
         Custom_Data_Argument'Address], System.Null_Address);
   end Multimesh_Instance_Set_Custom_Data;

   Multimesh_Get_Mesh_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Mesh (Self : Godot.RenderingServer.RenderingServer; Multimesh : Godot.RID) return Godot.RID is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Multimesh_Get_Mesh_Bind, "RenderingServer", "multimesh_get_mesh", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Get_Mesh;

   Multimesh_Get_Aabb_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.AABB is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Multimesh_Get_Aabb_Bind, "RenderingServer", "multimesh_get_aabb", 974181306,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Get_Aabb;

   Multimesh_Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Multimesh  : Godot.RID;
      Aabb_Value : Godot.AABB) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Multimesh_Set_Custom_Aabb_Bind, "RenderingServer", "multimesh_set_custom_aabb", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Aabb_Value_Argument'Address],
         System.Null_Address);
   end Multimesh_Set_Custom_Aabb;

   Multimesh_Get_Custom_Aabb_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Custom_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.AABB is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Multimesh_Get_Custom_Aabb_Bind, "RenderingServer", "multimesh_get_custom_aabb", 974181306,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Get_Custom_Aabb;

   Multimesh_Instance_Get_Transform_Bind : Runtime.Method_Cache;

   function Multimesh_Instance_Get_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Transform3D is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Multimesh_Instance_Get_Transform_Bind, "RenderingServer", "multimesh_instance_get_transform",
         1050775521, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address],
         Result'Address);
      return Result;
   end Multimesh_Instance_Get_Transform;

   Multimesh_Instance_Get_Transform_2d_Bind : Runtime.Method_Cache;

   function Multimesh_Instance_Get_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Transform2D is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Multimesh_Instance_Get_Transform_2d_Bind, "RenderingServer",
         "multimesh_instance_get_transform_2d", 1324854622, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Instance_Get_Transform_2d;

   Multimesh_Instance_Get_Color_Bind : Runtime.Method_Cache;

   function Multimesh_Instance_Get_Color
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Color is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Multimesh_Instance_Get_Color_Bind, "RenderingServer", "multimesh_instance_get_color", 2946315076,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Instance_Get_Color;

   Multimesh_Instance_Get_Custom_Data_Bind : Runtime.Method_Cache;

   function Multimesh_Instance_Get_Custom_Data
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) return Godot.Color is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Multimesh_Instance_Get_Custom_Data_Bind, "RenderingServer", "multimesh_instance_get_custom_data",
         2946315076, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Index_Argument'Address],
         Result'Address);
      return Result;
   end Multimesh_Instance_Get_Custom_Data;

   Multimesh_Set_Visible_Instances_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Visible_Instances
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Visible   : Integer) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Visible_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Visible);
   begin
      Runtime.Call (Multimesh_Set_Visible_Instances_Bind, "RenderingServer", "multimesh_set_visible_instances",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Visible_Argument'Address],
         System.Null_Address);
   end Multimesh_Set_Visible_Instances;

   Multimesh_Get_Visible_Instances_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Visible_Instances
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Integer is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Multimesh_Get_Visible_Instances_Bind, "RenderingServer", "multimesh_get_visible_instances",
         2198884583, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Integer (Result);
   end Multimesh_Get_Visible_Instances;

   Multimesh_Set_Buffer_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Buffer
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Buffer    : Godot.PackedFloat32Array) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
   begin
      Runtime.Call (Multimesh_Set_Buffer_Bind, "RenderingServer", "multimesh_set_buffer", 2960552364,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Buffer.Value.Native'Address],
         System.Null_Address);
   end Multimesh_Set_Buffer;

   Multimesh_Get_Command_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Command_Buffer_Rd_Rid
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.RID is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Multimesh_Get_Command_Buffer_Rd_Rid_Bind, "RenderingServer",
         "multimesh_get_command_buffer_rd_rid", 3814569979, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Get_Command_Buffer_Rd_Rid;

   Multimesh_Get_Buffer_Rd_Rid_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Buffer_Rd_Rid
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.RID is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Multimesh_Get_Buffer_Rd_Rid_Bind, "RenderingServer", "multimesh_get_buffer_rd_rid", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result'Address);
      return Result;
   end Multimesh_Get_Buffer_Rd_Rid;

   Multimesh_Get_Buffer_Bind : Runtime.Method_Cache;

   function Multimesh_Get_Buffer
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) return Godot.PackedFloat32Array is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Multimesh_Get_Buffer_Bind, "RenderingServer", "multimesh_get_buffer", 3964669176,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Multimesh_Get_Buffer;

   Multimesh_Set_Buffer_Interpolated_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Buffer_Interpolated
     (Self            : Godot.RenderingServer.RenderingServer;
      Multimesh       : Godot.RID;
      Buffer          : Godot.PackedFloat32Array;
      Buffer_Previous : Godot.PackedFloat32Array) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
   begin
      Runtime.Call (Multimesh_Set_Buffer_Interpolated_Bind, "RenderingServer", "multimesh_set_buffer_interpolated",
         659844711, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address, Buffer.Value.Native'Address,
         Buffer_Previous.Value.Native'Address], System.Null_Address);
   end Multimesh_Set_Buffer_Interpolated;

   Multimesh_Set_Physics_Interpolated_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Physics_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Multimesh    : Godot.RID;
      Interpolated : Boolean) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Interpolated_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interpolated);
   begin
      Runtime.Call (Multimesh_Set_Physics_Interpolated_Bind, "RenderingServer", "multimesh_set_physics_interpolated",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Argument'Address,
         Interpolated_Argument'Address], System.Null_Address);
   end Multimesh_Set_Physics_Interpolated;

   Multimesh_Set_Physics_Interpolation_Quality_Bind : Runtime.Method_Cache;

   procedure Multimesh_Set_Physics_Interpolation_Quality
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Quality   : Godot.RenderingServer.MultimeshPhysicsInterpolationQuality) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.MultimeshPhysicsInterpolationQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Multimesh_Set_Physics_Interpolation_Quality_Bind, "RenderingServer",
         "multimesh_set_physics_interpolation_quality", 3934808223, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address, Quality_Argument'Address], System.Null_Address);
   end Multimesh_Set_Physics_Interpolation_Quality;

   Multimesh_Instance_Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instance_Reset_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID;
      Index     : Integer) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Multimesh_Instance_Reset_Physics_Interpolation_Bind, "RenderingServer",
         "multimesh_instance_reset_physics_interpolation", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Multimesh_Instance_Reset_Physics_Interpolation;

   Multimesh_Instances_Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Multimesh_Instances_Reset_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Multimesh : Godot.RID) is
      Multimesh_Argument : aliased constant Godot.RID := Multimesh;
   begin
      Runtime.Call (Multimesh_Instances_Reset_Physics_Interpolation_Bind, "RenderingServer",
         "multimesh_instances_reset_physics_interpolation", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Multimesh_Argument'Address], System.Null_Address);
   end Multimesh_Instances_Reset_Physics_Interpolation;

   Skeleton_Create_Bind : Runtime.Method_Cache;

   function Skeleton_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Skeleton_Create_Bind, "RenderingServer", "skeleton_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Skeleton_Create;

   Skeleton_Allocate_Data_Bind : Runtime.Method_Cache;

   procedure Skeleton_Allocate_Data
     (Self           : Godot.RenderingServer.RenderingServer;
      Skeleton       : Godot.RID;
      Bones          : Integer;
      Is_2d_Skeleton : Boolean := False) is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Bones_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bones);
      Is_2d_Skeleton_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_2d_Skeleton);
   begin
      Runtime.Call (Skeleton_Allocate_Data_Bind, "RenderingServer", "skeleton_allocate_data", 1904426712,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address, Bones_Argument'Address,
         Is_2d_Skeleton_Argument'Address], System.Null_Address);
   end Skeleton_Allocate_Data;

   Skeleton_Get_Bone_Count_Bind : Runtime.Method_Cache;

   function Skeleton_Get_Bone_Count
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID) return Integer is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Skeleton_Get_Bone_Count_Bind, "RenderingServer", "skeleton_get_bone_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address], Result'Address);
      return Integer (Result);
   end Skeleton_Get_Bone_Count;

   Skeleton_Bone_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Skeleton_Bone_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform3D) is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Skeleton_Bone_Set_Transform_Bind, "RenderingServer", "skeleton_bone_set_transform", 675327471,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address, Bone_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Skeleton_Bone_Set_Transform;

   Skeleton_Bone_Get_Transform_Bind : Runtime.Method_Cache;

   function Skeleton_Bone_Get_Transform
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID;
      Bone     : Integer) return Godot.Transform3D is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Skeleton_Bone_Get_Transform_Bind, "RenderingServer", "skeleton_bone_get_transform", 1050775521,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address, Bone_Argument'Address], Result'Address);
      return Result;
   end Skeleton_Bone_Get_Transform;

   Skeleton_Bone_Set_Transform_2d_Bind : Runtime.Method_Cache;

   procedure Skeleton_Bone_Set_Transform_2d
     (Self      : Godot.RenderingServer.RenderingServer;
      Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform2D) is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Skeleton_Bone_Set_Transform_2d_Bind, "RenderingServer", "skeleton_bone_set_transform_2d",
         736082694, Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address, Bone_Argument'Address,
         Transform_Argument'Address], System.Null_Address);
   end Skeleton_Bone_Set_Transform_2d;

   Skeleton_Bone_Get_Transform_2d_Bind : Runtime.Method_Cache;

   function Skeleton_Bone_Get_Transform_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Skeleton : Godot.RID;
      Bone     : Integer) return Godot.Transform2D is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Bone_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bone);
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Skeleton_Bone_Get_Transform_2d_Bind, "RenderingServer", "skeleton_bone_get_transform_2d",
         1324854622, Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address, Bone_Argument'Address],
         Result'Address);
      return Result;
   end Skeleton_Bone_Get_Transform_2d;

   Skeleton_Set_Base_Transform_2d_Bind : Runtime.Method_Cache;

   procedure Skeleton_Set_Base_Transform_2d
     (Self           : Godot.RenderingServer.RenderingServer;
      Skeleton       : Godot.RID;
      Base_Transform : Godot.Transform2D) is
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
      Base_Transform_Argument : aliased constant Godot.Transform2D := Base_Transform;
   begin
      Runtime.Call (Skeleton_Set_Base_Transform_2d_Bind, "RenderingServer", "skeleton_set_base_transform_2d",
         1246044741, Runtime.Not_Null (Godot.Handle (Self)), [Skeleton_Argument'Address,
         Base_Transform_Argument'Address], System.Null_Address);
   end Skeleton_Set_Base_Transform_2d;

   Directional_Light_Create_Bind : Runtime.Method_Cache;

   function Directional_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Directional_Light_Create_Bind, "RenderingServer", "directional_light_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Directional_Light_Create;

   Omni_Light_Create_Bind : Runtime.Method_Cache;

   function Omni_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Omni_Light_Create_Bind, "RenderingServer", "omni_light_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Omni_Light_Create;

   Spot_Light_Create_Bind : Runtime.Method_Cache;

   function Spot_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Spot_Light_Create_Bind, "RenderingServer", "spot_light_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Spot_Light_Create;

   Area_Light_Create_Bind : Runtime.Method_Cache;

   function Area_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Area_Light_Create_Bind, "RenderingServer", "area_light_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Area_Light_Create;

   Light_Set_Color_Bind : Runtime.Method_Cache;

   procedure Light_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color) is
      Light_Argument : aliased constant Godot.RID := Light;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Light_Set_Color_Bind, "RenderingServer", "light_set_color", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Light_Set_Color;

   Light_Set_Param_Bind : Runtime.Method_Cache;

   procedure Light_Set_Param
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Param : Godot.RenderingServer.LightParam;
      Value : Float) is
      Light_Argument : aliased constant Godot.RID := Light;
      Param_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.LightParam'Enum_Rep (Param);
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Light_Set_Param_Bind, "RenderingServer", "light_set_param", 501936875,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Param_Argument'Address,
         Value_Argument'Address], System.Null_Address);
   end Light_Set_Param;

   Light_Set_Shadow_Bind : Runtime.Method_Cache;

   procedure Light_Set_Shadow
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Light_Set_Shadow_Bind, "RenderingServer", "light_set_shadow", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Light_Set_Shadow;

   Light_Set_Projector_Bind : Runtime.Method_Cache;

   procedure Light_Set_Projector
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Texture : Godot.RID) is
      Light_Argument : aliased constant Godot.RID := Light;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Light_Set_Projector_Bind, "RenderingServer", "light_set_projector", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Light_Set_Projector;

   Light_Set_Negative_Bind : Runtime.Method_Cache;

   procedure Light_Set_Negative
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Light_Set_Negative_Bind, "RenderingServer", "light_set_negative", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Light_Set_Negative;

   Light_Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Light_Set_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Interfaces.Unsigned_32) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Light_Set_Cull_Mask_Bind, "RenderingServer", "light_set_cull_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Light_Set_Cull_Mask;

   Light_Set_Distance_Fade_Bind : Runtime.Method_Cache;

   procedure Light_Set_Distance_Fade
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Shadow      : Float;
      Length      : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
      Begin_Value_Argument : aliased constant Long_Float := Long_Float (Begin_Value);
      Shadow_Argument : aliased constant Long_Float := Long_Float (Shadow);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Light_Set_Distance_Fade_Bind, "RenderingServer", "light_set_distance_fade", 1622292572,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Enabled_Argument'Address,
         Begin_Value_Argument'Address, Shadow_Argument'Address, Length_Argument'Address], System.Null_Address);
   end Light_Set_Distance_Fade;

   Light_Set_Reverse_Cull_Face_Mode_Bind : Runtime.Method_Cache;

   procedure Light_Set_Reverse_Cull_Face_Mode
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Light_Set_Reverse_Cull_Face_Mode_Bind, "RenderingServer", "light_set_reverse_cull_face_mode",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Light_Set_Reverse_Cull_Face_Mode;

   Light_Set_Shadow_Caster_Mask_Bind : Runtime.Method_Cache;

   procedure Light_Set_Shadow_Caster_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Interfaces.Unsigned_32) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Light_Set_Shadow_Caster_Mask_Bind, "RenderingServer", "light_set_shadow_caster_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Light_Set_Shadow_Caster_Mask;

   Light_Set_Bake_Mode_Bind : Runtime.Method_Cache;

   procedure Light_Set_Bake_Mode
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Bake_Mode : Godot.RenderingServer.LightBakeMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Bake_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.LightBakeMode'Enum_Rep (Bake_Mode);
   begin
      Runtime.Call (Light_Set_Bake_Mode_Bind, "RenderingServer", "light_set_bake_mode", 1048525260,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Bake_Mode_Argument'Address],
         System.Null_Address);
   end Light_Set_Bake_Mode;

   Light_Set_Max_Sdfgi_Cascade_Bind : Runtime.Method_Cache;

   procedure Light_Set_Max_Sdfgi_Cascade
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Cascade : Interfaces.Unsigned_32) is
      Light_Argument : aliased constant Godot.RID := Light;
      Cascade_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cascade);
   begin
      Runtime.Call (Light_Set_Max_Sdfgi_Cascade_Bind, "RenderingServer", "light_set_max_sdfgi_cascade", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Cascade_Argument'Address],
         System.Null_Address);
   end Light_Set_Max_Sdfgi_Cascade;

   Light_Set_Allow_Contact_Shadows_Bind : Runtime.Method_Cache;

   procedure Light_Set_Allow_Contact_Shadows
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Light_Set_Allow_Contact_Shadows_Bind, "RenderingServer", "light_set_allow_contact_shadows",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Light_Set_Allow_Contact_Shadows;

   Light_Omni_Set_Shadow_Mode_Bind : Runtime.Method_Cache;

   procedure Light_Omni_Set_Shadow_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightOmniShadowMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.LightOmniShadowMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Light_Omni_Set_Shadow_Mode_Bind, "RenderingServer", "light_omni_set_shadow_mode", 2552677200,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Light_Omni_Set_Shadow_Mode;

   Light_Directional_Set_Shadow_Mode_Bind : Runtime.Method_Cache;

   procedure Light_Directional_Set_Shadow_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalShadowMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.LightDirectionalShadowMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Light_Directional_Set_Shadow_Mode_Bind, "RenderingServer", "light_directional_set_shadow_mode",
         380462970, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Light_Directional_Set_Shadow_Mode;

   Light_Directional_Set_Blend_Splits_Bind : Runtime.Method_Cache;

   procedure Light_Directional_Set_Blend_Splits
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Light_Directional_Set_Blend_Splits_Bind, "RenderingServer", "light_directional_set_blend_splits",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Light_Directional_Set_Blend_Splits;

   Light_Directional_Set_Sky_Mode_Bind : Runtime.Method_Cache;

   procedure Light_Directional_Set_Sky_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalSkyMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.LightDirectionalSkyMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Light_Directional_Set_Sky_Mode_Bind, "RenderingServer", "light_directional_set_sky_mode",
         2559740754, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Light_Directional_Set_Sky_Mode;

   Light_Area_Set_Size_Bind : Runtime.Method_Cache;

   procedure Light_Area_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Size  : Godot.Vector2) is
      Light_Argument : aliased constant Godot.RID := Light;
      Size_Argument : aliased constant Godot.Vector2 := Size;
   begin
      Runtime.Call (Light_Area_Set_Size_Bind, "RenderingServer", "light_area_set_size", 3201125042,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Light_Area_Set_Size;

   Light_Area_Set_Normalize_Energy_Bind : Runtime.Method_Cache;

   procedure Light_Area_Set_Normalize_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Enable : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Light_Area_Set_Normalize_Energy_Bind, "RenderingServer", "light_area_set_normalize_energy",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Light_Area_Set_Normalize_Energy;

   Light_Projectors_Set_Filter_Bind : Runtime.Method_Cache;

   procedure Light_Projectors_Set_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Filter : Godot.RenderingServer.LightProjectorFilter) is
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.LightProjectorFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Light_Projectors_Set_Filter_Bind, "RenderingServer", "light_projectors_set_filter", 43944325,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Argument'Address], System.Null_Address);
   end Light_Projectors_Set_Filter;

   Lightmaps_Set_Bicubic_Filter_Bind : Runtime.Method_Cache;

   procedure Lightmaps_Set_Bicubic_Filter (Self : Godot.RenderingServer.RenderingServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Lightmaps_Set_Bicubic_Filter_Bind, "RenderingServer", "lightmaps_set_bicubic_filter", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Lightmaps_Set_Bicubic_Filter;

   Positional_Soft_Shadow_Filter_Set_Quality_Bind : Runtime.Method_Cache;

   procedure Positional_Soft_Shadow_Filter_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ShadowQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ShadowQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Positional_Soft_Shadow_Filter_Set_Quality_Bind, "RenderingServer",
         "positional_soft_shadow_filter_set_quality", 3613045266, Runtime.Not_Null (Godot.Handle (Self)),
         [Quality_Argument'Address], System.Null_Address);
   end Positional_Soft_Shadow_Filter_Set_Quality;

   Directional_Soft_Shadow_Filter_Set_Quality_Bind : Runtime.Method_Cache;

   procedure Directional_Soft_Shadow_Filter_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ShadowQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ShadowQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Directional_Soft_Shadow_Filter_Set_Quality_Bind, "RenderingServer",
         "directional_soft_shadow_filter_set_quality", 3613045266, Runtime.Not_Null (Godot.Handle (Self)),
         [Quality_Argument'Address], System.Null_Address);
   end Directional_Soft_Shadow_Filter_Set_Quality;

   Directional_Shadow_Atlas_Set_Size_Bind : Runtime.Method_Cache;

   procedure Directional_Shadow_Atlas_Set_Size
     (Self      : Godot.RenderingServer.RenderingServer;
      Size      : Integer;
      Is_16bits : Boolean) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Is_16bits_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_16bits);
   begin
      Runtime.Call (Directional_Shadow_Atlas_Set_Size_Bind, "RenderingServer", "directional_shadow_atlas_set_size",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Is_16bits_Argument'Address],
         System.Null_Address);
   end Directional_Shadow_Atlas_Set_Size;

   Reflection_Probe_Create_Bind : Runtime.Method_Cache;

   function Reflection_Probe_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Reflection_Probe_Create_Bind, "RenderingServer", "reflection_probe_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Reflection_Probe_Create;

   Reflection_Probe_Set_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Update_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeUpdateMode) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ReflectionProbeUpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Reflection_Probe_Set_Update_Mode_Bind, "RenderingServer", "reflection_probe_set_update_mode",
         3853670147, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Update_Mode;

   Reflection_Probe_Set_Intensity_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Intensity
     (Self      : Godot.RenderingServer.RenderingServer;
      Probe     : Godot.RID;
      Intensity : Float) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
   begin
      Runtime.Call (Reflection_Probe_Set_Intensity_Bind, "RenderingServer", "reflection_probe_set_intensity",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Intensity_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Intensity;

   Reflection_Probe_Set_Blend_Distance_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Blend_Distance
     (Self           : Godot.RenderingServer.RenderingServer;
      Probe          : Godot.RID;
      Blend_Distance : Float) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Blend_Distance_Argument : aliased constant Long_Float := Long_Float (Blend_Distance);
   begin
      Runtime.Call (Reflection_Probe_Set_Blend_Distance_Bind, "RenderingServer",
         "reflection_probe_set_blend_distance", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Blend_Distance_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Blend_Distance;

   Reflection_Probe_Set_Ambient_Mode_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Ambient_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeAmbientMode) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ReflectionProbeAmbientMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Reflection_Probe_Set_Ambient_Mode_Bind, "RenderingServer", "reflection_probe_set_ambient_mode",
         184163074, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Ambient_Mode;

   Reflection_Probe_Set_Ambient_Color_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Ambient_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Probe       : Godot.RID;
      Color_Value : Godot.Color) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Reflection_Probe_Set_Ambient_Color_Bind, "RenderingServer", "reflection_probe_set_ambient_color",
         2948539648, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Ambient_Color;

   Reflection_Probe_Set_Ambient_Energy_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Ambient_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Energy : Float) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Reflection_Probe_Set_Ambient_Energy_Bind, "RenderingServer",
         "reflection_probe_set_ambient_energy", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Energy_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Ambient_Energy;

   Reflection_Probe_Set_Max_Distance_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Max_Distance
     (Self     : Godot.RenderingServer.RenderingServer;
      Probe    : Godot.RID;
      Distance : Float) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Distance_Argument : aliased constant Long_Float := Long_Float (Distance);
   begin
      Runtime.Call (Reflection_Probe_Set_Max_Distance_Bind, "RenderingServer", "reflection_probe_set_max_distance",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Distance_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Max_Distance;

   Reflection_Probe_Set_Size_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Probe : Godot.RID;
      Size  : Godot.Vector3) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Reflection_Probe_Set_Size_Bind, "RenderingServer", "reflection_probe_set_size", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Size;

   Reflection_Probe_Set_Origin_Offset_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Origin_Offset
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Offset : Godot.Vector3) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Offset_Argument : aliased constant Godot.Vector3 := Offset;
   begin
      Runtime.Call (Reflection_Probe_Set_Origin_Offset_Bind, "RenderingServer", "reflection_probe_set_origin_offset",
         3227306858, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Offset_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Origin_Offset;

   Reflection_Probe_Set_As_Interior_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_As_Interior
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Reflection_Probe_Set_As_Interior_Bind, "RenderingServer", "reflection_probe_set_as_interior",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_As_Interior;

   Reflection_Probe_Set_Enable_Box_Projection_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Enable_Box_Projection
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Reflection_Probe_Set_Enable_Box_Projection_Bind, "RenderingServer",
         "reflection_probe_set_enable_box_projection", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Enable_Box_Projection;

   Reflection_Probe_Set_Enable_Shadows_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Enable_Shadows
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Enable : Boolean) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Reflection_Probe_Set_Enable_Shadows_Bind, "RenderingServer",
         "reflection_probe_set_enable_shadows", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Enable_Shadows;

   Reflection_Probe_Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Cull_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Layers : Interfaces.Unsigned_32) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Reflection_Probe_Set_Cull_Mask_Bind, "RenderingServer", "reflection_probe_set_cull_mask",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Layers_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Cull_Mask;

   Reflection_Probe_Set_Reflection_Mask_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Reflection_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Layers : Interfaces.Unsigned_32) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Reflection_Probe_Set_Reflection_Mask_Bind, "RenderingServer",
         "reflection_probe_set_reflection_mask", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Layers_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Reflection_Mask;

   Reflection_Probe_Set_Resolution_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Resolution
     (Self       : Godot.RenderingServer.RenderingServer;
      Probe      : Godot.RID;
      Resolution : Integer) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Resolution_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Resolution);
   begin
      Runtime.Call (Reflection_Probe_Set_Resolution_Bind, "RenderingServer", "reflection_probe_set_resolution",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Probe_Argument'Address, Resolution_Argument'Address],
         System.Null_Address);
   end Reflection_Probe_Set_Resolution;

   Reflection_Probe_Set_Mesh_Lod_Threshold_Bind : Runtime.Method_Cache;

   procedure Reflection_Probe_Set_Mesh_Lod_Threshold
     (Self   : Godot.RenderingServer.RenderingServer;
      Probe  : Godot.RID;
      Pixels : Float) is
      Probe_Argument : aliased constant Godot.RID := Probe;
      Pixels_Argument : aliased constant Long_Float := Long_Float (Pixels);
   begin
      Runtime.Call (Reflection_Probe_Set_Mesh_Lod_Threshold_Bind, "RenderingServer",
         "reflection_probe_set_mesh_lod_threshold", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Probe_Argument'Address, Pixels_Argument'Address], System.Null_Address);
   end Reflection_Probe_Set_Mesh_Lod_Threshold;

   Decal_Create_Bind : Runtime.Method_Cache;

   function Decal_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Decal_Create_Bind, "RenderingServer", "decal_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Decal_Create;

   Decal_Set_Size_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Size  : Godot.Vector3) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Decal_Set_Size_Bind, "RenderingServer", "decal_set_size", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Decal_Set_Size;

   Decal_Set_Texture_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Texture
     (Self       : Godot.RenderingServer.RenderingServer;
      Decal      : Godot.RID;
      Type_Value : Godot.RenderingServer.DecalTexture;
      Texture    : Godot.RID) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.DecalTexture'Enum_Rep (Type_Value);
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Decal_Set_Texture_Bind, "RenderingServer", "decal_set_texture", 3953344054,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Type_Value_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Decal_Set_Texture;

   Decal_Set_Emission_Energy_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Emission_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Decal  : Godot.RID;
      Energy : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Decal_Set_Emission_Energy_Bind, "RenderingServer", "decal_set_emission_energy", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Energy_Argument'Address],
         System.Null_Address);
   end Decal_Set_Emission_Energy;

   Decal_Set_Albedo_Mix_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Albedo_Mix
     (Self       : Godot.RenderingServer.RenderingServer;
      Decal      : Godot.RID;
      Albedo_Mix : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Albedo_Mix_Argument : aliased constant Long_Float := Long_Float (Albedo_Mix);
   begin
      Runtime.Call (Decal_Set_Albedo_Mix_Bind, "RenderingServer", "decal_set_albedo_mix", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Albedo_Mix_Argument'Address],
         System.Null_Address);
   end Decal_Set_Albedo_Mix;

   Decal_Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Color_Value : Godot.Color) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Decal_Set_Modulate_Bind, "RenderingServer", "decal_set_modulate", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Decal_Set_Modulate;

   Decal_Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Mask  : Interfaces.Unsigned_32) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Decal_Set_Cull_Mask_Bind, "RenderingServer", "decal_set_cull_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Decal_Set_Cull_Mask;

   Decal_Set_Distance_Fade_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Distance_Fade
     (Self        : Godot.RenderingServer.RenderingServer;
      Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Length      : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
      Begin_Value_Argument : aliased constant Long_Float := Long_Float (Begin_Value);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
   begin
      Runtime.Call (Decal_Set_Distance_Fade_Bind, "RenderingServer", "decal_set_distance_fade", 2972769666,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Enabled_Argument'Address,
         Begin_Value_Argument'Address, Length_Argument'Address], System.Null_Address);
   end Decal_Set_Distance_Fade;

   Decal_Set_Fade_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Fade
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Above : Float;
      Below : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Above_Argument : aliased constant Long_Float := Long_Float (Above);
      Below_Argument : aliased constant Long_Float := Long_Float (Below);
   begin
      Runtime.Call (Decal_Set_Fade_Bind, "RenderingServer", "decal_set_fade", 2513314492,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Above_Argument'Address,
         Below_Argument'Address], System.Null_Address);
   end Decal_Set_Fade;

   Decal_Set_Normal_Fade_Bind : Runtime.Method_Cache;

   procedure Decal_Set_Normal_Fade
     (Self  : Godot.RenderingServer.RenderingServer;
      Decal : Godot.RID;
      Fade  : Float) is
      Decal_Argument : aliased constant Godot.RID := Decal;
      Fade_Argument : aliased constant Long_Float := Long_Float (Fade);
   begin
      Runtime.Call (Decal_Set_Normal_Fade_Bind, "RenderingServer", "decal_set_normal_fade", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Decal_Argument'Address, Fade_Argument'Address], System.Null_Address);
   end Decal_Set_Normal_Fade;

   Decals_Set_Filter_Bind : Runtime.Method_Cache;

   procedure Decals_Set_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Filter : Godot.RenderingServer.DecalFilter) is
      Filter_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.DecalFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Decals_Set_Filter_Bind, "RenderingServer", "decals_set_filter", 3519875702,
         Runtime.Not_Null (Godot.Handle (Self)), [Filter_Argument'Address], System.Null_Address);
   end Decals_Set_Filter;

   Gi_Set_Use_Half_Resolution_Bind : Runtime.Method_Cache;

   procedure Gi_Set_Use_Half_Resolution (Self : Godot.RenderingServer.RenderingServer; Half_Resolution : Boolean) is
      Half_Resolution_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Half_Resolution);
   begin
      Runtime.Call (Gi_Set_Use_Half_Resolution_Bind, "RenderingServer", "gi_set_use_half_resolution", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Half_Resolution_Argument'Address], System.Null_Address);
   end Gi_Set_Use_Half_Resolution;

   Voxel_Gi_Create_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Voxel_Gi_Create_Bind, "RenderingServer", "voxel_gi_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Voxel_Gi_Create;

   Voxel_Gi_Allocate_Data_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Allocate_Data
     (Self           : Godot.RenderingServer.RenderingServer;
      Voxel_Gi       : Godot.RID;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3i;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      To_Cell_Xform_Argument : aliased constant Godot.Transform3D := To_Cell_Xform;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
      Octree_Size_Argument : aliased constant Godot.Vector3i := Octree_Size;
   begin
      Runtime.Call (Voxel_Gi_Allocate_Data_Bind, "RenderingServer", "voxel_gi_allocate_data", 4108223027,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, To_Cell_Xform_Argument'Address,
         Aabb_Value_Argument'Address, Octree_Size_Argument'Address, Octree_Cells.Value.Native'Address,
         Data_Cells.Value.Native'Address, Distance_Field.Value.Native'Address, Level_Counts.Value.Native'Address],
         System.Null_Address);
   end Voxel_Gi_Allocate_Data;

   Voxel_Gi_Get_Octree_Size_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_Octree_Size
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.Vector3i is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call (Voxel_Gi_Get_Octree_Size_Bind, "RenderingServer", "voxel_gi_get_octree_size", 2607699645,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result'Address);
      return Result;
   end Voxel_Gi_Get_Octree_Size;

   Voxel_Gi_Get_Octree_Cells_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_Octree_Cells
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Voxel_Gi_Get_Octree_Cells_Bind, "RenderingServer", "voxel_gi_get_octree_cells", 3348040486,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Voxel_Gi_Get_Octree_Cells;

   Voxel_Gi_Get_Data_Cells_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_Data_Cells
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Voxel_Gi_Get_Data_Cells_Bind, "RenderingServer", "voxel_gi_get_data_cells", 3348040486,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Voxel_Gi_Get_Data_Cells;

   Voxel_Gi_Get_Distance_Field_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_Distance_Field
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Voxel_Gi_Get_Distance_Field_Bind, "RenderingServer", "voxel_gi_get_distance_field", 3348040486,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Voxel_Gi_Get_Distance_Field;

   Voxel_Gi_Get_Level_Counts_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_Level_Counts
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.PackedInt32Array is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Voxel_Gi_Get_Level_Counts_Bind, "RenderingServer", "voxel_gi_get_level_counts", 788230395,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Voxel_Gi_Get_Level_Counts;

   Voxel_Gi_Get_To_Cell_Xform_Bind : Runtime.Method_Cache;

   function Voxel_Gi_Get_To_Cell_Xform
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID) return Godot.Transform3D is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Voxel_Gi_Get_To_Cell_Xform_Bind, "RenderingServer", "voxel_gi_get_to_cell_xform", 1128465797,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address], Result'Address);
      return Result;
   end Voxel_Gi_Get_To_Cell_Xform;

   Voxel_Gi_Set_Dynamic_Range_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Dynamic_Range
     (Self        : Godot.RenderingServer.RenderingServer;
      Voxel_Gi    : Godot.RID;
      Range_Value : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Range_Value_Argument : aliased constant Long_Float := Long_Float (Range_Value);
   begin
      Runtime.Call (Voxel_Gi_Set_Dynamic_Range_Bind, "RenderingServer", "voxel_gi_set_dynamic_range", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Range_Value_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Dynamic_Range;

   Voxel_Gi_Set_Propagation_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Propagation
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Amount   : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Voxel_Gi_Set_Propagation_Bind, "RenderingServer", "voxel_gi_set_propagation", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Amount_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Propagation;

   Voxel_Gi_Set_Energy_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Energy
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Energy   : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Voxel_Gi_Set_Energy_Bind, "RenderingServer", "voxel_gi_set_energy", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Energy_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Energy;

   Voxel_Gi_Set_Baked_Exposure_Normalization_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Baked_Exposure_Normalization
     (Self           : Godot.RenderingServer.RenderingServer;
      Voxel_Gi       : Godot.RID;
      Baked_Exposure : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Baked_Exposure_Argument : aliased constant Long_Float := Long_Float (Baked_Exposure);
   begin
      Runtime.Call (Voxel_Gi_Set_Baked_Exposure_Normalization_Bind, "RenderingServer",
         "voxel_gi_set_baked_exposure_normalization", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Voxel_Gi_Argument'Address, Baked_Exposure_Argument'Address], System.Null_Address);
   end Voxel_Gi_Set_Baked_Exposure_Normalization;

   Voxel_Gi_Set_Bias_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Bias     : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Voxel_Gi_Set_Bias_Bind, "RenderingServer", "voxel_gi_set_bias", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Bias_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Bias;

   Voxel_Gi_Set_Normal_Bias_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Normal_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Bias     : Float) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Bias_Argument : aliased constant Long_Float := Long_Float (Bias);
   begin
      Runtime.Call (Voxel_Gi_Set_Normal_Bias_Bind, "RenderingServer", "voxel_gi_set_normal_bias", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Bias_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Normal_Bias;

   Voxel_Gi_Set_Interior_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Interior
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Enable   : Boolean) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Voxel_Gi_Set_Interior_Bind, "RenderingServer", "voxel_gi_set_interior", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Interior;

   Voxel_Gi_Set_Use_Two_Bounces_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Use_Two_Bounces
     (Self     : Godot.RenderingServer.RenderingServer;
      Voxel_Gi : Godot.RID;
      Enable   : Boolean) is
      Voxel_Gi_Argument : aliased constant Godot.RID := Voxel_Gi;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Voxel_Gi_Set_Use_Two_Bounces_Bind, "RenderingServer", "voxel_gi_set_use_two_bounces", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Voxel_Gi_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Voxel_Gi_Set_Use_Two_Bounces;

   Voxel_Gi_Set_Quality_Bind : Runtime.Method_Cache;

   procedure Voxel_Gi_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.VoxelGIQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.VoxelGIQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Voxel_Gi_Set_Quality_Bind, "RenderingServer", "voxel_gi_set_quality", 1538689978,
         Runtime.Not_Null (Godot.Handle (Self)), [Quality_Argument'Address], System.Null_Address);
   end Voxel_Gi_Set_Quality;

   Lightmap_Create_Bind : Runtime.Method_Cache;

   function Lightmap_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Lightmap_Create_Bind, "RenderingServer", "lightmap_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Lightmap_Create;

   Lightmap_Set_Textures_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Textures
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Light    : Godot.RID;
      Uses_Sh  : Boolean) is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Light_Argument : aliased constant Godot.RID := Light;
      Uses_Sh_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Uses_Sh);
   begin
      Runtime.Call (Lightmap_Set_Textures_Bind, "RenderingServer", "lightmap_set_textures", 2646464759,
         Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address, Light_Argument'Address,
         Uses_Sh_Argument'Address], System.Null_Address);
   end Lightmap_Set_Textures;

   Lightmap_Set_Probe_Bounds_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Probe_Bounds
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Bounds   : Godot.AABB) is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Bounds_Argument : aliased constant Godot.AABB := Bounds;
   begin
      Runtime.Call (Lightmap_Set_Probe_Bounds_Bind, "RenderingServer", "lightmap_set_probe_bounds", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address, Bounds_Argument'Address],
         System.Null_Address);
   end Lightmap_Set_Probe_Bounds;

   Lightmap_Set_Probe_Interior_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Probe_Interior
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID;
      Interior : Boolean) is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Interior_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interior);
   begin
      Runtime.Call (Lightmap_Set_Probe_Interior_Bind, "RenderingServer", "lightmap_set_probe_interior", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address, Interior_Argument'Address],
         System.Null_Address);
   end Lightmap_Set_Probe_Interior;

   Lightmap_Set_Probe_Capture_Data_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Probe_Capture_Data
     (Self       : Godot.RenderingServer.RenderingServer;
      Lightmap   : Godot.RID;
      Points     : Godot.PackedVector3Array;
      Point_Sh   : Godot.PackedColorArray;
      Tetrahedra : Godot.PackedInt32Array;
      Bsp_Tree   : Godot.PackedInt32Array) is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
   begin
      Runtime.Call (Lightmap_Set_Probe_Capture_Data_Bind, "RenderingServer", "lightmap_set_probe_capture_data",
         3217845880, Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address, Points.Value.Native'Address,
         Point_Sh.Value.Native'Address, Tetrahedra.Value.Native'Address, Bsp_Tree.Value.Native'Address],
         System.Null_Address);
   end Lightmap_Set_Probe_Capture_Data;

   Lightmap_Get_Probe_Capture_Points_Bind : Runtime.Method_Cache;

   function Lightmap_Get_Probe_Capture_Points
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedVector3Array is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Lightmap_Get_Probe_Capture_Points_Bind, "RenderingServer", "lightmap_get_probe_capture_points",
         808965560, Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Lightmap_Get_Probe_Capture_Points;

   Lightmap_Get_Probe_Capture_Sh_Bind : Runtime.Method_Cache;

   function Lightmap_Get_Probe_Capture_Sh
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedColorArray is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Result : aliased Godot.PackedColorArray;
   begin
      Runtime.Call (Lightmap_Get_Probe_Capture_Sh_Bind, "RenderingServer", "lightmap_get_probe_capture_sh",
         1569415609, Runtime.Not_Null (Godot.Handle (Self)), [Lightmap_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Lightmap_Get_Probe_Capture_Sh;

   Lightmap_Get_Probe_Capture_Tetrahedra_Bind : Runtime.Method_Cache;

   function Lightmap_Get_Probe_Capture_Tetrahedra
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedInt32Array is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Lightmap_Get_Probe_Capture_Tetrahedra_Bind, "RenderingServer",
         "lightmap_get_probe_capture_tetrahedra", 788230395, Runtime.Not_Null (Godot.Handle (Self)),
         [Lightmap_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Lightmap_Get_Probe_Capture_Tetrahedra;

   Lightmap_Get_Probe_Capture_Bsp_Tree_Bind : Runtime.Method_Cache;

   function Lightmap_Get_Probe_Capture_Bsp_Tree
     (Self     : Godot.RenderingServer.RenderingServer;
      Lightmap : Godot.RID) return Godot.PackedInt32Array is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Lightmap_Get_Probe_Capture_Bsp_Tree_Bind, "RenderingServer",
         "lightmap_get_probe_capture_bsp_tree", 788230395, Runtime.Not_Null (Godot.Handle (Self)),
         [Lightmap_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Lightmap_Get_Probe_Capture_Bsp_Tree;

   Lightmap_Set_Baked_Exposure_Normalization_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Baked_Exposure_Normalization
     (Self           : Godot.RenderingServer.RenderingServer;
      Lightmap       : Godot.RID;
      Baked_Exposure : Float) is
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Baked_Exposure_Argument : aliased constant Long_Float := Long_Float (Baked_Exposure);
   begin
      Runtime.Call (Lightmap_Set_Baked_Exposure_Normalization_Bind, "RenderingServer",
         "lightmap_set_baked_exposure_normalization", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Lightmap_Argument'Address, Baked_Exposure_Argument'Address], System.Null_Address);
   end Lightmap_Set_Baked_Exposure_Normalization;

   Lightmap_Set_Probe_Capture_Update_Speed_Bind : Runtime.Method_Cache;

   procedure Lightmap_Set_Probe_Capture_Update_Speed (Self : Godot.RenderingServer.RenderingServer; Speed : Float) is
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
   begin
      Runtime.Call (Lightmap_Set_Probe_Capture_Update_Speed_Bind, "RenderingServer",
         "lightmap_set_probe_capture_update_speed", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Speed_Argument'Address], System.Null_Address);
   end Lightmap_Set_Probe_Capture_Update_Speed;

   Particles_Create_Bind : Runtime.Method_Cache;

   function Particles_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Particles_Create_Bind, "RenderingServer", "particles_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Particles_Create;

   Particles_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Mode
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Mode      : Godot.RenderingServer.ParticlesMode) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.ParticlesMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Particles_Set_Mode_Bind, "RenderingServer", "particles_set_mode", 3492270028,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Particles_Set_Mode;

   Particles_Set_Emitting_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Emitting
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Emitting  : Boolean) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Emitting_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Emitting);
   begin
      Runtime.Call (Particles_Set_Emitting_Bind, "RenderingServer", "particles_set_emitting", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Emitting_Argument'Address],
         System.Null_Address);
   end Particles_Set_Emitting;

   Particles_Get_Emitting_Bind : Runtime.Method_Cache;

   function Particles_Get_Emitting
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Boolean is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Particles_Get_Emitting_Bind, "RenderingServer", "particles_get_emitting", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], Result'Address);
      return Result /= 0;
   end Particles_Get_Emitting;

   Particles_Set_Amount_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Amount
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Amount    : Integer) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Particles_Set_Amount_Bind, "RenderingServer", "particles_set_amount", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Amount_Argument'Address],
         System.Null_Address);
   end Particles_Set_Amount;

   Particles_Set_Amount_Ratio_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Amount_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Particles_Set_Amount_Ratio_Bind, "RenderingServer", "particles_set_amount_ratio", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
   end Particles_Set_Amount_Ratio;

   Particles_Set_Lifetime_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Lifetime
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Lifetime  : Long_Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Lifetime_Argument : aliased constant Long_Float := Lifetime;
   begin
      Runtime.Call (Particles_Set_Lifetime_Bind, "RenderingServer", "particles_set_lifetime", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Lifetime_Argument'Address],
         System.Null_Address);
   end Particles_Set_Lifetime;

   Particles_Set_One_Shot_Bind : Runtime.Method_Cache;

   procedure Particles_Set_One_Shot
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      One_Shot  : Boolean) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      One_Shot_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (One_Shot);
   begin
      Runtime.Call (Particles_Set_One_Shot_Bind, "RenderingServer", "particles_set_one_shot", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, One_Shot_Argument'Address],
         System.Null_Address);
   end Particles_Set_One_Shot;

   Particles_Set_Pre_Process_Time_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Pre_Process_Time
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Time      : Long_Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Time_Argument : aliased constant Long_Float := Time;
   begin
      Runtime.Call (Particles_Set_Pre_Process_Time_Bind, "RenderingServer", "particles_set_pre_process_time",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Time_Argument'Address],
         System.Null_Address);
   end Particles_Set_Pre_Process_Time;

   Particles_Request_Process_Time_Bind : Runtime.Method_Cache;

   procedure Particles_Request_Process_Time
     (Self                  : Godot.RenderingServer.RenderingServer;
      Particles             : Godot.RID;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Process_Time_Argument : aliased constant Long_Float := Long_Float (Process_Time);
      Process_Time_Residual_Argument : aliased constant Long_Float := Long_Float (Process_Time_Residual);
   begin
      Runtime.Call (Particles_Request_Process_Time_Bind, "RenderingServer", "particles_request_process_time",
         1515254041, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address,
         Process_Time_Argument'Address, Process_Time_Residual_Argument'Address], System.Null_Address);
   end Particles_Request_Process_Time;

   Particles_Set_Explosiveness_Ratio_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Explosiveness_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Particles_Set_Explosiveness_Ratio_Bind, "RenderingServer", "particles_set_explosiveness_ratio",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
   end Particles_Set_Explosiveness_Ratio;

   Particles_Set_Randomness_Ratio_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Randomness_Ratio
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Ratio     : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Particles_Set_Randomness_Ratio_Bind, "RenderingServer", "particles_set_randomness_ratio",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
   end Particles_Set_Randomness_Ratio;

   Particles_Set_Interp_To_End_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Interp_To_End
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Factor    : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Factor_Argument : aliased constant Long_Float := Long_Float (Factor);
   begin
      Runtime.Call (Particles_Set_Interp_To_End_Bind, "RenderingServer", "particles_set_interp_to_end", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Factor_Argument'Address],
         System.Null_Address);
   end Particles_Set_Interp_To_End;

   Particles_Set_Emitter_Velocity_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Emitter_Velocity
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Velocity  : Godot.Vector3) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
   begin
      Runtime.Call (Particles_Set_Emitter_Velocity_Bind, "RenderingServer", "particles_set_emitter_velocity",
         3227306858, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Velocity_Argument'Address],
         System.Null_Address);
   end Particles_Set_Emitter_Velocity;

   Particles_Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Aabb_Value : Godot.AABB) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Particles_Set_Custom_Aabb_Bind, "RenderingServer", "particles_set_custom_aabb", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Aabb_Value_Argument'Address],
         System.Null_Address);
   end Particles_Set_Custom_Aabb;

   Particles_Set_Speed_Scale_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Speed_Scale
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Scale     : Long_Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Particles_Set_Speed_Scale_Bind, "RenderingServer", "particles_set_speed_scale", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Particles_Set_Speed_Scale;

   Particles_Set_Use_Local_Coordinates_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Use_Local_Coordinates
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Particles_Set_Use_Local_Coordinates_Bind, "RenderingServer",
         "particles_set_use_local_coordinates", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Particles_Set_Use_Local_Coordinates;

   Particles_Set_Process_Material_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Process_Material
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Material  : Godot.RID) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Particles_Set_Process_Material_Bind, "RenderingServer", "particles_set_process_material",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Material_Argument'Address],
         System.Null_Address);
   end Particles_Set_Process_Material;

   Particles_Set_Fixed_Fps_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Fixed_Fps
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Fps       : Integer) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Fps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Fps);
   begin
      Runtime.Call (Particles_Set_Fixed_Fps_Bind, "RenderingServer", "particles_set_fixed_fps", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Fps_Argument'Address],
         System.Null_Address);
   end Particles_Set_Fixed_Fps;

   Particles_Set_Interpolate_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Interpolate
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Particles_Set_Interpolate_Bind, "RenderingServer", "particles_set_interpolate", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Particles_Set_Interpolate;

   Particles_Set_Fractional_Delta_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Fractional_Delta
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Enable    : Boolean) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Particles_Set_Fractional_Delta_Bind, "RenderingServer", "particles_set_fractional_delta",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Particles_Set_Fractional_Delta;

   Particles_Set_Collision_Base_Size_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Collision_Base_Size
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Size      : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Particles_Set_Collision_Base_Size_Bind, "RenderingServer", "particles_set_collision_base_size",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Particles_Set_Collision_Base_Size;

   Particles_Set_Transform_Align_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Transform_Align
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Align     : Godot.RenderingServer.ParticlesTransformAlign) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesTransformAlign'Enum_Rep (Align);
   begin
      Runtime.Call (Particles_Set_Transform_Align_Bind, "RenderingServer", "particles_set_transform_align",
         3264971368, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Align_Argument'Address],
         System.Null_Address);
   end Particles_Set_Transform_Align;

   Particles_Set_Transform_Align_Channel_Filter_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Transform_Align_Channel_Filter
     (Self           : Godot.RenderingServer.RenderingServer;
      Particles      : Godot.RID;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Channel_Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesTransformAlignCustomSrc'Enum_Rep (Channel_Filter);
   begin
      Runtime.Call (Particles_Set_Transform_Align_Channel_Filter_Bind, "RenderingServer",
         "particles_set_transform_align_channel_filter", 1303285813, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Argument'Address, Channel_Filter_Argument'Address], System.Null_Address);
   end Particles_Set_Transform_Align_Channel_Filter;

   Particles_Set_Transform_Align_Axis_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Transform_Align_Axis
     (Self          : Godot.RenderingServer.RenderingServer;
      Particles     : Godot.RID;
      Rotation_Axis : Godot.RenderingServer.ParticlesTransformAlignAxis) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Rotation_Axis_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesTransformAlignAxis'Enum_Rep (Rotation_Axis);
   begin
      Runtime.Call (Particles_Set_Transform_Align_Axis_Bind, "RenderingServer", "particles_set_transform_align_axis",
         3065310065, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address,
         Rotation_Axis_Argument'Address], System.Null_Address);
   end Particles_Set_Transform_Align_Axis;

   Particles_Set_Trails_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Trails
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Enable     : Boolean;
      Length_Sec : Float) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Length_Sec_Argument : aliased constant Long_Float := Long_Float (Length_Sec);
   begin
      Runtime.Call (Particles_Set_Trails_Bind, "RenderingServer", "particles_set_trails", 2010054925,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Enable_Argument'Address,
         Length_Sec_Argument'Address], System.Null_Address);
   end Particles_Set_Trails;

   Particles_Set_Trail_Bind_Poses_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Trail_Bind_Poses
     (Self       : Godot.RenderingServer.RenderingServer;
      Particles  : Godot.RID;
      Bind_Poses : Godot.GArray) is
      Particles_Argument : aliased constant Godot.RID := Particles;
   begin
      Runtime.Call (Particles_Set_Trail_Bind_Poses_Bind, "RenderingServer", "particles_set_trail_bind_poses",
         684822712, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address,
         Bind_Poses.Value.Native'Address], System.Null_Address);
   end Particles_Set_Trail_Bind_Poses;

   Particles_Is_Inactive_Bind : Runtime.Method_Cache;

   function Particles_Is_Inactive
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Boolean is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Particles_Is_Inactive_Bind, "RenderingServer", "particles_is_inactive", 3521089500,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], Result'Address);
      return Result /= 0;
   end Particles_Is_Inactive;

   Particles_Request_Process_Bind : Runtime.Method_Cache;

   procedure Particles_Request_Process (Self : Godot.RenderingServer.RenderingServer; Particles : Godot.RID) is
      Particles_Argument : aliased constant Godot.RID := Particles;
   begin
      Runtime.Call (Particles_Request_Process_Bind, "RenderingServer", "particles_request_process", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], System.Null_Address);
   end Particles_Request_Process;

   Particles_Restart_Bind : Runtime.Method_Cache;

   procedure Particles_Restart (Self : Godot.RenderingServer.RenderingServer; Particles : Godot.RID) is
      Particles_Argument : aliased constant Godot.RID := Particles;
   begin
      Runtime.Call (Particles_Restart_Bind, "RenderingServer", "particles_restart", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], System.Null_Address);
   end Particles_Restart;

   Particles_Set_Subemitter_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Subemitter
     (Self                 : Godot.RenderingServer.RenderingServer;
      Particles            : Godot.RID;
      Subemitter_Particles : Godot.RID) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Subemitter_Particles_Argument : aliased constant Godot.RID := Subemitter_Particles;
   begin
      Runtime.Call (Particles_Set_Subemitter_Bind, "RenderingServer", "particles_set_subemitter", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Subemitter_Particles_Argument'Address],
         System.Null_Address);
   end Particles_Set_Subemitter;

   Particles_Emit_Bind : Runtime.Method_Cache;

   procedure Particles_Emit
     (Self        : Godot.RenderingServer.RenderingServer;
      Particles   : Godot.RID;
      Transform   : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Emit_Flags  : Interfaces.Unsigned_32) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
      Velocity_Argument : aliased constant Godot.Vector3 := Velocity;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Custom_Argument : aliased constant Godot.Color := Custom;
      Emit_Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Emit_Flags);
   begin
      Runtime.Call (Particles_Emit_Bind, "RenderingServer", "particles_emit", 4043136117,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Transform_Argument'Address,
         Velocity_Argument'Address, Color_Value_Argument'Address, Custom_Argument'Address,
         Emit_Flags_Argument'Address], System.Null_Address);
   end Particles_Emit;

   Particles_Set_Draw_Order_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Draw_Order
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Order     : Godot.RenderingServer.ParticlesDrawOrder) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Order_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesDrawOrder'Enum_Rep (Order);
   begin
      Runtime.Call (Particles_Set_Draw_Order_Bind, "RenderingServer", "particles_set_draw_order", 935028487,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Order_Argument'Address],
         System.Null_Address);
   end Particles_Set_Draw_Order;

   Particles_Set_Draw_Passes_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Draw_Passes
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Count     : Integer) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Particles_Set_Draw_Passes_Bind, "RenderingServer", "particles_set_draw_passes", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Particles_Set_Draw_Passes;

   Particles_Set_Draw_Pass_Mesh_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Draw_Pass_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Pass      : Integer;
      Mesh      : Godot.RID) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Pass_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Pass);
      Mesh_Argument : aliased constant Godot.RID := Mesh;
   begin
      Runtime.Call (Particles_Set_Draw_Pass_Mesh_Bind, "RenderingServer", "particles_set_draw_pass_mesh", 2310537182,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Pass_Argument'Address,
         Mesh_Argument'Address], System.Null_Address);
   end Particles_Set_Draw_Pass_Mesh;

   Particles_Get_Current_Aabb_Bind : Runtime.Method_Cache;

   function Particles_Get_Current_Aabb
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID) return Godot.AABB is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Result : aliased Godot.AABB;
   begin
      Runtime.Call (Particles_Get_Current_Aabb_Bind, "RenderingServer", "particles_get_current_aabb", 3952830260,
         Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address], Result'Address);
      return Result;
   end Particles_Get_Current_Aabb;

   Particles_Set_Emission_Transform_Bind : Runtime.Method_Cache;

   procedure Particles_Set_Emission_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Particles : Godot.RID;
      Transform : Godot.Transform3D) is
      Particles_Argument : aliased constant Godot.RID := Particles;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Particles_Set_Emission_Transform_Bind, "RenderingServer", "particles_set_emission_transform",
         3935195649, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Particles_Set_Emission_Transform;

   Particles_Collision_Create_Bind : Runtime.Method_Cache;

   function Particles_Collision_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Particles_Collision_Create_Bind, "RenderingServer", "particles_collision_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Particles_Collision_Create;

   Particles_Collision_Set_Collision_Type_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Collision_Type
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Type_Value          : Godot.RenderingServer.ParticlesCollisionType) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesCollisionType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Particles_Collision_Set_Collision_Type_Bind, "RenderingServer",
         "particles_collision_set_collision_type", 1497044930, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Type_Value_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Collision_Type;

   Particles_Collision_Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Cull_Mask
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Particles_Collision_Set_Cull_Mask_Bind, "RenderingServer", "particles_collision_set_cull_mask",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Particles_Collision_Argument'Address,
         Mask_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Cull_Mask;

   Particles_Collision_Set_Sphere_Radius_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Sphere_Radius
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Radius              : Float) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Particles_Collision_Set_Sphere_Radius_Bind, "RenderingServer",
         "particles_collision_set_sphere_radius", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Radius_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Sphere_Radius;

   Particles_Collision_Set_Box_Extents_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Box_Extents
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Extents             : Godot.Vector3) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Extents_Argument : aliased constant Godot.Vector3 := Extents;
   begin
      Runtime.Call (Particles_Collision_Set_Box_Extents_Bind, "RenderingServer",
         "particles_collision_set_box_extents", 3227306858, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Extents_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Box_Extents;

   Particles_Collision_Set_Attractor_Strength_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Attractor_Strength
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Strength            : Float) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Particles_Collision_Set_Attractor_Strength_Bind, "RenderingServer",
         "particles_collision_set_attractor_strength", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Strength_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Attractor_Strength;

   Particles_Collision_Set_Attractor_Directionality_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Attractor_Directionality
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Amount              : Float) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Particles_Collision_Set_Attractor_Directionality_Bind, "RenderingServer",
         "particles_collision_set_attractor_directionality", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Amount_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Attractor_Directionality;

   Particles_Collision_Set_Attractor_Attenuation_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Attractor_Attenuation
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Curve               : Float) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
   begin
      Runtime.Call (Particles_Collision_Set_Attractor_Attenuation_Bind, "RenderingServer",
         "particles_collision_set_attractor_attenuation", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Curve_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Attractor_Attenuation;

   Particles_Collision_Set_Field_Texture_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Field_Texture
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Texture             : Godot.RID) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Particles_Collision_Set_Field_Texture_Bind, "RenderingServer",
         "particles_collision_set_field_texture", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Texture_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Field_Texture;

   Particles_Collision_Height_Field_Update_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Height_Field_Update
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
   begin
      Runtime.Call (Particles_Collision_Height_Field_Update_Bind, "RenderingServer",
         "particles_collision_height_field_update", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address], System.Null_Address);
   end Particles_Collision_Height_Field_Update;

   Particles_Collision_Set_Height_Field_Resolution_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Height_Field_Resolution
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Resolution          : Godot.RenderingServer.ParticlesCollisionHeightfieldResolution) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Resolution_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ParticlesCollisionHeightfieldResolution'Enum_Rep (Resolution);
   begin
      Runtime.Call (Particles_Collision_Set_Height_Field_Resolution_Bind, "RenderingServer",
         "particles_collision_set_height_field_resolution", 962977297, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Resolution_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Height_Field_Resolution;

   Particles_Collision_Set_Height_Field_Mask_Bind : Runtime.Method_Cache;

   procedure Particles_Collision_Set_Height_Field_Mask
     (Self                : Godot.RenderingServer.RenderingServer;
      Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32) is
      Particles_Collision_Argument : aliased constant Godot.RID := Particles_Collision;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Particles_Collision_Set_Height_Field_Mask_Bind, "RenderingServer",
         "particles_collision_set_height_field_mask", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Particles_Collision_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Particles_Collision_Set_Height_Field_Mask;

   Fog_Volume_Create_Bind : Runtime.Method_Cache;

   function Fog_Volume_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Fog_Volume_Create_Bind, "RenderingServer", "fog_volume_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Fog_Volume_Create;

   Fog_Volume_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Fog_Volume_Set_Shape
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Shape      : Godot.RenderingServer.FogVolumeShape) is
      Fog_Volume_Argument : aliased constant Godot.RID := Fog_Volume;
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.FogVolumeShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Fog_Volume_Set_Shape_Bind, "RenderingServer", "fog_volume_set_shape", 3818703106,
         Runtime.Not_Null (Godot.Handle (Self)), [Fog_Volume_Argument'Address, Shape_Argument'Address],
         System.Null_Address);
   end Fog_Volume_Set_Shape;

   Fog_Volume_Set_Size_Bind : Runtime.Method_Cache;

   procedure Fog_Volume_Set_Size
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Size       : Godot.Vector3) is
      Fog_Volume_Argument : aliased constant Godot.RID := Fog_Volume;
      Size_Argument : aliased constant Godot.Vector3 := Size;
   begin
      Runtime.Call (Fog_Volume_Set_Size_Bind, "RenderingServer", "fog_volume_set_size", 3227306858,
         Runtime.Not_Null (Godot.Handle (Self)), [Fog_Volume_Argument'Address, Size_Argument'Address],
         System.Null_Address);
   end Fog_Volume_Set_Size;

   Fog_Volume_Set_Material_Bind : Runtime.Method_Cache;

   procedure Fog_Volume_Set_Material
     (Self       : Godot.RenderingServer.RenderingServer;
      Fog_Volume : Godot.RID;
      Material   : Godot.RID) is
      Fog_Volume_Argument : aliased constant Godot.RID := Fog_Volume;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Fog_Volume_Set_Material_Bind, "RenderingServer", "fog_volume_set_material", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Fog_Volume_Argument'Address, Material_Argument'Address],
         System.Null_Address);
   end Fog_Volume_Set_Material;

   Visibility_Notifier_Create_Bind : Runtime.Method_Cache;

   function Visibility_Notifier_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Visibility_Notifier_Create_Bind, "RenderingServer", "visibility_notifier_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Visibility_Notifier_Create;

   Visibility_Notifier_Set_Aabb_Bind : Runtime.Method_Cache;

   procedure Visibility_Notifier_Set_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Notifier   : Godot.RID;
      Aabb_Value : Godot.AABB) is
      Notifier_Argument : aliased constant Godot.RID := Notifier;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Visibility_Notifier_Set_Aabb_Bind, "RenderingServer", "visibility_notifier_set_aabb", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Notifier_Argument'Address, Aabb_Value_Argument'Address],
         System.Null_Address);
   end Visibility_Notifier_Set_Aabb;

   Visibility_Notifier_Set_Callbacks_Bind : Runtime.Method_Cache;

   procedure Visibility_Notifier_Set_Callbacks
     (Self           : Godot.RenderingServer.RenderingServer;
      Notifier       : Godot.RID;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable) is
      Notifier_Argument : aliased constant Godot.RID := Notifier;
   begin
      Runtime.Call (Visibility_Notifier_Set_Callbacks_Bind, "RenderingServer", "visibility_notifier_set_callbacks",
         2689735388, Runtime.Not_Null (Godot.Handle (Self)), [Notifier_Argument'Address,
         Enter_Callable.Value.Native'Address, Exit_Callable.Value.Native'Address], System.Null_Address);
   end Visibility_Notifier_Set_Callbacks;

   Occluder_Create_Bind : Runtime.Method_Cache;

   function Occluder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Occluder_Create_Bind, "RenderingServer", "occluder_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Occluder_Create;

   Occluder_Set_Mesh_Bind : Runtime.Method_Cache;

   procedure Occluder_Set_Mesh
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
   begin
      Runtime.Call (Occluder_Set_Mesh_Bind, "RenderingServer", "occluder_set_mesh", 3854404263,
         Runtime.Not_Null (Godot.Handle (Self)), [Occluder_Argument'Address, Vertices.Value.Native'Address,
         Indices.Value.Native'Address], System.Null_Address);
   end Occluder_Set_Mesh;

   Camera_Create_Bind : Runtime.Method_Cache;

   function Camera_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Camera_Create_Bind, "RenderingServer", "camera_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Camera_Create;

   Camera_Set_Perspective_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Perspective
     (Self         : Godot.RenderingServer.RenderingServer;
      Camera       : Godot.RID;
      Fovy_Degrees : Float;
      Z_Near       : Float;
      Z_Far        : Float) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Fovy_Degrees_Argument : aliased constant Long_Float := Long_Float (Fovy_Degrees);
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Camera_Set_Perspective_Bind, "RenderingServer", "camera_set_perspective", 157498339,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Fovy_Degrees_Argument'Address,
         Z_Near_Argument'Address, Z_Far_Argument'Address], System.Null_Address);
   end Camera_Set_Perspective;

   Camera_Set_Orthogonal_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Orthogonal
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Camera_Set_Orthogonal_Bind, "RenderingServer", "camera_set_orthogonal", 157498339,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Size_Argument'Address,
         Z_Near_Argument'Address, Z_Far_Argument'Address], System.Null_Address);
   end Camera_Set_Orthogonal;

   Camera_Set_Frustum_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Frustum
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
      Z_Near_Argument : aliased constant Long_Float := Long_Float (Z_Near);
      Z_Far_Argument : aliased constant Long_Float := Long_Float (Z_Far);
   begin
      Runtime.Call (Camera_Set_Frustum_Bind, "RenderingServer", "camera_set_frustum", 1889878953,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Size_Argument'Address,
         Offset_Argument'Address, Z_Near_Argument'Address, Z_Far_Argument'Address], System.Null_Address);
   end Camera_Set_Frustum;

   Camera_Set_Xr_Projections_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Xr_Projections
     (Self        : Godot.RenderingServer.RenderingServer;
      Camera      : Godot.RID;
      Projections : Godot.GArray;
      Offsets     : Godot.GArray := Godot.Empty) is
      Camera_Argument : aliased constant Godot.RID := Camera;
   begin
      Runtime.Call (Camera_Set_Xr_Projections_Bind, "RenderingServer", "camera_set_xr_projections", 1352140595,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Projections.Value.Native'Address,
         Offsets.Value.Native'Address], System.Null_Address);
   end Camera_Set_Xr_Projections;

   Camera_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Camera    : Godot.RID;
      Transform : Godot.Transform3D) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Camera_Set_Transform_Bind, "RenderingServer", "camera_set_transform", 3935195649,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Camera_Set_Transform;

   Camera_Set_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Cull_Mask
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Layers : Interfaces.Unsigned_32) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Layers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layers);
   begin
      Runtime.Call (Camera_Set_Cull_Mask_Bind, "RenderingServer", "camera_set_cull_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Layers_Argument'Address],
         System.Null_Address);
   end Camera_Set_Cull_Mask;

   Camera_Set_Environment_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Environment
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Env    : Godot.RID) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Env_Argument : aliased constant Godot.RID := Env;
   begin
      Runtime.Call (Camera_Set_Environment_Bind, "RenderingServer", "camera_set_environment", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Env_Argument'Address], System.Null_Address);
   end Camera_Set_Environment;

   Camera_Set_Camera_Attributes_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Camera_Attributes
     (Self    : Godot.RenderingServer.RenderingServer;
      Camera  : Godot.RID;
      Effects : Godot.RID) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Effects_Argument : aliased constant Godot.RID := Effects;
   begin
      Runtime.Call (Camera_Set_Camera_Attributes_Bind, "RenderingServer", "camera_set_camera_attributes", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Effects_Argument'Address],
         System.Null_Address);
   end Camera_Set_Camera_Attributes;

   Camera_Set_Compositor_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Compositor
     (Self       : Godot.RenderingServer.RenderingServer;
      Camera     : Godot.RID;
      Compositor : Godot.RID) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Compositor_Argument : aliased constant Godot.RID := Compositor;
   begin
      Runtime.Call (Camera_Set_Compositor_Bind, "RenderingServer", "camera_set_compositor", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Compositor_Argument'Address],
         System.Null_Address);
   end Camera_Set_Compositor;

   Camera_Set_Use_Vertical_Aspect_Bind : Runtime.Method_Cache;

   procedure Camera_Set_Use_Vertical_Aspect
     (Self   : Godot.RenderingServer.RenderingServer;
      Camera : Godot.RID;
      Enable : Boolean) is
      Camera_Argument : aliased constant Godot.RID := Camera;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Camera_Set_Use_Vertical_Aspect_Bind, "RenderingServer", "camera_set_use_vertical_aspect",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Camera_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Camera_Set_Use_Vertical_Aspect;

   Viewport_Create_Bind : Runtime.Method_Cache;

   function Viewport_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Viewport_Create_Bind, "RenderingServer", "viewport_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Viewport_Create;

   Viewport_Set_Use_Xr_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Use_Xr
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Use_Xr   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Use_Xr_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Xr);
   begin
      Runtime.Call (Viewport_Set_Use_Xr_Bind, "RenderingServer", "viewport_set_use_xr", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Use_Xr_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Use_Xr;

   Viewport_Set_Size_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Size
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Width      : Integer;
      Height     : Integer;
      View_Count : Integer := 1) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      View_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (View_Count);
   begin
      Runtime.Call (Viewport_Set_Size_Bind, "RenderingServer", "viewport_set_size", 3313592705,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Width_Argument'Address,
         Height_Argument'Address, View_Count_Argument'Address], System.Null_Address);
   end Viewport_Set_Size;

   Viewport_Set_Active_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Active
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Active   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Viewport_Set_Active_Bind, "RenderingServer", "viewport_set_active", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Active_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Active;

   Viewport_Set_Parent_Viewport_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Parent_Viewport
     (Self            : Godot.RenderingServer.RenderingServer;
      Viewport        : Godot.RID;
      Parent_Viewport : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Parent_Viewport_Argument : aliased constant Godot.RID := Parent_Viewport;
   begin
      Runtime.Call (Viewport_Set_Parent_Viewport_Bind, "RenderingServer", "viewport_set_parent_viewport", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Parent_Viewport_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Parent_Viewport;

   Viewport_Attach_To_Screen_Bind : Runtime.Method_Cache;

   procedure Viewport_Attach_To_Screen
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Rect     : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Screen   : Integer := 0) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
   begin
      Runtime.Call (Viewport_Attach_To_Screen_Bind, "RenderingServer", "viewport_attach_to_screen", 1062245816,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Rect_Argument'Address,
         Screen_Argument'Address], System.Null_Address);
   end Viewport_Attach_To_Screen;

   Viewport_Set_Render_Direct_To_Screen_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Render_Direct_To_Screen
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Viewport_Set_Render_Direct_To_Screen_Bind, "RenderingServer",
         "viewport_set_render_direct_to_screen", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Viewport_Set_Render_Direct_To_Screen;

   Viewport_Set_Canvas_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Canvas_Cull_Mask
     (Self             : Godot.RenderingServer.RenderingServer;
      Viewport         : Godot.RID;
      Canvas_Cull_Mask : Interfaces.Unsigned_32) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Canvas_Cull_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Canvas_Cull_Mask);
   begin
      Runtime.Call (Viewport_Set_Canvas_Cull_Mask_Bind, "RenderingServer", "viewport_set_canvas_cull_mask",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address,
         Canvas_Cull_Mask_Argument'Address], System.Null_Address);
   end Viewport_Set_Canvas_Cull_Mask;

   Viewport_Set_Scaling_3d_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Scaling_3d_Mode
     (Self            : Godot.RenderingServer.RenderingServer;
      Viewport        : Godot.RID;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Scaling_3d_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportScaling3DMode'Enum_Rep (Scaling_3d_Mode);
   begin
      Runtime.Call (Viewport_Set_Scaling_3d_Mode_Bind, "RenderingServer", "viewport_set_scaling_3d_mode", 2386524376,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Scaling_3d_Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Scaling_3d_Mode;

   Viewport_Set_Scaling_3d_Scale_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Scaling_3d_Scale
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Scale    : Float) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Viewport_Set_Scaling_3d_Scale_Bind, "RenderingServer", "viewport_set_scaling_3d_scale",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Scaling_3d_Scale;

   Viewport_Set_Fsr_Sharpness_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Fsr_Sharpness
     (Self      : Godot.RenderingServer.RenderingServer;
      Viewport  : Godot.RID;
      Sharpness : Float) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
   begin
      Runtime.Call (Viewport_Set_Fsr_Sharpness_Bind, "RenderingServer", "viewport_set_fsr_sharpness", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Sharpness_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Fsr_Sharpness;

   Viewport_Set_Texture_Mipmap_Bias_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Texture_Mipmap_Bias
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Mipmap_Bias : Float) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Mipmap_Bias_Argument : aliased constant Long_Float := Long_Float (Mipmap_Bias);
   begin
      Runtime.Call (Viewport_Set_Texture_Mipmap_Bias_Bind, "RenderingServer", "viewport_set_texture_mipmap_bias",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address,
         Mipmap_Bias_Argument'Address], System.Null_Address);
   end Viewport_Set_Texture_Mipmap_Bias;

   Viewport_Set_Anisotropic_Filtering_Level_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Anisotropic_Filtering_Level
     (Self                        : Godot.RenderingServer.RenderingServer;
      Viewport                    : Godot.RID;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Anisotropic_Filtering_Level_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportAnisotropicFiltering'Enum_Rep (Anisotropic_Filtering_Level);
   begin
      Runtime.Call (Viewport_Set_Anisotropic_Filtering_Level_Bind, "RenderingServer",
         "viewport_set_anisotropic_filtering_level", 3953214029, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Anisotropic_Filtering_Level_Argument'Address], System.Null_Address);
   end Viewport_Set_Anisotropic_Filtering_Level;

   Viewport_Set_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Update_Mode
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Update_Mode : Godot.RenderingServer.ViewportUpdateMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Update_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportUpdateMode'Enum_Rep (Update_Mode);
   begin
      Runtime.Call (Viewport_Set_Update_Mode_Bind, "RenderingServer", "viewport_set_update_mode", 3161116010,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Update_Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Update_Mode;

   Viewport_Get_Update_Mode_Bind : Runtime.Method_Cache;

   function Viewport_Get_Update_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RenderingServer.ViewportUpdateMode is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Viewport_Get_Update_Mode_Bind, "RenderingServer", "viewport_get_update_mode", 3803901472,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], Result'Address);
      return Godot.RenderingServer.ViewportUpdateMode'Enum_Val (Result);
   end Viewport_Get_Update_Mode;

   Viewport_Set_Clear_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Clear_Mode
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Clear_Mode : Godot.RenderingServer.ViewportClearMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Clear_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportClearMode'Enum_Rep (Clear_Mode);
   begin
      Runtime.Call (Viewport_Set_Clear_Mode_Bind, "RenderingServer", "viewport_set_clear_mode", 3628367896,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Clear_Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Clear_Mode;

   Viewport_Get_Render_Target_Bind : Runtime.Method_Cache;

   function Viewport_Get_Render_Target
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RID is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Viewport_Get_Render_Target_Bind, "RenderingServer", "viewport_get_render_target", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], Result'Address);
      return Result;
   end Viewport_Get_Render_Target;

   Viewport_Get_Texture_Bind : Runtime.Method_Cache;

   function Viewport_Get_Texture
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Godot.RID is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Viewport_Get_Texture_Bind, "RenderingServer", "viewport_get_texture", 3814569979,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], Result'Address);
      return Result;
   end Viewport_Get_Texture;

   Viewport_Set_Disable_3d_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Disable_3d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Disable  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Viewport_Set_Disable_3d_Bind, "RenderingServer", "viewport_set_disable_3d", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Disable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Disable_3d;

   Viewport_Set_Disable_2d_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Disable_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Disable  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Viewport_Set_Disable_2d_Bind, "RenderingServer", "viewport_set_disable_2d", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Disable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Disable_2d;

   Viewport_Set_Environment_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Environment_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportEnvironmentMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportEnvironmentMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Viewport_Set_Environment_Mode_Bind, "RenderingServer", "viewport_set_environment_mode",
         2196892182, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Environment_Mode;

   Viewport_Attach_Camera_Bind : Runtime.Method_Cache;

   procedure Viewport_Attach_Camera
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Camera   : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Camera_Argument : aliased constant Godot.RID := Camera;
   begin
      Runtime.Call (Viewport_Attach_Camera_Bind, "RenderingServer", "viewport_attach_camera", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Camera_Argument'Address],
         System.Null_Address);
   end Viewport_Attach_Camera;

   Viewport_Set_Scenario_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Scenario
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Scenario : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Scenario_Argument : aliased constant Godot.RID := Scenario;
   begin
      Runtime.Call (Viewport_Set_Scenario_Bind, "RenderingServer", "viewport_set_scenario", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Scenario_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Scenario;

   Viewport_Attach_Canvas_Bind : Runtime.Method_Cache;

   procedure Viewport_Attach_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
   begin
      Runtime.Call (Viewport_Attach_Canvas_Bind, "RenderingServer", "viewport_attach_canvas", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Canvas_Argument'Address],
         System.Null_Address);
   end Viewport_Attach_Canvas;

   Viewport_Remove_Canvas_Bind : Runtime.Method_Cache;

   procedure Viewport_Remove_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
   begin
      Runtime.Call (Viewport_Remove_Canvas_Bind, "RenderingServer", "viewport_remove_canvas", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Canvas_Argument'Address],
         System.Null_Address);
   end Viewport_Remove_Canvas;

   Viewport_Set_Snap_2d_Transforms_To_Pixel_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Snap_2d_Transforms_To_Pixel
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Viewport_Set_Snap_2d_Transforms_To_Pixel_Bind, "RenderingServer",
         "viewport_set_snap_2d_transforms_to_pixel", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Viewport_Set_Snap_2d_Transforms_To_Pixel;

   Viewport_Set_Snap_2d_Vertices_To_Pixel_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Snap_2d_Vertices_To_Pixel
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Viewport_Set_Snap_2d_Vertices_To_Pixel_Bind, "RenderingServer",
         "viewport_set_snap_2d_vertices_to_pixel", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Viewport_Set_Snap_2d_Vertices_To_Pixel;

   Viewport_Set_Default_Canvas_Item_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Default_Canvas_Item_Texture_Filter
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Filter   : Godot.RenderingServer.CanvasItemTextureFilter) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Viewport_Set_Default_Canvas_Item_Texture_Filter_Bind, "RenderingServer",
         "viewport_set_default_canvas_item_texture_filter", 1155129294, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Filter_Argument'Address], System.Null_Address);
   end Viewport_Set_Default_Canvas_Item_Texture_Filter;

   Viewport_Set_Default_Canvas_Item_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Default_Canvas_Item_Texture_Repeat
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Repeat   : Godot.RenderingServer.CanvasItemTextureRepeat) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Repeat_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureRepeat'Enum_Rep (Repeat);
   begin
      Runtime.Call (Viewport_Set_Default_Canvas_Item_Texture_Repeat_Bind, "RenderingServer",
         "viewport_set_default_canvas_item_texture_repeat", 1652956681, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Repeat_Argument'Address], System.Null_Address);
   end Viewport_Set_Default_Canvas_Item_Texture_Repeat;

   Viewport_Set_Canvas_Transform_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Canvas_Transform
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Offset   : Godot.Transform2D) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Offset_Argument : aliased constant Godot.Transform2D := Offset;
   begin
      Runtime.Call (Viewport_Set_Canvas_Transform_Bind, "RenderingServer", "viewport_set_canvas_transform",
         3608606053, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Canvas_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Viewport_Set_Canvas_Transform;

   Viewport_Set_Canvas_Stacking_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Canvas_Stacking
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Layer    : Integer;
      Sublayer : Integer) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Sublayer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Sublayer);
   begin
      Runtime.Call (Viewport_Set_Canvas_Stacking_Bind, "RenderingServer", "viewport_set_canvas_stacking", 3713930247,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Canvas_Argument'Address,
         Layer_Argument'Address, Sublayer_Argument'Address], System.Null_Address);
   end Viewport_Set_Canvas_Stacking;

   Viewport_Set_Transparent_Background_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Transparent_Background
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Viewport_Set_Transparent_Background_Bind, "RenderingServer",
         "viewport_set_transparent_background", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Viewport_Set_Transparent_Background;

   Viewport_Set_Global_Canvas_Transform_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Global_Canvas_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Viewport  : Godot.RID;
      Transform : Godot.Transform2D) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Viewport_Set_Global_Canvas_Transform_Bind, "RenderingServer",
         "viewport_set_global_canvas_transform", 1246044741, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Viewport_Set_Global_Canvas_Transform;

   Viewport_Set_Sdf_Oversize_And_Scale_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Sdf_Oversize_And_Scale
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Oversize : Godot.RenderingServer.ViewportSDFOversize;
      Scale    : Godot.RenderingServer.ViewportSDFScale) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Oversize_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportSDFOversize'Enum_Rep (Oversize);
      Scale_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportSDFScale'Enum_Rep (Scale);
   begin
      Runtime.Call (Viewport_Set_Sdf_Oversize_And_Scale_Bind, "RenderingServer",
         "viewport_set_sdf_oversize_and_scale", 1329198632, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Oversize_Argument'Address, Scale_Argument'Address], System.Null_Address);
   end Viewport_Set_Sdf_Oversize_And_Scale;

   Viewport_Set_Positional_Shadow_Atlas_Size_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Positional_Shadow_Atlas_Size
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Size        : Integer;
      Use_16_Bits : Boolean := False) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Use_16_Bits_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_16_Bits);
   begin
      Runtime.Call (Viewport_Set_Positional_Shadow_Atlas_Size_Bind, "RenderingServer",
         "viewport_set_positional_shadow_atlas_size", 1904426712, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address, Size_Argument'Address, Use_16_Bits_Argument'Address], System.Null_Address);
   end Viewport_Set_Positional_Shadow_Atlas_Size;

   Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision
     (Self        : Godot.RenderingServer.RenderingServer;
      Viewport    : Godot.RID;
      Quadrant    : Integer;
      Subdivision : Integer) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Quadrant_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Quadrant);
      Subdivision_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Subdivision);
   begin
      Runtime.Call (Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision_Bind, "RenderingServer",
         "viewport_set_positional_shadow_atlas_quadrant_subdivision", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Quadrant_Argument'Address,
         Subdivision_Argument'Address], System.Null_Address);
   end Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision;

   Viewport_Set_Msaa_3d_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Msaa_3d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Msaa     : Godot.RenderingServer.ViewportMSAA) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Msaa_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.ViewportMSAA'Enum_Rep (Msaa);
   begin
      Runtime.Call (Viewport_Set_Msaa_3d_Bind, "RenderingServer", "viewport_set_msaa_3d", 3764433340,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Msaa_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Msaa_3d;

   Viewport_Set_Msaa_2d_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Msaa_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Msaa     : Godot.RenderingServer.ViewportMSAA) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Msaa_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.ViewportMSAA'Enum_Rep (Msaa);
   begin
      Runtime.Call (Viewport_Set_Msaa_2d_Bind, "RenderingServer", "viewport_set_msaa_2d", 3764433340,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Msaa_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Msaa_2d;

   Viewport_Set_Use_Hdr_2d_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Use_Hdr_2d
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enabled  : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Viewport_Set_Use_Hdr_2d_Bind, "RenderingServer", "viewport_set_use_hdr_2d", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Use_Hdr_2d;

   Viewport_Set_Screen_Space_Aa_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Screen_Space_Aa
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportScreenSpaceAA) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportScreenSpaceAA'Enum_Rep (Mode);
   begin
      Runtime.Call (Viewport_Set_Screen_Space_Aa_Bind, "RenderingServer", "viewport_set_screen_space_aa", 1447279591,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Screen_Space_Aa;

   Viewport_Set_Use_Taa_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Use_Taa
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Viewport_Set_Use_Taa_Bind, "RenderingServer", "viewport_set_use_taa", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Use_Taa;

   Viewport_Set_Use_Debanding_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Use_Debanding
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Viewport_Set_Use_Debanding_Bind, "RenderingServer", "viewport_set_use_debanding", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Use_Debanding;

   Viewport_Set_Use_Occlusion_Culling_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Use_Occlusion_Culling
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Viewport_Set_Use_Occlusion_Culling_Bind, "RenderingServer", "viewport_set_use_occlusion_culling",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Use_Occlusion_Culling;

   Viewport_Set_Occlusion_Rays_Per_Thread_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Occlusion_Rays_Per_Thread
     (Self            : Godot.RenderingServer.RenderingServer;
      Rays_Per_Thread : Integer) is
      Rays_Per_Thread_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Rays_Per_Thread);
   begin
      Runtime.Call (Viewport_Set_Occlusion_Rays_Per_Thread_Bind, "RenderingServer",
         "viewport_set_occlusion_rays_per_thread", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Rays_Per_Thread_Argument'Address], System.Null_Address);
   end Viewport_Set_Occlusion_Rays_Per_Thread;

   Viewport_Set_Occlusion_Culling_Build_Quality_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Occlusion_Culling_Build_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.ViewportOcclusionCullingBuildQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportOcclusionCullingBuildQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Viewport_Set_Occlusion_Culling_Build_Quality_Bind, "RenderingServer",
         "viewport_set_occlusion_culling_build_quality", 2069725696, Runtime.Not_Null (Godot.Handle (Self)),
         [Quality_Argument'Address], System.Null_Address);
   end Viewport_Set_Occlusion_Culling_Build_Quality;

   Viewport_Get_Render_Info_Bind : Runtime.Method_Cache;

   function Viewport_Get_Render_Info
     (Self       : Godot.RenderingServer.RenderingServer;
      Viewport   : Godot.RID;
      Type_Value : Godot.RenderingServer.ViewportRenderInfoType;
      Info       : Godot.RenderingServer.ViewportRenderInfo) return Integer is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportRenderInfoType'Enum_Rep (Type_Value);
      Info_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportRenderInfo'Enum_Rep (Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Viewport_Get_Render_Info_Bind, "RenderingServer", "viewport_get_render_info", 2041262392,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Type_Value_Argument'Address,
         Info_Argument'Address], Result'Address);
      return Integer (Result);
   end Viewport_Get_Render_Info;

   Viewport_Set_Debug_Draw_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Debug_Draw
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Draw     : Godot.RenderingServer.ViewportDebugDraw) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Draw_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.ViewportDebugDraw'Enum_Rep (Draw);
   begin
      Runtime.Call (Viewport_Set_Debug_Draw_Bind, "RenderingServer", "viewport_set_debug_draw", 2089420930,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Draw_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Debug_Draw;

   Viewport_Set_Measure_Render_Time_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Measure_Render_Time
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Enable   : Boolean) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Viewport_Set_Measure_Render_Time_Bind, "RenderingServer", "viewport_set_measure_render_time",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Measure_Render_Time;

   Viewport_Get_Measured_Render_Time_Cpu_Bind : Runtime.Method_Cache;

   function Viewport_Get_Measured_Render_Time_Cpu
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Long_Float is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Viewport_Get_Measured_Render_Time_Cpu_Bind, "RenderingServer",
         "viewport_get_measured_render_time_cpu", 866169185, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address], Result'Address);
      return Result;
   end Viewport_Get_Measured_Render_Time_Cpu;

   Viewport_Get_Measured_Render_Time_Gpu_Bind : Runtime.Method_Cache;

   function Viewport_Get_Measured_Render_Time_Gpu
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID) return Long_Float is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Viewport_Get_Measured_Render_Time_Gpu_Bind, "RenderingServer",
         "viewport_get_measured_render_time_gpu", 866169185, Runtime.Not_Null (Godot.Handle (Self)),
         [Viewport_Argument'Address], Result'Address);
      return Result;
   end Viewport_Get_Measured_Render_Time_Gpu;

   Viewport_Set_Vrs_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Vrs_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportVRSMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.ViewportVRSMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Viewport_Set_Vrs_Mode_Bind, "RenderingServer", "viewport_set_vrs_mode", 398809874,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Vrs_Mode;

   Viewport_Set_Vrs_Update_Mode_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Vrs_Update_Mode
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportVRSUpdateMode) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ViewportVRSUpdateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Viewport_Set_Vrs_Update_Mode_Bind, "RenderingServer", "viewport_set_vrs_update_mode", 2696154815,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Mode_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Vrs_Update_Mode;

   Viewport_Set_Vrs_Texture_Bind : Runtime.Method_Cache;

   procedure Viewport_Set_Vrs_Texture
     (Self     : Godot.RenderingServer.RenderingServer;
      Viewport : Godot.RID;
      Texture  : Godot.RID) is
      Viewport_Argument : aliased constant Godot.RID := Viewport;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Viewport_Set_Vrs_Texture_Bind, "RenderingServer", "viewport_set_vrs_texture", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Viewport_Set_Vrs_Texture;

   Sky_Create_Bind : Runtime.Method_Cache;

   function Sky_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Sky_Create_Bind, "RenderingServer", "sky_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Sky_Create;

   Sky_Set_Radiance_Size_Bind : Runtime.Method_Cache;

   procedure Sky_Set_Radiance_Size
     (Self          : Godot.RenderingServer.RenderingServer;
      Sky           : Godot.RID;
      Radiance_Size : Integer) is
      Sky_Argument : aliased constant Godot.RID := Sky;
      Radiance_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Radiance_Size);
   begin
      Runtime.Call (Sky_Set_Radiance_Size_Bind, "RenderingServer", "sky_set_radiance_size", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Argument'Address, Radiance_Size_Argument'Address],
         System.Null_Address);
   end Sky_Set_Radiance_Size;

   Sky_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Sky_Set_Mode
     (Self : Godot.RenderingServer.RenderingServer;
      Sky  : Godot.RID;
      Mode : Godot.RenderingServer.SkyMode) is
      Sky_Argument : aliased constant Godot.RID := Sky;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.SkyMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Sky_Set_Mode_Bind, "RenderingServer", "sky_set_mode", 3279019937,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Sky_Set_Mode;

   Sky_Set_Material_Bind : Runtime.Method_Cache;

   procedure Sky_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Sky      : Godot.RID;
      Material : Godot.RID) is
      Sky_Argument : aliased constant Godot.RID := Sky;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Sky_Set_Material_Bind, "RenderingServer", "sky_set_material", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Argument'Address, Material_Argument'Address],
         System.Null_Address);
   end Sky_Set_Material;

   Sky_Bake_Panorama_Bind : Runtime.Method_Cache;

   function Sky_Bake_Panorama
     (Self            : Godot.RenderingServer.RenderingServer;
      Sky             : Godot.RID;
      Energy          : Float;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class is
      Sky_Argument : aliased constant Godot.RID := Sky;
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
      Bake_Irradiance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bake_Irradiance);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Sky_Bake_Panorama_Bind, "RenderingServer", "sky_bake_panorama", 3875285818,
         Runtime.Not_Null (Godot.Handle (Self)), [Sky_Argument'Address, Energy_Argument'Address,
         Bake_Irradiance_Argument'Address, Size_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Sky_Bake_Panorama;

   Compositor_Effect_Create_Bind : Runtime.Method_Cache;

   function Compositor_Effect_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Compositor_Effect_Create_Bind, "RenderingServer", "compositor_effect_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Compositor_Effect_Create;

   Compositor_Effect_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Compositor_Effect_Set_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Effect  : Godot.RID;
      Enabled : Boolean) is
      Effect_Argument : aliased constant Godot.RID := Effect;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Compositor_Effect_Set_Enabled_Bind, "RenderingServer", "compositor_effect_set_enabled",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Effect_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Compositor_Effect_Set_Enabled;

   Compositor_Effect_Set_Callback_Bind : Runtime.Method_Cache;

   procedure Compositor_Effect_Set_Callback
     (Self          : Godot.RenderingServer.RenderingServer;
      Effect        : Godot.RID;
      Callback_Type : Godot.RenderingServer.CompositorEffectCallbackType;
      Callback      : Godot.Callable) is
      Effect_Argument : aliased constant Godot.RID := Effect;
      Callback_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CompositorEffectCallbackType'Enum_Rep (Callback_Type);
   begin
      Runtime.Call (Compositor_Effect_Set_Callback_Bind, "RenderingServer", "compositor_effect_set_callback",
         487412485, Runtime.Not_Null (Godot.Handle (Self)), [Effect_Argument'Address, Callback_Type_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Compositor_Effect_Set_Callback;

   Compositor_Effect_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Compositor_Effect_Set_Flag
     (Self   : Godot.RenderingServer.RenderingServer;
      Effect : Godot.RID;
      Flag   : Godot.RenderingServer.CompositorEffectFlags;
      Set    : Boolean) is
      Effect_Argument : aliased constant Godot.RID := Effect;
      Flag_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CompositorEffectFlags'Enum_Rep (Flag);
      Set_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Set);
   begin
      Runtime.Call (Compositor_Effect_Set_Flag_Bind, "RenderingServer", "compositor_effect_set_flag", 3659527075,
         Runtime.Not_Null (Godot.Handle (Self)), [Effect_Argument'Address, Flag_Argument'Address,
         Set_Argument'Address], System.Null_Address);
   end Compositor_Effect_Set_Flag;

   Compositor_Create_Bind : Runtime.Method_Cache;

   function Compositor_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Compositor_Create_Bind, "RenderingServer", "compositor_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Compositor_Create;

   Compositor_Set_Compositor_Effects_Bind : Runtime.Method_Cache;

   procedure Compositor_Set_Compositor_Effects
     (Self       : Godot.RenderingServer.RenderingServer;
      Compositor : Godot.RID;
      Effects    : Godot.GArray) is
      Compositor_Argument : aliased constant Godot.RID := Compositor;
   begin
      Runtime.Call (Compositor_Set_Compositor_Effects_Bind, "RenderingServer", "compositor_set_compositor_effects",
         684822712, Runtime.Not_Null (Godot.Handle (Self)), [Compositor_Argument'Address,
         Effects.Value.Native'Address], System.Null_Address);
   end Compositor_Set_Compositor_Effects;

   Environment_Create_Bind : Runtime.Method_Cache;

   function Environment_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Environment_Create_Bind, "RenderingServer", "environment_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Environment_Create;

   Environment_Set_Background_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Background
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Bg   : Godot.RenderingServer.EnvironmentBG) is
      Env_Argument : aliased constant Godot.RID := Env;
      Bg_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.EnvironmentBG'Enum_Rep (Bg);
   begin
      Runtime.Call (Environment_Set_Background_Bind, "RenderingServer", "environment_set_background", 3937328877,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Bg_Argument'Address], System.Null_Address);
   end Environment_Set_Background;

   Environment_Set_Camera_Id_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Camera_Id
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Id   : Integer) is
      Env_Argument : aliased constant Godot.RID := Env;
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Environment_Set_Camera_Id_Bind, "RenderingServer", "environment_set_camera_id", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Environment_Set_Camera_Id;

   Environment_Set_Sky_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sky
     (Self : Godot.RenderingServer.RenderingServer;
      Env  : Godot.RID;
      Sky  : Godot.RID) is
      Env_Argument : aliased constant Godot.RID := Env;
      Sky_Argument : aliased constant Godot.RID := Sky;
   begin
      Runtime.Call (Environment_Set_Sky_Bind, "RenderingServer", "environment_set_sky", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Sky_Argument'Address], System.Null_Address);
   end Environment_Set_Sky;

   Environment_Set_Sky_Custom_Fov_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sky_Custom_Fov
     (Self  : Godot.RenderingServer.RenderingServer;
      Env   : Godot.RID;
      Scale : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Environment_Set_Sky_Custom_Fov_Bind, "RenderingServer", "environment_set_sky_custom_fov",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Environment_Set_Sky_Custom_Fov;

   Environment_Set_Sky_Orientation_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sky_Orientation
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Orientation : Godot.Basis) is
      Env_Argument : aliased constant Godot.RID := Env;
      Orientation_Argument : aliased constant Godot.Basis := Orientation;
   begin
      Runtime.Call (Environment_Set_Sky_Orientation_Bind, "RenderingServer", "environment_set_sky_orientation",
         1735850857, Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Orientation_Argument'Address],
         System.Null_Address);
   end Environment_Set_Sky_Orientation;

   Environment_Set_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Bg_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Color_Value : Godot.Color) is
      Env_Argument : aliased constant Godot.RID := Env;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Environment_Set_Bg_Color_Bind, "RenderingServer", "environment_set_bg_color", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Environment_Set_Bg_Color;

   Environment_Set_Bg_Energy_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Bg_Energy
     (Self           : Godot.RenderingServer.RenderingServer;
      Env            : Godot.RID;
      Multiplier     : Float;
      Exposure_Value : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
      Exposure_Value_Argument : aliased constant Long_Float := Long_Float (Exposure_Value);
   begin
      Runtime.Call (Environment_Set_Bg_Energy_Bind, "RenderingServer", "environment_set_bg_energy", 2513314492,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Multiplier_Argument'Address,
         Exposure_Value_Argument'Address], System.Null_Address);
   end Environment_Set_Bg_Energy;

   Environment_Set_Canvas_Max_Layer_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Canvas_Max_Layer
     (Self      : Godot.RenderingServer.RenderingServer;
      Env       : Godot.RID;
      Max_Layer : Integer) is
      Env_Argument : aliased constant Godot.RID := Env;
      Max_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Layer);
   begin
      Runtime.Call (Environment_Set_Canvas_Max_Layer_Bind, "RenderingServer", "environment_set_canvas_max_layer",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Max_Layer_Argument'Address],
         System.Null_Address);
   end Environment_Set_Canvas_Max_Layer;

   Environment_Set_Ambient_Light_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ambient_Light
     (Self              : Godot.RenderingServer.RenderingServer;
      Env               : Godot.RID;
      Color_Value       : Godot.Color;
      Ambient           : Godot.RenderingServer.EnvironmentAmbientSource := Godot.RenderingServer.ENV_AMBIENT_SOURCE_BG;
      Energy            : Float := 1.0;
      Sky_Contribution  : Float := 0.0;
      Reflection_Source : Godot.RenderingServer.EnvironmentReflectionSource :=
        Godot.RenderingServer.ENV_REFLECTION_SOURCE_BG) is
      Env_Argument : aliased constant Godot.RID := Env;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Ambient_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentAmbientSource'Enum_Rep (Ambient);
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
      Sky_Contribution_Argument : aliased constant Long_Float := Long_Float (Sky_Contribution);
      Reflection_Source_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentReflectionSource'Enum_Rep (Reflection_Source);
   begin
      Runtime.Call (Environment_Set_Ambient_Light_Bind, "RenderingServer", "environment_set_ambient_light",
         1214961493, Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Color_Value_Argument'Address,
         Ambient_Argument'Address, Energy_Argument'Address, Sky_Contribution_Argument'Address,
         Reflection_Source_Argument'Address], System.Null_Address);
   end Environment_Set_Ambient_Light;

   Environment_Set_Glow_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Glow
     (Self                : Godot.RenderingServer.RenderingServer;
      Env                 : Godot.RID;
      Enable              : Boolean;
      Levels              : Godot.PackedFloat32Array;
      Intensity           : Float;
      Strength            : Float;
      Mix                 : Float;
      Bloom_Threshold     : Float;
      Blend_Mode          : Godot.RenderingServer.EnvironmentGlowBlendMode;
      Hdr_Bleed_Threshold : Float;
      Hdr_Bleed_Scale     : Float;
      Hdr_Luminance_Cap   : Float;
      Glow_Map_Strength   : Float;
      Glow_Map            : Godot.RID) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
      Mix_Argument : aliased constant Long_Float := Long_Float (Mix);
      Bloom_Threshold_Argument : aliased constant Long_Float := Long_Float (Bloom_Threshold);
      Blend_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentGlowBlendMode'Enum_Rep (Blend_Mode);
      Hdr_Bleed_Threshold_Argument : aliased constant Long_Float := Long_Float (Hdr_Bleed_Threshold);
      Hdr_Bleed_Scale_Argument : aliased constant Long_Float := Long_Float (Hdr_Bleed_Scale);
      Hdr_Luminance_Cap_Argument : aliased constant Long_Float := Long_Float (Hdr_Luminance_Cap);
      Glow_Map_Strength_Argument : aliased constant Long_Float := Long_Float (Glow_Map_Strength);
      Glow_Map_Argument : aliased constant Godot.RID := Glow_Map;
   begin
      Runtime.Call (Environment_Set_Glow_Bind, "RenderingServer", "environment_set_glow", 2421724940,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Levels.Value.Native'Address, Intensity_Argument'Address, Strength_Argument'Address, Mix_Argument'Address,
         Bloom_Threshold_Argument'Address, Blend_Mode_Argument'Address, Hdr_Bleed_Threshold_Argument'Address,
         Hdr_Bleed_Scale_Argument'Address, Hdr_Luminance_Cap_Argument'Address, Glow_Map_Strength_Argument'Address,
         Glow_Map_Argument'Address], System.Null_Address);
   end Environment_Set_Glow;

   Environment_Set_Tonemap_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Tonemap
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Tone_Mapper : Godot.RenderingServer.EnvironmentToneMapper;
      Exposure    : Float;
      White       : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Tone_Mapper_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentToneMapper'Enum_Rep (Tone_Mapper);
      Exposure_Argument : aliased constant Long_Float := Long_Float (Exposure);
      White_Argument : aliased constant Long_Float := Long_Float (White);
   begin
      Runtime.Call (Environment_Set_Tonemap_Bind, "RenderingServer", "environment_set_tonemap", 2914312638,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Tone_Mapper_Argument'Address,
         Exposure_Argument'Address, White_Argument'Address], System.Null_Address);
   end Environment_Set_Tonemap;

   Environment_Set_Tonemap_Agx_Contrast_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Tonemap_Agx_Contrast
     (Self         : Godot.RenderingServer.RenderingServer;
      Env          : Godot.RID;
      Agx_Contrast : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Agx_Contrast_Argument : aliased constant Long_Float := Long_Float (Agx_Contrast);
   begin
      Runtime.Call (Environment_Set_Tonemap_Agx_Contrast_Bind, "RenderingServer",
         "environment_set_tonemap_agx_contrast", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Env_Argument'Address, Agx_Contrast_Argument'Address], System.Null_Address);
   end Environment_Set_Tonemap_Agx_Contrast;

   Environment_Set_Adjustment_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Adjustment
     (Self                    : Godot.RenderingServer.RenderingServer;
      Env                     : Godot.RID;
      Enable                  : Boolean;
      Brightness              : Float;
      Contrast                : Float;
      Saturation              : Float;
      Use_1d_Color_Correction : Boolean;
      Color_Correction        : Godot.RID) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Brightness_Argument : aliased constant Long_Float := Long_Float (Brightness);
      Contrast_Argument : aliased constant Long_Float := Long_Float (Contrast);
      Saturation_Argument : aliased constant Long_Float := Long_Float (Saturation);
      Use_1d_Color_Correction_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Use_1d_Color_Correction);
      Color_Correction_Argument : aliased constant Godot.RID := Color_Correction;
   begin
      Runtime.Call (Environment_Set_Adjustment_Bind, "RenderingServer", "environment_set_adjustment", 876799838,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Brightness_Argument'Address, Contrast_Argument'Address, Saturation_Argument'Address,
         Use_1d_Color_Correction_Argument'Address, Color_Correction_Argument'Address], System.Null_Address);
   end Environment_Set_Adjustment;

   Environment_Set_Ssr_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssr
     (Self            : Godot.RenderingServer.RenderingServer;
      Env             : Godot.RID;
      Enable          : Boolean;
      Max_Steps       : Integer;
      Fade_In         : Float;
      Fade_Out        : Float;
      Depth_Tolerance : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Max_Steps_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Steps);
      Fade_In_Argument : aliased constant Long_Float := Long_Float (Fade_In);
      Fade_Out_Argument : aliased constant Long_Float := Long_Float (Fade_Out);
      Depth_Tolerance_Argument : aliased constant Long_Float := Long_Float (Depth_Tolerance);
   begin
      Runtime.Call (Environment_Set_Ssr_Bind, "RenderingServer", "environment_set_ssr", 3607294374,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Max_Steps_Argument'Address, Fade_In_Argument'Address, Fade_Out_Argument'Address,
         Depth_Tolerance_Argument'Address], System.Null_Address);
   end Environment_Set_Ssr;

   Environment_Set_Ssao_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssao
     (Self              : Godot.RenderingServer.RenderingServer;
      Env               : Godot.RID;
      Enable            : Boolean;
      Radius            : Float;
      Intensity         : Float;
      Power             : Float;
      Detail            : Float;
      Horizon           : Float;
      Sharpness         : Float;
      Light_Affect      : Float;
      Ao_Channel_Affect : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Intensity_Argument : aliased constant Long_Float := Long_Float (Intensity);
      Power_Argument : aliased constant Long_Float := Long_Float (Power);
      Detail_Argument : aliased constant Long_Float := Long_Float (Detail);
      Horizon_Argument : aliased constant Long_Float := Long_Float (Horizon);
      Sharpness_Argument : aliased constant Long_Float := Long_Float (Sharpness);
      Light_Affect_Argument : aliased constant Long_Float := Long_Float (Light_Affect);
      Ao_Channel_Affect_Argument : aliased constant Long_Float := Long_Float (Ao_Channel_Affect);
   begin
      Runtime.Call (Environment_Set_Ssao_Bind, "RenderingServer", "environment_set_ssao", 3994732740,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Radius_Argument'Address, Intensity_Argument'Address, Power_Argument'Address, Detail_Argument'Address,
         Horizon_Argument'Address, Sharpness_Argument'Address, Light_Affect_Argument'Address,
         Ao_Channel_Affect_Argument'Address], System.Null_Address);
   end Environment_Set_Ssao;

   Environment_Set_Fog_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Fog
     (Self               : Godot.RenderingServer.RenderingServer;
      Env                : Godot.RID;
      Enable             : Boolean;
      Light_Color        : Godot.Color;
      Light_Energy       : Float;
      Sun_Scatter        : Float;
      Density            : Float;
      Height             : Float;
      Height_Density     : Float;
      Aerial_Perspective : Float;
      Sky_Affect         : Float;
      Fog_Mode           : Godot.RenderingServer.EnvironmentFogMode :=
        Godot.RenderingServer.ENV_FOG_MODE_EXPONENTIAL) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Light_Color_Argument : aliased constant Godot.Color := Light_Color;
      Light_Energy_Argument : aliased constant Long_Float := Long_Float (Light_Energy);
      Sun_Scatter_Argument : aliased constant Long_Float := Long_Float (Sun_Scatter);
      Density_Argument : aliased constant Long_Float := Long_Float (Density);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Height_Density_Argument : aliased constant Long_Float := Long_Float (Height_Density);
      Aerial_Perspective_Argument : aliased constant Long_Float := Long_Float (Aerial_Perspective);
      Sky_Affect_Argument : aliased constant Long_Float := Long_Float (Sky_Affect);
      Fog_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentFogMode'Enum_Rep (Fog_Mode);
   begin
      Runtime.Call (Environment_Set_Fog_Bind, "RenderingServer", "environment_set_fog", 105051629,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Light_Color_Argument'Address, Light_Energy_Argument'Address, Sun_Scatter_Argument'Address,
         Density_Argument'Address, Height_Argument'Address, Height_Density_Argument'Address,
         Aerial_Perspective_Argument'Address, Sky_Affect_Argument'Address, Fog_Mode_Argument'Address],
         System.Null_Address);
   end Environment_Set_Fog;

   Environment_Set_Fog_Depth_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Fog_Depth
     (Self        : Godot.RenderingServer.RenderingServer;
      Env         : Godot.RID;
      Curve       : Float;
      Begin_Value : Float;
      End_Value   : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Curve_Argument : aliased constant Long_Float := Long_Float (Curve);
      Begin_Value_Argument : aliased constant Long_Float := Long_Float (Begin_Value);
      End_Value_Argument : aliased constant Long_Float := Long_Float (End_Value);
   begin
      Runtime.Call (Environment_Set_Fog_Depth_Bind, "RenderingServer", "environment_set_fog_depth", 157498339,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Curve_Argument'Address,
         Begin_Value_Argument'Address, End_Value_Argument'Address], System.Null_Address);
   end Environment_Set_Fog_Depth;

   Environment_Set_Sdfgi_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sdfgi
     (Self            : Godot.RenderingServer.RenderingServer;
      Env             : Godot.RID;
      Enable          : Boolean;
      Cascades        : Integer;
      Min_Cell_Size   : Float;
      Y_Scale         : Godot.RenderingServer.EnvironmentSDFGIYScale;
      Use_Occlusion   : Boolean;
      Bounce_Feedback : Float;
      Read_Sky        : Boolean;
      Energy          : Float;
      Normal_Bias     : Float;
      Probe_Bias      : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Cascades_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cascades);
      Min_Cell_Size_Argument : aliased constant Long_Float := Long_Float (Min_Cell_Size);
      Y_Scale_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSDFGIYScale'Enum_Rep (Y_Scale);
      Use_Occlusion_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Occlusion);
      Bounce_Feedback_Argument : aliased constant Long_Float := Long_Float (Bounce_Feedback);
      Read_Sky_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Read_Sky);
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
      Normal_Bias_Argument : aliased constant Long_Float := Long_Float (Normal_Bias);
      Probe_Bias_Argument : aliased constant Long_Float := Long_Float (Probe_Bias);
   begin
      Runtime.Call (Environment_Set_Sdfgi_Bind, "RenderingServer", "environment_set_sdfgi", 3519144388,
         Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Cascades_Argument'Address, Min_Cell_Size_Argument'Address, Y_Scale_Argument'Address,
         Use_Occlusion_Argument'Address, Bounce_Feedback_Argument'Address, Read_Sky_Argument'Address,
         Energy_Argument'Address, Normal_Bias_Argument'Address, Probe_Bias_Argument'Address], System.Null_Address);
   end Environment_Set_Sdfgi;

   Environment_Set_Volumetric_Fog_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Volumetric_Fog
     (Self                         : Godot.RenderingServer.RenderingServer;
      Env                          : Godot.RID;
      Enable                       : Boolean;
      Density                      : Float;
      Albedo                       : Godot.Color;
      Emission                     : Godot.Color;
      Emission_Energy              : Float;
      Anisotropy                   : Float;
      Length                       : Float;
      Detail_Spread                : Float;
      Gi_Inject                    : Float;
      Temporal_Reprojection        : Boolean;
      Temporal_Reprojection_Amount : Float;
      Ambient_Inject               : Float;
      Sky_Affect                   : Float) is
      Env_Argument : aliased constant Godot.RID := Env;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Density_Argument : aliased constant Long_Float := Long_Float (Density);
      Albedo_Argument : aliased constant Godot.Color := Albedo;
      Emission_Argument : aliased constant Godot.Color := Emission;
      Emission_Energy_Argument : aliased constant Long_Float := Long_Float (Emission_Energy);
      Anisotropy_Argument : aliased constant Long_Float := Long_Float (Anisotropy);
      Length_Argument : aliased constant Long_Float := Long_Float (Length);
      Detail_Spread_Argument : aliased constant Long_Float := Long_Float (Detail_Spread);
      Gi_Inject_Argument : aliased constant Long_Float := Long_Float (Gi_Inject);
      Temporal_Reprojection_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Temporal_Reprojection);
      Temporal_Reprojection_Amount_Argument : aliased constant Long_Float := Long_Float (Temporal_Reprojection_Amount);
      Ambient_Inject_Argument : aliased constant Long_Float := Long_Float (Ambient_Inject);
      Sky_Affect_Argument : aliased constant Long_Float := Long_Float (Sky_Affect);
   begin
      Runtime.Call (Environment_Set_Volumetric_Fog_Bind, "RenderingServer", "environment_set_volumetric_fog",
         1553633833, Runtime.Not_Null (Godot.Handle (Self)), [Env_Argument'Address, Enable_Argument'Address,
         Density_Argument'Address, Albedo_Argument'Address, Emission_Argument'Address,
         Emission_Energy_Argument'Address, Anisotropy_Argument'Address, Length_Argument'Address,
         Detail_Spread_Argument'Address, Gi_Inject_Argument'Address, Temporal_Reprojection_Argument'Address,
         Temporal_Reprojection_Amount_Argument'Address, Ambient_Inject_Argument'Address, Sky_Affect_Argument'Address],
         System.Null_Address);
   end Environment_Set_Volumetric_Fog;

   Environment_Glow_Set_Use_Bicubic_Upscale_Bind : Runtime.Method_Cache;

   procedure Environment_Glow_Set_Use_Bicubic_Upscale
     (Self   : Godot.RenderingServer.RenderingServer;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Environment_Glow_Set_Use_Bicubic_Upscale_Bind, "RenderingServer",
         "environment_glow_set_use_bicubic_upscale", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Environment_Glow_Set_Use_Bicubic_Upscale;

   Environment_Set_Ssr_Half_Size_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssr_Half_Size (Self : Godot.RenderingServer.RenderingServer; Half_Size : Boolean) is
      Half_Size_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Half_Size);
   begin
      Runtime.Call (Environment_Set_Ssr_Half_Size_Bind, "RenderingServer", "environment_set_ssr_half_size",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Half_Size_Argument'Address], System.Null_Address);
   end Environment_Set_Ssr_Half_Size;

   Environment_Set_Ssr_Roughness_Quality_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssr_Roughness_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.EnvironmentSSRRoughnessQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSSRRoughnessQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Environment_Set_Ssr_Roughness_Quality_Bind, "RenderingServer",
         "environment_set_ssr_roughness_quality", 1190026788, Runtime.Not_Null (Godot.Handle (Self)),
         [Quality_Argument'Address], System.Null_Address);
   end Environment_Set_Ssr_Roughness_Quality;

   Environment_Set_Ssao_Quality_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssao_Quality
     (Self            : Godot.RenderingServer.RenderingServer;
      Quality         : Godot.RenderingServer.EnvironmentSSAOQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSSAOQuality'Enum_Rep (Quality);
      Half_Size_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Half_Size);
      Adaptive_Target_Argument : aliased constant Long_Float := Long_Float (Adaptive_Target);
      Blur_Passes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blur_Passes);
      Fadeout_From_Argument : aliased constant Long_Float := Long_Float (Fadeout_From);
      Fadeout_To_Argument : aliased constant Long_Float := Long_Float (Fadeout_To);
   begin
      Runtime.Call (Environment_Set_Ssao_Quality_Bind, "RenderingServer", "environment_set_ssao_quality", 189753569,
         Runtime.Not_Null (Godot.Handle (Self)), [Quality_Argument'Address, Half_Size_Argument'Address,
         Adaptive_Target_Argument'Address, Blur_Passes_Argument'Address, Fadeout_From_Argument'Address,
         Fadeout_To_Argument'Address], System.Null_Address);
   end Environment_Set_Ssao_Quality;

   Environment_Set_Ssil_Quality_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Ssil_Quality
     (Self            : Godot.RenderingServer.RenderingServer;
      Quality         : Godot.RenderingServer.EnvironmentSSILQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSSILQuality'Enum_Rep (Quality);
      Half_Size_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Half_Size);
      Adaptive_Target_Argument : aliased constant Long_Float := Long_Float (Adaptive_Target);
      Blur_Passes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Blur_Passes);
      Fadeout_From_Argument : aliased constant Long_Float := Long_Float (Fadeout_From);
      Fadeout_To_Argument : aliased constant Long_Float := Long_Float (Fadeout_To);
   begin
      Runtime.Call (Environment_Set_Ssil_Quality_Bind, "RenderingServer", "environment_set_ssil_quality", 1713836683,
         Runtime.Not_Null (Godot.Handle (Self)), [Quality_Argument'Address, Half_Size_Argument'Address,
         Adaptive_Target_Argument'Address, Blur_Passes_Argument'Address, Fadeout_From_Argument'Address,
         Fadeout_To_Argument'Address], System.Null_Address);
   end Environment_Set_Ssil_Quality;

   Environment_Set_Sdfgi_Ray_Count_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sdfgi_Ray_Count
     (Self      : Godot.RenderingServer.RenderingServer;
      Ray_Count : Godot.RenderingServer.EnvironmentSDFGIRayCount) is
      Ray_Count_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSDFGIRayCount'Enum_Rep (Ray_Count);
   begin
      Runtime.Call (Environment_Set_Sdfgi_Ray_Count_Bind, "RenderingServer", "environment_set_sdfgi_ray_count",
         340137951, Runtime.Not_Null (Godot.Handle (Self)), [Ray_Count_Argument'Address], System.Null_Address);
   end Environment_Set_Sdfgi_Ray_Count;

   Environment_Set_Sdfgi_Frames_To_Converge_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sdfgi_Frames_To_Converge
     (Self   : Godot.RenderingServer.RenderingServer;
      Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToConverge) is
      Frames_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSDFGIFramesToConverge'Enum_Rep (Frames);
   begin
      Runtime.Call (Environment_Set_Sdfgi_Frames_To_Converge_Bind, "RenderingServer",
         "environment_set_sdfgi_frames_to_converge", 2182444374, Runtime.Not_Null (Godot.Handle (Self)),
         [Frames_Argument'Address], System.Null_Address);
   end Environment_Set_Sdfgi_Frames_To_Converge;

   Environment_Set_Sdfgi_Frames_To_Update_Light_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Sdfgi_Frames_To_Update_Light
     (Self   : Godot.RenderingServer.RenderingServer;
      Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToUpdateLight) is
      Frames_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.EnvironmentSDFGIFramesToUpdateLight'Enum_Rep (Frames);
   begin
      Runtime.Call (Environment_Set_Sdfgi_Frames_To_Update_Light_Bind, "RenderingServer",
         "environment_set_sdfgi_frames_to_update_light", 1251144068, Runtime.Not_Null (Godot.Handle (Self)),
         [Frames_Argument'Address], System.Null_Address);
   end Environment_Set_Sdfgi_Frames_To_Update_Light;

   Environment_Set_Volumetric_Fog_Volume_Size_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Volumetric_Fog_Volume_Size
     (Self  : Godot.RenderingServer.RenderingServer;
      Size  : Integer;
      Depth : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Depth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Depth);
   begin
      Runtime.Call (Environment_Set_Volumetric_Fog_Volume_Size_Bind, "RenderingServer",
         "environment_set_volumetric_fog_volume_size", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Size_Argument'Address, Depth_Argument'Address], System.Null_Address);
   end Environment_Set_Volumetric_Fog_Volume_Size;

   Environment_Set_Volumetric_Fog_Filter_Active_Bind : Runtime.Method_Cache;

   procedure Environment_Set_Volumetric_Fog_Filter_Active
     (Self   : Godot.RenderingServer.RenderingServer;
      Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Environment_Set_Volumetric_Fog_Filter_Active_Bind, "RenderingServer",
         "environment_set_volumetric_fog_filter_active", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Active_Argument'Address], System.Null_Address);
   end Environment_Set_Volumetric_Fog_Filter_Active;

   Environment_Bake_Panorama_Bind : Runtime.Method_Cache;

   function Environment_Bake_Panorama
     (Self            : Godot.RenderingServer.RenderingServer;
      Environment     : Godot.RID;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class is
      Environment_Argument : aliased constant Godot.RID := Environment;
      Bake_Irradiance_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Bake_Irradiance);
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Environment_Bake_Panorama_Bind, "RenderingServer", "environment_bake_panorama", 2452908646,
         Runtime.Not_Null (Godot.Handle (Self)), [Environment_Argument'Address, Bake_Irradiance_Argument'Address,
         Size_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Environment_Bake_Panorama;

   Screen_Space_Roughness_Limiter_Set_Active_Bind : Runtime.Method_Cache;

   procedure Screen_Space_Roughness_Limiter_Set_Active
     (Self   : Godot.RenderingServer.RenderingServer;
      Enable : Boolean;
      Amount : Float;
      Limit  : Float) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
      Limit_Argument : aliased constant Long_Float := Long_Float (Limit);
   begin
      Runtime.Call (Screen_Space_Roughness_Limiter_Set_Active_Bind, "RenderingServer",
         "screen_space_roughness_limiter_set_active", 916716790, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address, Amount_Argument'Address, Limit_Argument'Address], System.Null_Address);
   end Screen_Space_Roughness_Limiter_Set_Active;

   Sub_Surface_Scattering_Set_Quality_Bind : Runtime.Method_Cache;

   procedure Sub_Surface_Scattering_Set_Quality
     (Self    : Godot.RenderingServer.RenderingServer;
      Quality : Godot.RenderingServer.SubSurfaceScatteringQuality) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.SubSurfaceScatteringQuality'Enum_Rep (Quality);
   begin
      Runtime.Call (Sub_Surface_Scattering_Set_Quality_Bind, "RenderingServer", "sub_surface_scattering_set_quality",
         64571803, Runtime.Not_Null (Godot.Handle (Self)), [Quality_Argument'Address], System.Null_Address);
   end Sub_Surface_Scattering_Set_Quality;

   Sub_Surface_Scattering_Set_Scale_Bind : Runtime.Method_Cache;

   procedure Sub_Surface_Scattering_Set_Scale
     (Self        : Godot.RenderingServer.RenderingServer;
      Scale       : Float;
      Depth_Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
      Depth_Scale_Argument : aliased constant Long_Float := Long_Float (Depth_Scale);
   begin
      Runtime.Call (Sub_Surface_Scattering_Set_Scale_Bind, "RenderingServer", "sub_surface_scattering_set_scale",
         1017552074, Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address, Depth_Scale_Argument'Address],
         System.Null_Address);
   end Sub_Surface_Scattering_Set_Scale;

   Camera_Attributes_Create_Bind : Runtime.Method_Cache;

   function Camera_Attributes_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Camera_Attributes_Create_Bind, "RenderingServer", "camera_attributes_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Camera_Attributes_Create;

   Camera_Attributes_Set_Dof_Blur_Quality_Bind : Runtime.Method_Cache;

   procedure Camera_Attributes_Set_Dof_Blur_Quality
     (Self       : Godot.RenderingServer.RenderingServer;
      Quality    : Godot.RenderingServer.DOFBlurQuality;
      Use_Jitter : Boolean) is
      Quality_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.DOFBlurQuality'Enum_Rep (Quality);
      Use_Jitter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Jitter);
   begin
      Runtime.Call (Camera_Attributes_Set_Dof_Blur_Quality_Bind, "RenderingServer",
         "camera_attributes_set_dof_blur_quality", 2220136795, Runtime.Not_Null (Godot.Handle (Self)),
         [Quality_Argument'Address, Use_Jitter_Argument'Address], System.Null_Address);
   end Camera_Attributes_Set_Dof_Blur_Quality;

   Camera_Attributes_Set_Dof_Blur_Bokeh_Shape_Bind : Runtime.Method_Cache;

   procedure Camera_Attributes_Set_Dof_Blur_Bokeh_Shape
     (Self  : Godot.RenderingServer.RenderingServer;
      Shape : Godot.RenderingServer.DOFBokehShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.DOFBokehShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Camera_Attributes_Set_Dof_Blur_Bokeh_Shape_Bind, "RenderingServer",
         "camera_attributes_set_dof_blur_bokeh_shape", 1205058394, Runtime.Not_Null (Godot.Handle (Self)),
         [Shape_Argument'Address], System.Null_Address);
   end Camera_Attributes_Set_Dof_Blur_Bokeh_Shape;

   Camera_Attributes_Set_Dof_Blur_Bind : Runtime.Method_Cache;

   procedure Camera_Attributes_Set_Dof_Blur
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Far_Enable        : Boolean;
      Far_Distance      : Float;
      Far_Transition    : Float;
      Near_Enable       : Boolean;
      Near_Distance     : Float;
      Near_Transition   : Float;
      Amount            : Float) is
      Camera_Attributes_Argument : aliased constant Godot.RID := Camera_Attributes;
      Far_Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Far_Enable);
      Far_Distance_Argument : aliased constant Long_Float := Long_Float (Far_Distance);
      Far_Transition_Argument : aliased constant Long_Float := Long_Float (Far_Transition);
      Near_Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Near_Enable);
      Near_Distance_Argument : aliased constant Long_Float := Long_Float (Near_Distance);
      Near_Transition_Argument : aliased constant Long_Float := Long_Float (Near_Transition);
      Amount_Argument : aliased constant Long_Float := Long_Float (Amount);
   begin
      Runtime.Call (Camera_Attributes_Set_Dof_Blur_Bind, "RenderingServer", "camera_attributes_set_dof_blur",
         316272616, Runtime.Not_Null (Godot.Handle (Self)), [Camera_Attributes_Argument'Address,
         Far_Enable_Argument'Address, Far_Distance_Argument'Address, Far_Transition_Argument'Address,
         Near_Enable_Argument'Address, Near_Distance_Argument'Address, Near_Transition_Argument'Address,
         Amount_Argument'Address], System.Null_Address);
   end Camera_Attributes_Set_Dof_Blur;

   Camera_Attributes_Set_Exposure_Bind : Runtime.Method_Cache;

   procedure Camera_Attributes_Set_Exposure
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Multiplier        : Float;
      Normalization     : Float) is
      Camera_Attributes_Argument : aliased constant Godot.RID := Camera_Attributes;
      Multiplier_Argument : aliased constant Long_Float := Long_Float (Multiplier);
      Normalization_Argument : aliased constant Long_Float := Long_Float (Normalization);
   begin
      Runtime.Call (Camera_Attributes_Set_Exposure_Bind, "RenderingServer", "camera_attributes_set_exposure",
         2513314492, Runtime.Not_Null (Godot.Handle (Self)), [Camera_Attributes_Argument'Address,
         Multiplier_Argument'Address, Normalization_Argument'Address], System.Null_Address);
   end Camera_Attributes_Set_Exposure;

   Camera_Attributes_Set_Auto_Exposure_Bind : Runtime.Method_Cache;

   procedure Camera_Attributes_Set_Auto_Exposure
     (Self              : Godot.RenderingServer.RenderingServer;
      Camera_Attributes : Godot.RID;
      Enable            : Boolean;
      Min_Sensitivity   : Float;
      Max_Sensitivity   : Float;
      Speed             : Float;
      Scale             : Float) is
      Camera_Attributes_Argument : aliased constant Godot.RID := Camera_Attributes;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Min_Sensitivity_Argument : aliased constant Long_Float := Long_Float (Min_Sensitivity);
      Max_Sensitivity_Argument : aliased constant Long_Float := Long_Float (Max_Sensitivity);
      Speed_Argument : aliased constant Long_Float := Long_Float (Speed);
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Camera_Attributes_Set_Auto_Exposure_Bind, "RenderingServer",
         "camera_attributes_set_auto_exposure", 4266986332, Runtime.Not_Null (Godot.Handle (Self)),
         [Camera_Attributes_Argument'Address, Enable_Argument'Address, Min_Sensitivity_Argument'Address,
         Max_Sensitivity_Argument'Address, Speed_Argument'Address, Scale_Argument'Address], System.Null_Address);
   end Camera_Attributes_Set_Auto_Exposure;

   Scenario_Create_Bind : Runtime.Method_Cache;

   function Scenario_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Scenario_Create_Bind, "RenderingServer", "scenario_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Scenario_Create;

   Scenario_Set_Environment_Bind : Runtime.Method_Cache;

   procedure Scenario_Set_Environment
     (Self        : Godot.RenderingServer.RenderingServer;
      Scenario    : Godot.RID;
      Environment : Godot.RID) is
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Environment_Argument : aliased constant Godot.RID := Environment;
   begin
      Runtime.Call (Scenario_Set_Environment_Bind, "RenderingServer", "scenario_set_environment", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Scenario_Argument'Address, Environment_Argument'Address],
         System.Null_Address);
   end Scenario_Set_Environment;

   Scenario_Set_Fallback_Environment_Bind : Runtime.Method_Cache;

   procedure Scenario_Set_Fallback_Environment
     (Self        : Godot.RenderingServer.RenderingServer;
      Scenario    : Godot.RID;
      Environment : Godot.RID) is
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Environment_Argument : aliased constant Godot.RID := Environment;
   begin
      Runtime.Call (Scenario_Set_Fallback_Environment_Bind, "RenderingServer", "scenario_set_fallback_environment",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Scenario_Argument'Address, Environment_Argument'Address],
         System.Null_Address);
   end Scenario_Set_Fallback_Environment;

   Scenario_Set_Camera_Attributes_Bind : Runtime.Method_Cache;

   procedure Scenario_Set_Camera_Attributes
     (Self     : Godot.RenderingServer.RenderingServer;
      Scenario : Godot.RID;
      Effects  : Godot.RID) is
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Effects_Argument : aliased constant Godot.RID := Effects;
   begin
      Runtime.Call (Scenario_Set_Camera_Attributes_Bind, "RenderingServer", "scenario_set_camera_attributes",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Scenario_Argument'Address, Effects_Argument'Address],
         System.Null_Address);
   end Scenario_Set_Camera_Attributes;

   Scenario_Set_Compositor_Bind : Runtime.Method_Cache;

   procedure Scenario_Set_Compositor
     (Self       : Godot.RenderingServer.RenderingServer;
      Scenario   : Godot.RID;
      Compositor : Godot.RID) is
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Compositor_Argument : aliased constant Godot.RID := Compositor;
   begin
      Runtime.Call (Scenario_Set_Compositor_Bind, "RenderingServer", "scenario_set_compositor", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Scenario_Argument'Address, Compositor_Argument'Address],
         System.Null_Address);
   end Scenario_Set_Compositor;

   Instance_Create_2_Bind : Runtime.Method_Cache;

   function Instance_Create_2
     (Self     : Godot.RenderingServer.RenderingServer;
      Base     : Godot.RID;
      Scenario : Godot.RID) return Godot.RID is
      Base_Argument : aliased constant Godot.RID := Base;
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Instance_Create_2_Bind, "RenderingServer", "instance_create2", 746547085,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Argument'Address, Scenario_Argument'Address], Result'Address);
      return Result;
   end Instance_Create_2;

   Instance_Create_Bind : Runtime.Method_Cache;

   function Instance_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Instance_Create_Bind, "RenderingServer", "instance_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Instance_Create;

   Instance_Set_Base_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Base
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Base     : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Base_Argument : aliased constant Godot.RID := Base;
   begin
      Runtime.Call (Instance_Set_Base_Bind, "RenderingServer", "instance_set_base", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Base_Argument'Address],
         System.Null_Address);
   end Instance_Set_Base;

   Instance_Set_Scenario_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Scenario
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Scenario : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Scenario_Argument : aliased constant Godot.RID := Scenario;
   begin
      Runtime.Call (Instance_Set_Scenario_Bind, "RenderingServer", "instance_set_scenario", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Scenario_Argument'Address],
         System.Null_Address);
   end Instance_Set_Scenario;

   Instance_Set_Layer_Mask_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Layer_Mask
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Mask     : Interfaces.Unsigned_32) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Instance_Set_Layer_Mask_Bind, "RenderingServer", "instance_set_layer_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Mask_Argument'Address],
         System.Null_Address);
   end Instance_Set_Layer_Mask;

   Instance_Set_Pivot_Data_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Pivot_Data
     (Self            : Godot.RenderingServer.RenderingServer;
      Instance        : Godot.RID;
      Sorting_Offset  : Float;
      Use_Aabb_Center : Boolean) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Sorting_Offset_Argument : aliased constant Long_Float := Long_Float (Sorting_Offset);
      Use_Aabb_Center_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Aabb_Center);
   begin
      Runtime.Call (Instance_Set_Pivot_Data_Bind, "RenderingServer", "instance_set_pivot_data", 1280615259,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Sorting_Offset_Argument'Address,
         Use_Aabb_Center_Argument'Address], System.Null_Address);
   end Instance_Set_Pivot_Data;

   Instance_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Transform : Godot.Transform3D) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Instance_Set_Transform_Bind, "RenderingServer", "instance_set_transform", 3935195649,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Instance_Set_Transform;

   Instance_Attach_Object_Instance_Id_Bind : Runtime.Method_Cache;

   procedure Instance_Attach_Object_Instance_Id
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Id       : Interfaces.Unsigned_64) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Id_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Id);
   begin
      Runtime.Call (Instance_Attach_Object_Instance_Id_Bind, "RenderingServer", "instance_attach_object_instance_id",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Id_Argument'Address],
         System.Null_Address);
   end Instance_Attach_Object_Instance_Id;

   Instance_Set_Blend_Shape_Weight_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Blend_Shape_Weight
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Shape    : Integer;
      Weight   : Float) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Shape_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Shape);
      Weight_Argument : aliased constant Long_Float := Long_Float (Weight);
   begin
      Runtime.Call (Instance_Set_Blend_Shape_Weight_Bind, "RenderingServer", "instance_set_blend_shape_weight",
         1892459533, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Shape_Argument'Address,
         Weight_Argument'Address], System.Null_Address);
   end Instance_Set_Blend_Shape_Weight;

   Instance_Set_Surface_Override_Material_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Surface_Override_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Surface_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Surface);
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Instance_Set_Surface_Override_Material_Bind, "RenderingServer",
         "instance_set_surface_override_material", 2310537182, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Surface_Argument'Address, Material_Argument'Address], System.Null_Address);
   end Instance_Set_Surface_Override_Material;

   Instance_Set_Visible_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Visible
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Visible  : Boolean) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Instance_Set_Visible_Bind, "RenderingServer", "instance_set_visible", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Visible_Argument'Address],
         System.Null_Address);
   end Instance_Set_Visible;

   Instance_Geometry_Set_Transparency_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Transparency
     (Self         : Godot.RenderingServer.RenderingServer;
      Instance     : Godot.RID;
      Transparency : Float) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Transparency_Argument : aliased constant Long_Float := Long_Float (Transparency);
   begin
      Runtime.Call (Instance_Geometry_Set_Transparency_Bind, "RenderingServer", "instance_geometry_set_transparency",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address,
         Transparency_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Transparency;

   Instance_Teleport_Bind : Runtime.Method_Cache;

   procedure Instance_Teleport (Self : Godot.RenderingServer.RenderingServer; Instance : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
   begin
      Runtime.Call (Instance_Teleport_Bind, "RenderingServer", "instance_teleport", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address], System.Null_Address);
   end Instance_Teleport;

   Instance_Set_Custom_Aabb_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Custom_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Instance   : Godot.RID;
      Aabb_Value : Godot.AABB) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
   begin
      Runtime.Call (Instance_Set_Custom_Aabb_Bind, "RenderingServer", "instance_set_custom_aabb", 3696536120,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Aabb_Value_Argument'Address],
         System.Null_Address);
   end Instance_Set_Custom_Aabb;

   Instance_Attach_Skeleton_Bind : Runtime.Method_Cache;

   procedure Instance_Attach_Skeleton
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Skeleton : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
   begin
      Runtime.Call (Instance_Attach_Skeleton_Bind, "RenderingServer", "instance_attach_skeleton", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Skeleton_Argument'Address],
         System.Null_Address);
   end Instance_Attach_Skeleton;

   Instance_Set_Extra_Visibility_Margin_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Extra_Visibility_Margin
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Margin   : Float) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Instance_Set_Extra_Visibility_Margin_Bind, "RenderingServer",
         "instance_set_extra_visibility_margin", 1794382983, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Margin_Argument'Address], System.Null_Address);
   end Instance_Set_Extra_Visibility_Margin;

   Instance_Set_Visibility_Parent_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Visibility_Parent
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Parent   : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Parent_Argument : aliased constant Godot.RID := Parent;
   begin
      Runtime.Call (Instance_Set_Visibility_Parent_Bind, "RenderingServer", "instance_set_visibility_parent",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Parent_Argument'Address],
         System.Null_Address);
   end Instance_Set_Visibility_Parent;

   Instance_Set_Ignore_Culling_Bind : Runtime.Method_Cache;

   procedure Instance_Set_Ignore_Culling
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Enabled  : Boolean) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Instance_Set_Ignore_Culling_Bind, "RenderingServer", "instance_set_ignore_culling", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Instance_Set_Ignore_Culling;

   Instance_Geometry_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Flag
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Flag     : Godot.RenderingServer.InstanceFlags;
      Enabled  : Boolean) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.InstanceFlags'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Instance_Geometry_Set_Flag_Bind, "RenderingServer", "instance_geometry_set_flag", 1014989537,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Flag_Argument'Address,
         Enabled_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Flag;

   Instance_Geometry_Set_Cast_Shadows_Setting_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Cast_Shadows_Setting
     (Self                   : Godot.RenderingServer.RenderingServer;
      Instance               : Godot.RID;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Shadow_Casting_Setting_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.ShadowCastingSetting'Enum_Rep (Shadow_Casting_Setting);
   begin
      Runtime.Call (Instance_Geometry_Set_Cast_Shadows_Setting_Bind, "RenderingServer",
         "instance_geometry_set_cast_shadows_setting", 3768836020, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Shadow_Casting_Setting_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Cast_Shadows_Setting;

   Instance_Geometry_Set_Material_Override_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Material_Override
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Material : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Instance_Geometry_Set_Material_Override_Bind, "RenderingServer",
         "instance_geometry_set_material_override", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Material_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Material_Override;

   Instance_Geometry_Set_Material_Overlay_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Material_Overlay
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Material : Godot.RID) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Instance_Geometry_Set_Material_Overlay_Bind, "RenderingServer",
         "instance_geometry_set_material_overlay", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Material_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Material_Overlay;

   Instance_Geometry_Set_Visibility_Range_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Visibility_Range
     (Self       : Godot.RenderingServer.RenderingServer;
      Instance   : Godot.RID;
      Min        : Float;
      Max        : Float;
      Min_Margin : Float;
      Max_Margin : Float;
      Fade_Mode  : Godot.RenderingServer.VisibilityRangeFadeMode) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Min_Argument : aliased constant Long_Float := Long_Float (Min);
      Max_Argument : aliased constant Long_Float := Long_Float (Max);
      Min_Margin_Argument : aliased constant Long_Float := Long_Float (Min_Margin);
      Max_Margin_Argument : aliased constant Long_Float := Long_Float (Max_Margin);
      Fade_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.VisibilityRangeFadeMode'Enum_Rep (Fade_Mode);
   begin
      Runtime.Call (Instance_Geometry_Set_Visibility_Range_Bind, "RenderingServer",
         "instance_geometry_set_visibility_range", 4263925858, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Min_Argument'Address, Max_Argument'Address, Min_Margin_Argument'Address,
         Max_Margin_Argument'Address, Fade_Mode_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Visibility_Range;

   Instance_Geometry_Set_Lightmap_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Lightmap
     (Self              : Godot.RenderingServer.RenderingServer;
      Instance          : Godot.RID;
      Lightmap          : Godot.RID;
      Lightmap_Uv_Scale : Godot.Rect2;
      Lightmap_Slice    : Integer) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Lightmap_Argument : aliased constant Godot.RID := Lightmap;
      Lightmap_Uv_Scale_Argument : aliased constant Godot.Rect2 := Lightmap_Uv_Scale;
      Lightmap_Slice_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lightmap_Slice);
   begin
      Runtime.Call (Instance_Geometry_Set_Lightmap_Bind, "RenderingServer", "instance_geometry_set_lightmap",
         536974962, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Lightmap_Argument'Address,
         Lightmap_Uv_Scale_Argument'Address, Lightmap_Slice_Argument'Address], System.Null_Address);
   end Instance_Geometry_Set_Lightmap;

   Instance_Geometry_Set_Lod_Bias_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Lod_Bias
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID;
      Lod_Bias : Float) is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Lod_Bias_Argument : aliased constant Long_Float := Long_Float (Lod_Bias);
   begin
      Runtime.Call (Instance_Geometry_Set_Lod_Bias_Bind, "RenderingServer", "instance_geometry_set_lod_bias",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Lod_Bias_Argument'Address],
         System.Null_Address);
   end Instance_Geometry_Set_Lod_Bias;

   Instance_Geometry_Set_Shader_Parameter_Bind : Runtime.Method_Cache;

   procedure Instance_Geometry_Set_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
      Instance_Argument : aliased constant Godot.RID := Instance;
   begin
      Runtime.Call (Instance_Geometry_Set_Shader_Parameter_Bind, "RenderingServer",
         "instance_geometry_set_shader_parameter", 3477296213, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Parameter.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Instance_Geometry_Set_Shader_Parameter;

   Instance_Geometry_Get_Shader_Parameter_Bind : Runtime.Method_Cache;

   function Instance_Geometry_Get_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Instance_Geometry_Get_Shader_Parameter_Bind, "RenderingServer",
         "instance_geometry_get_shader_parameter", 2621281810, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Parameter.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Instance_Geometry_Get_Shader_Parameter;

   Instance_Geometry_Get_Shader_Parameter_Default_Value_Bind : Runtime.Method_Cache;

   function Instance_Geometry_Get_Shader_Parameter_Default_Value
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Instance_Geometry_Get_Shader_Parameter_Default_Value_Bind, "RenderingServer",
         "instance_geometry_get_shader_parameter_default_value", 2621281810, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Parameter.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Instance_Geometry_Get_Shader_Parameter_Default_Value;

   Instance_Geometry_Get_Shader_Parameter_List_Bind : Runtime.Method_Cache;

   function Instance_Geometry_Get_Shader_Parameter_List
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID) return Godot.GArray is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Instance_Geometry_Get_Shader_Parameter_List_Bind, "RenderingServer",
         "instance_geometry_get_shader_parameter_list", 2684255073, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Instance_Geometry_Get_Shader_Parameter_List;

   Instances_Cull_Aabb_Bind : Runtime.Method_Cache;

   function Instances_Cull_Aabb
     (Self       : Godot.RenderingServer.RenderingServer;
      Aabb_Value : Godot.AABB;
      Scenario   : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
      Aabb_Value_Argument : aliased constant Godot.AABB := Aabb_Value;
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Instances_Cull_Aabb_Bind, "RenderingServer", "instances_cull_aabb", 2570105777,
         Runtime.Not_Null (Godot.Handle (Self)), [Aabb_Value_Argument'Address, Scenario_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Instances_Cull_Aabb;

   Instances_Cull_Ray_Bind : Runtime.Method_Cache;

   function Instances_Cull_Ray
     (Self     : Godot.RenderingServer.RenderingServer;
      From     : Godot.Vector3;
      To       : Godot.Vector3;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Instances_Cull_Ray_Bind, "RenderingServer", "instances_cull_ray", 2208759584,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address,
         Scenario_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Instances_Cull_Ray;

   Instances_Cull_Convex_Bind : Runtime.Method_Cache;

   function Instances_Cull_Convex
     (Self     : Godot.RenderingServer.RenderingServer;
      Convex   : Godot.GArray;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
      Scenario_Argument : aliased constant Godot.RID := Scenario;
      Result : aliased Godot.PackedInt64Array;
   begin
      Runtime.Call (Instances_Cull_Convex_Bind, "RenderingServer", "instances_cull_convex", 2488539944,
         Runtime.Not_Null (Godot.Handle (Self)), [Convex.Value.Native'Address, Scenario_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Instances_Cull_Convex;

   Bake_Render_Uv_2_Bind : Runtime.Method_Cache;

   function Bake_Render_Uv_2
     (Self               : Godot.RenderingServer.RenderingServer;
      Base               : Godot.RID;
      Material_Overrides : Godot.GArray;
      Image_Size         : Godot.Vector2i) return Godot.GArray is
      Base_Argument : aliased constant Godot.RID := Base;
      Image_Size_Argument : aliased constant Godot.Vector2i := Image_Size;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Bake_Render_Uv_2_Bind, "RenderingServer", "bake_render_uv2", 1904608558,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Argument'Address, Material_Overrides.Value.Native'Address,
         Image_Size_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Bake_Render_Uv_2;

   Canvas_Create_Bind : Runtime.Method_Cache;

   function Canvas_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Create_Bind, "RenderingServer", "canvas_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Create;

   Canvas_Set_Item_Mirroring_Bind : Runtime.Method_Cache;

   procedure Canvas_Set_Item_Mirroring
     (Self      : Godot.RenderingServer.RenderingServer;
      Canvas    : Godot.RID;
      Item      : Godot.RID;
      Mirroring : Godot.Vector2) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Item_Argument : aliased constant Godot.RID := Item;
      Mirroring_Argument : aliased constant Godot.Vector2 := Mirroring;
   begin
      Runtime.Call (Canvas_Set_Item_Mirroring_Bind, "RenderingServer", "canvas_set_item_mirroring", 2343975398,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Item_Argument'Address,
         Mirroring_Argument'Address], System.Null_Address);
   end Canvas_Set_Item_Mirroring;

   Canvas_Set_Item_Repeat_Bind : Runtime.Method_Cache;

   procedure Canvas_Set_Item_Repeat
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Repeat_Size  : Godot.Vector2;
      Repeat_Times : Integer) is
      Item_Argument : aliased constant Godot.RID := Item;
      Repeat_Size_Argument : aliased constant Godot.Vector2 := Repeat_Size;
      Repeat_Times_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Repeat_Times);
   begin
      Runtime.Call (Canvas_Set_Item_Repeat_Bind, "RenderingServer", "canvas_set_item_repeat", 1739512717,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Repeat_Size_Argument'Address,
         Repeat_Times_Argument'Address], System.Null_Address);
   end Canvas_Set_Item_Repeat;

   Canvas_Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Canvas_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Canvas      : Godot.RID;
      Color_Value : Godot.Color) is
      Canvas_Argument : aliased constant Godot.RID := Canvas;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Canvas_Set_Modulate_Bind, "RenderingServer", "canvas_set_modulate", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Canvas_Set_Modulate;

   Canvas_Set_Disable_Scale_Bind : Runtime.Method_Cache;

   procedure Canvas_Set_Disable_Scale (Self : Godot.RenderingServer.RenderingServer; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Canvas_Set_Disable_Scale_Bind, "RenderingServer", "canvas_set_disable_scale", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Argument'Address], System.Null_Address);
   end Canvas_Set_Disable_Scale;

   Canvas_Texture_Create_Bind : Runtime.Method_Cache;

   function Canvas_Texture_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Texture_Create_Bind, "RenderingServer", "canvas_texture_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Texture_Create;

   Canvas_Texture_Set_Channel_Bind : Runtime.Method_Cache;

   procedure Canvas_Texture_Set_Channel
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Channel        : Godot.RenderingServer.CanvasTextureChannel;
      Texture        : Godot.RID) is
      Canvas_Texture_Argument : aliased constant Godot.RID := Canvas_Texture;
      Channel_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasTextureChannel'Enum_Rep (Channel);
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Texture_Set_Channel_Bind, "RenderingServer", "canvas_texture_set_channel", 3822119138,
         Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Texture_Argument'Address, Channel_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Canvas_Texture_Set_Channel;

   Canvas_Texture_Set_Shading_Parameters_Bind : Runtime.Method_Cache;

   procedure Canvas_Texture_Set_Shading_Parameters
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Base_Color     : Godot.Color;
      Shininess      : Float) is
      Canvas_Texture_Argument : aliased constant Godot.RID := Canvas_Texture;
      Base_Color_Argument : aliased constant Godot.Color := Base_Color;
      Shininess_Argument : aliased constant Long_Float := Long_Float (Shininess);
   begin
      Runtime.Call (Canvas_Texture_Set_Shading_Parameters_Bind, "RenderingServer",
         "canvas_texture_set_shading_parameters", 2124967469, Runtime.Not_Null (Godot.Handle (Self)),
         [Canvas_Texture_Argument'Address, Base_Color_Argument'Address, Shininess_Argument'Address],
         System.Null_Address);
   end Canvas_Texture_Set_Shading_Parameters;

   Canvas_Texture_Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Canvas_Texture_Set_Texture_Filter
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Filter         : Godot.RenderingServer.CanvasItemTextureFilter) is
      Canvas_Texture_Argument : aliased constant Godot.RID := Canvas_Texture;
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Canvas_Texture_Set_Texture_Filter_Bind, "RenderingServer", "canvas_texture_set_texture_filter",
         1155129294, Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Texture_Argument'Address,
         Filter_Argument'Address], System.Null_Address);
   end Canvas_Texture_Set_Texture_Filter;

   Canvas_Texture_Set_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Canvas_Texture_Set_Texture_Repeat
     (Self           : Godot.RenderingServer.RenderingServer;
      Canvas_Texture : Godot.RID;
      Repeat         : Godot.RenderingServer.CanvasItemTextureRepeat) is
      Canvas_Texture_Argument : aliased constant Godot.RID := Canvas_Texture;
      Repeat_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureRepeat'Enum_Rep (Repeat);
   begin
      Runtime.Call (Canvas_Texture_Set_Texture_Repeat_Bind, "RenderingServer", "canvas_texture_set_texture_repeat",
         1652956681, Runtime.Not_Null (Godot.Handle (Self)), [Canvas_Texture_Argument'Address,
         Repeat_Argument'Address], System.Null_Address);
   end Canvas_Texture_Set_Texture_Repeat;

   Canvas_Item_Create_Bind : Runtime.Method_Cache;

   function Canvas_Item_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Item_Create_Bind, "RenderingServer", "canvas_item_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Item_Create;

   Canvas_Item_Set_Parent_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Parent
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Parent : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
      Parent_Argument : aliased constant Godot.RID := Parent;
   begin
      Runtime.Call (Canvas_Item_Set_Parent_Bind, "RenderingServer", "canvas_item_set_parent", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Parent_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Parent;

   Canvas_Item_Set_Default_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Default_Texture_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Filter : Godot.RenderingServer.CanvasItemTextureFilter) is
      Item_Argument : aliased constant Godot.RID := Item;
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Canvas_Item_Set_Default_Texture_Filter_Bind, "RenderingServer",
         "canvas_item_set_default_texture_filter", 1155129294, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Filter_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Default_Texture_Filter;

   Canvas_Item_Set_Default_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Default_Texture_Repeat
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Repeat : Godot.RenderingServer.CanvasItemTextureRepeat) is
      Item_Argument : aliased constant Godot.RID := Item;
      Repeat_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasItemTextureRepeat'Enum_Rep (Repeat);
   begin
      Runtime.Call (Canvas_Item_Set_Default_Texture_Repeat_Bind, "RenderingServer",
         "canvas_item_set_default_texture_repeat", 1652956681, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Repeat_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Default_Texture_Repeat;

   Canvas_Item_Set_Visible_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Visible
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Visible : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Canvas_Item_Set_Visible_Bind, "RenderingServer", "canvas_item_set_visible", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Visible_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Visible;

   Canvas_Item_Set_Light_Mask_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Light_Mask
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID;
      Mask : Integer) is
      Item_Argument : aliased constant Godot.RID := Item;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Canvas_Item_Set_Light_Mask_Bind, "RenderingServer", "canvas_item_set_light_mask", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Light_Mask;

   Canvas_Item_Set_Visibility_Layer_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Visibility_Layer
     (Self             : Godot.RenderingServer.RenderingServer;
      Item             : Godot.RID;
      Visibility_Layer : Interfaces.Unsigned_32) is
      Item_Argument : aliased constant Godot.RID := Item;
      Visibility_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Visibility_Layer);
   begin
      Runtime.Call (Canvas_Item_Set_Visibility_Layer_Bind, "RenderingServer", "canvas_item_set_visibility_layer",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address,
         Visibility_Layer_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Visibility_Layer;

   Canvas_Item_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D) is
      Item_Argument : aliased constant Godot.RID := Item;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Item_Set_Transform_Bind, "RenderingServer", "canvas_item_set_transform", 1246044741,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Transform;

   Canvas_Item_Set_Clip_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Clip
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID;
      Clip : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Clip_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clip);
   begin
      Runtime.Call (Canvas_Item_Set_Clip_Bind, "RenderingServer", "canvas_item_set_clip", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Clip_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Clip;

   Canvas_Item_Set_Distance_Field_Mode_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Distance_Field_Mode
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Item_Set_Distance_Field_Mode_Bind, "RenderingServer",
         "canvas_item_set_distance_field_mode", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Distance_Field_Mode;

   Canvas_Item_Set_Custom_Rect_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Custom_Rect
     (Self            : Godot.RenderingServer.RenderingServer;
      Item            : Godot.RID;
      Use_Custom_Rect : Boolean;
      Rect            : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0))) is
      Item_Argument : aliased constant Godot.RID := Item;
      Use_Custom_Rect_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Custom_Rect);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Canvas_Item_Set_Custom_Rect_Bind, "RenderingServer", "canvas_item_set_custom_rect", 1333997032,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Use_Custom_Rect_Argument'Address,
         Rect_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Custom_Rect;

   Canvas_Item_Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Color_Value : Godot.Color) is
      Item_Argument : aliased constant Godot.RID := Item;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Canvas_Item_Set_Modulate_Bind, "RenderingServer", "canvas_item_set_modulate", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Modulate;

   Canvas_Item_Set_Self_Modulate_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Self_Modulate
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Color_Value : Godot.Color) is
      Item_Argument : aliased constant Godot.RID := Item;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Canvas_Item_Set_Self_Modulate_Bind, "RenderingServer", "canvas_item_set_self_modulate",
         2948539648, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Self_Modulate;

   Canvas_Item_Set_Draw_Behind_Parent_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Draw_Behind_Parent
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Item_Set_Draw_Behind_Parent_Bind, "RenderingServer", "canvas_item_set_draw_behind_parent",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Draw_Behind_Parent;

   Canvas_Item_Set_Interpolated_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Interpolated : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Interpolated_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interpolated);
   begin
      Runtime.Call (Canvas_Item_Set_Interpolated_Bind, "RenderingServer", "canvas_item_set_interpolated", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Interpolated_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Interpolated;

   Canvas_Item_Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Reset_Physics_Interpolation (Self : Godot.RenderingServer.RenderingServer; Item : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
   begin
      Runtime.Call (Canvas_Item_Reset_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_item_reset_physics_interpolation", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address], System.Null_Address);
   end Canvas_Item_Reset_Physics_Interpolation;

   Canvas_Item_Transform_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D) is
      Item_Argument : aliased constant Godot.RID := Item;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Item_Transform_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_item_transform_physics_interpolation", 1246044741, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Canvas_Item_Transform_Physics_Interpolation;

   Canvas_Item_Add_Line_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Line
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      From_Argument : aliased constant Godot.Vector2 := From;
      To_Argument : aliased constant Godot.Vector2 := To;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Line_Bind, "RenderingServer", "canvas_item_add_line", 1819681853,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, From_Argument'Address, To_Argument'Address,
         Color_Value_Argument'Address, Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Line;

   Canvas_Item_Add_Polyline_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Polyline
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Polyline_Bind, "RenderingServer", "canvas_item_add_polyline", 3098767073,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Points.Value.Native'Address,
         Colors.Value.Native'Address, Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Polyline;

   Canvas_Item_Add_Multiline_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Multiline
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Multiline_Bind, "RenderingServer", "canvas_item_add_multiline", 3098767073,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Points.Value.Native'Address,
         Colors.Value.Native'Address, Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Multiline;

   Canvas_Item_Add_Rect_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Rect
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Rect_Bind, "RenderingServer", "canvas_item_add_rect", 3523446176,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Rect_Argument'Address,
         Color_Value_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Rect;

   Canvas_Item_Add_Circle_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Circle
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Circle_Bind, "RenderingServer", "canvas_item_add_circle", 333077949,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Pos_Argument'Address,
         Radius_Argument'Address, Color_Value_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Circle;

   Canvas_Item_Add_Ellipse_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Ellipse
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Major_Argument : aliased constant Long_Float := Long_Float (Major);
      Minor_Argument : aliased constant Long_Float := Long_Float (Minor);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Canvas_Item_Add_Ellipse_Bind, "RenderingServer", "canvas_item_add_ellipse", 4188642757,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Pos_Argument'Address, Major_Argument'Address,
         Minor_Argument'Address, Color_Value_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Ellipse;

   Canvas_Item_Add_Texture_Rect_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Texture_Rect
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Tile      : Boolean := False;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Tile_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Tile);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
   begin
      Runtime.Call (Canvas_Item_Add_Texture_Rect_Bind, "RenderingServer", "canvas_item_add_texture_rect", 324864032,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Rect_Argument'Address,
         Texture_Argument'Address, Tile_Argument'Address, Modulate_Argument'Address, Transpose_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Add_Texture_Rect;

   Canvas_Item_Add_Msdf_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Msdf_Texture_Rect_Region
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Rect         : Godot.Rect2;
      Texture      : Godot.RID;
      Src_Rect     : Godot.Rect2;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size : Integer := 0;
      Px_Range     : Float := 1.0;
      Scale        : Float := 1.0) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Px_Range_Argument : aliased constant Long_Float := Long_Float (Px_Range);
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Canvas_Item_Add_Msdf_Texture_Rect_Region_Bind, "RenderingServer",
         "canvas_item_add_msdf_texture_rect_region", 97408773, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Rect_Argument'Address, Texture_Argument'Address, Src_Rect_Argument'Address,
         Modulate_Argument'Address, Outline_Size_Argument'Address, Px_Range_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Add_Msdf_Texture_Rect_Region;

   Canvas_Item_Add_Lcd_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Lcd_Texture_Rect_Region
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Rect     : Godot.Rect2;
      Texture  : Godot.RID;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Canvas_Item_Add_Lcd_Texture_Rect_Region_Bind, "RenderingServer",
         "canvas_item_add_lcd_texture_rect_region", 359793297, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Rect_Argument'Address, Texture_Argument'Address, Src_Rect_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Lcd_Texture_Rect_Region;

   Canvas_Item_Add_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Texture_Rect_Region
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Clip_Uv_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clip_Uv);
   begin
      Runtime.Call (Canvas_Item_Add_Texture_Rect_Region_Bind, "RenderingServer",
         "canvas_item_add_texture_rect_region", 485157892, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Rect_Argument'Address, Texture_Argument'Address, Src_Rect_Argument'Address,
         Modulate_Argument'Address, Transpose_Argument'Address, Clip_Uv_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Texture_Rect_Region;

   Canvas_Item_Add_Nine_Patch_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Nine_Patch
     (Self        : Godot.RenderingServer.RenderingServer;
      Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Source      : Godot.Rect2;
      Texture     : Godot.RID;
      Topleft     : Godot.Vector2;
      Bottomright : Godot.Vector2;
      X_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Y_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Draw_Center : Boolean := True;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Item_Argument : aliased constant Godot.RID := Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Source_Argument : aliased constant Godot.Rect2 := Source;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Topleft_Argument : aliased constant Godot.Vector2 := Topleft;
      Bottomright_Argument : aliased constant Godot.Vector2 := Bottomright;
      X_Axis_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.NinePatchAxisMode'Enum_Rep (X_Axis_Mode);
      Y_Axis_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.NinePatchAxisMode'Enum_Rep (Y_Axis_Mode);
      Draw_Center_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Draw_Center);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Canvas_Item_Add_Nine_Patch_Bind, "RenderingServer", "canvas_item_add_nine_patch", 389957886,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Rect_Argument'Address,
         Source_Argument'Address, Texture_Argument'Address, Topleft_Argument'Address, Bottomright_Argument'Address,
         X_Axis_Mode_Argument'Address, Y_Axis_Mode_Argument'Address, Draw_Center_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Nine_Patch;

   Canvas_Item_Add_Primitive_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Primitive
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Item_Add_Primitive_Bind, "RenderingServer", "canvas_item_add_primitive", 3731601077,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Points.Value.Native'Address,
         Colors.Value.Native'Address, Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Primitive;

   Canvas_Item_Add_Polygon_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Polygon
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty) is
      Item_Argument : aliased constant Godot.RID := Item;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Item_Add_Polygon_Bind, "RenderingServer", "canvas_item_add_polygon", 3580000528,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Points.Value.Native'Address,
         Colors.Value.Native'Address, Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Polygon;

   Canvas_Item_Add_Triangle_Array_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Triangle_Array
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Indices : Godot.PackedInt32Array;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Bones   : Godot.PackedInt32Array := Godot.Empty;
      Weights : Godot.PackedFloat32Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty;
      Count   : Integer := -1) is
      Item_Argument : aliased constant Godot.RID := Item;
      Texture_Argument : aliased constant Godot.RID := Texture;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Canvas_Item_Add_Triangle_Array_Bind, "RenderingServer", "canvas_item_add_triangle_array",
         660261329, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Indices.Value.Native'Address,
         Points.Value.Native'Address, Colors.Value.Native'Address, Uvs.Value.Native'Address,
         Bones.Value.Native'Address, Weights.Value.Native'Address, Texture_Argument'Address, Count_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Add_Triangle_Array;

   Canvas_Item_Add_Mesh_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Mesh
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Mesh      : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Texture   : Godot.RID := Godot.Empty) is
      Item_Argument : aliased constant Godot.RID := Item;
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Item_Add_Mesh_Bind, "RenderingServer", "canvas_item_add_mesh", 316450961,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Mesh_Argument'Address,
         Transform_Argument'Address, Modulate_Argument'Address, Texture_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Mesh;

   Canvas_Item_Add_Multimesh_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Multimesh
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Mesh    : Godot.RID;
      Texture : Godot.RID := Godot.Empty) is
      Item_Argument : aliased constant Godot.RID := Item;
      Mesh_Argument : aliased constant Godot.RID := Mesh;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Item_Add_Multimesh_Bind, "RenderingServer", "canvas_item_add_multimesh", 2131855138,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Mesh_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Multimesh;

   Canvas_Item_Add_Particles_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Particles
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Particles : Godot.RID;
      Texture   : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
      Particles_Argument : aliased constant Godot.RID := Particles;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Item_Add_Particles_Bind, "RenderingServer", "canvas_item_add_particles", 2575754278,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Particles_Argument'Address,
         Texture_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Particles;

   Canvas_Item_Add_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Item      : Godot.RID;
      Transform : Godot.Transform2D) is
      Item_Argument : aliased constant Godot.RID := Item;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Item_Add_Set_Transform_Bind, "RenderingServer", "canvas_item_add_set_transform",
         1246044741, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Add_Set_Transform;

   Canvas_Item_Add_Clip_Ignore_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Clip_Ignore
     (Self   : Godot.RenderingServer.RenderingServer;
      Item   : Godot.RID;
      Ignore : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Ignore_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Ignore);
   begin
      Runtime.Call (Canvas_Item_Add_Clip_Ignore_Bind, "RenderingServer", "canvas_item_add_clip_ignore", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Ignore_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Clip_Ignore;

   Canvas_Item_Add_Animation_Slice_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Add_Animation_Slice
     (Self             : Godot.RenderingServer.RenderingServer;
      Item             : Godot.RID;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0) is
      Item_Argument : aliased constant Godot.RID := Item;
      Animation_Length_Argument : aliased constant Long_Float := Animation_Length;
      Slice_Begin_Argument : aliased constant Long_Float := Slice_Begin;
      Slice_End_Argument : aliased constant Long_Float := Slice_End;
      Offset_Argument : aliased constant Long_Float := Offset;
   begin
      Runtime.Call (Canvas_Item_Add_Animation_Slice_Bind, "RenderingServer", "canvas_item_add_animation_slice",
         2646834499, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address,
         Animation_Length_Argument'Address, Slice_Begin_Argument'Address, Slice_End_Argument'Address,
         Offset_Argument'Address], System.Null_Address);
   end Canvas_Item_Add_Animation_Slice;

   Canvas_Item_Set_Sort_Children_By_Y_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Sort_Children_By_Y
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Item_Set_Sort_Children_By_Y_Bind, "RenderingServer", "canvas_item_set_sort_children_by_y",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Sort_Children_By_Y;

   Canvas_Item_Set_Z_Index_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Z_Index
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Z_Index : Integer) is
      Item_Argument : aliased constant Godot.RID := Item;
      Z_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z_Index);
   begin
      Runtime.Call (Canvas_Item_Set_Z_Index_Bind, "RenderingServer", "canvas_item_set_z_index", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Z_Index_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Z_Index;

   Canvas_Item_Set_Z_As_Relative_To_Parent_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Z_As_Relative_To_Parent
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Item_Set_Z_As_Relative_To_Parent_Bind, "RenderingServer",
         "canvas_item_set_z_as_relative_to_parent", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Z_As_Relative_To_Parent;

   Canvas_Item_Set_Copy_To_Backbuffer_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Copy_To_Backbuffer
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean;
      Rect    : Godot.Rect2) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Canvas_Item_Set_Copy_To_Backbuffer_Bind, "RenderingServer", "canvas_item_set_copy_to_backbuffer",
         2429202503, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Enabled_Argument'Address,
         Rect_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Copy_To_Backbuffer;

   Canvas_Item_Attach_Skeleton_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Attach_Skeleton
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Skeleton : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
      Skeleton_Argument : aliased constant Godot.RID := Skeleton;
   begin
      Runtime.Call (Canvas_Item_Attach_Skeleton_Bind, "RenderingServer", "canvas_item_attach_skeleton", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Skeleton_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Attach_Skeleton;

   Canvas_Item_Clear_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Clear (Self : Godot.RenderingServer.RenderingServer; Item : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
   begin
      Runtime.Call (Canvas_Item_Clear_Bind, "RenderingServer", "canvas_item_clear", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], System.Null_Address);
   end Canvas_Item_Clear;

   Canvas_Item_Set_Draw_Index_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Draw_Index
     (Self  : Godot.RenderingServer.RenderingServer;
      Item  : Godot.RID;
      Index : Integer) is
      Item_Argument : aliased constant Godot.RID := Item;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Canvas_Item_Set_Draw_Index_Bind, "RenderingServer", "canvas_item_set_draw_index", 3411492887,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Draw_Index;

   Canvas_Item_Set_Material_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Material
     (Self     : Godot.RenderingServer.RenderingServer;
      Item     : Godot.RID;
      Material : Godot.RID) is
      Item_Argument : aliased constant Godot.RID := Item;
      Material_Argument : aliased constant Godot.RID := Material;
   begin
      Runtime.Call (Canvas_Item_Set_Material_Bind, "RenderingServer", "canvas_item_set_material", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Material_Argument'Address],
         System.Null_Address);
   end Canvas_Item_Set_Material;

   Canvas_Item_Set_Use_Parent_Material_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Use_Parent_Material
     (Self    : Godot.RenderingServer.RenderingServer;
      Item    : Godot.RID;
      Enabled : Boolean) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Item_Set_Use_Parent_Material_Bind, "RenderingServer",
         "canvas_item_set_use_parent_material", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Use_Parent_Material;

   Canvas_Item_Set_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Instance_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
      Instance_Argument : aliased constant Godot.RID := Instance;
   begin
      Runtime.Call (Canvas_Item_Set_Instance_Shader_Parameter_Bind, "RenderingServer",
         "canvas_item_set_instance_shader_parameter", 3477296213, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Parameter.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Canvas_Item_Set_Instance_Shader_Parameter;

   Canvas_Item_Get_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   function Canvas_Item_Get_Instance_Shader_Parameter
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Canvas_Item_Get_Instance_Shader_Parameter_Bind, "RenderingServer",
         "canvas_item_get_instance_shader_parameter", 2621281810, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address, Parameter.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Canvas_Item_Get_Instance_Shader_Parameter;

   Canvas_Item_Get_Instance_Shader_Parameter_Default_Value_Bind : Runtime.Method_Cache;

   function Canvas_Item_Get_Instance_Shader_Parameter_Default_Value
     (Self      : Godot.RenderingServer.RenderingServer;
      Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Canvas_Item_Get_Instance_Shader_Parameter_Default_Value_Bind, "RenderingServer",
         "canvas_item_get_instance_shader_parameter_default_value", 2621281810,
         Runtime.Not_Null (Godot.Handle (Self)), [Instance_Argument'Address, Parameter.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Canvas_Item_Get_Instance_Shader_Parameter_Default_Value;

   Canvas_Item_Get_Instance_Shader_Parameter_List_Bind : Runtime.Method_Cache;

   function Canvas_Item_Get_Instance_Shader_Parameter_List
     (Self     : Godot.RenderingServer.RenderingServer;
      Instance : Godot.RID) return Godot.GArray is
      Instance_Argument : aliased constant Godot.RID := Instance;
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Canvas_Item_Get_Instance_Shader_Parameter_List_Bind, "RenderingServer",
         "canvas_item_get_instance_shader_parameter_list", 2684255073, Runtime.Not_Null (Godot.Handle (Self)),
         [Instance_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Canvas_Item_Get_Instance_Shader_Parameter_List;

   Canvas_Item_Set_Visibility_Notifier_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Visibility_Notifier
     (Self           : Godot.RenderingServer.RenderingServer;
      Item           : Godot.RID;
      Enable         : Boolean;
      Area           : Godot.Rect2;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable) is
      Item_Argument : aliased constant Godot.RID := Item;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Area_Argument : aliased constant Godot.Rect2 := Area;
   begin
      Runtime.Call (Canvas_Item_Set_Visibility_Notifier_Bind, "RenderingServer",
         "canvas_item_set_visibility_notifier", 3568945579, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Enable_Argument'Address, Area_Argument'Address, Enter_Callable.Value.Native'Address,
         Exit_Callable.Value.Native'Address], System.Null_Address);
   end Canvas_Item_Set_Visibility_Notifier;

   Canvas_Item_Set_Canvas_Group_Mode_Bind : Runtime.Method_Cache;

   procedure Canvas_Item_Set_Canvas_Group_Mode
     (Self         : Godot.RenderingServer.RenderingServer;
      Item         : Godot.RID;
      Mode         : Godot.RenderingServer.CanvasGroupMode;
      Clear_Margin : Float := 5.0;
      Fit_Empty    : Boolean := False;
      Fit_Margin   : Float := 0.0;
      Blur_Mipmaps : Boolean := False) is
      Item_Argument : aliased constant Godot.RID := Item;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.CanvasGroupMode'Enum_Rep (Mode);
      Clear_Margin_Argument : aliased constant Long_Float := Long_Float (Clear_Margin);
      Fit_Empty_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Fit_Empty);
      Fit_Margin_Argument : aliased constant Long_Float := Long_Float (Fit_Margin);
      Blur_Mipmaps_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Blur_Mipmaps);
   begin
      Runtime.Call (Canvas_Item_Set_Canvas_Group_Mode_Bind, "RenderingServer", "canvas_item_set_canvas_group_mode",
         3973586316, Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Mode_Argument'Address,
         Clear_Margin_Argument'Address, Fit_Empty_Argument'Address, Fit_Margin_Argument'Address,
         Blur_Mipmaps_Argument'Address], System.Null_Address);
   end Canvas_Item_Set_Canvas_Group_Mode;

   Debug_Canvas_Item_Get_Rect_Bind : Runtime.Method_Cache;

   function Debug_Canvas_Item_Get_Rect
     (Self : Godot.RenderingServer.RenderingServer;
      Item : Godot.RID) return Godot.Rect2 is
      Item_Argument : aliased constant Godot.RID := Item;
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Debug_Canvas_Item_Get_Rect_Bind, "RenderingServer", "debug_canvas_item_get_rect", 624227424,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address], Result'Address);
      return Result;
   end Debug_Canvas_Item_Get_Rect;

   Canvas_Light_Create_Bind : Runtime.Method_Cache;

   function Canvas_Light_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Light_Create_Bind, "RenderingServer", "canvas_light_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Light_Create;

   Canvas_Light_Attach_To_Canvas_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Attach_To_Canvas
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Canvas : Godot.RID) is
      Light_Argument : aliased constant Godot.RID := Light;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
   begin
      Runtime.Call (Canvas_Light_Attach_To_Canvas_Bind, "RenderingServer", "canvas_light_attach_to_canvas", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Canvas_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Attach_To_Canvas;

   Canvas_Light_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Light_Set_Enabled_Bind, "RenderingServer", "canvas_light_set_enabled", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Enabled;

   Canvas_Light_Set_Texture_Scale_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Texture_Scale
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Scale : Float) is
      Light_Argument : aliased constant Godot.RID := Light;
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Canvas_Light_Set_Texture_Scale_Bind, "RenderingServer", "canvas_light_set_texture_scale",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Scale_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Texture_Scale;

   Canvas_Light_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Transform : Godot.Transform2D) is
      Light_Argument : aliased constant Godot.RID := Light;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Light_Set_Transform_Bind, "RenderingServer", "canvas_light_set_transform", 1246044741,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Transform;

   Canvas_Light_Set_Texture_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Texture
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Texture : Godot.RID) is
      Light_Argument : aliased constant Godot.RID := Light;
      Texture_Argument : aliased constant Godot.RID := Texture;
   begin
      Runtime.Call (Canvas_Light_Set_Texture_Bind, "RenderingServer", "canvas_light_set_texture", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Texture;

   Canvas_Light_Set_Texture_Offset_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Texture_Offset
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Offset : Godot.Vector2) is
      Light_Argument : aliased constant Godot.RID := Light;
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Canvas_Light_Set_Texture_Offset_Bind, "RenderingServer", "canvas_light_set_texture_offset",
         3201125042, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Offset_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Texture_Offset;

   Canvas_Light_Set_Color_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color) is
      Light_Argument : aliased constant Godot.RID := Light;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Canvas_Light_Set_Color_Bind, "RenderingServer", "canvas_light_set_color", 2948539648,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Color;

   Canvas_Light_Set_Height_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Height
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Height : Float) is
      Light_Argument : aliased constant Godot.RID := Light;
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
   begin
      Runtime.Call (Canvas_Light_Set_Height_Bind, "RenderingServer", "canvas_light_set_height", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Height_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Height;

   Canvas_Light_Set_Energy_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Energy
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Energy : Float) is
      Light_Argument : aliased constant Godot.RID := Light;
      Energy_Argument : aliased constant Long_Float := Long_Float (Energy);
   begin
      Runtime.Call (Canvas_Light_Set_Energy_Bind, "RenderingServer", "canvas_light_set_energy", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Energy_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Energy;

   Canvas_Light_Set_Z_Range_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Z_Range
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Min_Z : Integer;
      Max_Z : Integer) is
      Light_Argument : aliased constant Godot.RID := Light;
      Min_Z_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Z);
      Max_Z_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Z);
   begin
      Runtime.Call (Canvas_Light_Set_Z_Range_Bind, "RenderingServer", "canvas_light_set_z_range", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Min_Z_Argument'Address,
         Max_Z_Argument'Address], System.Null_Address);
   end Canvas_Light_Set_Z_Range;

   Canvas_Light_Set_Layer_Range_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Layer_Range
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Min_Layer : Integer;
      Max_Layer : Integer) is
      Light_Argument : aliased constant Godot.RID := Light;
      Min_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Layer);
      Max_Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Layer);
   begin
      Runtime.Call (Canvas_Light_Set_Layer_Range_Bind, "RenderingServer", "canvas_light_set_layer_range", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Min_Layer_Argument'Address,
         Max_Layer_Argument'Address], System.Null_Address);
   end Canvas_Light_Set_Layer_Range;

   Canvas_Light_Set_Item_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Item_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Integer) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Canvas_Light_Set_Item_Cull_Mask_Bind, "RenderingServer", "canvas_light_set_item_cull_mask",
         3411492887, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mask_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Item_Cull_Mask;

   Canvas_Light_Set_Item_Shadow_Cull_Mask_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Item_Shadow_Cull_Mask
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mask  : Integer) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Canvas_Light_Set_Item_Shadow_Cull_Mask_Bind, "RenderingServer",
         "canvas_light_set_item_shadow_cull_mask", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Light_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Canvas_Light_Set_Item_Shadow_Cull_Mask;

   Canvas_Light_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.CanvasLightMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.CanvasLightMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Canvas_Light_Set_Mode_Bind, "RenderingServer", "canvas_light_set_mode", 2957564891,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Canvas_Light_Set_Mode;

   Canvas_Light_Set_Shadow_Enabled_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Shadow_Enabled
     (Self    : Godot.RenderingServer.RenderingServer;
      Light   : Godot.RID;
      Enabled : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Light_Set_Shadow_Enabled_Bind, "RenderingServer", "canvas_light_set_shadow_enabled",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Shadow_Enabled;

   Canvas_Light_Set_Shadow_Filter_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Shadow_Filter
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Filter : Godot.RenderingServer.CanvasLightShadowFilter) is
      Light_Argument : aliased constant Godot.RID := Light;
      Filter_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasLightShadowFilter'Enum_Rep (Filter);
   begin
      Runtime.Call (Canvas_Light_Set_Shadow_Filter_Bind, "RenderingServer", "canvas_light_set_shadow_filter",
         393119659, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Filter_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Shadow_Filter;

   Canvas_Light_Set_Shadow_Color_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Shadow_Color
     (Self        : Godot.RenderingServer.RenderingServer;
      Light       : Godot.RID;
      Color_Value : Godot.Color) is
      Light_Argument : aliased constant Godot.RID := Light;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Canvas_Light_Set_Shadow_Color_Bind, "RenderingServer", "canvas_light_set_shadow_color",
         2948539648, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Shadow_Color;

   Canvas_Light_Set_Shadow_Smooth_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Shadow_Smooth
     (Self   : Godot.RenderingServer.RenderingServer;
      Light  : Godot.RID;
      Smooth : Float) is
      Light_Argument : aliased constant Godot.RID := Light;
      Smooth_Argument : aliased constant Long_Float := Long_Float (Smooth);
   begin
      Runtime.Call (Canvas_Light_Set_Shadow_Smooth_Bind, "RenderingServer", "canvas_light_set_shadow_smooth",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Smooth_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Shadow_Smooth;

   Canvas_Light_Set_Blend_Mode_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Blend_Mode
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID;
      Mode  : Godot.RenderingServer.CanvasLightBlendMode) is
      Light_Argument : aliased constant Godot.RID := Light;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasLightBlendMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Canvas_Light_Set_Blend_Mode_Bind, "RenderingServer", "canvas_light_set_blend_mode", 804895945,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Canvas_Light_Set_Blend_Mode;

   Canvas_Light_Set_Interpolated_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Light        : Godot.RID;
      Interpolated : Boolean) is
      Light_Argument : aliased constant Godot.RID := Light;
      Interpolated_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interpolated);
   begin
      Runtime.Call (Canvas_Light_Set_Interpolated_Bind, "RenderingServer", "canvas_light_set_interpolated",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Light_Argument'Address, Interpolated_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Set_Interpolated;

   Canvas_Light_Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Reset_Physics_Interpolation
     (Self  : Godot.RenderingServer.RenderingServer;
      Light : Godot.RID) is
      Light_Argument : aliased constant Godot.RID := Light;
   begin
      Runtime.Call (Canvas_Light_Reset_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_light_reset_physics_interpolation", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Light_Argument'Address], System.Null_Address);
   end Canvas_Light_Reset_Physics_Interpolation;

   Canvas_Light_Transform_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Light     : Godot.RID;
      Transform : Godot.Transform2D) is
      Light_Argument : aliased constant Godot.RID := Light;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Light_Transform_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_light_transform_physics_interpolation", 1246044741, Runtime.Not_Null (Godot.Handle (Self)),
         [Light_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Canvas_Light_Transform_Physics_Interpolation;

   Canvas_Light_Occluder_Create_Bind : Runtime.Method_Cache;

   function Canvas_Light_Occluder_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Light_Occluder_Create_Bind, "RenderingServer", "canvas_light_occluder_create", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Light_Occluder_Create;

   Canvas_Light_Occluder_Attach_To_Canvas_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Attach_To_Canvas
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Canvas   : Godot.RID) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Canvas_Argument : aliased constant Godot.RID := Canvas;
   begin
      Runtime.Call (Canvas_Light_Occluder_Attach_To_Canvas_Bind, "RenderingServer",
         "canvas_light_occluder_attach_to_canvas", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Canvas_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Attach_To_Canvas;

   Canvas_Light_Occluder_Set_Enabled_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_Enabled
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Enabled  : Boolean) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_Enabled_Bind, "RenderingServer", "canvas_light_occluder_set_enabled",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Occluder_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Occluder_Set_Enabled;

   Canvas_Light_Occluder_Set_Polygon_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_Polygon
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Polygon  : Godot.RID) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Polygon_Argument : aliased constant Godot.RID := Polygon;
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_Polygon_Bind, "RenderingServer", "canvas_light_occluder_set_polygon",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Occluder_Argument'Address, Polygon_Argument'Address],
         System.Null_Address);
   end Canvas_Light_Occluder_Set_Polygon;

   Canvas_Light_Occluder_Set_As_Sdf_Collision_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_As_Sdf_Collision
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Enable   : Boolean) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_As_Sdf_Collision_Bind, "RenderingServer",
         "canvas_light_occluder_set_as_sdf_collision", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Set_As_Sdf_Collision;

   Canvas_Light_Occluder_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_Transform
     (Self      : Godot.RenderingServer.RenderingServer;
      Occluder  : Godot.RID;
      Transform : Godot.Transform2D) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_Transform_Bind, "RenderingServer",
         "canvas_light_occluder_set_transform", 1246044741, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Set_Transform;

   Canvas_Light_Occluder_Set_Light_Mask_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_Light_Mask
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID;
      Mask     : Integer) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Mask);
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_Light_Mask_Bind, "RenderingServer",
         "canvas_light_occluder_set_light_mask", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Mask_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Set_Light_Mask;

   Canvas_Light_Occluder_Set_Interpolated_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Set_Interpolated
     (Self         : Godot.RenderingServer.RenderingServer;
      Occluder     : Godot.RID;
      Interpolated : Boolean) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Interpolated_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interpolated);
   begin
      Runtime.Call (Canvas_Light_Occluder_Set_Interpolated_Bind, "RenderingServer",
         "canvas_light_occluder_set_interpolated", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Interpolated_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Set_Interpolated;

   Canvas_Light_Occluder_Reset_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Reset_Physics_Interpolation
     (Self     : Godot.RenderingServer.RenderingServer;
      Occluder : Godot.RID) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
   begin
      Runtime.Call (Canvas_Light_Occluder_Reset_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_light_occluder_reset_physics_interpolation", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Reset_Physics_Interpolation;

   Canvas_Light_Occluder_Transform_Physics_Interpolation_Bind : Runtime.Method_Cache;

   procedure Canvas_Light_Occluder_Transform_Physics_Interpolation
     (Self      : Godot.RenderingServer.RenderingServer;
      Occluder  : Godot.RID;
      Transform : Godot.Transform2D) is
      Occluder_Argument : aliased constant Godot.RID := Occluder;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Canvas_Light_Occluder_Transform_Physics_Interpolation_Bind, "RenderingServer",
         "canvas_light_occluder_transform_physics_interpolation", 1246044741, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Argument'Address, Transform_Argument'Address], System.Null_Address);
   end Canvas_Light_Occluder_Transform_Physics_Interpolation;

   Canvas_Occluder_Polygon_Create_Bind : Runtime.Method_Cache;

   function Canvas_Occluder_Polygon_Create (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Canvas_Occluder_Polygon_Create_Bind, "RenderingServer", "canvas_occluder_polygon_create",
         529393457, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Canvas_Occluder_Polygon_Create;

   Canvas_Occluder_Polygon_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Canvas_Occluder_Polygon_Set_Shape
     (Self             : Godot.RenderingServer.RenderingServer;
      Occluder_Polygon : Godot.RID;
      Shape            : Godot.PackedVector2Array;
      Closed           : Boolean) is
      Occluder_Polygon_Argument : aliased constant Godot.RID := Occluder_Polygon;
      Closed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Closed);
   begin
      Runtime.Call (Canvas_Occluder_Polygon_Set_Shape_Bind, "RenderingServer", "canvas_occluder_polygon_set_shape",
         2103882027, Runtime.Not_Null (Godot.Handle (Self)), [Occluder_Polygon_Argument'Address,
         Shape.Value.Native'Address, Closed_Argument'Address], System.Null_Address);
   end Canvas_Occluder_Polygon_Set_Shape;

   Canvas_Occluder_Polygon_Set_Cull_Mode_Bind : Runtime.Method_Cache;

   procedure Canvas_Occluder_Polygon_Set_Cull_Mode
     (Self             : Godot.RenderingServer.RenderingServer;
      Occluder_Polygon : Godot.RID;
      Mode             : Godot.RenderingServer.CanvasOccluderPolygonCullMode) is
      Occluder_Polygon_Argument : aliased constant Godot.RID := Occluder_Polygon;
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.CanvasOccluderPolygonCullMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Canvas_Occluder_Polygon_Set_Cull_Mode_Bind, "RenderingServer",
         "canvas_occluder_polygon_set_cull_mode", 1839404663, Runtime.Not_Null (Godot.Handle (Self)),
         [Occluder_Polygon_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Canvas_Occluder_Polygon_Set_Cull_Mode;

   Canvas_Set_Shadow_Texture_Size_Bind : Runtime.Method_Cache;

   procedure Canvas_Set_Shadow_Texture_Size (Self : Godot.RenderingServer.RenderingServer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Canvas_Set_Shadow_Texture_Size_Bind, "RenderingServer", "canvas_set_shadow_texture_size",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Canvas_Set_Shadow_Texture_Size;

   Global_Shader_Parameter_Add_Bind : Runtime.Method_Cache;

   procedure Global_Shader_Parameter_Add
     (Self          : Godot.RenderingServer.RenderingServer;
      Name          : Godot.StringName;
      Type_Value    : Godot.RenderingServer.GlobalShaderParameterType;
      Default_Value : Godot.Variant) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.GlobalShaderParameterType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Global_Shader_Parameter_Add_Bind, "RenderingServer", "global_shader_parameter_add", 463390080,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Type_Value_Argument'Address,
         Default_Value.Value.Native'Address], System.Null_Address);
   end Global_Shader_Parameter_Add;

   Global_Shader_Parameter_Remove_Bind : Runtime.Method_Cache;

   procedure Global_Shader_Parameter_Remove (Self : Godot.RenderingServer.RenderingServer; Name : Godot.StringName) is
   begin
      Runtime.Call (Global_Shader_Parameter_Remove_Bind, "RenderingServer", "global_shader_parameter_remove",
         3304788590, Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Global_Shader_Parameter_Remove;

   Global_Shader_Parameter_Get_List_Bind : Runtime.Method_Cache;

   function Global_Shader_Parameter_Get_List (Self : Godot.RenderingServer.RenderingServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Global_Shader_Parameter_Get_List_Bind, "RenderingServer", "global_shader_parameter_get_list",
         3995934104, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Global_Shader_Parameter_Get_List;

   Global_Shader_Parameter_Set_Bind : Runtime.Method_Cache;

   procedure Global_Shader_Parameter_Set
     (Self  : Godot.RenderingServer.RenderingServer;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Global_Shader_Parameter_Set_Bind, "RenderingServer", "global_shader_parameter_set", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Global_Shader_Parameter_Set;

   Global_Shader_Parameter_Set_Override_Bind : Runtime.Method_Cache;

   procedure Global_Shader_Parameter_Set_Override
     (Self  : Godot.RenderingServer.RenderingServer;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Global_Shader_Parameter_Set_Override_Bind, "RenderingServer",
         "global_shader_parameter_set_override", 3776071444, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Global_Shader_Parameter_Set_Override;

   Global_Shader_Parameter_Get_Bind : Runtime.Method_Cache;

   function Global_Shader_Parameter_Get
     (Self : Godot.RenderingServer.RenderingServer;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Global_Shader_Parameter_Get_Bind, "RenderingServer", "global_shader_parameter_get", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Global_Shader_Parameter_Get;

   Global_Shader_Parameter_Get_Type_Bind : Runtime.Method_Cache;

   function Global_Shader_Parameter_Get_Type
     (Self : Godot.RenderingServer.RenderingServer;
      Name : Godot.StringName) return Godot.RenderingServer.GlobalShaderParameterType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Shader_Parameter_Get_Type_Bind, "RenderingServer", "global_shader_parameter_get_type",
         1601414142, Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.RenderingServer.GlobalShaderParameterType'Enum_Val (Result);
   end Global_Shader_Parameter_Get_Type;

   Free_Rid_Bind : Runtime.Method_Cache;

   procedure Free_Rid (Self : Godot.RenderingServer.RenderingServer; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Rid_Bind, "RenderingServer", "free_rid", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Rid;

   Request_Frame_Drawn_Callback_Bind : Runtime.Method_Cache;

   procedure Request_Frame_Drawn_Callback
     (Self           : Godot.RenderingServer.RenderingServer;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Request_Frame_Drawn_Callback_Bind, "RenderingServer", "request_frame_drawn_callback", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address], System.Null_Address);
   end Request_Frame_Drawn_Callback;

   Has_Changed_Bind : Runtime.Method_Cache;

   function Has_Changed (Self : Godot.RenderingServer.RenderingServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Changed_Bind, "RenderingServer", "has_changed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Changed;

   Get_Rendering_Info_Bind : Runtime.Method_Cache;

   function Get_Rendering_Info
     (Self : Godot.RenderingServer.RenderingServer;
      Info : Godot.RenderingServer.RenderingInfo) return Interfaces.Unsigned_64 is
      Info_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.RenderingInfo'Enum_Rep (Info);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rendering_Info_Bind, "RenderingServer", "get_rendering_info", 3763192241,
         Runtime.Not_Null (Godot.Handle (Self)), [Info_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Rendering_Info;

   Get_Video_Adapter_Name_Bind : Runtime.Method_Cache;

   function Get_Video_Adapter_Name (Self : Godot.RenderingServer.RenderingServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Video_Adapter_Name_Bind, "RenderingServer", "get_video_adapter_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Video_Adapter_Name;

   Get_Video_Adapter_Vendor_Bind : Runtime.Method_Cache;

   function Get_Video_Adapter_Vendor (Self : Godot.RenderingServer.RenderingServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Video_Adapter_Vendor_Bind, "RenderingServer", "get_video_adapter_vendor", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Video_Adapter_Vendor;

   Get_Video_Adapter_Type_Bind : Runtime.Method_Cache;

   function Get_Video_Adapter_Type
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.DeviceType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Video_Adapter_Type_Bind, "RenderingServer", "get_video_adapter_type", 3099547011,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.DeviceType'Enum_Val (Result);
   end Get_Video_Adapter_Type;

   Get_Video_Adapter_Api_Version_Bind : Runtime.Method_Cache;

   function Get_Video_Adapter_Api_Version (Self : Godot.RenderingServer.RenderingServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Video_Adapter_Api_Version_Bind, "RenderingServer", "get_video_adapter_api_version", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Video_Adapter_Api_Version;

   Get_Current_Rendering_Driver_Name_Bind : Runtime.Method_Cache;

   function Get_Current_Rendering_Driver_Name (Self : Godot.RenderingServer.RenderingServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Rendering_Driver_Name_Bind, "RenderingServer", "get_current_rendering_driver_name",
         201670096, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Rendering_Driver_Name;

   Get_Current_Rendering_Method_Bind : Runtime.Method_Cache;

   function Get_Current_Rendering_Method (Self : Godot.RenderingServer.RenderingServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Current_Rendering_Method_Bind, "RenderingServer", "get_current_rendering_method", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Current_Rendering_Method;

   Make_Sphere_Mesh_Bind : Runtime.Method_Cache;

   function Make_Sphere_Mesh
     (Self       : Godot.RenderingServer.RenderingServer;
      Latitudes  : Integer;
      Longitudes : Integer;
      Radius     : Float) return Godot.RID is
      Latitudes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Latitudes);
      Longitudes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Longitudes);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Make_Sphere_Mesh_Bind, "RenderingServer", "make_sphere_mesh", 2251015897,
         Runtime.Not_Null (Godot.Handle (Self)), [Latitudes_Argument'Address, Longitudes_Argument'Address,
         Radius_Argument'Address], Result'Address);
      return Result;
   end Make_Sphere_Mesh;

   Get_Test_Cube_Bind : Runtime.Method_Cache;

   function Get_Test_Cube (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Test_Cube_Bind, "RenderingServer", "get_test_cube", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Test_Cube;

   Get_Test_Texture_Bind : Runtime.Method_Cache;

   function Get_Test_Texture (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Test_Texture_Bind, "RenderingServer", "get_test_texture", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Test_Texture;

   Get_White_Texture_Bind : Runtime.Method_Cache;

   function Get_White_Texture (Self : Godot.RenderingServer.RenderingServer) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_White_Texture_Bind, "RenderingServer", "get_white_texture", 529393457,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_White_Texture;

   Set_Boot_Image_With_Stretch_Bind : Runtime.Method_Cache;

   procedure Set_Boot_Image_With_Stretch
     (Self         : Godot.RenderingServer.RenderingServer;
      Image_Value  : Godot.Image.Image'Class;
      Color_Value  : Godot.Color;
      Stretch_Mode : Godot.RenderingServer.SplashStretchMode;
      Use_Filter   : Boolean := True) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Stretch_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RenderingServer.SplashStretchMode'Enum_Rep (Stretch_Mode);
      Use_Filter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Filter);
   begin
      Runtime.Call (Set_Boot_Image_With_Stretch_Bind, "RenderingServer", "set_boot_image_with_stretch", 1104470771,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Value_Argument'Address, Color_Value_Argument'Address,
         Stretch_Mode_Argument'Address, Use_Filter_Argument'Address], System.Null_Address);
   end Set_Boot_Image_With_Stretch;

   Set_Boot_Image_Bind : Runtime.Method_Cache;

   procedure Set_Boot_Image
     (Self        : Godot.RenderingServer.RenderingServer;
      Image_Value : Godot.Image.Image'Class;
      Color_Value : Godot.Color;
      Scale       : Boolean;
      Use_Filter  : Boolean := True) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Scale_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Scale);
      Use_Filter_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Filter);
   begin
      Runtime.Call (Set_Boot_Image_Bind, "RenderingServer", "set_boot_image", 3759744527,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Value_Argument'Address, Color_Value_Argument'Address,
         Scale_Argument'Address, Use_Filter_Argument'Address], System.Null_Address);
   end Set_Boot_Image;

   Get_Default_Clear_Color_Bind : Runtime.Method_Cache;

   function Get_Default_Clear_Color (Self : Godot.RenderingServer.RenderingServer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Default_Clear_Color_Bind, "RenderingServer", "get_default_clear_color", 3200896285,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Default_Clear_Color;

   Set_Default_Clear_Color_Bind : Runtime.Method_Cache;

   procedure Set_Default_Clear_Color (Self : Godot.RenderingServer.RenderingServer; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Default_Clear_Color_Bind, "RenderingServer", "set_default_clear_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Default_Clear_Color;

   Has_Os_Feature_Bind : Runtime.Method_Cache;

   function Has_Os_Feature (Self : Godot.RenderingServer.RenderingServer; Feature : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Os_Feature_Bind, "RenderingServer", "has_os_feature", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Os_Feature;

   Set_Debug_Generate_Wireframes_Bind : Runtime.Method_Cache;

   procedure Set_Debug_Generate_Wireframes (Self : Godot.RenderingServer.RenderingServer; Generate : Boolean) is
      Generate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Generate);
   begin
      Runtime.Call (Set_Debug_Generate_Wireframes_Bind, "RenderingServer", "set_debug_generate_wireframes",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Generate_Argument'Address], System.Null_Address);
   end Set_Debug_Generate_Wireframes;

   Is_Render_Loop_Enabled_Bind : Runtime.Method_Cache;

   function Is_Render_Loop_Enabled (Self : Godot.RenderingServer.RenderingServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Render_Loop_Enabled_Bind, "RenderingServer", "is_render_loop_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Render_Loop_Enabled;

   Set_Render_Loop_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Render_Loop_Enabled (Self : Godot.RenderingServer.RenderingServer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Render_Loop_Enabled_Bind, "RenderingServer", "set_render_loop_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Render_Loop_Enabled;

   Get_Frame_Setup_Time_Cpu_Bind : Runtime.Method_Cache;

   function Get_Frame_Setup_Time_Cpu (Self : Godot.RenderingServer.RenderingServer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Frame_Setup_Time_Cpu_Bind, "RenderingServer", "get_frame_setup_time_cpu", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Frame_Setup_Time_Cpu;

   Force_Sync_Bind : Runtime.Method_Cache;

   procedure Force_Sync (Self : Godot.RenderingServer.RenderingServer) is
   begin
      Runtime.Call (Force_Sync_Bind, "RenderingServer", "force_sync", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Sync;

   Force_Draw_Bind : Runtime.Method_Cache;

   procedure Force_Draw
     (Self         : Godot.RenderingServer.RenderingServer;
      Swap_Buffers : Boolean := True;
      Frame_Step   : Long_Float := 0.0) is
      Swap_Buffers_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Swap_Buffers);
      Frame_Step_Argument : aliased constant Long_Float := Frame_Step;
   begin
      Runtime.Call (Force_Draw_Bind, "RenderingServer", "force_draw", 1076185472,
         Runtime.Not_Null (Godot.Handle (Self)), [Swap_Buffers_Argument'Address, Frame_Step_Argument'Address],
         System.Null_Address);
   end Force_Draw;

   Get_Rendering_Device_Bind : Runtime.Method_Cache;

   function Get_Rendering_Device
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.RenderingDevice'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Rendering_Device_Bind, "RenderingServer", "get_rendering_device", 1405107940,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.RenderingDevice'Class (Runtime.Wrap (Result,
         Godot.RenderingDevice.RenderingDevice'Tag, Owned => False));
   end Get_Rendering_Device;

   Create_Local_Rendering_Device_Bind : Runtime.Method_Cache;

   function Create_Local_Rendering_Device
     (Self : Godot.RenderingServer.RenderingServer) return Godot.RenderingDevice.RenderingDevice'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Local_Rendering_Device_Bind, "RenderingServer", "create_local_rendering_device",
         1405107940, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.RenderingDevice'Class (Runtime.Wrap (Result,
         Godot.RenderingDevice.RenderingDevice'Tag, Owned => False));
   end Create_Local_Rendering_Device;

   Is_On_Render_Thread_Bind : Runtime.Method_Cache;

   function Is_On_Render_Thread (Self : Godot.RenderingServer.RenderingServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_On_Render_Thread_Bind, "RenderingServer", "is_on_render_thread", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_On_Render_Thread;

   Call_On_Render_Thread_Bind : Runtime.Method_Cache;

   procedure Call_On_Render_Thread (Self : Godot.RenderingServer.RenderingServer; Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Call_On_Render_Thread_Bind, "RenderingServer", "call_on_render_thread", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address], System.Null_Address);
   end Call_On_Render_Thread;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature
     (Self    : Godot.RenderingServer.RenderingServer;
      Feature : Godot.RenderingServer.Features) return Boolean is
      Feature_Argument : aliased constant Interfaces.Integer_64 := Godot.RenderingServer.Features'Enum_Rep (Feature);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "RenderingServer", "has_feature", 598462696,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   function Texture_2d_Create (Image_Value : Godot.Image.Image'Class) return Godot.RID is
   begin
      return Texture_2d_Create (Singleton, Image_Value => Image_Value);
   end Texture_2d_Create;

   function Texture_2d_Layered_Create
     (Layers       : Godot.GArray;
      Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID is
   begin
      return Texture_2d_Layered_Create (Singleton, Layers => Layers, Layered_Type => Layered_Type);
   end Texture_2d_Layered_Create;

   function Texture_3d_Create
     (Format_Value : Godot.Image.Format;
      Width        : Integer;
      Height       : Integer;
      Depth        : Integer;
      Mipmaps      : Boolean;
      Data         : Godot.GArray) return Godot.RID is
   begin
      return Texture_3d_Create (Singleton, Format_Value => Format_Value, Width => Width, Height => Height,
        Depth => Depth, Mipmaps => Mipmaps, Data => Data);
   end Texture_3d_Create;

   function Texture_Proxy_Create (Base : Godot.RID) return Godot.RID is
   begin
      return Texture_Proxy_Create (Singleton, Base => Base);
   end Texture_Proxy_Create;

   function Texture_Create_From_Native_Handle
     (Type_Value    : Godot.RenderingServer.TextureType;
      Format_Value  : Godot.Image.Format;
      Native_Handle : Interfaces.Unsigned_64;
      Width         : Integer;
      Height        : Integer;
      Depth         : Integer;
      Layers        : Integer := 1;
      Layered_Type  : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID is
   begin
      return Texture_Create_From_Native_Handle (Singleton, Type_Value => Type_Value, Format_Value => Format_Value,
        Native_Handle => Native_Handle, Width => Width, Height => Height, Depth => Depth, Layers => Layers,
        Layered_Type => Layered_Type);
   end Texture_Create_From_Native_Handle;

   function Texture_Drawable_Create
     (Width        : Integer;
      Height       : Integer;
      Format       : Godot.RenderingServer.TextureDrawableFormat;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      With_Mipmaps : Boolean := False) return Godot.RID is
   begin
      return Texture_Drawable_Create (Singleton, Width => Width, Height => Height, Format => Format,
        Color_Value => Color_Value, With_Mipmaps => With_Mipmaps);
   end Texture_Drawable_Create;

   procedure Texture_2d_Update
     (Texture     : Godot.RID;
      Image_Value : Godot.Image.Image'Class;
      Layer       : Integer) is
   begin
      Texture_2d_Update (Singleton, Texture => Texture, Image_Value => Image_Value, Layer => Layer);
   end Texture_2d_Update;

   procedure Texture_3d_Update (Texture : Godot.RID; Data : Godot.GArray) is
   begin
      Texture_3d_Update (Singleton, Texture => Texture, Data => Data);
   end Texture_3d_Update;

   procedure Texture_Proxy_Update (Texture : Godot.RID; Proxy_To : Godot.RID) is
   begin
      Texture_Proxy_Update (Singleton, Texture => Texture, Proxy_To => Proxy_To);
   end Texture_Proxy_Update;

   procedure Texture_Drawable_Blit_Rect
     (Textures        : Godot.GArray;
      Rect            : Godot.Rect2i;
      Material        : Godot.RID;
      Modulate        : Godot.Color;
      Source_Textures : Godot.GArray;
      To_Mipmap       : Integer := 0) is
   begin
      Texture_Drawable_Blit_Rect (Singleton, Textures => Textures, Rect => Rect, Material => Material,
        Modulate => Modulate, Source_Textures => Source_Textures, To_Mipmap => To_Mipmap);
   end Texture_Drawable_Blit_Rect;

   function Texture_2d_Placeholder_Create return Godot.RID is
   begin
      return Texture_2d_Placeholder_Create (Singleton);
   end Texture_2d_Placeholder_Create;

   function Texture_2d_Layered_Placeholder_Create
     (Layered_Type : Godot.RenderingServer.TextureLayeredType) return Godot.RID is
   begin
      return Texture_2d_Layered_Placeholder_Create (Singleton, Layered_Type => Layered_Type);
   end Texture_2d_Layered_Placeholder_Create;

   function Texture_3d_Placeholder_Create return Godot.RID is
   begin
      return Texture_3d_Placeholder_Create (Singleton);
   end Texture_3d_Placeholder_Create;

   function Texture_2d_Get (Texture : Godot.RID) return Godot.Image.Image'Class is
   begin
      return Texture_2d_Get (Singleton, Texture => Texture);
   end Texture_2d_Get;

   function Texture_2d_Layer_Get (Texture : Godot.RID; Layer : Integer) return Godot.Image.Image'Class is
   begin
      return Texture_2d_Layer_Get (Singleton, Texture => Texture, Layer => Layer);
   end Texture_2d_Layer_Get;

   function Texture_3d_Get (Texture : Godot.RID) return Godot.GArray is
   begin
      return Texture_3d_Get (Singleton, Texture => Texture);
   end Texture_3d_Get;

   procedure Texture_Drawable_Generate_Mipmaps (Texture : Godot.RID) is
   begin
      Texture_Drawable_Generate_Mipmaps (Singleton, Texture => Texture);
   end Texture_Drawable_Generate_Mipmaps;

   function Texture_Drawable_Get_Default_Material return Godot.RID is
   begin
      return Texture_Drawable_Get_Default_Material (Singleton);
   end Texture_Drawable_Get_Default_Material;

   procedure Texture_Replace (Texture : Godot.RID; By_Texture : Godot.RID) is
   begin
      Texture_Replace (Singleton, Texture => Texture, By_Texture => By_Texture);
   end Texture_Replace;

   procedure Texture_Replace_Compatible (Texture : Godot.RID; By_Texture : Godot.RID) is
   begin
      Texture_Replace_Compatible (Singleton, Texture => Texture, By_Texture => By_Texture);
   end Texture_Replace_Compatible;

   procedure Texture_Set_Size_Override
     (Texture : Godot.RID;
      Width   : Integer;
      Height  : Integer) is
   begin
      Texture_Set_Size_Override (Singleton, Texture => Texture, Width => Width, Height => Height);
   end Texture_Set_Size_Override;

   procedure Texture_Set_Path (Texture : Godot.RID; Path : Godot.GString) is
   begin
      Texture_Set_Path (Singleton, Texture => Texture, Path => Path);
   end Texture_Set_Path;

   function Texture_Get_Path (Texture : Godot.RID) return Godot.GString is
   begin
      return Texture_Get_Path (Singleton, Texture => Texture);
   end Texture_Get_Path;

   function Texture_Get_Format (Texture : Godot.RID) return Godot.Image.Format is
   begin
      return Texture_Get_Format (Singleton, Texture => Texture);
   end Texture_Get_Format;

   procedure Texture_Set_Force_Redraw_If_Visible (Texture : Godot.RID; Enable : Boolean) is
   begin
      Texture_Set_Force_Redraw_If_Visible (Singleton, Texture => Texture, Enable => Enable);
   end Texture_Set_Force_Redraw_If_Visible;

   function Texture_Rd_Create
     (Rd_Texture : Godot.RID;
      Layer_Type : Godot.RenderingServer.TextureLayeredType := Godot.RenderingServer.TEXTURE_LAYERED_2D_ARRAY)
     return Godot.RID is
   begin
      return Texture_Rd_Create (Singleton, Rd_Texture => Rd_Texture, Layer_Type => Layer_Type);
   end Texture_Rd_Create;

   function Texture_Get_Rd_Texture (Texture : Godot.RID; Srgb : Boolean := False) return Godot.RID is
   begin
      return Texture_Get_Rd_Texture (Singleton, Texture => Texture, Srgb => Srgb);
   end Texture_Get_Rd_Texture;

   function Texture_Get_Native_Handle (Texture : Godot.RID; Srgb : Boolean := False) return Interfaces.Unsigned_64 is
   begin
      return Texture_Get_Native_Handle (Singleton, Texture => Texture, Srgb => Srgb);
   end Texture_Get_Native_Handle;

   function Shader_Create return Godot.RID is
   begin
      return Shader_Create (Singleton);
   end Shader_Create;

   procedure Shader_Set_Code (Shader : Godot.RID; Code : Godot.GString) is
   begin
      Shader_Set_Code (Singleton, Shader => Shader, Code => Code);
   end Shader_Set_Code;

   procedure Shader_Set_Path_Hint (Shader : Godot.RID; Path : Godot.GString) is
   begin
      Shader_Set_Path_Hint (Singleton, Shader => Shader, Path => Path);
   end Shader_Set_Path_Hint;

   function Shader_Get_Code (Shader : Godot.RID) return Godot.GString is
   begin
      return Shader_Get_Code (Singleton, Shader => Shader);
   end Shader_Get_Code;

   function Get_Shader_Parameter_List (Shader : Godot.RID) return Godot.GArray is
   begin
      return Get_Shader_Parameter_List (Singleton, Shader => Shader);
   end Get_Shader_Parameter_List;

   function Shader_Get_Parameter_Default (Shader : Godot.RID; Name : Godot.StringName) return Godot.Variant is
   begin
      return Shader_Get_Parameter_Default (Singleton, Shader => Shader, Name => Name);
   end Shader_Get_Parameter_Default;

   procedure Shader_Set_Default_Texture_Parameter
     (Shader  : Godot.RID;
      Name    : Godot.StringName;
      Texture : Godot.RID;
      Index   : Integer := 0) is
   begin
      Shader_Set_Default_Texture_Parameter (Singleton, Shader => Shader, Name => Name, Texture => Texture,
        Index => Index);
   end Shader_Set_Default_Texture_Parameter;

   function Shader_Get_Default_Texture_Parameter
     (Shader : Godot.RID;
      Name   : Godot.StringName;
      Index  : Integer := 0) return Godot.RID is
   begin
      return Shader_Get_Default_Texture_Parameter (Singleton, Shader => Shader, Name => Name, Index => Index);
   end Shader_Get_Default_Texture_Parameter;

   function Material_Create return Godot.RID is
   begin
      return Material_Create (Singleton);
   end Material_Create;

   procedure Material_Set_Shader (Shader_Material : Godot.RID; Shader : Godot.RID) is
   begin
      Material_Set_Shader (Singleton, Shader_Material => Shader_Material, Shader => Shader);
   end Material_Set_Shader;

   procedure Material_Set_Param
     (Material  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
   begin
      Material_Set_Param (Singleton, Material => Material, Parameter => Parameter, Value => Value);
   end Material_Set_Param;

   function Material_Get_Param (Material : Godot.RID; Parameter : Godot.StringName) return Godot.Variant is
   begin
      return Material_Get_Param (Singleton, Material => Material, Parameter => Parameter);
   end Material_Get_Param;

   procedure Material_Set_Render_Priority (Material : Godot.RID; Priority : Integer) is
   begin
      Material_Set_Render_Priority (Singleton, Material => Material, Priority => Priority);
   end Material_Set_Render_Priority;

   procedure Material_Set_Next_Pass (Material : Godot.RID; Next_Material : Godot.RID) is
   begin
      Material_Set_Next_Pass (Singleton, Material => Material, Next_Material => Next_Material);
   end Material_Set_Next_Pass;

   procedure Material_Set_Use_Debanding (Enable : Boolean) is
   begin
      Material_Set_Use_Debanding (Singleton, Enable => Enable);
   end Material_Set_Use_Debanding;

   function Mesh_Create_From_Surfaces (Surfaces : Godot.GArray; Blend_Shape_Count : Integer := 0) return Godot.RID is
   begin
      return Mesh_Create_From_Surfaces (Singleton, Surfaces => Surfaces, Blend_Shape_Count => Blend_Shape_Count);
   end Mesh_Create_From_Surfaces;

   function Mesh_Create return Godot.RID is
   begin
      return Mesh_Create (Singleton);
   end Mesh_Create;

   function Mesh_Surface_Get_Format_Offset
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer;
      Array_Index  : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Offset (Singleton, Format => Format, Vertex_Count => Vertex_Count,
        Array_Index => Array_Index);
   end Mesh_Surface_Get_Format_Offset;

   function Mesh_Surface_Get_Format_Vertex_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Vertex_Stride (Singleton, Format => Format, Vertex_Count => Vertex_Count);
   end Mesh_Surface_Get_Format_Vertex_Stride;

   function Mesh_Surface_Get_Format_Normal_Tangent_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Normal_Tangent_Stride (Singleton, Format => Format, Vertex_Count => Vertex_Count);
   end Mesh_Surface_Get_Format_Normal_Tangent_Stride;

   function Mesh_Surface_Get_Format_Attribute_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Attribute_Stride (Singleton, Format => Format, Vertex_Count => Vertex_Count);
   end Mesh_Surface_Get_Format_Attribute_Stride;

   function Mesh_Surface_Get_Format_Skin_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Skin_Stride (Singleton, Format => Format, Vertex_Count => Vertex_Count);
   end Mesh_Surface_Get_Format_Skin_Stride;

   function Mesh_Surface_Get_Format_Index_Stride
     (Format       : Godot.RenderingServer.ArrayFormat;
      Vertex_Count : Integer) return Interfaces.Unsigned_32 is
   begin
      return Mesh_Surface_Get_Format_Index_Stride (Singleton, Format => Format, Vertex_Count => Vertex_Count);
   end Mesh_Surface_Get_Format_Index_Stride;

   procedure Mesh_Add_Surface (Mesh : Godot.RID; Surface : Godot.Dictionary) is
   begin
      Mesh_Add_Surface (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Add_Surface;

   procedure Mesh_Add_Surface_From_Arrays
     (Mesh            : Godot.RID;
      Primitive       : Godot.RenderingServer.PrimitiveType;
      Arrays          : Godot.GArray;
      Blend_Shapes    : Godot.GArray := Godot.Empty;
      Lods            : Godot.Dictionary := Godot.Empty;
      Compress_Format : Godot.RenderingServer.ArrayFormat := Godot.RenderingServer.ArrayFormat (0)) is
   begin
      Mesh_Add_Surface_From_Arrays (Singleton, Mesh => Mesh, Primitive => Primitive, Arrays => Arrays,
        Blend_Shapes => Blend_Shapes, Lods => Lods, Compress_Format => Compress_Format);
   end Mesh_Add_Surface_From_Arrays;

   function Mesh_Get_Blend_Shape_Count (Mesh : Godot.RID) return Integer is
   begin
      return Mesh_Get_Blend_Shape_Count (Singleton, Mesh => Mesh);
   end Mesh_Get_Blend_Shape_Count;

   procedure Mesh_Set_Blend_Shape_Mode (Mesh : Godot.RID; Mode : Godot.RenderingServer.BlendShapeMode) is
   begin
      Mesh_Set_Blend_Shape_Mode (Singleton, Mesh => Mesh, Mode => Mode);
   end Mesh_Set_Blend_Shape_Mode;

   function Mesh_Get_Blend_Shape_Mode (Mesh : Godot.RID) return Godot.RenderingServer.BlendShapeMode is
   begin
      return Mesh_Get_Blend_Shape_Mode (Singleton, Mesh => Mesh);
   end Mesh_Get_Blend_Shape_Mode;

   procedure Mesh_Surface_Set_Material
     (Mesh     : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID) is
   begin
      Mesh_Surface_Set_Material (Singleton, Mesh => Mesh, Surface => Surface, Material => Material);
   end Mesh_Surface_Set_Material;

   function Mesh_Surface_Get_Material (Mesh : Godot.RID; Surface : Integer) return Godot.RID is
   begin
      return Mesh_Surface_Get_Material (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Material;

   function Mesh_Get_Surface (Mesh : Godot.RID; Surface : Integer) return Godot.Dictionary is
   begin
      return Mesh_Get_Surface (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Get_Surface;

   function Mesh_Surface_Get_Arrays (Mesh : Godot.RID; Surface : Integer) return Godot.GArray is
   begin
      return Mesh_Surface_Get_Arrays (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Arrays;

   function Mesh_Surface_Get_Blend_Shape_Arrays (Mesh : Godot.RID; Surface : Integer) return Godot.GArray is
   begin
      return Mesh_Surface_Get_Blend_Shape_Arrays (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Blend_Shape_Arrays;

   function Mesh_Get_Surface_Count (Mesh : Godot.RID) return Integer is
   begin
      return Mesh_Get_Surface_Count (Singleton, Mesh => Mesh);
   end Mesh_Get_Surface_Count;

   procedure Mesh_Set_Custom_Aabb (Mesh : Godot.RID; Aabb_Value : Godot.AABB) is
   begin
      Mesh_Set_Custom_Aabb (Singleton, Mesh => Mesh, Aabb_Value => Aabb_Value);
   end Mesh_Set_Custom_Aabb;

   function Mesh_Get_Custom_Aabb (Mesh : Godot.RID) return Godot.AABB is
   begin
      return Mesh_Get_Custom_Aabb (Singleton, Mesh => Mesh);
   end Mesh_Get_Custom_Aabb;

   procedure Mesh_Surface_Remove (Mesh : Godot.RID; Surface : Integer) is
   begin
      Mesh_Surface_Remove (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Remove;

   procedure Mesh_Clear (Mesh : Godot.RID) is
   begin
      Mesh_Clear (Singleton, Mesh => Mesh);
   end Mesh_Clear;

   procedure Mesh_Surface_Update_Vertex_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
   begin
      Mesh_Surface_Update_Vertex_Region (Singleton, Mesh => Mesh, Surface => Surface, Offset => Offset, Data => Data);
   end Mesh_Surface_Update_Vertex_Region;

   procedure Mesh_Surface_Update_Attribute_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
   begin
      Mesh_Surface_Update_Attribute_Region (Singleton, Mesh => Mesh, Surface => Surface, Offset => Offset,
        Data => Data);
   end Mesh_Surface_Update_Attribute_Region;

   procedure Mesh_Surface_Update_Skin_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
   begin
      Mesh_Surface_Update_Skin_Region (Singleton, Mesh => Mesh, Surface => Surface, Offset => Offset, Data => Data);
   end Mesh_Surface_Update_Skin_Region;

   procedure Mesh_Surface_Update_Index_Region
     (Mesh    : Godot.RID;
      Surface : Integer;
      Offset  : Integer;
      Data    : Godot.PackedByteArray) is
   begin
      Mesh_Surface_Update_Index_Region (Singleton, Mesh => Mesh, Surface => Surface, Offset => Offset, Data => Data);
   end Mesh_Surface_Update_Index_Region;

   function Mesh_Surface_Get_Vertex_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID is
   begin
      return Mesh_Surface_Get_Vertex_Buffer_Rd_Rid (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Vertex_Buffer_Rd_Rid;

   function Mesh_Surface_Get_Attribute_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID is
   begin
      return Mesh_Surface_Get_Attribute_Buffer_Rd_Rid (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Attribute_Buffer_Rd_Rid;

   function Mesh_Surface_Get_Skin_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID is
   begin
      return Mesh_Surface_Get_Skin_Buffer_Rd_Rid (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Skin_Buffer_Rd_Rid;

   function Mesh_Surface_Get_Index_Buffer_Rd_Rid (Mesh : Godot.RID; Surface : Integer) return Godot.RID is
   begin
      return Mesh_Surface_Get_Index_Buffer_Rd_Rid (Singleton, Mesh => Mesh, Surface => Surface);
   end Mesh_Surface_Get_Index_Buffer_Rd_Rid;

   procedure Mesh_Set_Shadow_Mesh (Mesh : Godot.RID; Shadow_Mesh : Godot.RID) is
   begin
      Mesh_Set_Shadow_Mesh (Singleton, Mesh => Mesh, Shadow_Mesh => Shadow_Mesh);
   end Mesh_Set_Shadow_Mesh;

   function Multimesh_Create return Godot.RID is
   begin
      return Multimesh_Create (Singleton);
   end Multimesh_Create;

   procedure Multimesh_Allocate_Data
     (Multimesh          : Godot.RID;
      Instances          : Integer;
      Transform_Format   : Godot.RenderingServer.MultimeshTransformFormat;
      Color_Format       : Boolean := False;
      Custom_Data_Format : Boolean := False;
      Use_Indirect       : Boolean := False) is
   begin
      Multimesh_Allocate_Data (Singleton, Multimesh => Multimesh, Instances => Instances,
        Transform_Format => Transform_Format, Color_Format => Color_Format, Custom_Data_Format => Custom_Data_Format,
        Use_Indirect => Use_Indirect);
   end Multimesh_Allocate_Data;

   function Multimesh_Get_Instance_Count (Multimesh : Godot.RID) return Integer is
   begin
      return Multimesh_Get_Instance_Count (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Instance_Count;

   procedure Multimesh_Set_Mesh (Multimesh : Godot.RID; Mesh : Godot.RID) is
   begin
      Multimesh_Set_Mesh (Singleton, Multimesh => Multimesh, Mesh => Mesh);
   end Multimesh_Set_Mesh;

   procedure Multimesh_Instance_Set_Transform
     (Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform3D) is
   begin
      Multimesh_Instance_Set_Transform (Singleton, Multimesh => Multimesh, Index => Index, Transform => Transform);
   end Multimesh_Instance_Set_Transform;

   procedure Multimesh_Instance_Set_Transform_2d
     (Multimesh : Godot.RID;
      Index     : Integer;
      Transform : Godot.Transform2D) is
   begin
      Multimesh_Instance_Set_Transform_2d (Singleton, Multimesh => Multimesh, Index => Index, Transform => Transform);
   end Multimesh_Instance_Set_Transform_2d;

   procedure Multimesh_Instance_Set_Color
     (Multimesh   : Godot.RID;
      Index       : Integer;
      Color_Value : Godot.Color) is
   begin
      Multimesh_Instance_Set_Color (Singleton, Multimesh => Multimesh, Index => Index, Color_Value => Color_Value);
   end Multimesh_Instance_Set_Color;

   procedure Multimesh_Instance_Set_Custom_Data
     (Multimesh   : Godot.RID;
      Index       : Integer;
      Custom_Data : Godot.Color) is
   begin
      Multimesh_Instance_Set_Custom_Data (Singleton, Multimesh => Multimesh, Index => Index,
        Custom_Data => Custom_Data);
   end Multimesh_Instance_Set_Custom_Data;

   function Multimesh_Get_Mesh (Multimesh : Godot.RID) return Godot.RID is
   begin
      return Multimesh_Get_Mesh (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Mesh;

   function Multimesh_Get_Aabb (Multimesh : Godot.RID) return Godot.AABB is
   begin
      return Multimesh_Get_Aabb (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Aabb;

   procedure Multimesh_Set_Custom_Aabb (Multimesh : Godot.RID; Aabb_Value : Godot.AABB) is
   begin
      Multimesh_Set_Custom_Aabb (Singleton, Multimesh => Multimesh, Aabb_Value => Aabb_Value);
   end Multimesh_Set_Custom_Aabb;

   function Multimesh_Get_Custom_Aabb (Multimesh : Godot.RID) return Godot.AABB is
   begin
      return Multimesh_Get_Custom_Aabb (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Custom_Aabb;

   function Multimesh_Instance_Get_Transform (Multimesh : Godot.RID; Index : Integer) return Godot.Transform3D is
   begin
      return Multimesh_Instance_Get_Transform (Singleton, Multimesh => Multimesh, Index => Index);
   end Multimesh_Instance_Get_Transform;

   function Multimesh_Instance_Get_Transform_2d (Multimesh : Godot.RID; Index : Integer) return Godot.Transform2D is
   begin
      return Multimesh_Instance_Get_Transform_2d (Singleton, Multimesh => Multimesh, Index => Index);
   end Multimesh_Instance_Get_Transform_2d;

   function Multimesh_Instance_Get_Color (Multimesh : Godot.RID; Index : Integer) return Godot.Color is
   begin
      return Multimesh_Instance_Get_Color (Singleton, Multimesh => Multimesh, Index => Index);
   end Multimesh_Instance_Get_Color;

   function Multimesh_Instance_Get_Custom_Data (Multimesh : Godot.RID; Index : Integer) return Godot.Color is
   begin
      return Multimesh_Instance_Get_Custom_Data (Singleton, Multimesh => Multimesh, Index => Index);
   end Multimesh_Instance_Get_Custom_Data;

   procedure Multimesh_Set_Visible_Instances (Multimesh : Godot.RID; Visible : Integer) is
   begin
      Multimesh_Set_Visible_Instances (Singleton, Multimesh => Multimesh, Visible => Visible);
   end Multimesh_Set_Visible_Instances;

   function Multimesh_Get_Visible_Instances (Multimesh : Godot.RID) return Integer is
   begin
      return Multimesh_Get_Visible_Instances (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Visible_Instances;

   procedure Multimesh_Set_Buffer (Multimesh : Godot.RID; Buffer : Godot.PackedFloat32Array) is
   begin
      Multimesh_Set_Buffer (Singleton, Multimesh => Multimesh, Buffer => Buffer);
   end Multimesh_Set_Buffer;

   function Multimesh_Get_Command_Buffer_Rd_Rid (Multimesh : Godot.RID) return Godot.RID is
   begin
      return Multimesh_Get_Command_Buffer_Rd_Rid (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Command_Buffer_Rd_Rid;

   function Multimesh_Get_Buffer_Rd_Rid (Multimesh : Godot.RID) return Godot.RID is
   begin
      return Multimesh_Get_Buffer_Rd_Rid (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Buffer_Rd_Rid;

   function Multimesh_Get_Buffer (Multimesh : Godot.RID) return Godot.PackedFloat32Array is
   begin
      return Multimesh_Get_Buffer (Singleton, Multimesh => Multimesh);
   end Multimesh_Get_Buffer;

   procedure Multimesh_Set_Buffer_Interpolated
     (Multimesh       : Godot.RID;
      Buffer          : Godot.PackedFloat32Array;
      Buffer_Previous : Godot.PackedFloat32Array) is
   begin
      Multimesh_Set_Buffer_Interpolated (Singleton, Multimesh => Multimesh, Buffer => Buffer,
        Buffer_Previous => Buffer_Previous);
   end Multimesh_Set_Buffer_Interpolated;

   procedure Multimesh_Set_Physics_Interpolated (Multimesh : Godot.RID; Interpolated : Boolean) is
   begin
      Multimesh_Set_Physics_Interpolated (Singleton, Multimesh => Multimesh, Interpolated => Interpolated);
   end Multimesh_Set_Physics_Interpolated;

   procedure Multimesh_Set_Physics_Interpolation_Quality
     (Multimesh : Godot.RID;
      Quality   : Godot.RenderingServer.MultimeshPhysicsInterpolationQuality) is
   begin
      Multimesh_Set_Physics_Interpolation_Quality (Singleton, Multimesh => Multimesh, Quality => Quality);
   end Multimesh_Set_Physics_Interpolation_Quality;

   procedure Multimesh_Instance_Reset_Physics_Interpolation (Multimesh : Godot.RID; Index : Integer) is
   begin
      Multimesh_Instance_Reset_Physics_Interpolation (Singleton, Multimesh => Multimesh, Index => Index);
   end Multimesh_Instance_Reset_Physics_Interpolation;

   procedure Multimesh_Instances_Reset_Physics_Interpolation (Multimesh : Godot.RID) is
   begin
      Multimesh_Instances_Reset_Physics_Interpolation (Singleton, Multimesh => Multimesh);
   end Multimesh_Instances_Reset_Physics_Interpolation;

   function Skeleton_Create return Godot.RID is
   begin
      return Skeleton_Create (Singleton);
   end Skeleton_Create;

   procedure Skeleton_Allocate_Data
     (Skeleton       : Godot.RID;
      Bones          : Integer;
      Is_2d_Skeleton : Boolean := False) is
   begin
      Skeleton_Allocate_Data (Singleton, Skeleton => Skeleton, Bones => Bones, Is_2d_Skeleton => Is_2d_Skeleton);
   end Skeleton_Allocate_Data;

   function Skeleton_Get_Bone_Count (Skeleton : Godot.RID) return Integer is
   begin
      return Skeleton_Get_Bone_Count (Singleton, Skeleton => Skeleton);
   end Skeleton_Get_Bone_Count;

   procedure Skeleton_Bone_Set_Transform
     (Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform3D) is
   begin
      Skeleton_Bone_Set_Transform (Singleton, Skeleton => Skeleton, Bone => Bone, Transform => Transform);
   end Skeleton_Bone_Set_Transform;

   function Skeleton_Bone_Get_Transform (Skeleton : Godot.RID; Bone : Integer) return Godot.Transform3D is
   begin
      return Skeleton_Bone_Get_Transform (Singleton, Skeleton => Skeleton, Bone => Bone);
   end Skeleton_Bone_Get_Transform;

   procedure Skeleton_Bone_Set_Transform_2d
     (Skeleton  : Godot.RID;
      Bone      : Integer;
      Transform : Godot.Transform2D) is
   begin
      Skeleton_Bone_Set_Transform_2d (Singleton, Skeleton => Skeleton, Bone => Bone, Transform => Transform);
   end Skeleton_Bone_Set_Transform_2d;

   function Skeleton_Bone_Get_Transform_2d (Skeleton : Godot.RID; Bone : Integer) return Godot.Transform2D is
   begin
      return Skeleton_Bone_Get_Transform_2d (Singleton, Skeleton => Skeleton, Bone => Bone);
   end Skeleton_Bone_Get_Transform_2d;

   procedure Skeleton_Set_Base_Transform_2d (Skeleton : Godot.RID; Base_Transform : Godot.Transform2D) is
   begin
      Skeleton_Set_Base_Transform_2d (Singleton, Skeleton => Skeleton, Base_Transform => Base_Transform);
   end Skeleton_Set_Base_Transform_2d;

   function Directional_Light_Create return Godot.RID is
   begin
      return Directional_Light_Create (Singleton);
   end Directional_Light_Create;

   function Omni_Light_Create return Godot.RID is
   begin
      return Omni_Light_Create (Singleton);
   end Omni_Light_Create;

   function Spot_Light_Create return Godot.RID is
   begin
      return Spot_Light_Create (Singleton);
   end Spot_Light_Create;

   function Area_Light_Create return Godot.RID is
   begin
      return Area_Light_Create (Singleton);
   end Area_Light_Create;

   procedure Light_Set_Color (Light : Godot.RID; Color_Value : Godot.Color) is
   begin
      Light_Set_Color (Singleton, Light => Light, Color_Value => Color_Value);
   end Light_Set_Color;

   procedure Light_Set_Param
     (Light : Godot.RID;
      Param : Godot.RenderingServer.LightParam;
      Value : Float) is
   begin
      Light_Set_Param (Singleton, Light => Light, Param => Param, Value => Value);
   end Light_Set_Param;

   procedure Light_Set_Shadow (Light : Godot.RID; Enabled : Boolean) is
   begin
      Light_Set_Shadow (Singleton, Light => Light, Enabled => Enabled);
   end Light_Set_Shadow;

   procedure Light_Set_Projector (Light : Godot.RID; Texture : Godot.RID) is
   begin
      Light_Set_Projector (Singleton, Light => Light, Texture => Texture);
   end Light_Set_Projector;

   procedure Light_Set_Negative (Light : Godot.RID; Enable : Boolean) is
   begin
      Light_Set_Negative (Singleton, Light => Light, Enable => Enable);
   end Light_Set_Negative;

   procedure Light_Set_Cull_Mask (Light : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Light_Set_Cull_Mask (Singleton, Light => Light, Mask => Mask);
   end Light_Set_Cull_Mask;

   procedure Light_Set_Distance_Fade
     (Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Shadow      : Float;
      Length      : Float) is
   begin
      Light_Set_Distance_Fade (Singleton, Decal => Decal, Enabled => Enabled, Begin_Value => Begin_Value,
        Shadow => Shadow, Length => Length);
   end Light_Set_Distance_Fade;

   procedure Light_Set_Reverse_Cull_Face_Mode (Light : Godot.RID; Enabled : Boolean) is
   begin
      Light_Set_Reverse_Cull_Face_Mode (Singleton, Light => Light, Enabled => Enabled);
   end Light_Set_Reverse_Cull_Face_Mode;

   procedure Light_Set_Shadow_Caster_Mask (Light : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Light_Set_Shadow_Caster_Mask (Singleton, Light => Light, Mask => Mask);
   end Light_Set_Shadow_Caster_Mask;

   procedure Light_Set_Bake_Mode (Light : Godot.RID; Bake_Mode : Godot.RenderingServer.LightBakeMode) is
   begin
      Light_Set_Bake_Mode (Singleton, Light => Light, Bake_Mode => Bake_Mode);
   end Light_Set_Bake_Mode;

   procedure Light_Set_Max_Sdfgi_Cascade (Light : Godot.RID; Cascade : Interfaces.Unsigned_32) is
   begin
      Light_Set_Max_Sdfgi_Cascade (Singleton, Light => Light, Cascade => Cascade);
   end Light_Set_Max_Sdfgi_Cascade;

   procedure Light_Set_Allow_Contact_Shadows (Light : Godot.RID; Enable : Boolean) is
   begin
      Light_Set_Allow_Contact_Shadows (Singleton, Light => Light, Enable => Enable);
   end Light_Set_Allow_Contact_Shadows;

   procedure Light_Omni_Set_Shadow_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.LightOmniShadowMode) is
   begin
      Light_Omni_Set_Shadow_Mode (Singleton, Light => Light, Mode => Mode);
   end Light_Omni_Set_Shadow_Mode;

   procedure Light_Directional_Set_Shadow_Mode
     (Light : Godot.RID;
      Mode  : Godot.RenderingServer.LightDirectionalShadowMode) is
   begin
      Light_Directional_Set_Shadow_Mode (Singleton, Light => Light, Mode => Mode);
   end Light_Directional_Set_Shadow_Mode;

   procedure Light_Directional_Set_Blend_Splits (Light : Godot.RID; Enable : Boolean) is
   begin
      Light_Directional_Set_Blend_Splits (Singleton, Light => Light, Enable => Enable);
   end Light_Directional_Set_Blend_Splits;

   procedure Light_Directional_Set_Sky_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.LightDirectionalSkyMode) is
   begin
      Light_Directional_Set_Sky_Mode (Singleton, Light => Light, Mode => Mode);
   end Light_Directional_Set_Sky_Mode;

   procedure Light_Area_Set_Size (Light : Godot.RID; Size : Godot.Vector2) is
   begin
      Light_Area_Set_Size (Singleton, Light => Light, Size => Size);
   end Light_Area_Set_Size;

   procedure Light_Area_Set_Normalize_Energy (Light : Godot.RID; Enable : Boolean) is
   begin
      Light_Area_Set_Normalize_Energy (Singleton, Light => Light, Enable => Enable);
   end Light_Area_Set_Normalize_Energy;

   procedure Light_Projectors_Set_Filter (Filter : Godot.RenderingServer.LightProjectorFilter) is
   begin
      Light_Projectors_Set_Filter (Singleton, Filter => Filter);
   end Light_Projectors_Set_Filter;

   procedure Lightmaps_Set_Bicubic_Filter (Enable : Boolean) is
   begin
      Lightmaps_Set_Bicubic_Filter (Singleton, Enable => Enable);
   end Lightmaps_Set_Bicubic_Filter;

   procedure Positional_Soft_Shadow_Filter_Set_Quality (Quality : Godot.RenderingServer.ShadowQuality) is
   begin
      Positional_Soft_Shadow_Filter_Set_Quality (Singleton, Quality => Quality);
   end Positional_Soft_Shadow_Filter_Set_Quality;

   procedure Directional_Soft_Shadow_Filter_Set_Quality (Quality : Godot.RenderingServer.ShadowQuality) is
   begin
      Directional_Soft_Shadow_Filter_Set_Quality (Singleton, Quality => Quality);
   end Directional_Soft_Shadow_Filter_Set_Quality;

   procedure Directional_Shadow_Atlas_Set_Size (Size : Integer; Is_16bits : Boolean) is
   begin
      Directional_Shadow_Atlas_Set_Size (Singleton, Size => Size, Is_16bits => Is_16bits);
   end Directional_Shadow_Atlas_Set_Size;

   function Reflection_Probe_Create return Godot.RID is
   begin
      return Reflection_Probe_Create (Singleton);
   end Reflection_Probe_Create;

   procedure Reflection_Probe_Set_Update_Mode
     (Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeUpdateMode) is
   begin
      Reflection_Probe_Set_Update_Mode (Singleton, Probe => Probe, Mode => Mode);
   end Reflection_Probe_Set_Update_Mode;

   procedure Reflection_Probe_Set_Intensity (Probe : Godot.RID; Intensity : Float) is
   begin
      Reflection_Probe_Set_Intensity (Singleton, Probe => Probe, Intensity => Intensity);
   end Reflection_Probe_Set_Intensity;

   procedure Reflection_Probe_Set_Blend_Distance (Probe : Godot.RID; Blend_Distance : Float) is
   begin
      Reflection_Probe_Set_Blend_Distance (Singleton, Probe => Probe, Blend_Distance => Blend_Distance);
   end Reflection_Probe_Set_Blend_Distance;

   procedure Reflection_Probe_Set_Ambient_Mode
     (Probe : Godot.RID;
      Mode  : Godot.RenderingServer.ReflectionProbeAmbientMode) is
   begin
      Reflection_Probe_Set_Ambient_Mode (Singleton, Probe => Probe, Mode => Mode);
   end Reflection_Probe_Set_Ambient_Mode;

   procedure Reflection_Probe_Set_Ambient_Color (Probe : Godot.RID; Color_Value : Godot.Color) is
   begin
      Reflection_Probe_Set_Ambient_Color (Singleton, Probe => Probe, Color_Value => Color_Value);
   end Reflection_Probe_Set_Ambient_Color;

   procedure Reflection_Probe_Set_Ambient_Energy (Probe : Godot.RID; Energy : Float) is
   begin
      Reflection_Probe_Set_Ambient_Energy (Singleton, Probe => Probe, Energy => Energy);
   end Reflection_Probe_Set_Ambient_Energy;

   procedure Reflection_Probe_Set_Max_Distance (Probe : Godot.RID; Distance : Float) is
   begin
      Reflection_Probe_Set_Max_Distance (Singleton, Probe => Probe, Distance => Distance);
   end Reflection_Probe_Set_Max_Distance;

   procedure Reflection_Probe_Set_Size (Probe : Godot.RID; Size : Godot.Vector3) is
   begin
      Reflection_Probe_Set_Size (Singleton, Probe => Probe, Size => Size);
   end Reflection_Probe_Set_Size;

   procedure Reflection_Probe_Set_Origin_Offset (Probe : Godot.RID; Offset : Godot.Vector3) is
   begin
      Reflection_Probe_Set_Origin_Offset (Singleton, Probe => Probe, Offset => Offset);
   end Reflection_Probe_Set_Origin_Offset;

   procedure Reflection_Probe_Set_As_Interior (Probe : Godot.RID; Enable : Boolean) is
   begin
      Reflection_Probe_Set_As_Interior (Singleton, Probe => Probe, Enable => Enable);
   end Reflection_Probe_Set_As_Interior;

   procedure Reflection_Probe_Set_Enable_Box_Projection (Probe : Godot.RID; Enable : Boolean) is
   begin
      Reflection_Probe_Set_Enable_Box_Projection (Singleton, Probe => Probe, Enable => Enable);
   end Reflection_Probe_Set_Enable_Box_Projection;

   procedure Reflection_Probe_Set_Enable_Shadows (Probe : Godot.RID; Enable : Boolean) is
   begin
      Reflection_Probe_Set_Enable_Shadows (Singleton, Probe => Probe, Enable => Enable);
   end Reflection_Probe_Set_Enable_Shadows;

   procedure Reflection_Probe_Set_Cull_Mask (Probe : Godot.RID; Layers : Interfaces.Unsigned_32) is
   begin
      Reflection_Probe_Set_Cull_Mask (Singleton, Probe => Probe, Layers => Layers);
   end Reflection_Probe_Set_Cull_Mask;

   procedure Reflection_Probe_Set_Reflection_Mask (Probe : Godot.RID; Layers : Interfaces.Unsigned_32) is
   begin
      Reflection_Probe_Set_Reflection_Mask (Singleton, Probe => Probe, Layers => Layers);
   end Reflection_Probe_Set_Reflection_Mask;

   procedure Reflection_Probe_Set_Resolution (Probe : Godot.RID; Resolution : Integer) is
   begin
      Reflection_Probe_Set_Resolution (Singleton, Probe => Probe, Resolution => Resolution);
   end Reflection_Probe_Set_Resolution;

   procedure Reflection_Probe_Set_Mesh_Lod_Threshold (Probe : Godot.RID; Pixels : Float) is
   begin
      Reflection_Probe_Set_Mesh_Lod_Threshold (Singleton, Probe => Probe, Pixels => Pixels);
   end Reflection_Probe_Set_Mesh_Lod_Threshold;

   function Decal_Create return Godot.RID is
   begin
      return Decal_Create (Singleton);
   end Decal_Create;

   procedure Decal_Set_Size (Decal : Godot.RID; Size : Godot.Vector3) is
   begin
      Decal_Set_Size (Singleton, Decal => Decal, Size => Size);
   end Decal_Set_Size;

   procedure Decal_Set_Texture
     (Decal      : Godot.RID;
      Type_Value : Godot.RenderingServer.DecalTexture;
      Texture    : Godot.RID) is
   begin
      Decal_Set_Texture (Singleton, Decal => Decal, Type_Value => Type_Value, Texture => Texture);
   end Decal_Set_Texture;

   procedure Decal_Set_Emission_Energy (Decal : Godot.RID; Energy : Float) is
   begin
      Decal_Set_Emission_Energy (Singleton, Decal => Decal, Energy => Energy);
   end Decal_Set_Emission_Energy;

   procedure Decal_Set_Albedo_Mix (Decal : Godot.RID; Albedo_Mix : Float) is
   begin
      Decal_Set_Albedo_Mix (Singleton, Decal => Decal, Albedo_Mix => Albedo_Mix);
   end Decal_Set_Albedo_Mix;

   procedure Decal_Set_Modulate (Decal : Godot.RID; Color_Value : Godot.Color) is
   begin
      Decal_Set_Modulate (Singleton, Decal => Decal, Color_Value => Color_Value);
   end Decal_Set_Modulate;

   procedure Decal_Set_Cull_Mask (Decal : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Decal_Set_Cull_Mask (Singleton, Decal => Decal, Mask => Mask);
   end Decal_Set_Cull_Mask;

   procedure Decal_Set_Distance_Fade
     (Decal       : Godot.RID;
      Enabled     : Boolean;
      Begin_Value : Float;
      Length      : Float) is
   begin
      Decal_Set_Distance_Fade (Singleton, Decal => Decal, Enabled => Enabled, Begin_Value => Begin_Value,
        Length => Length);
   end Decal_Set_Distance_Fade;

   procedure Decal_Set_Fade
     (Decal : Godot.RID;
      Above : Float;
      Below : Float) is
   begin
      Decal_Set_Fade (Singleton, Decal => Decal, Above => Above, Below => Below);
   end Decal_Set_Fade;

   procedure Decal_Set_Normal_Fade (Decal : Godot.RID; Fade : Float) is
   begin
      Decal_Set_Normal_Fade (Singleton, Decal => Decal, Fade => Fade);
   end Decal_Set_Normal_Fade;

   procedure Decals_Set_Filter (Filter : Godot.RenderingServer.DecalFilter) is
   begin
      Decals_Set_Filter (Singleton, Filter => Filter);
   end Decals_Set_Filter;

   procedure Gi_Set_Use_Half_Resolution (Half_Resolution : Boolean) is
   begin
      Gi_Set_Use_Half_Resolution (Singleton, Half_Resolution => Half_Resolution);
   end Gi_Set_Use_Half_Resolution;

   function Voxel_Gi_Create return Godot.RID is
   begin
      return Voxel_Gi_Create (Singleton);
   end Voxel_Gi_Create;

   procedure Voxel_Gi_Allocate_Data
     (Voxel_Gi       : Godot.RID;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3i;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array) is
   begin
      Voxel_Gi_Allocate_Data (Singleton, Voxel_Gi => Voxel_Gi, To_Cell_Xform => To_Cell_Xform,
        Aabb_Value => Aabb_Value, Octree_Size => Octree_Size, Octree_Cells => Octree_Cells, Data_Cells => Data_Cells,
        Distance_Field => Distance_Field, Level_Counts => Level_Counts);
   end Voxel_Gi_Allocate_Data;

   function Voxel_Gi_Get_Octree_Size (Voxel_Gi : Godot.RID) return Godot.Vector3i is
   begin
      return Voxel_Gi_Get_Octree_Size (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_Octree_Size;

   function Voxel_Gi_Get_Octree_Cells (Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
   begin
      return Voxel_Gi_Get_Octree_Cells (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_Octree_Cells;

   function Voxel_Gi_Get_Data_Cells (Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
   begin
      return Voxel_Gi_Get_Data_Cells (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_Data_Cells;

   function Voxel_Gi_Get_Distance_Field (Voxel_Gi : Godot.RID) return Godot.PackedByteArray is
   begin
      return Voxel_Gi_Get_Distance_Field (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_Distance_Field;

   function Voxel_Gi_Get_Level_Counts (Voxel_Gi : Godot.RID) return Godot.PackedInt32Array is
   begin
      return Voxel_Gi_Get_Level_Counts (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_Level_Counts;

   function Voxel_Gi_Get_To_Cell_Xform (Voxel_Gi : Godot.RID) return Godot.Transform3D is
   begin
      return Voxel_Gi_Get_To_Cell_Xform (Singleton, Voxel_Gi => Voxel_Gi);
   end Voxel_Gi_Get_To_Cell_Xform;

   procedure Voxel_Gi_Set_Dynamic_Range (Voxel_Gi : Godot.RID; Range_Value : Float) is
   begin
      Voxel_Gi_Set_Dynamic_Range (Singleton, Voxel_Gi => Voxel_Gi, Range_Value => Range_Value);
   end Voxel_Gi_Set_Dynamic_Range;

   procedure Voxel_Gi_Set_Propagation (Voxel_Gi : Godot.RID; Amount : Float) is
   begin
      Voxel_Gi_Set_Propagation (Singleton, Voxel_Gi => Voxel_Gi, Amount => Amount);
   end Voxel_Gi_Set_Propagation;

   procedure Voxel_Gi_Set_Energy (Voxel_Gi : Godot.RID; Energy : Float) is
   begin
      Voxel_Gi_Set_Energy (Singleton, Voxel_Gi => Voxel_Gi, Energy => Energy);
   end Voxel_Gi_Set_Energy;

   procedure Voxel_Gi_Set_Baked_Exposure_Normalization (Voxel_Gi : Godot.RID; Baked_Exposure : Float) is
   begin
      Voxel_Gi_Set_Baked_Exposure_Normalization (Singleton, Voxel_Gi => Voxel_Gi, Baked_Exposure => Baked_Exposure);
   end Voxel_Gi_Set_Baked_Exposure_Normalization;

   procedure Voxel_Gi_Set_Bias (Voxel_Gi : Godot.RID; Bias : Float) is
   begin
      Voxel_Gi_Set_Bias (Singleton, Voxel_Gi => Voxel_Gi, Bias => Bias);
   end Voxel_Gi_Set_Bias;

   procedure Voxel_Gi_Set_Normal_Bias (Voxel_Gi : Godot.RID; Bias : Float) is
   begin
      Voxel_Gi_Set_Normal_Bias (Singleton, Voxel_Gi => Voxel_Gi, Bias => Bias);
   end Voxel_Gi_Set_Normal_Bias;

   procedure Voxel_Gi_Set_Interior (Voxel_Gi : Godot.RID; Enable : Boolean) is
   begin
      Voxel_Gi_Set_Interior (Singleton, Voxel_Gi => Voxel_Gi, Enable => Enable);
   end Voxel_Gi_Set_Interior;

   procedure Voxel_Gi_Set_Use_Two_Bounces (Voxel_Gi : Godot.RID; Enable : Boolean) is
   begin
      Voxel_Gi_Set_Use_Two_Bounces (Singleton, Voxel_Gi => Voxel_Gi, Enable => Enable);
   end Voxel_Gi_Set_Use_Two_Bounces;

   procedure Voxel_Gi_Set_Quality (Quality : Godot.RenderingServer.VoxelGIQuality) is
   begin
      Voxel_Gi_Set_Quality (Singleton, Quality => Quality);
   end Voxel_Gi_Set_Quality;

   function Lightmap_Create return Godot.RID is
   begin
      return Lightmap_Create (Singleton);
   end Lightmap_Create;

   procedure Lightmap_Set_Textures
     (Lightmap : Godot.RID;
      Light    : Godot.RID;
      Uses_Sh  : Boolean) is
   begin
      Lightmap_Set_Textures (Singleton, Lightmap => Lightmap, Light => Light, Uses_Sh => Uses_Sh);
   end Lightmap_Set_Textures;

   procedure Lightmap_Set_Probe_Bounds (Lightmap : Godot.RID; Bounds : Godot.AABB) is
   begin
      Lightmap_Set_Probe_Bounds (Singleton, Lightmap => Lightmap, Bounds => Bounds);
   end Lightmap_Set_Probe_Bounds;

   procedure Lightmap_Set_Probe_Interior (Lightmap : Godot.RID; Interior : Boolean) is
   begin
      Lightmap_Set_Probe_Interior (Singleton, Lightmap => Lightmap, Interior => Interior);
   end Lightmap_Set_Probe_Interior;

   procedure Lightmap_Set_Probe_Capture_Data
     (Lightmap   : Godot.RID;
      Points     : Godot.PackedVector3Array;
      Point_Sh   : Godot.PackedColorArray;
      Tetrahedra : Godot.PackedInt32Array;
      Bsp_Tree   : Godot.PackedInt32Array) is
   begin
      Lightmap_Set_Probe_Capture_Data (Singleton, Lightmap => Lightmap, Points => Points, Point_Sh => Point_Sh,
        Tetrahedra => Tetrahedra, Bsp_Tree => Bsp_Tree);
   end Lightmap_Set_Probe_Capture_Data;

   function Lightmap_Get_Probe_Capture_Points (Lightmap : Godot.RID) return Godot.PackedVector3Array is
   begin
      return Lightmap_Get_Probe_Capture_Points (Singleton, Lightmap => Lightmap);
   end Lightmap_Get_Probe_Capture_Points;

   function Lightmap_Get_Probe_Capture_Sh (Lightmap : Godot.RID) return Godot.PackedColorArray is
   begin
      return Lightmap_Get_Probe_Capture_Sh (Singleton, Lightmap => Lightmap);
   end Lightmap_Get_Probe_Capture_Sh;

   function Lightmap_Get_Probe_Capture_Tetrahedra (Lightmap : Godot.RID) return Godot.PackedInt32Array is
   begin
      return Lightmap_Get_Probe_Capture_Tetrahedra (Singleton, Lightmap => Lightmap);
   end Lightmap_Get_Probe_Capture_Tetrahedra;

   function Lightmap_Get_Probe_Capture_Bsp_Tree (Lightmap : Godot.RID) return Godot.PackedInt32Array is
   begin
      return Lightmap_Get_Probe_Capture_Bsp_Tree (Singleton, Lightmap => Lightmap);
   end Lightmap_Get_Probe_Capture_Bsp_Tree;

   procedure Lightmap_Set_Baked_Exposure_Normalization (Lightmap : Godot.RID; Baked_Exposure : Float) is
   begin
      Lightmap_Set_Baked_Exposure_Normalization (Singleton, Lightmap => Lightmap, Baked_Exposure => Baked_Exposure);
   end Lightmap_Set_Baked_Exposure_Normalization;

   procedure Lightmap_Set_Probe_Capture_Update_Speed (Speed : Float) is
   begin
      Lightmap_Set_Probe_Capture_Update_Speed (Singleton, Speed => Speed);
   end Lightmap_Set_Probe_Capture_Update_Speed;

   function Particles_Create return Godot.RID is
   begin
      return Particles_Create (Singleton);
   end Particles_Create;

   procedure Particles_Set_Mode (Particles : Godot.RID; Mode : Godot.RenderingServer.ParticlesMode) is
   begin
      Particles_Set_Mode (Singleton, Particles => Particles, Mode => Mode);
   end Particles_Set_Mode;

   procedure Particles_Set_Emitting (Particles : Godot.RID; Emitting : Boolean) is
   begin
      Particles_Set_Emitting (Singleton, Particles => Particles, Emitting => Emitting);
   end Particles_Set_Emitting;

   function Particles_Get_Emitting (Particles : Godot.RID) return Boolean is
   begin
      return Particles_Get_Emitting (Singleton, Particles => Particles);
   end Particles_Get_Emitting;

   procedure Particles_Set_Amount (Particles : Godot.RID; Amount : Integer) is
   begin
      Particles_Set_Amount (Singleton, Particles => Particles, Amount => Amount);
   end Particles_Set_Amount;

   procedure Particles_Set_Amount_Ratio (Particles : Godot.RID; Ratio : Float) is
   begin
      Particles_Set_Amount_Ratio (Singleton, Particles => Particles, Ratio => Ratio);
   end Particles_Set_Amount_Ratio;

   procedure Particles_Set_Lifetime (Particles : Godot.RID; Lifetime : Long_Float) is
   begin
      Particles_Set_Lifetime (Singleton, Particles => Particles, Lifetime => Lifetime);
   end Particles_Set_Lifetime;

   procedure Particles_Set_One_Shot (Particles : Godot.RID; One_Shot : Boolean) is
   begin
      Particles_Set_One_Shot (Singleton, Particles => Particles, One_Shot => One_Shot);
   end Particles_Set_One_Shot;

   procedure Particles_Set_Pre_Process_Time (Particles : Godot.RID; Time : Long_Float) is
   begin
      Particles_Set_Pre_Process_Time (Singleton, Particles => Particles, Time => Time);
   end Particles_Set_Pre_Process_Time;

   procedure Particles_Request_Process_Time
     (Particles             : Godot.RID;
      Process_Time          : Float;
      Process_Time_Residual : Float := 0.0) is
   begin
      Particles_Request_Process_Time (Singleton, Particles => Particles, Process_Time => Process_Time,
        Process_Time_Residual => Process_Time_Residual);
   end Particles_Request_Process_Time;

   procedure Particles_Set_Explosiveness_Ratio (Particles : Godot.RID; Ratio : Float) is
   begin
      Particles_Set_Explosiveness_Ratio (Singleton, Particles => Particles, Ratio => Ratio);
   end Particles_Set_Explosiveness_Ratio;

   procedure Particles_Set_Randomness_Ratio (Particles : Godot.RID; Ratio : Float) is
   begin
      Particles_Set_Randomness_Ratio (Singleton, Particles => Particles, Ratio => Ratio);
   end Particles_Set_Randomness_Ratio;

   procedure Particles_Set_Interp_To_End (Particles : Godot.RID; Factor : Float) is
   begin
      Particles_Set_Interp_To_End (Singleton, Particles => Particles, Factor => Factor);
   end Particles_Set_Interp_To_End;

   procedure Particles_Set_Emitter_Velocity (Particles : Godot.RID; Velocity : Godot.Vector3) is
   begin
      Particles_Set_Emitter_Velocity (Singleton, Particles => Particles, Velocity => Velocity);
   end Particles_Set_Emitter_Velocity;

   procedure Particles_Set_Custom_Aabb (Particles : Godot.RID; Aabb_Value : Godot.AABB) is
   begin
      Particles_Set_Custom_Aabb (Singleton, Particles => Particles, Aabb_Value => Aabb_Value);
   end Particles_Set_Custom_Aabb;

   procedure Particles_Set_Speed_Scale (Particles : Godot.RID; Scale : Long_Float) is
   begin
      Particles_Set_Speed_Scale (Singleton, Particles => Particles, Scale => Scale);
   end Particles_Set_Speed_Scale;

   procedure Particles_Set_Use_Local_Coordinates (Particles : Godot.RID; Enable : Boolean) is
   begin
      Particles_Set_Use_Local_Coordinates (Singleton, Particles => Particles, Enable => Enable);
   end Particles_Set_Use_Local_Coordinates;

   procedure Particles_Set_Process_Material (Particles : Godot.RID; Material : Godot.RID) is
   begin
      Particles_Set_Process_Material (Singleton, Particles => Particles, Material => Material);
   end Particles_Set_Process_Material;

   procedure Particles_Set_Fixed_Fps (Particles : Godot.RID; Fps : Integer) is
   begin
      Particles_Set_Fixed_Fps (Singleton, Particles => Particles, Fps => Fps);
   end Particles_Set_Fixed_Fps;

   procedure Particles_Set_Interpolate (Particles : Godot.RID; Enable : Boolean) is
   begin
      Particles_Set_Interpolate (Singleton, Particles => Particles, Enable => Enable);
   end Particles_Set_Interpolate;

   procedure Particles_Set_Fractional_Delta (Particles : Godot.RID; Enable : Boolean) is
   begin
      Particles_Set_Fractional_Delta (Singleton, Particles => Particles, Enable => Enable);
   end Particles_Set_Fractional_Delta;

   procedure Particles_Set_Collision_Base_Size (Particles : Godot.RID; Size : Float) is
   begin
      Particles_Set_Collision_Base_Size (Singleton, Particles => Particles, Size => Size);
   end Particles_Set_Collision_Base_Size;

   procedure Particles_Set_Transform_Align
     (Particles : Godot.RID;
      Align     : Godot.RenderingServer.ParticlesTransformAlign) is
   begin
      Particles_Set_Transform_Align (Singleton, Particles => Particles, Align => Align);
   end Particles_Set_Transform_Align;

   procedure Particles_Set_Transform_Align_Channel_Filter
     (Particles      : Godot.RID;
      Channel_Filter : Godot.RenderingServer.ParticlesTransformAlignCustomSrc) is
   begin
      Particles_Set_Transform_Align_Channel_Filter (Singleton, Particles => Particles,
        Channel_Filter => Channel_Filter);
   end Particles_Set_Transform_Align_Channel_Filter;

   procedure Particles_Set_Transform_Align_Axis
     (Particles     : Godot.RID;
      Rotation_Axis : Godot.RenderingServer.ParticlesTransformAlignAxis) is
   begin
      Particles_Set_Transform_Align_Axis (Singleton, Particles => Particles, Rotation_Axis => Rotation_Axis);
   end Particles_Set_Transform_Align_Axis;

   procedure Particles_Set_Trails
     (Particles  : Godot.RID;
      Enable     : Boolean;
      Length_Sec : Float) is
   begin
      Particles_Set_Trails (Singleton, Particles => Particles, Enable => Enable, Length_Sec => Length_Sec);
   end Particles_Set_Trails;

   procedure Particles_Set_Trail_Bind_Poses (Particles : Godot.RID; Bind_Poses : Godot.GArray) is
   begin
      Particles_Set_Trail_Bind_Poses (Singleton, Particles => Particles, Bind_Poses => Bind_Poses);
   end Particles_Set_Trail_Bind_Poses;

   function Particles_Is_Inactive (Particles : Godot.RID) return Boolean is
   begin
      return Particles_Is_Inactive (Singleton, Particles => Particles);
   end Particles_Is_Inactive;

   procedure Particles_Request_Process (Particles : Godot.RID) is
   begin
      Particles_Request_Process (Singleton, Particles => Particles);
   end Particles_Request_Process;

   procedure Particles_Restart (Particles : Godot.RID) is
   begin
      Particles_Restart (Singleton, Particles => Particles);
   end Particles_Restart;

   procedure Particles_Set_Subemitter (Particles : Godot.RID; Subemitter_Particles : Godot.RID) is
   begin
      Particles_Set_Subemitter (Singleton, Particles => Particles, Subemitter_Particles => Subemitter_Particles);
   end Particles_Set_Subemitter;

   procedure Particles_Emit
     (Particles   : Godot.RID;
      Transform   : Godot.Transform3D;
      Velocity    : Godot.Vector3;
      Color_Value : Godot.Color;
      Custom      : Godot.Color;
      Emit_Flags  : Interfaces.Unsigned_32) is
   begin
      Particles_Emit (Singleton, Particles => Particles, Transform => Transform, Velocity => Velocity,
        Color_Value => Color_Value, Custom => Custom, Emit_Flags => Emit_Flags);
   end Particles_Emit;

   procedure Particles_Set_Draw_Order (Particles : Godot.RID; Order : Godot.RenderingServer.ParticlesDrawOrder) is
   begin
      Particles_Set_Draw_Order (Singleton, Particles => Particles, Order => Order);
   end Particles_Set_Draw_Order;

   procedure Particles_Set_Draw_Passes (Particles : Godot.RID; Count : Integer) is
   begin
      Particles_Set_Draw_Passes (Singleton, Particles => Particles, Count => Count);
   end Particles_Set_Draw_Passes;

   procedure Particles_Set_Draw_Pass_Mesh
     (Particles : Godot.RID;
      Pass      : Integer;
      Mesh      : Godot.RID) is
   begin
      Particles_Set_Draw_Pass_Mesh (Singleton, Particles => Particles, Pass => Pass, Mesh => Mesh);
   end Particles_Set_Draw_Pass_Mesh;

   function Particles_Get_Current_Aabb (Particles : Godot.RID) return Godot.AABB is
   begin
      return Particles_Get_Current_Aabb (Singleton, Particles => Particles);
   end Particles_Get_Current_Aabb;

   procedure Particles_Set_Emission_Transform (Particles : Godot.RID; Transform : Godot.Transform3D) is
   begin
      Particles_Set_Emission_Transform (Singleton, Particles => Particles, Transform => Transform);
   end Particles_Set_Emission_Transform;

   function Particles_Collision_Create return Godot.RID is
   begin
      return Particles_Collision_Create (Singleton);
   end Particles_Collision_Create;

   procedure Particles_Collision_Set_Collision_Type
     (Particles_Collision : Godot.RID;
      Type_Value          : Godot.RenderingServer.ParticlesCollisionType) is
   begin
      Particles_Collision_Set_Collision_Type (Singleton, Particles_Collision => Particles_Collision,
        Type_Value => Type_Value);
   end Particles_Collision_Set_Collision_Type;

   procedure Particles_Collision_Set_Cull_Mask (Particles_Collision : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Particles_Collision_Set_Cull_Mask (Singleton, Particles_Collision => Particles_Collision, Mask => Mask);
   end Particles_Collision_Set_Cull_Mask;

   procedure Particles_Collision_Set_Sphere_Radius (Particles_Collision : Godot.RID; Radius : Float) is
   begin
      Particles_Collision_Set_Sphere_Radius (Singleton, Particles_Collision => Particles_Collision, Radius => Radius);
   end Particles_Collision_Set_Sphere_Radius;

   procedure Particles_Collision_Set_Box_Extents (Particles_Collision : Godot.RID; Extents : Godot.Vector3) is
   begin
      Particles_Collision_Set_Box_Extents (Singleton, Particles_Collision => Particles_Collision, Extents => Extents);
   end Particles_Collision_Set_Box_Extents;

   procedure Particles_Collision_Set_Attractor_Strength (Particles_Collision : Godot.RID; Strength : Float) is
   begin
      Particles_Collision_Set_Attractor_Strength (Singleton, Particles_Collision => Particles_Collision,
        Strength => Strength);
   end Particles_Collision_Set_Attractor_Strength;

   procedure Particles_Collision_Set_Attractor_Directionality (Particles_Collision : Godot.RID; Amount : Float) is
   begin
      Particles_Collision_Set_Attractor_Directionality (Singleton, Particles_Collision => Particles_Collision,
        Amount => Amount);
   end Particles_Collision_Set_Attractor_Directionality;

   procedure Particles_Collision_Set_Attractor_Attenuation (Particles_Collision : Godot.RID; Curve : Float) is
   begin
      Particles_Collision_Set_Attractor_Attenuation (Singleton, Particles_Collision => Particles_Collision,
        Curve => Curve);
   end Particles_Collision_Set_Attractor_Attenuation;

   procedure Particles_Collision_Set_Field_Texture (Particles_Collision : Godot.RID; Texture : Godot.RID) is
   begin
      Particles_Collision_Set_Field_Texture (Singleton, Particles_Collision => Particles_Collision, Texture => Texture);
   end Particles_Collision_Set_Field_Texture;

   procedure Particles_Collision_Height_Field_Update (Particles_Collision : Godot.RID) is
   begin
      Particles_Collision_Height_Field_Update (Singleton, Particles_Collision => Particles_Collision);
   end Particles_Collision_Height_Field_Update;

   procedure Particles_Collision_Set_Height_Field_Resolution
     (Particles_Collision : Godot.RID;
      Resolution          : Godot.RenderingServer.ParticlesCollisionHeightfieldResolution) is
   begin
      Particles_Collision_Set_Height_Field_Resolution (Singleton, Particles_Collision => Particles_Collision,
        Resolution => Resolution);
   end Particles_Collision_Set_Height_Field_Resolution;

   procedure Particles_Collision_Set_Height_Field_Mask
     (Particles_Collision : Godot.RID;
      Mask                : Interfaces.Unsigned_32) is
   begin
      Particles_Collision_Set_Height_Field_Mask (Singleton, Particles_Collision => Particles_Collision, Mask => Mask);
   end Particles_Collision_Set_Height_Field_Mask;

   function Fog_Volume_Create return Godot.RID is
   begin
      return Fog_Volume_Create (Singleton);
   end Fog_Volume_Create;

   procedure Fog_Volume_Set_Shape (Fog_Volume : Godot.RID; Shape : Godot.RenderingServer.FogVolumeShape) is
   begin
      Fog_Volume_Set_Shape (Singleton, Fog_Volume => Fog_Volume, Shape => Shape);
   end Fog_Volume_Set_Shape;

   procedure Fog_Volume_Set_Size (Fog_Volume : Godot.RID; Size : Godot.Vector3) is
   begin
      Fog_Volume_Set_Size (Singleton, Fog_Volume => Fog_Volume, Size => Size);
   end Fog_Volume_Set_Size;

   procedure Fog_Volume_Set_Material (Fog_Volume : Godot.RID; Material : Godot.RID) is
   begin
      Fog_Volume_Set_Material (Singleton, Fog_Volume => Fog_Volume, Material => Material);
   end Fog_Volume_Set_Material;

   function Visibility_Notifier_Create return Godot.RID is
   begin
      return Visibility_Notifier_Create (Singleton);
   end Visibility_Notifier_Create;

   procedure Visibility_Notifier_Set_Aabb (Notifier : Godot.RID; Aabb_Value : Godot.AABB) is
   begin
      Visibility_Notifier_Set_Aabb (Singleton, Notifier => Notifier, Aabb_Value => Aabb_Value);
   end Visibility_Notifier_Set_Aabb;

   procedure Visibility_Notifier_Set_Callbacks
     (Notifier       : Godot.RID;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable) is
   begin
      Visibility_Notifier_Set_Callbacks (Singleton, Notifier => Notifier, Enter_Callable => Enter_Callable,
        Exit_Callable => Exit_Callable);
   end Visibility_Notifier_Set_Callbacks;

   function Occluder_Create return Godot.RID is
   begin
      return Occluder_Create (Singleton);
   end Occluder_Create;

   procedure Occluder_Set_Mesh
     (Occluder : Godot.RID;
      Vertices : Godot.PackedVector3Array;
      Indices  : Godot.PackedInt32Array) is
   begin
      Occluder_Set_Mesh (Singleton, Occluder => Occluder, Vertices => Vertices, Indices => Indices);
   end Occluder_Set_Mesh;

   function Camera_Create return Godot.RID is
   begin
      return Camera_Create (Singleton);
   end Camera_Create;

   procedure Camera_Set_Perspective
     (Camera       : Godot.RID;
      Fovy_Degrees : Float;
      Z_Near       : Float;
      Z_Far        : Float) is
   begin
      Camera_Set_Perspective (Singleton, Camera => Camera, Fovy_Degrees => Fovy_Degrees, Z_Near => Z_Near,
        Z_Far => Z_Far);
   end Camera_Set_Perspective;

   procedure Camera_Set_Orthogonal
     (Camera : Godot.RID;
      Size   : Float;
      Z_Near : Float;
      Z_Far  : Float) is
   begin
      Camera_Set_Orthogonal (Singleton, Camera => Camera, Size => Size, Z_Near => Z_Near, Z_Far => Z_Far);
   end Camera_Set_Orthogonal;

   procedure Camera_Set_Frustum
     (Camera : Godot.RID;
      Size   : Float;
      Offset : Godot.Vector2;
      Z_Near : Float;
      Z_Far  : Float) is
   begin
      Camera_Set_Frustum (Singleton, Camera => Camera, Size => Size, Offset => Offset, Z_Near => Z_Near,
        Z_Far => Z_Far);
   end Camera_Set_Frustum;

   procedure Camera_Set_Xr_Projections
     (Camera      : Godot.RID;
      Projections : Godot.GArray;
      Offsets     : Godot.GArray := Godot.Empty) is
   begin
      Camera_Set_Xr_Projections (Singleton, Camera => Camera, Projections => Projections, Offsets => Offsets);
   end Camera_Set_Xr_Projections;

   procedure Camera_Set_Transform (Camera : Godot.RID; Transform : Godot.Transform3D) is
   begin
      Camera_Set_Transform (Singleton, Camera => Camera, Transform => Transform);
   end Camera_Set_Transform;

   procedure Camera_Set_Cull_Mask (Camera : Godot.RID; Layers : Interfaces.Unsigned_32) is
   begin
      Camera_Set_Cull_Mask (Singleton, Camera => Camera, Layers => Layers);
   end Camera_Set_Cull_Mask;

   procedure Camera_Set_Environment (Camera : Godot.RID; Env : Godot.RID) is
   begin
      Camera_Set_Environment (Singleton, Camera => Camera, Env => Env);
   end Camera_Set_Environment;

   procedure Camera_Set_Camera_Attributes (Camera : Godot.RID; Effects : Godot.RID) is
   begin
      Camera_Set_Camera_Attributes (Singleton, Camera => Camera, Effects => Effects);
   end Camera_Set_Camera_Attributes;

   procedure Camera_Set_Compositor (Camera : Godot.RID; Compositor : Godot.RID) is
   begin
      Camera_Set_Compositor (Singleton, Camera => Camera, Compositor => Compositor);
   end Camera_Set_Compositor;

   procedure Camera_Set_Use_Vertical_Aspect (Camera : Godot.RID; Enable : Boolean) is
   begin
      Camera_Set_Use_Vertical_Aspect (Singleton, Camera => Camera, Enable => Enable);
   end Camera_Set_Use_Vertical_Aspect;

   function Viewport_Create return Godot.RID is
   begin
      return Viewport_Create (Singleton);
   end Viewport_Create;

   procedure Viewport_Set_Use_Xr (Viewport : Godot.RID; Use_Xr : Boolean) is
   begin
      Viewport_Set_Use_Xr (Singleton, Viewport => Viewport, Use_Xr => Use_Xr);
   end Viewport_Set_Use_Xr;

   procedure Viewport_Set_Size
     (Viewport   : Godot.RID;
      Width      : Integer;
      Height     : Integer;
      View_Count : Integer := 1) is
   begin
      Viewport_Set_Size (Singleton, Viewport => Viewport, Width => Width, Height => Height, View_Count => View_Count);
   end Viewport_Set_Size;

   procedure Viewport_Set_Active (Viewport : Godot.RID; Active : Boolean) is
   begin
      Viewport_Set_Active (Singleton, Viewport => Viewport, Active => Active);
   end Viewport_Set_Active;

   procedure Viewport_Set_Parent_Viewport (Viewport : Godot.RID; Parent_Viewport : Godot.RID) is
   begin
      Viewport_Set_Parent_Viewport (Singleton, Viewport => Viewport, Parent_Viewport => Parent_Viewport);
   end Viewport_Set_Parent_Viewport;

   procedure Viewport_Attach_To_Screen
     (Viewport : Godot.RID;
      Rect     : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Screen   : Integer := 0) is
   begin
      Viewport_Attach_To_Screen (Singleton, Viewport => Viewport, Rect => Rect, Screen => Screen);
   end Viewport_Attach_To_Screen;

   procedure Viewport_Set_Render_Direct_To_Screen (Viewport : Godot.RID; Enabled : Boolean) is
   begin
      Viewport_Set_Render_Direct_To_Screen (Singleton, Viewport => Viewport, Enabled => Enabled);
   end Viewport_Set_Render_Direct_To_Screen;

   procedure Viewport_Set_Canvas_Cull_Mask (Viewport : Godot.RID; Canvas_Cull_Mask : Interfaces.Unsigned_32) is
   begin
      Viewport_Set_Canvas_Cull_Mask (Singleton, Viewport => Viewport, Canvas_Cull_Mask => Canvas_Cull_Mask);
   end Viewport_Set_Canvas_Cull_Mask;

   procedure Viewport_Set_Scaling_3d_Mode
     (Viewport        : Godot.RID;
      Scaling_3d_Mode : Godot.RenderingServer.ViewportScaling3DMode) is
   begin
      Viewport_Set_Scaling_3d_Mode (Singleton, Viewport => Viewport, Scaling_3d_Mode => Scaling_3d_Mode);
   end Viewport_Set_Scaling_3d_Mode;

   procedure Viewport_Set_Scaling_3d_Scale (Viewport : Godot.RID; Scale : Float) is
   begin
      Viewport_Set_Scaling_3d_Scale (Singleton, Viewport => Viewport, Scale => Scale);
   end Viewport_Set_Scaling_3d_Scale;

   procedure Viewport_Set_Fsr_Sharpness (Viewport : Godot.RID; Sharpness : Float) is
   begin
      Viewport_Set_Fsr_Sharpness (Singleton, Viewport => Viewport, Sharpness => Sharpness);
   end Viewport_Set_Fsr_Sharpness;

   procedure Viewport_Set_Texture_Mipmap_Bias (Viewport : Godot.RID; Mipmap_Bias : Float) is
   begin
      Viewport_Set_Texture_Mipmap_Bias (Singleton, Viewport => Viewport, Mipmap_Bias => Mipmap_Bias);
   end Viewport_Set_Texture_Mipmap_Bias;

   procedure Viewport_Set_Anisotropic_Filtering_Level
     (Viewport                    : Godot.RID;
      Anisotropic_Filtering_Level : Godot.RenderingServer.ViewportAnisotropicFiltering) is
   begin
      Viewport_Set_Anisotropic_Filtering_Level (Singleton, Viewport => Viewport,
        Anisotropic_Filtering_Level => Anisotropic_Filtering_Level);
   end Viewport_Set_Anisotropic_Filtering_Level;

   procedure Viewport_Set_Update_Mode (Viewport : Godot.RID; Update_Mode : Godot.RenderingServer.ViewportUpdateMode) is
   begin
      Viewport_Set_Update_Mode (Singleton, Viewport => Viewport, Update_Mode => Update_Mode);
   end Viewport_Set_Update_Mode;

   function Viewport_Get_Update_Mode (Viewport : Godot.RID) return Godot.RenderingServer.ViewportUpdateMode is
   begin
      return Viewport_Get_Update_Mode (Singleton, Viewport => Viewport);
   end Viewport_Get_Update_Mode;

   procedure Viewport_Set_Clear_Mode (Viewport : Godot.RID; Clear_Mode : Godot.RenderingServer.ViewportClearMode) is
   begin
      Viewport_Set_Clear_Mode (Singleton, Viewport => Viewport, Clear_Mode => Clear_Mode);
   end Viewport_Set_Clear_Mode;

   function Viewport_Get_Render_Target (Viewport : Godot.RID) return Godot.RID is
   begin
      return Viewport_Get_Render_Target (Singleton, Viewport => Viewport);
   end Viewport_Get_Render_Target;

   function Viewport_Get_Texture (Viewport : Godot.RID) return Godot.RID is
   begin
      return Viewport_Get_Texture (Singleton, Viewport => Viewport);
   end Viewport_Get_Texture;

   procedure Viewport_Set_Disable_3d (Viewport : Godot.RID; Disable : Boolean) is
   begin
      Viewport_Set_Disable_3d (Singleton, Viewport => Viewport, Disable => Disable);
   end Viewport_Set_Disable_3d;

   procedure Viewport_Set_Disable_2d (Viewport : Godot.RID; Disable : Boolean) is
   begin
      Viewport_Set_Disable_2d (Singleton, Viewport => Viewport, Disable => Disable);
   end Viewport_Set_Disable_2d;

   procedure Viewport_Set_Environment_Mode
     (Viewport : Godot.RID;
      Mode     : Godot.RenderingServer.ViewportEnvironmentMode) is
   begin
      Viewport_Set_Environment_Mode (Singleton, Viewport => Viewport, Mode => Mode);
   end Viewport_Set_Environment_Mode;

   procedure Viewport_Attach_Camera (Viewport : Godot.RID; Camera : Godot.RID) is
   begin
      Viewport_Attach_Camera (Singleton, Viewport => Viewport, Camera => Camera);
   end Viewport_Attach_Camera;

   procedure Viewport_Set_Scenario (Viewport : Godot.RID; Scenario : Godot.RID) is
   begin
      Viewport_Set_Scenario (Singleton, Viewport => Viewport, Scenario => Scenario);
   end Viewport_Set_Scenario;

   procedure Viewport_Attach_Canvas (Viewport : Godot.RID; Canvas : Godot.RID) is
   begin
      Viewport_Attach_Canvas (Singleton, Viewport => Viewport, Canvas => Canvas);
   end Viewport_Attach_Canvas;

   procedure Viewport_Remove_Canvas (Viewport : Godot.RID; Canvas : Godot.RID) is
   begin
      Viewport_Remove_Canvas (Singleton, Viewport => Viewport, Canvas => Canvas);
   end Viewport_Remove_Canvas;

   procedure Viewport_Set_Snap_2d_Transforms_To_Pixel (Viewport : Godot.RID; Enabled : Boolean) is
   begin
      Viewport_Set_Snap_2d_Transforms_To_Pixel (Singleton, Viewport => Viewport, Enabled => Enabled);
   end Viewport_Set_Snap_2d_Transforms_To_Pixel;

   procedure Viewport_Set_Snap_2d_Vertices_To_Pixel (Viewport : Godot.RID; Enabled : Boolean) is
   begin
      Viewport_Set_Snap_2d_Vertices_To_Pixel (Singleton, Viewport => Viewport, Enabled => Enabled);
   end Viewport_Set_Snap_2d_Vertices_To_Pixel;

   procedure Viewport_Set_Default_Canvas_Item_Texture_Filter
     (Viewport : Godot.RID;
      Filter   : Godot.RenderingServer.CanvasItemTextureFilter) is
   begin
      Viewport_Set_Default_Canvas_Item_Texture_Filter (Singleton, Viewport => Viewport, Filter => Filter);
   end Viewport_Set_Default_Canvas_Item_Texture_Filter;

   procedure Viewport_Set_Default_Canvas_Item_Texture_Repeat
     (Viewport : Godot.RID;
      Repeat   : Godot.RenderingServer.CanvasItemTextureRepeat) is
   begin
      Viewport_Set_Default_Canvas_Item_Texture_Repeat (Singleton, Viewport => Viewport, Repeat => Repeat);
   end Viewport_Set_Default_Canvas_Item_Texture_Repeat;

   procedure Viewport_Set_Canvas_Transform
     (Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Offset   : Godot.Transform2D) is
   begin
      Viewport_Set_Canvas_Transform (Singleton, Viewport => Viewport, Canvas => Canvas, Offset => Offset);
   end Viewport_Set_Canvas_Transform;

   procedure Viewport_Set_Canvas_Stacking
     (Viewport : Godot.RID;
      Canvas   : Godot.RID;
      Layer    : Integer;
      Sublayer : Integer) is
   begin
      Viewport_Set_Canvas_Stacking (Singleton, Viewport => Viewport, Canvas => Canvas, Layer => Layer,
        Sublayer => Sublayer);
   end Viewport_Set_Canvas_Stacking;

   procedure Viewport_Set_Transparent_Background (Viewport : Godot.RID; Enabled : Boolean) is
   begin
      Viewport_Set_Transparent_Background (Singleton, Viewport => Viewport, Enabled => Enabled);
   end Viewport_Set_Transparent_Background;

   procedure Viewport_Set_Global_Canvas_Transform (Viewport : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Viewport_Set_Global_Canvas_Transform (Singleton, Viewport => Viewport, Transform => Transform);
   end Viewport_Set_Global_Canvas_Transform;

   procedure Viewport_Set_Sdf_Oversize_And_Scale
     (Viewport : Godot.RID;
      Oversize : Godot.RenderingServer.ViewportSDFOversize;
      Scale    : Godot.RenderingServer.ViewportSDFScale) is
   begin
      Viewport_Set_Sdf_Oversize_And_Scale (Singleton, Viewport => Viewport, Oversize => Oversize, Scale => Scale);
   end Viewport_Set_Sdf_Oversize_And_Scale;

   procedure Viewport_Set_Positional_Shadow_Atlas_Size
     (Viewport    : Godot.RID;
      Size        : Integer;
      Use_16_Bits : Boolean := False) is
   begin
      Viewport_Set_Positional_Shadow_Atlas_Size (Singleton, Viewport => Viewport, Size => Size,
        Use_16_Bits => Use_16_Bits);
   end Viewport_Set_Positional_Shadow_Atlas_Size;

   procedure Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision
     (Viewport    : Godot.RID;
      Quadrant    : Integer;
      Subdivision : Integer) is
   begin
      Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision (Singleton, Viewport => Viewport, Quadrant => Quadrant,
        Subdivision => Subdivision);
   end Viewport_Set_Positional_Shadow_Atlas_Quadrant_Subdivision;

   procedure Viewport_Set_Msaa_3d (Viewport : Godot.RID; Msaa : Godot.RenderingServer.ViewportMSAA) is
   begin
      Viewport_Set_Msaa_3d (Singleton, Viewport => Viewport, Msaa => Msaa);
   end Viewport_Set_Msaa_3d;

   procedure Viewport_Set_Msaa_2d (Viewport : Godot.RID; Msaa : Godot.RenderingServer.ViewportMSAA) is
   begin
      Viewport_Set_Msaa_2d (Singleton, Viewport => Viewport, Msaa => Msaa);
   end Viewport_Set_Msaa_2d;

   procedure Viewport_Set_Use_Hdr_2d (Viewport : Godot.RID; Enabled : Boolean) is
   begin
      Viewport_Set_Use_Hdr_2d (Singleton, Viewport => Viewport, Enabled => Enabled);
   end Viewport_Set_Use_Hdr_2d;

   procedure Viewport_Set_Screen_Space_Aa (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportScreenSpaceAA) is
   begin
      Viewport_Set_Screen_Space_Aa (Singleton, Viewport => Viewport, Mode => Mode);
   end Viewport_Set_Screen_Space_Aa;

   procedure Viewport_Set_Use_Taa (Viewport : Godot.RID; Enable : Boolean) is
   begin
      Viewport_Set_Use_Taa (Singleton, Viewport => Viewport, Enable => Enable);
   end Viewport_Set_Use_Taa;

   procedure Viewport_Set_Use_Debanding (Viewport : Godot.RID; Enable : Boolean) is
   begin
      Viewport_Set_Use_Debanding (Singleton, Viewport => Viewport, Enable => Enable);
   end Viewport_Set_Use_Debanding;

   procedure Viewport_Set_Use_Occlusion_Culling (Viewport : Godot.RID; Enable : Boolean) is
   begin
      Viewport_Set_Use_Occlusion_Culling (Singleton, Viewport => Viewport, Enable => Enable);
   end Viewport_Set_Use_Occlusion_Culling;

   procedure Viewport_Set_Occlusion_Rays_Per_Thread (Rays_Per_Thread : Integer) is
   begin
      Viewport_Set_Occlusion_Rays_Per_Thread (Singleton, Rays_Per_Thread => Rays_Per_Thread);
   end Viewport_Set_Occlusion_Rays_Per_Thread;

   procedure Viewport_Set_Occlusion_Culling_Build_Quality
     (Quality : Godot.RenderingServer.ViewportOcclusionCullingBuildQuality) is
   begin
      Viewport_Set_Occlusion_Culling_Build_Quality (Singleton, Quality => Quality);
   end Viewport_Set_Occlusion_Culling_Build_Quality;

   function Viewport_Get_Render_Info
     (Viewport   : Godot.RID;
      Type_Value : Godot.RenderingServer.ViewportRenderInfoType;
      Info       : Godot.RenderingServer.ViewportRenderInfo) return Integer is
   begin
      return Viewport_Get_Render_Info (Singleton, Viewport => Viewport, Type_Value => Type_Value, Info => Info);
   end Viewport_Get_Render_Info;

   procedure Viewport_Set_Debug_Draw (Viewport : Godot.RID; Draw : Godot.RenderingServer.ViewportDebugDraw) is
   begin
      Viewport_Set_Debug_Draw (Singleton, Viewport => Viewport, Draw => Draw);
   end Viewport_Set_Debug_Draw;

   procedure Viewport_Set_Measure_Render_Time (Viewport : Godot.RID; Enable : Boolean) is
   begin
      Viewport_Set_Measure_Render_Time (Singleton, Viewport => Viewport, Enable => Enable);
   end Viewport_Set_Measure_Render_Time;

   function Viewport_Get_Measured_Render_Time_Cpu (Viewport : Godot.RID) return Long_Float is
   begin
      return Viewport_Get_Measured_Render_Time_Cpu (Singleton, Viewport => Viewport);
   end Viewport_Get_Measured_Render_Time_Cpu;

   function Viewport_Get_Measured_Render_Time_Gpu (Viewport : Godot.RID) return Long_Float is
   begin
      return Viewport_Get_Measured_Render_Time_Gpu (Singleton, Viewport => Viewport);
   end Viewport_Get_Measured_Render_Time_Gpu;

   procedure Viewport_Set_Vrs_Mode (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportVRSMode) is
   begin
      Viewport_Set_Vrs_Mode (Singleton, Viewport => Viewport, Mode => Mode);
   end Viewport_Set_Vrs_Mode;

   procedure Viewport_Set_Vrs_Update_Mode (Viewport : Godot.RID; Mode : Godot.RenderingServer.ViewportVRSUpdateMode) is
   begin
      Viewport_Set_Vrs_Update_Mode (Singleton, Viewport => Viewport, Mode => Mode);
   end Viewport_Set_Vrs_Update_Mode;

   procedure Viewport_Set_Vrs_Texture (Viewport : Godot.RID; Texture : Godot.RID) is
   begin
      Viewport_Set_Vrs_Texture (Singleton, Viewport => Viewport, Texture => Texture);
   end Viewport_Set_Vrs_Texture;

   function Sky_Create return Godot.RID is
   begin
      return Sky_Create (Singleton);
   end Sky_Create;

   procedure Sky_Set_Radiance_Size (Sky : Godot.RID; Radiance_Size : Integer) is
   begin
      Sky_Set_Radiance_Size (Singleton, Sky => Sky, Radiance_Size => Radiance_Size);
   end Sky_Set_Radiance_Size;

   procedure Sky_Set_Mode (Sky : Godot.RID; Mode : Godot.RenderingServer.SkyMode) is
   begin
      Sky_Set_Mode (Singleton, Sky => Sky, Mode => Mode);
   end Sky_Set_Mode;

   procedure Sky_Set_Material (Sky : Godot.RID; Material : Godot.RID) is
   begin
      Sky_Set_Material (Singleton, Sky => Sky, Material => Material);
   end Sky_Set_Material;

   function Sky_Bake_Panorama
     (Sky             : Godot.RID;
      Energy          : Float;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class is
   begin
      return Sky_Bake_Panorama (Singleton, Sky => Sky, Energy => Energy, Bake_Irradiance => Bake_Irradiance,
        Size => Size);
   end Sky_Bake_Panorama;

   function Compositor_Effect_Create return Godot.RID is
   begin
      return Compositor_Effect_Create (Singleton);
   end Compositor_Effect_Create;

   procedure Compositor_Effect_Set_Enabled (Effect : Godot.RID; Enabled : Boolean) is
   begin
      Compositor_Effect_Set_Enabled (Singleton, Effect => Effect, Enabled => Enabled);
   end Compositor_Effect_Set_Enabled;

   procedure Compositor_Effect_Set_Callback
     (Effect        : Godot.RID;
      Callback_Type : Godot.RenderingServer.CompositorEffectCallbackType;
      Callback      : Godot.Callable) is
   begin
      Compositor_Effect_Set_Callback (Singleton, Effect => Effect, Callback_Type => Callback_Type,
        Callback => Callback);
   end Compositor_Effect_Set_Callback;

   procedure Compositor_Effect_Set_Flag
     (Effect : Godot.RID;
      Flag   : Godot.RenderingServer.CompositorEffectFlags;
      Set    : Boolean) is
   begin
      Compositor_Effect_Set_Flag (Singleton, Effect => Effect, Flag => Flag, Set => Set);
   end Compositor_Effect_Set_Flag;

   function Compositor_Create return Godot.RID is
   begin
      return Compositor_Create (Singleton);
   end Compositor_Create;

   procedure Compositor_Set_Compositor_Effects (Compositor : Godot.RID; Effects : Godot.GArray) is
   begin
      Compositor_Set_Compositor_Effects (Singleton, Compositor => Compositor, Effects => Effects);
   end Compositor_Set_Compositor_Effects;

   function Environment_Create return Godot.RID is
   begin
      return Environment_Create (Singleton);
   end Environment_Create;

   procedure Environment_Set_Background (Env : Godot.RID; Bg : Godot.RenderingServer.EnvironmentBG) is
   begin
      Environment_Set_Background (Singleton, Env => Env, Bg => Bg);
   end Environment_Set_Background;

   procedure Environment_Set_Camera_Id (Env : Godot.RID; Id : Integer) is
   begin
      Environment_Set_Camera_Id (Singleton, Env => Env, Id => Id);
   end Environment_Set_Camera_Id;

   procedure Environment_Set_Sky (Env : Godot.RID; Sky : Godot.RID) is
   begin
      Environment_Set_Sky (Singleton, Env => Env, Sky => Sky);
   end Environment_Set_Sky;

   procedure Environment_Set_Sky_Custom_Fov (Env : Godot.RID; Scale : Float) is
   begin
      Environment_Set_Sky_Custom_Fov (Singleton, Env => Env, Scale => Scale);
   end Environment_Set_Sky_Custom_Fov;

   procedure Environment_Set_Sky_Orientation (Env : Godot.RID; Orientation : Godot.Basis) is
   begin
      Environment_Set_Sky_Orientation (Singleton, Env => Env, Orientation => Orientation);
   end Environment_Set_Sky_Orientation;

   procedure Environment_Set_Bg_Color (Env : Godot.RID; Color_Value : Godot.Color) is
   begin
      Environment_Set_Bg_Color (Singleton, Env => Env, Color_Value => Color_Value);
   end Environment_Set_Bg_Color;

   procedure Environment_Set_Bg_Energy
     (Env            : Godot.RID;
      Multiplier     : Float;
      Exposure_Value : Float) is
   begin
      Environment_Set_Bg_Energy (Singleton, Env => Env, Multiplier => Multiplier, Exposure_Value => Exposure_Value);
   end Environment_Set_Bg_Energy;

   procedure Environment_Set_Canvas_Max_Layer (Env : Godot.RID; Max_Layer : Integer) is
   begin
      Environment_Set_Canvas_Max_Layer (Singleton, Env => Env, Max_Layer => Max_Layer);
   end Environment_Set_Canvas_Max_Layer;

   procedure Environment_Set_Ambient_Light
     (Env               : Godot.RID;
      Color_Value       : Godot.Color;
      Ambient           : Godot.RenderingServer.EnvironmentAmbientSource := Godot.RenderingServer.ENV_AMBIENT_SOURCE_BG;
      Energy            : Float := 1.0;
      Sky_Contribution  : Float := 0.0;
      Reflection_Source : Godot.RenderingServer.EnvironmentReflectionSource :=
        Godot.RenderingServer.ENV_REFLECTION_SOURCE_BG) is
   begin
      Environment_Set_Ambient_Light (Singleton, Env => Env, Color_Value => Color_Value, Ambient => Ambient,
        Energy => Energy, Sky_Contribution => Sky_Contribution, Reflection_Source => Reflection_Source);
   end Environment_Set_Ambient_Light;

   procedure Environment_Set_Glow
     (Env                 : Godot.RID;
      Enable              : Boolean;
      Levels              : Godot.PackedFloat32Array;
      Intensity           : Float;
      Strength            : Float;
      Mix                 : Float;
      Bloom_Threshold     : Float;
      Blend_Mode          : Godot.RenderingServer.EnvironmentGlowBlendMode;
      Hdr_Bleed_Threshold : Float;
      Hdr_Bleed_Scale     : Float;
      Hdr_Luminance_Cap   : Float;
      Glow_Map_Strength   : Float;
      Glow_Map            : Godot.RID) is
   begin
      Environment_Set_Glow (Singleton, Env => Env, Enable => Enable, Levels => Levels, Intensity => Intensity,
        Strength => Strength, Mix => Mix, Bloom_Threshold => Bloom_Threshold, Blend_Mode => Blend_Mode,
        Hdr_Bleed_Threshold => Hdr_Bleed_Threshold, Hdr_Bleed_Scale => Hdr_Bleed_Scale,
        Hdr_Luminance_Cap => Hdr_Luminance_Cap, Glow_Map_Strength => Glow_Map_Strength, Glow_Map => Glow_Map);
   end Environment_Set_Glow;

   procedure Environment_Set_Tonemap
     (Env         : Godot.RID;
      Tone_Mapper : Godot.RenderingServer.EnvironmentToneMapper;
      Exposure    : Float;
      White       : Float) is
   begin
      Environment_Set_Tonemap (Singleton, Env => Env, Tone_Mapper => Tone_Mapper, Exposure => Exposure, White => White);
   end Environment_Set_Tonemap;

   procedure Environment_Set_Tonemap_Agx_Contrast (Env : Godot.RID; Agx_Contrast : Float) is
   begin
      Environment_Set_Tonemap_Agx_Contrast (Singleton, Env => Env, Agx_Contrast => Agx_Contrast);
   end Environment_Set_Tonemap_Agx_Contrast;

   procedure Environment_Set_Adjustment
     (Env                     : Godot.RID;
      Enable                  : Boolean;
      Brightness              : Float;
      Contrast                : Float;
      Saturation              : Float;
      Use_1d_Color_Correction : Boolean;
      Color_Correction        : Godot.RID) is
   begin
      Environment_Set_Adjustment (Singleton, Env => Env, Enable => Enable, Brightness => Brightness,
        Contrast => Contrast, Saturation => Saturation, Use_1d_Color_Correction => Use_1d_Color_Correction,
        Color_Correction => Color_Correction);
   end Environment_Set_Adjustment;

   procedure Environment_Set_Ssr
     (Env             : Godot.RID;
      Enable          : Boolean;
      Max_Steps       : Integer;
      Fade_In         : Float;
      Fade_Out        : Float;
      Depth_Tolerance : Float) is
   begin
      Environment_Set_Ssr (Singleton, Env => Env, Enable => Enable, Max_Steps => Max_Steps, Fade_In => Fade_In,
        Fade_Out => Fade_Out, Depth_Tolerance => Depth_Tolerance);
   end Environment_Set_Ssr;

   procedure Environment_Set_Ssao
     (Env               : Godot.RID;
      Enable            : Boolean;
      Radius            : Float;
      Intensity         : Float;
      Power             : Float;
      Detail            : Float;
      Horizon           : Float;
      Sharpness         : Float;
      Light_Affect      : Float;
      Ao_Channel_Affect : Float) is
   begin
      Environment_Set_Ssao (Singleton, Env => Env, Enable => Enable, Radius => Radius, Intensity => Intensity,
        Power => Power, Detail => Detail, Horizon => Horizon, Sharpness => Sharpness, Light_Affect => Light_Affect,
        Ao_Channel_Affect => Ao_Channel_Affect);
   end Environment_Set_Ssao;

   procedure Environment_Set_Fog
     (Env                : Godot.RID;
      Enable             : Boolean;
      Light_Color        : Godot.Color;
      Light_Energy       : Float;
      Sun_Scatter        : Float;
      Density            : Float;
      Height             : Float;
      Height_Density     : Float;
      Aerial_Perspective : Float;
      Sky_Affect         : Float;
      Fog_Mode           : Godot.RenderingServer.EnvironmentFogMode :=
        Godot.RenderingServer.ENV_FOG_MODE_EXPONENTIAL) is
   begin
      Environment_Set_Fog (Singleton, Env => Env, Enable => Enable, Light_Color => Light_Color,
        Light_Energy => Light_Energy, Sun_Scatter => Sun_Scatter, Density => Density, Height => Height,
        Height_Density => Height_Density, Aerial_Perspective => Aerial_Perspective, Sky_Affect => Sky_Affect,
        Fog_Mode => Fog_Mode);
   end Environment_Set_Fog;

   procedure Environment_Set_Fog_Depth
     (Env         : Godot.RID;
      Curve       : Float;
      Begin_Value : Float;
      End_Value   : Float) is
   begin
      Environment_Set_Fog_Depth (Singleton, Env => Env, Curve => Curve, Begin_Value => Begin_Value,
        End_Value => End_Value);
   end Environment_Set_Fog_Depth;

   procedure Environment_Set_Sdfgi
     (Env             : Godot.RID;
      Enable          : Boolean;
      Cascades        : Integer;
      Min_Cell_Size   : Float;
      Y_Scale         : Godot.RenderingServer.EnvironmentSDFGIYScale;
      Use_Occlusion   : Boolean;
      Bounce_Feedback : Float;
      Read_Sky        : Boolean;
      Energy          : Float;
      Normal_Bias     : Float;
      Probe_Bias      : Float) is
   begin
      Environment_Set_Sdfgi (Singleton, Env => Env, Enable => Enable, Cascades => Cascades,
        Min_Cell_Size => Min_Cell_Size, Y_Scale => Y_Scale, Use_Occlusion => Use_Occlusion,
        Bounce_Feedback => Bounce_Feedback, Read_Sky => Read_Sky, Energy => Energy, Normal_Bias => Normal_Bias,
        Probe_Bias => Probe_Bias);
   end Environment_Set_Sdfgi;

   procedure Environment_Set_Volumetric_Fog
     (Env                          : Godot.RID;
      Enable                       : Boolean;
      Density                      : Float;
      Albedo                       : Godot.Color;
      Emission                     : Godot.Color;
      Emission_Energy              : Float;
      Anisotropy                   : Float;
      Length                       : Float;
      Detail_Spread                : Float;
      Gi_Inject                    : Float;
      Temporal_Reprojection        : Boolean;
      Temporal_Reprojection_Amount : Float;
      Ambient_Inject               : Float;
      Sky_Affect                   : Float) is
   begin
      Environment_Set_Volumetric_Fog (Singleton, Env => Env, Enable => Enable, Density => Density, Albedo => Albedo,
        Emission => Emission, Emission_Energy => Emission_Energy, Anisotropy => Anisotropy, Length => Length,
        Detail_Spread => Detail_Spread, Gi_Inject => Gi_Inject, Temporal_Reprojection => Temporal_Reprojection,
        Temporal_Reprojection_Amount => Temporal_Reprojection_Amount, Ambient_Inject => Ambient_Inject,
        Sky_Affect => Sky_Affect);
   end Environment_Set_Volumetric_Fog;

   procedure Environment_Glow_Set_Use_Bicubic_Upscale (Enable : Boolean) is
   begin
      Environment_Glow_Set_Use_Bicubic_Upscale (Singleton, Enable => Enable);
   end Environment_Glow_Set_Use_Bicubic_Upscale;

   procedure Environment_Set_Ssr_Half_Size (Half_Size : Boolean) is
   begin
      Environment_Set_Ssr_Half_Size (Singleton, Half_Size => Half_Size);
   end Environment_Set_Ssr_Half_Size;

   procedure Environment_Set_Ssr_Roughness_Quality (Quality : Godot.RenderingServer.EnvironmentSSRRoughnessQuality) is
   begin
      Environment_Set_Ssr_Roughness_Quality (Singleton, Quality => Quality);
   end Environment_Set_Ssr_Roughness_Quality;

   procedure Environment_Set_Ssao_Quality
     (Quality         : Godot.RenderingServer.EnvironmentSSAOQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float) is
   begin
      Environment_Set_Ssao_Quality (Singleton, Quality => Quality, Half_Size => Half_Size,
        Adaptive_Target => Adaptive_Target, Blur_Passes => Blur_Passes, Fadeout_From => Fadeout_From,
        Fadeout_To => Fadeout_To);
   end Environment_Set_Ssao_Quality;

   procedure Environment_Set_Ssil_Quality
     (Quality         : Godot.RenderingServer.EnvironmentSSILQuality;
      Half_Size       : Boolean;
      Adaptive_Target : Float;
      Blur_Passes     : Integer;
      Fadeout_From    : Float;
      Fadeout_To      : Float) is
   begin
      Environment_Set_Ssil_Quality (Singleton, Quality => Quality, Half_Size => Half_Size,
        Adaptive_Target => Adaptive_Target, Blur_Passes => Blur_Passes, Fadeout_From => Fadeout_From,
        Fadeout_To => Fadeout_To);
   end Environment_Set_Ssil_Quality;

   procedure Environment_Set_Sdfgi_Ray_Count (Ray_Count : Godot.RenderingServer.EnvironmentSDFGIRayCount) is
   begin
      Environment_Set_Sdfgi_Ray_Count (Singleton, Ray_Count => Ray_Count);
   end Environment_Set_Sdfgi_Ray_Count;

   procedure Environment_Set_Sdfgi_Frames_To_Converge
     (Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToConverge) is
   begin
      Environment_Set_Sdfgi_Frames_To_Converge (Singleton, Frames => Frames);
   end Environment_Set_Sdfgi_Frames_To_Converge;

   procedure Environment_Set_Sdfgi_Frames_To_Update_Light
     (Frames : Godot.RenderingServer.EnvironmentSDFGIFramesToUpdateLight) is
   begin
      Environment_Set_Sdfgi_Frames_To_Update_Light (Singleton, Frames => Frames);
   end Environment_Set_Sdfgi_Frames_To_Update_Light;

   procedure Environment_Set_Volumetric_Fog_Volume_Size (Size : Integer; Depth : Integer) is
   begin
      Environment_Set_Volumetric_Fog_Volume_Size (Singleton, Size => Size, Depth => Depth);
   end Environment_Set_Volumetric_Fog_Volume_Size;

   procedure Environment_Set_Volumetric_Fog_Filter_Active (Active : Boolean) is
   begin
      Environment_Set_Volumetric_Fog_Filter_Active (Singleton, Active => Active);
   end Environment_Set_Volumetric_Fog_Filter_Active;

   function Environment_Bake_Panorama
     (Environment     : Godot.RID;
      Bake_Irradiance : Boolean;
      Size            : Godot.Vector2i) return Godot.Image.Image'Class is
   begin
      return Environment_Bake_Panorama (Singleton, Environment => Environment, Bake_Irradiance => Bake_Irradiance,
        Size => Size);
   end Environment_Bake_Panorama;

   procedure Screen_Space_Roughness_Limiter_Set_Active
     (Enable : Boolean;
      Amount : Float;
      Limit  : Float) is
   begin
      Screen_Space_Roughness_Limiter_Set_Active (Singleton, Enable => Enable, Amount => Amount, Limit => Limit);
   end Screen_Space_Roughness_Limiter_Set_Active;

   procedure Sub_Surface_Scattering_Set_Quality (Quality : Godot.RenderingServer.SubSurfaceScatteringQuality) is
   begin
      Sub_Surface_Scattering_Set_Quality (Singleton, Quality => Quality);
   end Sub_Surface_Scattering_Set_Quality;

   procedure Sub_Surface_Scattering_Set_Scale (Scale : Float; Depth_Scale : Float) is
   begin
      Sub_Surface_Scattering_Set_Scale (Singleton, Scale => Scale, Depth_Scale => Depth_Scale);
   end Sub_Surface_Scattering_Set_Scale;

   function Camera_Attributes_Create return Godot.RID is
   begin
      return Camera_Attributes_Create (Singleton);
   end Camera_Attributes_Create;

   procedure Camera_Attributes_Set_Dof_Blur_Quality
     (Quality    : Godot.RenderingServer.DOFBlurQuality;
      Use_Jitter : Boolean) is
   begin
      Camera_Attributes_Set_Dof_Blur_Quality (Singleton, Quality => Quality, Use_Jitter => Use_Jitter);
   end Camera_Attributes_Set_Dof_Blur_Quality;

   procedure Camera_Attributes_Set_Dof_Blur_Bokeh_Shape (Shape : Godot.RenderingServer.DOFBokehShape) is
   begin
      Camera_Attributes_Set_Dof_Blur_Bokeh_Shape (Singleton, Shape => Shape);
   end Camera_Attributes_Set_Dof_Blur_Bokeh_Shape;

   procedure Camera_Attributes_Set_Dof_Blur
     (Camera_Attributes : Godot.RID;
      Far_Enable        : Boolean;
      Far_Distance      : Float;
      Far_Transition    : Float;
      Near_Enable       : Boolean;
      Near_Distance     : Float;
      Near_Transition   : Float;
      Amount            : Float) is
   begin
      Camera_Attributes_Set_Dof_Blur (Singleton, Camera_Attributes => Camera_Attributes, Far_Enable => Far_Enable,
        Far_Distance => Far_Distance, Far_Transition => Far_Transition, Near_Enable => Near_Enable,
        Near_Distance => Near_Distance, Near_Transition => Near_Transition, Amount => Amount);
   end Camera_Attributes_Set_Dof_Blur;

   procedure Camera_Attributes_Set_Exposure
     (Camera_Attributes : Godot.RID;
      Multiplier        : Float;
      Normalization     : Float) is
   begin
      Camera_Attributes_Set_Exposure (Singleton, Camera_Attributes => Camera_Attributes, Multiplier => Multiplier,
        Normalization => Normalization);
   end Camera_Attributes_Set_Exposure;

   procedure Camera_Attributes_Set_Auto_Exposure
     (Camera_Attributes : Godot.RID;
      Enable            : Boolean;
      Min_Sensitivity   : Float;
      Max_Sensitivity   : Float;
      Speed             : Float;
      Scale             : Float) is
   begin
      Camera_Attributes_Set_Auto_Exposure (Singleton, Camera_Attributes => Camera_Attributes, Enable => Enable,
        Min_Sensitivity => Min_Sensitivity, Max_Sensitivity => Max_Sensitivity, Speed => Speed, Scale => Scale);
   end Camera_Attributes_Set_Auto_Exposure;

   function Scenario_Create return Godot.RID is
   begin
      return Scenario_Create (Singleton);
   end Scenario_Create;

   procedure Scenario_Set_Environment (Scenario : Godot.RID; Environment : Godot.RID) is
   begin
      Scenario_Set_Environment (Singleton, Scenario => Scenario, Environment => Environment);
   end Scenario_Set_Environment;

   procedure Scenario_Set_Fallback_Environment (Scenario : Godot.RID; Environment : Godot.RID) is
   begin
      Scenario_Set_Fallback_Environment (Singleton, Scenario => Scenario, Environment => Environment);
   end Scenario_Set_Fallback_Environment;

   procedure Scenario_Set_Camera_Attributes (Scenario : Godot.RID; Effects : Godot.RID) is
   begin
      Scenario_Set_Camera_Attributes (Singleton, Scenario => Scenario, Effects => Effects);
   end Scenario_Set_Camera_Attributes;

   procedure Scenario_Set_Compositor (Scenario : Godot.RID; Compositor : Godot.RID) is
   begin
      Scenario_Set_Compositor (Singleton, Scenario => Scenario, Compositor => Compositor);
   end Scenario_Set_Compositor;

   function Instance_Create_2 (Base : Godot.RID; Scenario : Godot.RID) return Godot.RID is
   begin
      return Instance_Create_2 (Singleton, Base => Base, Scenario => Scenario);
   end Instance_Create_2;

   function Instance_Create return Godot.RID is
   begin
      return Instance_Create (Singleton);
   end Instance_Create;

   procedure Instance_Set_Base (Instance : Godot.RID; Base : Godot.RID) is
   begin
      Instance_Set_Base (Singleton, Instance => Instance, Base => Base);
   end Instance_Set_Base;

   procedure Instance_Set_Scenario (Instance : Godot.RID; Scenario : Godot.RID) is
   begin
      Instance_Set_Scenario (Singleton, Instance => Instance, Scenario => Scenario);
   end Instance_Set_Scenario;

   procedure Instance_Set_Layer_Mask (Instance : Godot.RID; Mask : Interfaces.Unsigned_32) is
   begin
      Instance_Set_Layer_Mask (Singleton, Instance => Instance, Mask => Mask);
   end Instance_Set_Layer_Mask;

   procedure Instance_Set_Pivot_Data
     (Instance        : Godot.RID;
      Sorting_Offset  : Float;
      Use_Aabb_Center : Boolean) is
   begin
      Instance_Set_Pivot_Data (Singleton, Instance => Instance, Sorting_Offset => Sorting_Offset,
        Use_Aabb_Center => Use_Aabb_Center);
   end Instance_Set_Pivot_Data;

   procedure Instance_Set_Transform (Instance : Godot.RID; Transform : Godot.Transform3D) is
   begin
      Instance_Set_Transform (Singleton, Instance => Instance, Transform => Transform);
   end Instance_Set_Transform;

   procedure Instance_Attach_Object_Instance_Id (Instance : Godot.RID; Id : Interfaces.Unsigned_64) is
   begin
      Instance_Attach_Object_Instance_Id (Singleton, Instance => Instance, Id => Id);
   end Instance_Attach_Object_Instance_Id;

   procedure Instance_Set_Blend_Shape_Weight
     (Instance : Godot.RID;
      Shape    : Integer;
      Weight   : Float) is
   begin
      Instance_Set_Blend_Shape_Weight (Singleton, Instance => Instance, Shape => Shape, Weight => Weight);
   end Instance_Set_Blend_Shape_Weight;

   procedure Instance_Set_Surface_Override_Material
     (Instance : Godot.RID;
      Surface  : Integer;
      Material : Godot.RID) is
   begin
      Instance_Set_Surface_Override_Material (Singleton, Instance => Instance, Surface => Surface,
        Material => Material);
   end Instance_Set_Surface_Override_Material;

   procedure Instance_Set_Visible (Instance : Godot.RID; Visible : Boolean) is
   begin
      Instance_Set_Visible (Singleton, Instance => Instance, Visible => Visible);
   end Instance_Set_Visible;

   procedure Instance_Geometry_Set_Transparency (Instance : Godot.RID; Transparency : Float) is
   begin
      Instance_Geometry_Set_Transparency (Singleton, Instance => Instance, Transparency => Transparency);
   end Instance_Geometry_Set_Transparency;

   procedure Instance_Teleport (Instance : Godot.RID) is
   begin
      Instance_Teleport (Singleton, Instance => Instance);
   end Instance_Teleport;

   procedure Instance_Set_Custom_Aabb (Instance : Godot.RID; Aabb_Value : Godot.AABB) is
   begin
      Instance_Set_Custom_Aabb (Singleton, Instance => Instance, Aabb_Value => Aabb_Value);
   end Instance_Set_Custom_Aabb;

   procedure Instance_Attach_Skeleton (Instance : Godot.RID; Skeleton : Godot.RID) is
   begin
      Instance_Attach_Skeleton (Singleton, Instance => Instance, Skeleton => Skeleton);
   end Instance_Attach_Skeleton;

   procedure Instance_Set_Extra_Visibility_Margin (Instance : Godot.RID; Margin : Float) is
   begin
      Instance_Set_Extra_Visibility_Margin (Singleton, Instance => Instance, Margin => Margin);
   end Instance_Set_Extra_Visibility_Margin;

   procedure Instance_Set_Visibility_Parent (Instance : Godot.RID; Parent : Godot.RID) is
   begin
      Instance_Set_Visibility_Parent (Singleton, Instance => Instance, Parent => Parent);
   end Instance_Set_Visibility_Parent;

   procedure Instance_Set_Ignore_Culling (Instance : Godot.RID; Enabled : Boolean) is
   begin
      Instance_Set_Ignore_Culling (Singleton, Instance => Instance, Enabled => Enabled);
   end Instance_Set_Ignore_Culling;

   procedure Instance_Geometry_Set_Flag
     (Instance : Godot.RID;
      Flag     : Godot.RenderingServer.InstanceFlags;
      Enabled  : Boolean) is
   begin
      Instance_Geometry_Set_Flag (Singleton, Instance => Instance, Flag => Flag, Enabled => Enabled);
   end Instance_Geometry_Set_Flag;

   procedure Instance_Geometry_Set_Cast_Shadows_Setting
     (Instance               : Godot.RID;
      Shadow_Casting_Setting : Godot.RenderingServer.ShadowCastingSetting) is
   begin
      Instance_Geometry_Set_Cast_Shadows_Setting (Singleton, Instance => Instance,
        Shadow_Casting_Setting => Shadow_Casting_Setting);
   end Instance_Geometry_Set_Cast_Shadows_Setting;

   procedure Instance_Geometry_Set_Material_Override (Instance : Godot.RID; Material : Godot.RID) is
   begin
      Instance_Geometry_Set_Material_Override (Singleton, Instance => Instance, Material => Material);
   end Instance_Geometry_Set_Material_Override;

   procedure Instance_Geometry_Set_Material_Overlay (Instance : Godot.RID; Material : Godot.RID) is
   begin
      Instance_Geometry_Set_Material_Overlay (Singleton, Instance => Instance, Material => Material);
   end Instance_Geometry_Set_Material_Overlay;

   procedure Instance_Geometry_Set_Visibility_Range
     (Instance   : Godot.RID;
      Min        : Float;
      Max        : Float;
      Min_Margin : Float;
      Max_Margin : Float;
      Fade_Mode  : Godot.RenderingServer.VisibilityRangeFadeMode) is
   begin
      Instance_Geometry_Set_Visibility_Range (Singleton, Instance => Instance, Min => Min, Max => Max,
        Min_Margin => Min_Margin, Max_Margin => Max_Margin, Fade_Mode => Fade_Mode);
   end Instance_Geometry_Set_Visibility_Range;

   procedure Instance_Geometry_Set_Lightmap
     (Instance          : Godot.RID;
      Lightmap          : Godot.RID;
      Lightmap_Uv_Scale : Godot.Rect2;
      Lightmap_Slice    : Integer) is
   begin
      Instance_Geometry_Set_Lightmap (Singleton, Instance => Instance, Lightmap => Lightmap,
        Lightmap_Uv_Scale => Lightmap_Uv_Scale, Lightmap_Slice => Lightmap_Slice);
   end Instance_Geometry_Set_Lightmap;

   procedure Instance_Geometry_Set_Lod_Bias (Instance : Godot.RID; Lod_Bias : Float) is
   begin
      Instance_Geometry_Set_Lod_Bias (Singleton, Instance => Instance, Lod_Bias => Lod_Bias);
   end Instance_Geometry_Set_Lod_Bias;

   procedure Instance_Geometry_Set_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
   begin
      Instance_Geometry_Set_Shader_Parameter (Singleton, Instance => Instance, Parameter => Parameter, Value => Value);
   end Instance_Geometry_Set_Shader_Parameter;

   function Instance_Geometry_Get_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
   begin
      return Instance_Geometry_Get_Shader_Parameter (Singleton, Instance => Instance, Parameter => Parameter);
   end Instance_Geometry_Get_Shader_Parameter;

   function Instance_Geometry_Get_Shader_Parameter_Default_Value
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
   begin
      return Instance_Geometry_Get_Shader_Parameter_Default_Value (Singleton, Instance => Instance,
        Parameter => Parameter);
   end Instance_Geometry_Get_Shader_Parameter_Default_Value;

   function Instance_Geometry_Get_Shader_Parameter_List (Instance : Godot.RID) return Godot.GArray is
   begin
      return Instance_Geometry_Get_Shader_Parameter_List (Singleton, Instance => Instance);
   end Instance_Geometry_Get_Shader_Parameter_List;

   function Instances_Cull_Aabb
     (Aabb_Value : Godot.AABB;
      Scenario   : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
   begin
      return Instances_Cull_Aabb (Singleton, Aabb_Value => Aabb_Value, Scenario => Scenario);
   end Instances_Cull_Aabb;

   function Instances_Cull_Ray
     (From     : Godot.Vector3;
      To       : Godot.Vector3;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
   begin
      return Instances_Cull_Ray (Singleton, From => From, To => To, Scenario => Scenario);
   end Instances_Cull_Ray;

   function Instances_Cull_Convex
     (Convex   : Godot.GArray;
      Scenario : Godot.RID := Godot.Empty) return Godot.PackedInt64Array is
   begin
      return Instances_Cull_Convex (Singleton, Convex => Convex, Scenario => Scenario);
   end Instances_Cull_Convex;

   function Bake_Render_Uv_2
     (Base               : Godot.RID;
      Material_Overrides : Godot.GArray;
      Image_Size         : Godot.Vector2i) return Godot.GArray is
   begin
      return Bake_Render_Uv_2 (Singleton, Base => Base, Material_Overrides => Material_Overrides,
        Image_Size => Image_Size);
   end Bake_Render_Uv_2;

   function Canvas_Create return Godot.RID is
   begin
      return Canvas_Create (Singleton);
   end Canvas_Create;

   procedure Canvas_Set_Item_Mirroring
     (Canvas    : Godot.RID;
      Item      : Godot.RID;
      Mirroring : Godot.Vector2) is
   begin
      Canvas_Set_Item_Mirroring (Singleton, Canvas => Canvas, Item => Item, Mirroring => Mirroring);
   end Canvas_Set_Item_Mirroring;

   procedure Canvas_Set_Item_Repeat
     (Item         : Godot.RID;
      Repeat_Size  : Godot.Vector2;
      Repeat_Times : Integer) is
   begin
      Canvas_Set_Item_Repeat (Singleton, Item => Item, Repeat_Size => Repeat_Size, Repeat_Times => Repeat_Times);
   end Canvas_Set_Item_Repeat;

   procedure Canvas_Set_Modulate (Canvas : Godot.RID; Color_Value : Godot.Color) is
   begin
      Canvas_Set_Modulate (Singleton, Canvas => Canvas, Color_Value => Color_Value);
   end Canvas_Set_Modulate;

   procedure Canvas_Set_Disable_Scale (Disable : Boolean) is
   begin
      Canvas_Set_Disable_Scale (Singleton, Disable => Disable);
   end Canvas_Set_Disable_Scale;

   function Canvas_Texture_Create return Godot.RID is
   begin
      return Canvas_Texture_Create (Singleton);
   end Canvas_Texture_Create;

   procedure Canvas_Texture_Set_Channel
     (Canvas_Texture : Godot.RID;
      Channel        : Godot.RenderingServer.CanvasTextureChannel;
      Texture        : Godot.RID) is
   begin
      Canvas_Texture_Set_Channel (Singleton, Canvas_Texture => Canvas_Texture, Channel => Channel, Texture => Texture);
   end Canvas_Texture_Set_Channel;

   procedure Canvas_Texture_Set_Shading_Parameters
     (Canvas_Texture : Godot.RID;
      Base_Color     : Godot.Color;
      Shininess      : Float) is
   begin
      Canvas_Texture_Set_Shading_Parameters (Singleton, Canvas_Texture => Canvas_Texture, Base_Color => Base_Color,
        Shininess => Shininess);
   end Canvas_Texture_Set_Shading_Parameters;

   procedure Canvas_Texture_Set_Texture_Filter
     (Canvas_Texture : Godot.RID;
      Filter         : Godot.RenderingServer.CanvasItemTextureFilter) is
   begin
      Canvas_Texture_Set_Texture_Filter (Singleton, Canvas_Texture => Canvas_Texture, Filter => Filter);
   end Canvas_Texture_Set_Texture_Filter;

   procedure Canvas_Texture_Set_Texture_Repeat
     (Canvas_Texture : Godot.RID;
      Repeat         : Godot.RenderingServer.CanvasItemTextureRepeat) is
   begin
      Canvas_Texture_Set_Texture_Repeat (Singleton, Canvas_Texture => Canvas_Texture, Repeat => Repeat);
   end Canvas_Texture_Set_Texture_Repeat;

   function Canvas_Item_Create return Godot.RID is
   begin
      return Canvas_Item_Create (Singleton);
   end Canvas_Item_Create;

   procedure Canvas_Item_Set_Parent (Item : Godot.RID; Parent : Godot.RID) is
   begin
      Canvas_Item_Set_Parent (Singleton, Item => Item, Parent => Parent);
   end Canvas_Item_Set_Parent;

   procedure Canvas_Item_Set_Default_Texture_Filter
     (Item   : Godot.RID;
      Filter : Godot.RenderingServer.CanvasItemTextureFilter) is
   begin
      Canvas_Item_Set_Default_Texture_Filter (Singleton, Item => Item, Filter => Filter);
   end Canvas_Item_Set_Default_Texture_Filter;

   procedure Canvas_Item_Set_Default_Texture_Repeat
     (Item   : Godot.RID;
      Repeat : Godot.RenderingServer.CanvasItemTextureRepeat) is
   begin
      Canvas_Item_Set_Default_Texture_Repeat (Singleton, Item => Item, Repeat => Repeat);
   end Canvas_Item_Set_Default_Texture_Repeat;

   procedure Canvas_Item_Set_Visible (Item : Godot.RID; Visible : Boolean) is
   begin
      Canvas_Item_Set_Visible (Singleton, Item => Item, Visible => Visible);
   end Canvas_Item_Set_Visible;

   procedure Canvas_Item_Set_Light_Mask (Item : Godot.RID; Mask : Integer) is
   begin
      Canvas_Item_Set_Light_Mask (Singleton, Item => Item, Mask => Mask);
   end Canvas_Item_Set_Light_Mask;

   procedure Canvas_Item_Set_Visibility_Layer (Item : Godot.RID; Visibility_Layer : Interfaces.Unsigned_32) is
   begin
      Canvas_Item_Set_Visibility_Layer (Singleton, Item => Item, Visibility_Layer => Visibility_Layer);
   end Canvas_Item_Set_Visibility_Layer;

   procedure Canvas_Item_Set_Transform (Item : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Item_Set_Transform (Singleton, Item => Item, Transform => Transform);
   end Canvas_Item_Set_Transform;

   procedure Canvas_Item_Set_Clip (Item : Godot.RID; Clip : Boolean) is
   begin
      Canvas_Item_Set_Clip (Singleton, Item => Item, Clip => Clip);
   end Canvas_Item_Set_Clip;

   procedure Canvas_Item_Set_Distance_Field_Mode (Item : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Item_Set_Distance_Field_Mode (Singleton, Item => Item, Enabled => Enabled);
   end Canvas_Item_Set_Distance_Field_Mode;

   procedure Canvas_Item_Set_Custom_Rect
     (Item            : Godot.RID;
      Use_Custom_Rect : Boolean;
      Rect            : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0))) is
   begin
      Canvas_Item_Set_Custom_Rect (Singleton, Item => Item, Use_Custom_Rect => Use_Custom_Rect, Rect => Rect);
   end Canvas_Item_Set_Custom_Rect;

   procedure Canvas_Item_Set_Modulate (Item : Godot.RID; Color_Value : Godot.Color) is
   begin
      Canvas_Item_Set_Modulate (Singleton, Item => Item, Color_Value => Color_Value);
   end Canvas_Item_Set_Modulate;

   procedure Canvas_Item_Set_Self_Modulate (Item : Godot.RID; Color_Value : Godot.Color) is
   begin
      Canvas_Item_Set_Self_Modulate (Singleton, Item => Item, Color_Value => Color_Value);
   end Canvas_Item_Set_Self_Modulate;

   procedure Canvas_Item_Set_Draw_Behind_Parent (Item : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Item_Set_Draw_Behind_Parent (Singleton, Item => Item, Enabled => Enabled);
   end Canvas_Item_Set_Draw_Behind_Parent;

   procedure Canvas_Item_Set_Interpolated (Item : Godot.RID; Interpolated : Boolean) is
   begin
      Canvas_Item_Set_Interpolated (Singleton, Item => Item, Interpolated => Interpolated);
   end Canvas_Item_Set_Interpolated;

   procedure Canvas_Item_Reset_Physics_Interpolation (Item : Godot.RID) is
   begin
      Canvas_Item_Reset_Physics_Interpolation (Singleton, Item => Item);
   end Canvas_Item_Reset_Physics_Interpolation;

   procedure Canvas_Item_Transform_Physics_Interpolation (Item : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Item_Transform_Physics_Interpolation (Singleton, Item => Item, Transform => Transform);
   end Canvas_Item_Transform_Physics_Interpolation;

   procedure Canvas_Item_Add_Line
     (Item        : Godot.RID;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Line (Singleton, Item => Item, From => From, To => To, Color_Value => Color_Value,
        Width => Width, Antialiased => Antialiased);
   end Canvas_Item_Add_Line;

   procedure Canvas_Item_Add_Polyline
     (Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Polyline (Singleton, Item => Item, Points => Points, Colors => Colors, Width => Width,
        Antialiased => Antialiased);
   end Canvas_Item_Add_Polyline;

   procedure Canvas_Item_Add_Multiline
     (Item        : Godot.RID;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Multiline (Singleton, Item => Item, Points => Points, Colors => Colors, Width => Width,
        Antialiased => Antialiased);
   end Canvas_Item_Add_Multiline;

   procedure Canvas_Item_Add_Rect
     (Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Rect (Singleton, Item => Item, Rect => Rect, Color_Value => Color_Value,
        Antialiased => Antialiased);
   end Canvas_Item_Add_Rect;

   procedure Canvas_Item_Add_Circle
     (Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Circle (Singleton, Item => Item, Pos => Pos, Radius => Radius, Color_Value => Color_Value,
        Antialiased => Antialiased);
   end Canvas_Item_Add_Circle;

   procedure Canvas_Item_Add_Ellipse
     (Item        : Godot.RID;
      Pos         : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Antialiased : Boolean := False) is
   begin
      Canvas_Item_Add_Ellipse (Singleton, Item => Item, Pos => Pos, Major => Major, Minor => Minor,
        Color_Value => Color_Value, Antialiased => Antialiased);
   end Canvas_Item_Add_Ellipse;

   procedure Canvas_Item_Add_Texture_Rect
     (Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Tile      : Boolean := False;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False) is
   begin
      Canvas_Item_Add_Texture_Rect (Singleton, Item => Item, Rect => Rect, Texture => Texture, Tile => Tile,
        Modulate => Modulate, Transpose => Transpose);
   end Canvas_Item_Add_Texture_Rect;

   procedure Canvas_Item_Add_Msdf_Texture_Rect_Region
     (Item         : Godot.RID;
      Rect         : Godot.Rect2;
      Texture      : Godot.RID;
      Src_Rect     : Godot.Rect2;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size : Integer := 0;
      Px_Range     : Float := 1.0;
      Scale        : Float := 1.0) is
   begin
      Canvas_Item_Add_Msdf_Texture_Rect_Region (Singleton, Item => Item, Rect => Rect, Texture => Texture,
        Src_Rect => Src_Rect, Modulate => Modulate, Outline_Size => Outline_Size, Px_Range => Px_Range, Scale => Scale);
   end Canvas_Item_Add_Msdf_Texture_Rect_Region;

   procedure Canvas_Item_Add_Lcd_Texture_Rect_Region
     (Item     : Godot.RID;
      Rect     : Godot.Rect2;
      Texture  : Godot.RID;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color) is
   begin
      Canvas_Item_Add_Lcd_Texture_Rect_Region (Singleton, Item => Item, Rect => Rect, Texture => Texture,
        Src_Rect => Src_Rect, Modulate => Modulate);
   end Canvas_Item_Add_Lcd_Texture_Rect_Region;

   procedure Canvas_Item_Add_Texture_Rect_Region
     (Item      : Godot.RID;
      Rect      : Godot.Rect2;
      Texture   : Godot.RID;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True) is
   begin
      Canvas_Item_Add_Texture_Rect_Region (Singleton, Item => Item, Rect => Rect, Texture => Texture,
        Src_Rect => Src_Rect, Modulate => Modulate, Transpose => Transpose, Clip_Uv => Clip_Uv);
   end Canvas_Item_Add_Texture_Rect_Region;

   procedure Canvas_Item_Add_Nine_Patch
     (Item        : Godot.RID;
      Rect        : Godot.Rect2;
      Source      : Godot.Rect2;
      Texture     : Godot.RID;
      Topleft     : Godot.Vector2;
      Bottomright : Godot.Vector2;
      X_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Y_Axis_Mode : Godot.RenderingServer.NinePatchAxisMode := Godot.RenderingServer.NINE_PATCH_STRETCH;
      Draw_Center : Boolean := True;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
   begin
      Canvas_Item_Add_Nine_Patch (Singleton, Item => Item, Rect => Rect, Source => Source, Texture => Texture,
        Topleft => Topleft, Bottomright => Bottomright, X_Axis_Mode => X_Axis_Mode, Y_Axis_Mode => Y_Axis_Mode,
        Draw_Center => Draw_Center, Modulate => Modulate);
   end Canvas_Item_Add_Nine_Patch;

   procedure Canvas_Item_Add_Primitive
     (Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.RID) is
   begin
      Canvas_Item_Add_Primitive (Singleton, Item => Item, Points => Points, Colors => Colors, Uvs => Uvs,
        Texture => Texture);
   end Canvas_Item_Add_Primitive;

   procedure Canvas_Item_Add_Polygon
     (Item    : Godot.RID;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty) is
   begin
      Canvas_Item_Add_Polygon (Singleton, Item => Item, Points => Points, Colors => Colors, Uvs => Uvs,
        Texture => Texture);
   end Canvas_Item_Add_Polygon;

   procedure Canvas_Item_Add_Triangle_Array
     (Item    : Godot.RID;
      Indices : Godot.PackedInt32Array;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Bones   : Godot.PackedInt32Array := Godot.Empty;
      Weights : Godot.PackedFloat32Array := Godot.Empty;
      Texture : Godot.RID := Godot.Empty;
      Count   : Integer := -1) is
   begin
      Canvas_Item_Add_Triangle_Array (Singleton, Item => Item, Indices => Indices, Points => Points, Colors => Colors,
        Uvs => Uvs, Bones => Bones, Weights => Weights, Texture => Texture, Count => Count);
   end Canvas_Item_Add_Triangle_Array;

   procedure Canvas_Item_Add_Mesh
     (Item      : Godot.RID;
      Mesh      : Godot.RID;
      Transform : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Texture   : Godot.RID := Godot.Empty) is
   begin
      Canvas_Item_Add_Mesh (Singleton, Item => Item, Mesh => Mesh, Transform => Transform, Modulate => Modulate,
        Texture => Texture);
   end Canvas_Item_Add_Mesh;

   procedure Canvas_Item_Add_Multimesh
     (Item    : Godot.RID;
      Mesh    : Godot.RID;
      Texture : Godot.RID := Godot.Empty) is
   begin
      Canvas_Item_Add_Multimesh (Singleton, Item => Item, Mesh => Mesh, Texture => Texture);
   end Canvas_Item_Add_Multimesh;

   procedure Canvas_Item_Add_Particles
     (Item      : Godot.RID;
      Particles : Godot.RID;
      Texture   : Godot.RID) is
   begin
      Canvas_Item_Add_Particles (Singleton, Item => Item, Particles => Particles, Texture => Texture);
   end Canvas_Item_Add_Particles;

   procedure Canvas_Item_Add_Set_Transform (Item : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Item_Add_Set_Transform (Singleton, Item => Item, Transform => Transform);
   end Canvas_Item_Add_Set_Transform;

   procedure Canvas_Item_Add_Clip_Ignore (Item : Godot.RID; Ignore : Boolean) is
   begin
      Canvas_Item_Add_Clip_Ignore (Singleton, Item => Item, Ignore => Ignore);
   end Canvas_Item_Add_Clip_Ignore;

   procedure Canvas_Item_Add_Animation_Slice
     (Item             : Godot.RID;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0) is
   begin
      Canvas_Item_Add_Animation_Slice (Singleton, Item => Item, Animation_Length => Animation_Length,
        Slice_Begin => Slice_Begin, Slice_End => Slice_End, Offset => Offset);
   end Canvas_Item_Add_Animation_Slice;

   procedure Canvas_Item_Set_Sort_Children_By_Y (Item : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Item_Set_Sort_Children_By_Y (Singleton, Item => Item, Enabled => Enabled);
   end Canvas_Item_Set_Sort_Children_By_Y;

   procedure Canvas_Item_Set_Z_Index (Item : Godot.RID; Z_Index : Integer) is
   begin
      Canvas_Item_Set_Z_Index (Singleton, Item => Item, Z_Index => Z_Index);
   end Canvas_Item_Set_Z_Index;

   procedure Canvas_Item_Set_Z_As_Relative_To_Parent (Item : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Item_Set_Z_As_Relative_To_Parent (Singleton, Item => Item, Enabled => Enabled);
   end Canvas_Item_Set_Z_As_Relative_To_Parent;

   procedure Canvas_Item_Set_Copy_To_Backbuffer
     (Item    : Godot.RID;
      Enabled : Boolean;
      Rect    : Godot.Rect2) is
   begin
      Canvas_Item_Set_Copy_To_Backbuffer (Singleton, Item => Item, Enabled => Enabled, Rect => Rect);
   end Canvas_Item_Set_Copy_To_Backbuffer;

   procedure Canvas_Item_Attach_Skeleton (Item : Godot.RID; Skeleton : Godot.RID) is
   begin
      Canvas_Item_Attach_Skeleton (Singleton, Item => Item, Skeleton => Skeleton);
   end Canvas_Item_Attach_Skeleton;

   procedure Canvas_Item_Clear (Item : Godot.RID) is
   begin
      Canvas_Item_Clear (Singleton, Item => Item);
   end Canvas_Item_Clear;

   procedure Canvas_Item_Set_Draw_Index (Item : Godot.RID; Index : Integer) is
   begin
      Canvas_Item_Set_Draw_Index (Singleton, Item => Item, Index => Index);
   end Canvas_Item_Set_Draw_Index;

   procedure Canvas_Item_Set_Material (Item : Godot.RID; Material : Godot.RID) is
   begin
      Canvas_Item_Set_Material (Singleton, Item => Item, Material => Material);
   end Canvas_Item_Set_Material;

   procedure Canvas_Item_Set_Use_Parent_Material (Item : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Item_Set_Use_Parent_Material (Singleton, Item => Item, Enabled => Enabled);
   end Canvas_Item_Set_Use_Parent_Material;

   procedure Canvas_Item_Set_Instance_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName;
      Value     : Godot.Variant) is
   begin
      Canvas_Item_Set_Instance_Shader_Parameter (Singleton, Instance => Instance, Parameter => Parameter,
        Value => Value);
   end Canvas_Item_Set_Instance_Shader_Parameter;

   function Canvas_Item_Get_Instance_Shader_Parameter
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
   begin
      return Canvas_Item_Get_Instance_Shader_Parameter (Singleton, Instance => Instance, Parameter => Parameter);
   end Canvas_Item_Get_Instance_Shader_Parameter;

   function Canvas_Item_Get_Instance_Shader_Parameter_Default_Value
     (Instance  : Godot.RID;
      Parameter : Godot.StringName) return Godot.Variant is
   begin
      return Canvas_Item_Get_Instance_Shader_Parameter_Default_Value (Singleton, Instance => Instance,
        Parameter => Parameter);
   end Canvas_Item_Get_Instance_Shader_Parameter_Default_Value;

   function Canvas_Item_Get_Instance_Shader_Parameter_List (Instance : Godot.RID) return Godot.GArray is
   begin
      return Canvas_Item_Get_Instance_Shader_Parameter_List (Singleton, Instance => Instance);
   end Canvas_Item_Get_Instance_Shader_Parameter_List;

   procedure Canvas_Item_Set_Visibility_Notifier
     (Item           : Godot.RID;
      Enable         : Boolean;
      Area           : Godot.Rect2;
      Enter_Callable : Godot.Callable;
      Exit_Callable  : Godot.Callable) is
   begin
      Canvas_Item_Set_Visibility_Notifier (Singleton, Item => Item, Enable => Enable, Area => Area,
        Enter_Callable => Enter_Callable, Exit_Callable => Exit_Callable);
   end Canvas_Item_Set_Visibility_Notifier;

   procedure Canvas_Item_Set_Canvas_Group_Mode
     (Item         : Godot.RID;
      Mode         : Godot.RenderingServer.CanvasGroupMode;
      Clear_Margin : Float := 5.0;
      Fit_Empty    : Boolean := False;
      Fit_Margin   : Float := 0.0;
      Blur_Mipmaps : Boolean := False) is
   begin
      Canvas_Item_Set_Canvas_Group_Mode (Singleton, Item => Item, Mode => Mode, Clear_Margin => Clear_Margin,
        Fit_Empty => Fit_Empty, Fit_Margin => Fit_Margin, Blur_Mipmaps => Blur_Mipmaps);
   end Canvas_Item_Set_Canvas_Group_Mode;

   function Debug_Canvas_Item_Get_Rect (Item : Godot.RID) return Godot.Rect2 is
   begin
      return Debug_Canvas_Item_Get_Rect (Singleton, Item => Item);
   end Debug_Canvas_Item_Get_Rect;

   function Canvas_Light_Create return Godot.RID is
   begin
      return Canvas_Light_Create (Singleton);
   end Canvas_Light_Create;

   procedure Canvas_Light_Attach_To_Canvas (Light : Godot.RID; Canvas : Godot.RID) is
   begin
      Canvas_Light_Attach_To_Canvas (Singleton, Light => Light, Canvas => Canvas);
   end Canvas_Light_Attach_To_Canvas;

   procedure Canvas_Light_Set_Enabled (Light : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Light_Set_Enabled (Singleton, Light => Light, Enabled => Enabled);
   end Canvas_Light_Set_Enabled;

   procedure Canvas_Light_Set_Texture_Scale (Light : Godot.RID; Scale : Float) is
   begin
      Canvas_Light_Set_Texture_Scale (Singleton, Light => Light, Scale => Scale);
   end Canvas_Light_Set_Texture_Scale;

   procedure Canvas_Light_Set_Transform (Light : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Light_Set_Transform (Singleton, Light => Light, Transform => Transform);
   end Canvas_Light_Set_Transform;

   procedure Canvas_Light_Set_Texture (Light : Godot.RID; Texture : Godot.RID) is
   begin
      Canvas_Light_Set_Texture (Singleton, Light => Light, Texture => Texture);
   end Canvas_Light_Set_Texture;

   procedure Canvas_Light_Set_Texture_Offset (Light : Godot.RID; Offset : Godot.Vector2) is
   begin
      Canvas_Light_Set_Texture_Offset (Singleton, Light => Light, Offset => Offset);
   end Canvas_Light_Set_Texture_Offset;

   procedure Canvas_Light_Set_Color (Light : Godot.RID; Color_Value : Godot.Color) is
   begin
      Canvas_Light_Set_Color (Singleton, Light => Light, Color_Value => Color_Value);
   end Canvas_Light_Set_Color;

   procedure Canvas_Light_Set_Height (Light : Godot.RID; Height : Float) is
   begin
      Canvas_Light_Set_Height (Singleton, Light => Light, Height => Height);
   end Canvas_Light_Set_Height;

   procedure Canvas_Light_Set_Energy (Light : Godot.RID; Energy : Float) is
   begin
      Canvas_Light_Set_Energy (Singleton, Light => Light, Energy => Energy);
   end Canvas_Light_Set_Energy;

   procedure Canvas_Light_Set_Z_Range
     (Light : Godot.RID;
      Min_Z : Integer;
      Max_Z : Integer) is
   begin
      Canvas_Light_Set_Z_Range (Singleton, Light => Light, Min_Z => Min_Z, Max_Z => Max_Z);
   end Canvas_Light_Set_Z_Range;

   procedure Canvas_Light_Set_Layer_Range
     (Light     : Godot.RID;
      Min_Layer : Integer;
      Max_Layer : Integer) is
   begin
      Canvas_Light_Set_Layer_Range (Singleton, Light => Light, Min_Layer => Min_Layer, Max_Layer => Max_Layer);
   end Canvas_Light_Set_Layer_Range;

   procedure Canvas_Light_Set_Item_Cull_Mask (Light : Godot.RID; Mask : Integer) is
   begin
      Canvas_Light_Set_Item_Cull_Mask (Singleton, Light => Light, Mask => Mask);
   end Canvas_Light_Set_Item_Cull_Mask;

   procedure Canvas_Light_Set_Item_Shadow_Cull_Mask (Light : Godot.RID; Mask : Integer) is
   begin
      Canvas_Light_Set_Item_Shadow_Cull_Mask (Singleton, Light => Light, Mask => Mask);
   end Canvas_Light_Set_Item_Shadow_Cull_Mask;

   procedure Canvas_Light_Set_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.CanvasLightMode) is
   begin
      Canvas_Light_Set_Mode (Singleton, Light => Light, Mode => Mode);
   end Canvas_Light_Set_Mode;

   procedure Canvas_Light_Set_Shadow_Enabled (Light : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Light_Set_Shadow_Enabled (Singleton, Light => Light, Enabled => Enabled);
   end Canvas_Light_Set_Shadow_Enabled;

   procedure Canvas_Light_Set_Shadow_Filter
     (Light  : Godot.RID;
      Filter : Godot.RenderingServer.CanvasLightShadowFilter) is
   begin
      Canvas_Light_Set_Shadow_Filter (Singleton, Light => Light, Filter => Filter);
   end Canvas_Light_Set_Shadow_Filter;

   procedure Canvas_Light_Set_Shadow_Color (Light : Godot.RID; Color_Value : Godot.Color) is
   begin
      Canvas_Light_Set_Shadow_Color (Singleton, Light => Light, Color_Value => Color_Value);
   end Canvas_Light_Set_Shadow_Color;

   procedure Canvas_Light_Set_Shadow_Smooth (Light : Godot.RID; Smooth : Float) is
   begin
      Canvas_Light_Set_Shadow_Smooth (Singleton, Light => Light, Smooth => Smooth);
   end Canvas_Light_Set_Shadow_Smooth;

   procedure Canvas_Light_Set_Blend_Mode (Light : Godot.RID; Mode : Godot.RenderingServer.CanvasLightBlendMode) is
   begin
      Canvas_Light_Set_Blend_Mode (Singleton, Light => Light, Mode => Mode);
   end Canvas_Light_Set_Blend_Mode;

   procedure Canvas_Light_Set_Interpolated (Light : Godot.RID; Interpolated : Boolean) is
   begin
      Canvas_Light_Set_Interpolated (Singleton, Light => Light, Interpolated => Interpolated);
   end Canvas_Light_Set_Interpolated;

   procedure Canvas_Light_Reset_Physics_Interpolation (Light : Godot.RID) is
   begin
      Canvas_Light_Reset_Physics_Interpolation (Singleton, Light => Light);
   end Canvas_Light_Reset_Physics_Interpolation;

   procedure Canvas_Light_Transform_Physics_Interpolation (Light : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Light_Transform_Physics_Interpolation (Singleton, Light => Light, Transform => Transform);
   end Canvas_Light_Transform_Physics_Interpolation;

   function Canvas_Light_Occluder_Create return Godot.RID is
   begin
      return Canvas_Light_Occluder_Create (Singleton);
   end Canvas_Light_Occluder_Create;

   procedure Canvas_Light_Occluder_Attach_To_Canvas (Occluder : Godot.RID; Canvas : Godot.RID) is
   begin
      Canvas_Light_Occluder_Attach_To_Canvas (Singleton, Occluder => Occluder, Canvas => Canvas);
   end Canvas_Light_Occluder_Attach_To_Canvas;

   procedure Canvas_Light_Occluder_Set_Enabled (Occluder : Godot.RID; Enabled : Boolean) is
   begin
      Canvas_Light_Occluder_Set_Enabled (Singleton, Occluder => Occluder, Enabled => Enabled);
   end Canvas_Light_Occluder_Set_Enabled;

   procedure Canvas_Light_Occluder_Set_Polygon (Occluder : Godot.RID; Polygon : Godot.RID) is
   begin
      Canvas_Light_Occluder_Set_Polygon (Singleton, Occluder => Occluder, Polygon => Polygon);
   end Canvas_Light_Occluder_Set_Polygon;

   procedure Canvas_Light_Occluder_Set_As_Sdf_Collision (Occluder : Godot.RID; Enable : Boolean) is
   begin
      Canvas_Light_Occluder_Set_As_Sdf_Collision (Singleton, Occluder => Occluder, Enable => Enable);
   end Canvas_Light_Occluder_Set_As_Sdf_Collision;

   procedure Canvas_Light_Occluder_Set_Transform (Occluder : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Canvas_Light_Occluder_Set_Transform (Singleton, Occluder => Occluder, Transform => Transform);
   end Canvas_Light_Occluder_Set_Transform;

   procedure Canvas_Light_Occluder_Set_Light_Mask (Occluder : Godot.RID; Mask : Integer) is
   begin
      Canvas_Light_Occluder_Set_Light_Mask (Singleton, Occluder => Occluder, Mask => Mask);
   end Canvas_Light_Occluder_Set_Light_Mask;

   procedure Canvas_Light_Occluder_Set_Interpolated (Occluder : Godot.RID; Interpolated : Boolean) is
   begin
      Canvas_Light_Occluder_Set_Interpolated (Singleton, Occluder => Occluder, Interpolated => Interpolated);
   end Canvas_Light_Occluder_Set_Interpolated;

   procedure Canvas_Light_Occluder_Reset_Physics_Interpolation (Occluder : Godot.RID) is
   begin
      Canvas_Light_Occluder_Reset_Physics_Interpolation (Singleton, Occluder => Occluder);
   end Canvas_Light_Occluder_Reset_Physics_Interpolation;

   procedure Canvas_Light_Occluder_Transform_Physics_Interpolation
     (Occluder  : Godot.RID;
      Transform : Godot.Transform2D) is
   begin
      Canvas_Light_Occluder_Transform_Physics_Interpolation (Singleton, Occluder => Occluder, Transform => Transform);
   end Canvas_Light_Occluder_Transform_Physics_Interpolation;

   function Canvas_Occluder_Polygon_Create return Godot.RID is
   begin
      return Canvas_Occluder_Polygon_Create (Singleton);
   end Canvas_Occluder_Polygon_Create;

   procedure Canvas_Occluder_Polygon_Set_Shape
     (Occluder_Polygon : Godot.RID;
      Shape            : Godot.PackedVector2Array;
      Closed           : Boolean) is
   begin
      Canvas_Occluder_Polygon_Set_Shape (Singleton, Occluder_Polygon => Occluder_Polygon, Shape => Shape,
        Closed => Closed);
   end Canvas_Occluder_Polygon_Set_Shape;

   procedure Canvas_Occluder_Polygon_Set_Cull_Mode
     (Occluder_Polygon : Godot.RID;
      Mode             : Godot.RenderingServer.CanvasOccluderPolygonCullMode) is
   begin
      Canvas_Occluder_Polygon_Set_Cull_Mode (Singleton, Occluder_Polygon => Occluder_Polygon, Mode => Mode);
   end Canvas_Occluder_Polygon_Set_Cull_Mode;

   procedure Canvas_Set_Shadow_Texture_Size (Size : Integer) is
   begin
      Canvas_Set_Shadow_Texture_Size (Singleton, Size => Size);
   end Canvas_Set_Shadow_Texture_Size;

   procedure Global_Shader_Parameter_Add
     (Name          : Godot.StringName;
      Type_Value    : Godot.RenderingServer.GlobalShaderParameterType;
      Default_Value : Godot.Variant) is
   begin
      Global_Shader_Parameter_Add (Singleton, Name => Name, Type_Value => Type_Value, Default_Value => Default_Value);
   end Global_Shader_Parameter_Add;

   procedure Global_Shader_Parameter_Remove (Name : Godot.StringName) is
   begin
      Global_Shader_Parameter_Remove (Singleton, Name => Name);
   end Global_Shader_Parameter_Remove;

   function Global_Shader_Parameter_Get_List return Godot.GArray is
   begin
      return Global_Shader_Parameter_Get_List (Singleton);
   end Global_Shader_Parameter_Get_List;

   procedure Global_Shader_Parameter_Set (Name : Godot.StringName; Value : Godot.Variant) is
   begin
      Global_Shader_Parameter_Set (Singleton, Name => Name, Value => Value);
   end Global_Shader_Parameter_Set;

   procedure Global_Shader_Parameter_Set_Override (Name : Godot.StringName; Value : Godot.Variant) is
   begin
      Global_Shader_Parameter_Set_Override (Singleton, Name => Name, Value => Value);
   end Global_Shader_Parameter_Set_Override;

   function Global_Shader_Parameter_Get (Name : Godot.StringName) return Godot.Variant is
   begin
      return Global_Shader_Parameter_Get (Singleton, Name => Name);
   end Global_Shader_Parameter_Get;

   function Global_Shader_Parameter_Get_Type
     (Name : Godot.StringName) return Godot.RenderingServer.GlobalShaderParameterType is
   begin
      return Global_Shader_Parameter_Get_Type (Singleton, Name => Name);
   end Global_Shader_Parameter_Get_Type;

   procedure Free_Rid (Rid_Value : Godot.RID) is
   begin
      Free_Rid (Singleton, Rid_Value => Rid_Value);
   end Free_Rid;

   procedure Request_Frame_Drawn_Callback (Callable_Value : Godot.Callable) is
   begin
      Request_Frame_Drawn_Callback (Singleton, Callable_Value => Callable_Value);
   end Request_Frame_Drawn_Callback;

   function Has_Changed return Boolean is
   begin
      return Has_Changed (Singleton);
   end Has_Changed;

   function Get_Rendering_Info (Info : Godot.RenderingServer.RenderingInfo) return Interfaces.Unsigned_64 is
   begin
      return Get_Rendering_Info (Singleton, Info => Info);
   end Get_Rendering_Info;

   function Get_Video_Adapter_Name return Godot.GString is
   begin
      return Get_Video_Adapter_Name (Singleton);
   end Get_Video_Adapter_Name;

   function Get_Video_Adapter_Vendor return Godot.GString is
   begin
      return Get_Video_Adapter_Vendor (Singleton);
   end Get_Video_Adapter_Vendor;

   function Get_Video_Adapter_Type return Godot.RenderingDevice.DeviceType is
   begin
      return Get_Video_Adapter_Type (Singleton);
   end Get_Video_Adapter_Type;

   function Get_Video_Adapter_Api_Version return Godot.GString is
   begin
      return Get_Video_Adapter_Api_Version (Singleton);
   end Get_Video_Adapter_Api_Version;

   function Get_Current_Rendering_Driver_Name return Godot.GString is
   begin
      return Get_Current_Rendering_Driver_Name (Singleton);
   end Get_Current_Rendering_Driver_Name;

   function Get_Current_Rendering_Method return Godot.GString is
   begin
      return Get_Current_Rendering_Method (Singleton);
   end Get_Current_Rendering_Method;

   function Make_Sphere_Mesh
     (Latitudes  : Integer;
      Longitudes : Integer;
      Radius     : Float) return Godot.RID is
   begin
      return Make_Sphere_Mesh (Singleton, Latitudes => Latitudes, Longitudes => Longitudes, Radius => Radius);
   end Make_Sphere_Mesh;

   function Get_Test_Cube return Godot.RID is
   begin
      return Get_Test_Cube (Singleton);
   end Get_Test_Cube;

   function Get_Test_Texture return Godot.RID is
   begin
      return Get_Test_Texture (Singleton);
   end Get_Test_Texture;

   function Get_White_Texture return Godot.RID is
   begin
      return Get_White_Texture (Singleton);
   end Get_White_Texture;

   procedure Set_Boot_Image_With_Stretch
     (Image_Value  : Godot.Image.Image'Class;
      Color_Value  : Godot.Color;
      Stretch_Mode : Godot.RenderingServer.SplashStretchMode;
      Use_Filter   : Boolean := True) is
   begin
      Set_Boot_Image_With_Stretch (Singleton, Image_Value => Image_Value, Color_Value => Color_Value,
        Stretch_Mode => Stretch_Mode, Use_Filter => Use_Filter);
   end Set_Boot_Image_With_Stretch;

   procedure Set_Boot_Image
     (Image_Value : Godot.Image.Image'Class;
      Color_Value : Godot.Color;
      Scale       : Boolean;
      Use_Filter  : Boolean := True) is
   begin
      Set_Boot_Image (Singleton, Image_Value => Image_Value, Color_Value => Color_Value, Scale => Scale,
        Use_Filter => Use_Filter);
   end Set_Boot_Image;

   function Get_Default_Clear_Color return Godot.Color is
   begin
      return Get_Default_Clear_Color (Singleton);
   end Get_Default_Clear_Color;

   procedure Set_Default_Clear_Color (Color_Value : Godot.Color) is
   begin
      Set_Default_Clear_Color (Singleton, Color_Value => Color_Value);
   end Set_Default_Clear_Color;

   function Has_Os_Feature (Feature : Godot.GString) return Boolean is
   begin
      return Has_Os_Feature (Singleton, Feature => Feature);
   end Has_Os_Feature;

   procedure Set_Debug_Generate_Wireframes (Generate : Boolean) is
   begin
      Set_Debug_Generate_Wireframes (Singleton, Generate => Generate);
   end Set_Debug_Generate_Wireframes;

   function Is_Render_Loop_Enabled return Boolean is
   begin
      return Is_Render_Loop_Enabled (Singleton);
   end Is_Render_Loop_Enabled;

   procedure Set_Render_Loop_Enabled (Enabled : Boolean) is
   begin
      Set_Render_Loop_Enabled (Singleton, Enabled => Enabled);
   end Set_Render_Loop_Enabled;

   function Get_Frame_Setup_Time_Cpu return Long_Float is
   begin
      return Get_Frame_Setup_Time_Cpu (Singleton);
   end Get_Frame_Setup_Time_Cpu;

   procedure Force_Sync is
   begin
      Force_Sync (Singleton);
   end Force_Sync;

   procedure Force_Draw (Swap_Buffers : Boolean := True; Frame_Step : Long_Float := 0.0) is
   begin
      Force_Draw (Singleton, Swap_Buffers => Swap_Buffers, Frame_Step => Frame_Step);
   end Force_Draw;

   function Get_Rendering_Device return Godot.RenderingDevice.RenderingDevice'Class is
   begin
      return Get_Rendering_Device (Singleton);
   end Get_Rendering_Device;

   function Create_Local_Rendering_Device return Godot.RenderingDevice.RenderingDevice'Class is
   begin
      return Create_Local_Rendering_Device (Singleton);
   end Create_Local_Rendering_Device;

   function Is_On_Render_Thread return Boolean is
   begin
      return Is_On_Render_Thread (Singleton);
   end Is_On_Render_Thread;

   procedure Call_On_Render_Thread (Callable_Value : Godot.Callable) is
   begin
      Call_On_Render_Thread (Singleton, Callable_Value => Callable_Value);
   end Call_On_Render_Thread;

   function Has_Feature (Feature : Godot.RenderingServer.Features) return Boolean is
   begin
      return Has_Feature (Singleton, Feature => Feature);
   end Has_Feature;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "RenderingServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("RenderingServer", Godot.RenderingServer.RenderingServer'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.RenderingServer;
