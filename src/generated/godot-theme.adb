--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Font;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.Theme is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Theme.Theme do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Theme'Class is
   begin
      return Theme'Class (Runtime.Construct_Object ("Theme", Theme'Tag));
   end Create;

   Set_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Icon_Bind, "Theme", "set_icon", 2188371082, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Set_Icon;

   Get_Icon_Bind : Runtime.Method_Cache;

   function Get_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Icon_Bind, "Theme", "get_icon", 934555193, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Icon;

   Has_Icon_Bind : Runtime.Method_Cache;

   function Has_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Icon_Bind, "Theme", "has_icon", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Icon;

   Rename_Icon_Bind : Runtime.Method_Cache;

   procedure Rename_Icon
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Icon_Bind, "Theme", "rename_icon", 642128662, Runtime.Not_Null (Godot.Handle (Self)),
         [Old_Name.Value.Native'Address, Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Rename_Icon;

   Clear_Icon_Bind : Runtime.Method_Cache;

   procedure Clear_Icon
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Icon_Bind, "Theme", "clear_icon", 3740211285, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Icon;

   Get_Icon_List_Bind : Runtime.Method_Cache;

   function Get_Icon_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Icon_List_Bind, "Theme", "get_icon_list", 4291131558, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Icon_List;

   Get_Icon_Type_List_Bind : Runtime.Method_Cache;

   function Get_Icon_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Icon_Type_List_Bind, "Theme", "get_icon_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Icon_Type_List;

   Set_Stylebox_Bind : Runtime.Method_Cache;

   procedure Set_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Texture    : Godot.StyleBox.StyleBox'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Stylebox_Bind, "Theme", "set_stylebox", 2075907568, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Set_Stylebox;

   Get_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.StyleBox.StyleBox'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stylebox_Bind, "Theme", "get_stylebox", 3405608165, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Owned => True));
   end Get_Stylebox;

   Has_Stylebox_Bind : Runtime.Method_Cache;

   function Has_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Stylebox_Bind, "Theme", "has_stylebox", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Stylebox;

   Rename_Stylebox_Bind : Runtime.Method_Cache;

   procedure Rename_Stylebox
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Stylebox_Bind, "Theme", "rename_stylebox", 642128662,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], System.Null_Address);
   end Rename_Stylebox;

   Clear_Stylebox_Bind : Runtime.Method_Cache;

   procedure Clear_Stylebox
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Stylebox_Bind, "Theme", "clear_stylebox", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Clear_Stylebox;

   Get_Stylebox_List_Bind : Runtime.Method_Cache;

   function Get_Stylebox_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Stylebox_List_Bind, "Theme", "get_stylebox_list", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Stylebox_List;

   Get_Stylebox_Type_List_Bind : Runtime.Method_Cache;

   function Get_Stylebox_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Stylebox_Type_List_Bind, "Theme", "get_stylebox_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Stylebox_Type_List;

   Set_Font_Bind : Runtime.Method_Cache;

   procedure Set_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Font_Bind, "Theme", "set_font", 177292320, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Font_Value_Argument'Address],
         System.Null_Address);
   end Set_Font;

   Get_Font_Bind : Runtime.Method_Cache;

   function Get_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Font_Bind, "Theme", "get_font", 3445063586, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Font;

   Has_Font_Bind : Runtime.Method_Cache;

   function Has_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Font_Bind, "Theme", "has_font", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Font;

   Rename_Font_Bind : Runtime.Method_Cache;

   procedure Rename_Font
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Font_Bind, "Theme", "rename_font", 642128662, Runtime.Not_Null (Godot.Handle (Self)),
         [Old_Name.Value.Native'Address, Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Rename_Font;

   Clear_Font_Bind : Runtime.Method_Cache;

   procedure Clear_Font
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Font_Bind, "Theme", "clear_font", 3740211285, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Font;

   Get_Font_List_Bind : Runtime.Method_Cache;

   function Get_Font_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_List_Bind, "Theme", "get_font_list", 4291131558, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Font_List;

   Get_Font_Type_List_Bind : Runtime.Method_Cache;

   function Get_Font_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_Type_List_Bind, "Theme", "get_font_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Type_List;

   Set_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Font_Size  : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Font_Size_Bind, "Theme", "set_font_size", 281601298, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Font_Size_Argument'Address], System.Null_Address);
   end Set_Font_Size;

   Get_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Size_Bind, "Theme", "get_font_size", 2419549490, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Font_Size;

   Has_Font_Size_Bind : Runtime.Method_Cache;

   function Has_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Font_Size_Bind, "Theme", "has_font_size", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Font_Size;

   Rename_Font_Size_Bind : Runtime.Method_Cache;

   procedure Rename_Font_Size
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Font_Size_Bind, "Theme", "rename_font_size", 642128662,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], System.Null_Address);
   end Rename_Font_Size;

   Clear_Font_Size_Bind : Runtime.Method_Cache;

   procedure Clear_Font_Size
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Font_Size_Bind, "Theme", "clear_font_size", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Clear_Font_Size;

   Get_Font_Size_List_Bind : Runtime.Method_Cache;

   function Get_Font_Size_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_Size_List_Bind, "Theme", "get_font_size_list", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Font_Size_List;

   Get_Font_Size_Type_List_Bind : Runtime.Method_Cache;

   function Get_Font_Size_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Font_Size_Type_List_Bind, "Theme", "get_font_size_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Font_Size_Type_List;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color
     (Self        : Godot.Theme.Theme;
      Name        : Godot.StringName;
      Theme_Type  : Godot.StringName;
      Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "Theme", "set_color", 4111215154, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "Theme", "get_color", 2015923404, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result;
   end Get_Color;

   Has_Color_Bind : Runtime.Method_Cache;

   function Has_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Color_Bind, "Theme", "has_color", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Color;

   Rename_Color_Bind : Runtime.Method_Cache;

   procedure Rename_Color
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Color_Bind, "Theme", "rename_color", 642128662, Runtime.Not_Null (Godot.Handle (Self)),
         [Old_Name.Value.Native'Address, Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Rename_Color;

   Clear_Color_Bind : Runtime.Method_Cache;

   procedure Clear_Color
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Color_Bind, "Theme", "clear_color", 3740211285, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Color;

   Get_Color_List_Bind : Runtime.Method_Cache;

   function Get_Color_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Color_List_Bind, "Theme", "get_color_list", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Color_List;

   Get_Color_Type_List_Bind : Runtime.Method_Cache;

   function Get_Color_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Color_Type_List_Bind, "Theme", "get_color_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Color_Type_List;

   Set_Constant_Bind : Runtime.Method_Cache;

   procedure Set_Constant
     (Self           : Godot.Theme.Theme;
      Name           : Godot.StringName;
      Theme_Type     : Godot.StringName;
      Constant_Value : Integer) is
      Constant_Value_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Constant_Value);
   begin
      Runtime.Call (Set_Constant_Bind, "Theme", "set_constant", 281601298, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Constant_Value_Argument'Address],
         System.Null_Address);
   end Set_Constant;

   Get_Constant_Bind : Runtime.Method_Cache;

   function Get_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Constant_Bind, "Theme", "get_constant", 2419549490, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Get_Constant;

   Has_Constant_Bind : Runtime.Method_Cache;

   function Has_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Constant_Bind, "Theme", "has_constant", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Constant;

   Rename_Constant_Bind : Runtime.Method_Cache;

   procedure Rename_Constant
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Constant_Bind, "Theme", "rename_constant", 642128662,
         Runtime.Not_Null (Godot.Handle (Self)), [Old_Name.Value.Native'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], System.Null_Address);
   end Rename_Constant;

   Clear_Constant_Bind : Runtime.Method_Cache;

   procedure Clear_Constant
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Constant_Bind, "Theme", "clear_constant", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Clear_Constant;

   Get_Constant_List_Bind : Runtime.Method_Cache;

   function Get_Constant_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Constant_List_Bind, "Theme", "get_constant_list", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Constant_List;

   Get_Constant_Type_List_Bind : Runtime.Method_Cache;

   function Get_Constant_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Constant_Type_List_Bind, "Theme", "get_constant_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Constant_Type_List;

   Set_Sound_Bind : Runtime.Method_Cache;

   procedure Set_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Sound      : Godot.AudioStream.AudioStream'Class) is
      Sound_Argument : aliased constant System.Address := Godot.Handle (Sound);
   begin
      Runtime.Call (Set_Sound_Bind, "Theme", "set_sound", 2577918927, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address, Sound_Argument'Address], System.Null_Address);
   end Set_Sound;

   Get_Sound_Bind : Runtime.Method_Cache;

   function Get_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.AudioStream.AudioStream'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Sound_Bind, "Theme", "get_sound", 1175136407, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Godot.AudioStream.AudioStream'Class (Runtime.Wrap (Result, Godot.AudioStream.AudioStream'Tag,
         Owned => True));
   end Get_Sound;

   Has_Sound_Bind : Runtime.Method_Cache;

   function Has_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Sound_Bind, "Theme", "has_sound", 471820014, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Sound;

   Rename_Sound_Bind : Runtime.Method_Cache;

   procedure Rename_Sound
     (Self       : Godot.Theme.Theme;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Rename_Sound_Bind, "Theme", "rename_sound", 642128662, Runtime.Not_Null (Godot.Handle (Self)),
         [Old_Name.Value.Native'Address, Name.Value.Native'Address, Theme_Type.Value.Native'Address],
         System.Null_Address);
   end Rename_Sound;

   Clear_Sound_Bind : Runtime.Method_Cache;

   procedure Clear_Sound
     (Self       : Godot.Theme.Theme;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Sound_Bind, "Theme", "clear_sound", 3740211285, Runtime.Not_Null (Godot.Handle (Self)),
         [Name.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Sound;

   Get_Sound_List_Bind : Runtime.Method_Cache;

   function Get_Sound_List (Self : Godot.Theme.Theme; Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Sound_List_Bind, "Theme", "get_sound_list", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Sound_List;

   Get_Sound_Type_List_Bind : Runtime.Method_Cache;

   function Get_Sound_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Sound_Type_List_Bind, "Theme", "get_sound_type_list", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Sound_Type_List;

   Set_Default_Base_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Default_Base_Scale (Self : Godot.Theme.Theme; Base_Scale : Float) is
      Base_Scale_Argument : aliased constant Long_Float := Long_Float (Base_Scale);
   begin
      Runtime.Call (Set_Default_Base_Scale_Bind, "Theme", "set_default_base_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Scale_Argument'Address], System.Null_Address);
   end Set_Default_Base_Scale;

   Get_Default_Base_Scale_Bind : Runtime.Method_Cache;

   function Get_Default_Base_Scale (Self : Godot.Theme.Theme) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Default_Base_Scale_Bind, "Theme", "get_default_base_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Default_Base_Scale;

   Has_Default_Base_Scale_Bind : Runtime.Method_Cache;

   function Has_Default_Base_Scale (Self : Godot.Theme.Theme) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Default_Base_Scale_Bind, "Theme", "has_default_base_scale", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Default_Base_Scale;

   Set_Default_Font_Bind : Runtime.Method_Cache;

   procedure Set_Default_Font (Self : Godot.Theme.Theme; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Default_Font_Bind, "Theme", "set_default_font", 1262170328,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address], System.Null_Address);
   end Set_Default_Font;

   Get_Default_Font_Bind : Runtime.Method_Cache;

   function Get_Default_Font (Self : Godot.Theme.Theme) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Default_Font_Bind, "Theme", "get_default_font", 3229501585,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Default_Font;

   Has_Default_Font_Bind : Runtime.Method_Cache;

   function Has_Default_Font (Self : Godot.Theme.Theme) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Default_Font_Bind, "Theme", "has_default_font", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Default_Font;

   Set_Default_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Default_Font_Size (Self : Godot.Theme.Theme; Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Default_Font_Size_Bind, "Theme", "set_default_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], System.Null_Address);
   end Set_Default_Font_Size;

   Get_Default_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Default_Font_Size (Self : Godot.Theme.Theme) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Default_Font_Size_Bind, "Theme", "get_default_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Default_Font_Size;

   Has_Default_Font_Size_Bind : Runtime.Method_Cache;

   function Has_Default_Font_Size (Self : Godot.Theme.Theme) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Default_Font_Size_Bind, "Theme", "has_default_font_size", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Default_Font_Size;

   Set_Theme_Item_Bind : Runtime.Method_Cache;

   procedure Set_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName;
      Value      : Godot.Variant) is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
   begin
      Runtime.Call (Set_Theme_Item_Bind, "Theme", "set_theme_item", 2492983623,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address, Value.Value.Native'Address], System.Null_Address);
   end Set_Theme_Item;

   Get_Theme_Item_Bind : Runtime.Method_Cache;

   function Get_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Godot.Variant is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Theme_Item_Bind, "Theme", "get_theme_item", 2191024021,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Theme_Item;

   Has_Theme_Item_Bind : Runtime.Method_Cache;

   function Has_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) return Boolean is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Theme_Item_Bind, "Theme", "has_theme_item", 1739311056,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Theme_Item;

   Rename_Theme_Item_Bind : Runtime.Method_Cache;

   procedure Rename_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Old_Name   : Godot.StringName;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
   begin
      Runtime.Call (Rename_Theme_Item_Bind, "Theme", "rename_theme_item", 3900867553,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Old_Name.Value.Native'Address,
         Name.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Rename_Theme_Item;

   Clear_Theme_Item_Bind : Runtime.Method_Cache;

   procedure Clear_Theme_Item
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Name       : Godot.StringName;
      Theme_Type : Godot.StringName) is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
   begin
      Runtime.Call (Clear_Theme_Item_Bind, "Theme", "clear_theme_item", 2965505587,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Name.Value.Native'Address,
         Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Theme_Item;

   Get_Theme_Item_List_Bind : Runtime.Method_Cache;

   function Get_Theme_Item_List
     (Self       : Godot.Theme.Theme;
      Data_Type  : Godot.Theme.DataType;
      Theme_Type : Godot.GString) return Godot.PackedStringArray is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Theme_Item_List_Bind, "Theme", "get_theme_item_list", 3726716710,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address, Theme_Type.Value.Native'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Theme_Item_List;

   Get_Theme_Item_Type_List_Bind : Runtime.Method_Cache;

   function Get_Theme_Item_Type_List
     (Self      : Godot.Theme.Theme;
      Data_Type : Godot.Theme.DataType) return Godot.PackedStringArray is
      Data_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.Theme.DataType'Enum_Rep (Data_Type);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Theme_Item_Type_List_Bind, "Theme", "get_theme_item_type_list", 1316004935,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Type_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Theme_Item_Type_List;

   Set_Type_Variation_Bind : Runtime.Method_Cache;

   procedure Set_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName) is
   begin
      Runtime.Call (Set_Type_Variation_Bind, "Theme", "set_type_variation", 3740211285,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address, Base_Type.Value.Native'Address],
         System.Null_Address);
   end Set_Type_Variation;

   Is_Type_Variation_Bind : Runtime.Method_Cache;

   function Is_Type_Variation
     (Self       : Godot.Theme.Theme;
      Theme_Type : Godot.StringName;
      Base_Type  : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Type_Variation_Bind, "Theme", "is_type_variation", 471820014,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address, Base_Type.Value.Native'Address],
         Result'Address);
      return Result /= 0;
   end Is_Type_Variation;

   Clear_Type_Variation_Bind : Runtime.Method_Cache;

   procedure Clear_Type_Variation (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Clear_Type_Variation_Bind, "Theme", "clear_type_variation", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], System.Null_Address);
   end Clear_Type_Variation;

   Get_Type_Variation_Base_Bind : Runtime.Method_Cache;

   function Get_Type_Variation_Base (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Type_Variation_Base_Bind, "Theme", "get_type_variation_base", 1965194235,
         Runtime.Not_Null (Godot.Handle (Self)), [Theme_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Type_Variation_Base;

   Get_Type_Variation_List_Bind : Runtime.Method_Cache;

   function Get_Type_Variation_List
     (Self      : Godot.Theme.Theme;
      Base_Type : Godot.StringName) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Type_Variation_List_Bind, "Theme", "get_type_variation_list", 1761182771,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Type.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Type_Variation_List;

   Add_Type_Bind : Runtime.Method_Cache;

   procedure Add_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Add_Type_Bind, "Theme", "add_type", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Type.Value.Native'Address], System.Null_Address);
   end Add_Type;

   Remove_Type_Bind : Runtime.Method_Cache;

   procedure Remove_Type (Self : Godot.Theme.Theme; Theme_Type : Godot.StringName) is
   begin
      Runtime.Call (Remove_Type_Bind, "Theme", "remove_type", 3304788590, Runtime.Not_Null (Godot.Handle (Self)),
         [Theme_Type.Value.Native'Address], System.Null_Address);
   end Remove_Type;

   Rename_Type_Bind : Runtime.Method_Cache;

   procedure Rename_Type
     (Self           : Godot.Theme.Theme;
      Old_Theme_Type : Godot.StringName;
      Theme_Type     : Godot.StringName) is
   begin
      Runtime.Call (Rename_Type_Bind, "Theme", "rename_type", 3740211285, Runtime.Not_Null (Godot.Handle (Self)),
         [Old_Theme_Type.Value.Native'Address, Theme_Type.Value.Native'Address], System.Null_Address);
   end Rename_Type;

   Get_Type_List_Bind : Runtime.Method_Cache;

   function Get_Type_List (Self : Godot.Theme.Theme) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Type_List_Bind, "Theme", "get_type_list", 1139954409, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Type_List;

   Merge_With_Bind : Runtime.Method_Cache;

   procedure Merge_With (Self : Godot.Theme.Theme; Other : Godot.Theme.Theme'Class) is
      Other_Argument : aliased constant System.Address := Godot.Handle (Other);
   begin
      Runtime.Call (Merge_With_Bind, "Theme", "merge_with", 2326690814, Runtime.Not_Null (Godot.Handle (Self)),
         [Other_Argument'Address], System.Null_Address);
   end Merge_With;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.Theme.Theme) is
   begin
      Runtime.Call (Clear_Bind, "Theme", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "Theme", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Theme", Godot.Theme.Theme'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.Theme;
