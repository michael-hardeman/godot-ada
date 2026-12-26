--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
with Godot.Material;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Mesh;
with Godot.Virtuals.PrimitiveMesh;
with Godot.Virtuals.Resource;

package body Godot.TextMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextMesh.TextMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TextMesh'Class is
   begin
      return TextMesh'Class (Runtime.Construct_Object ("TextMesh", TextMesh'Tag));
   end Create;

   Set_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Horizontal_Alignment_Bind, "TextMesh", "set_horizontal_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Horizontal_Alignment;

   Get_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Alignment_Bind, "TextMesh", "get_horizontal_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Horizontal_Alignment;

   Set_Vertical_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Vertical_Alignment
     (Self      : Godot.TextMesh.TextMesh;
      Alignment : Godot.Global_Scope.VerticalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.VerticalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Vertical_Alignment_Bind, "TextMesh", "set_vertical_alignment", 1796458609,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Vertical_Alignment;

   Get_Vertical_Alignment_Bind : Runtime.Method_Cache;

   function Get_Vertical_Alignment (Self : Godot.TextMesh.TextMesh) return Godot.Global_Scope.VerticalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertical_Alignment_Bind, "TextMesh", "get_vertical_alignment", 3274884059,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.VerticalAlignment'Enum_Val (Result);
   end Get_Vertical_Alignment;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.TextMesh.TextMesh; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "TextMesh", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.TextMesh.TextMesh) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "TextMesh", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Set_Font_Bind : Runtime.Method_Cache;

   procedure Set_Font (Self : Godot.TextMesh.TextMesh; Font_Value : Godot.Font.Font'Class) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Font_Bind, "TextMesh", "set_font", 1262170328, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address], System.Null_Address);
   end Set_Font;

   Get_Font_Bind : Runtime.Method_Cache;

   function Get_Font (Self : Godot.TextMesh.TextMesh) return Godot.Font.Font'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Font_Bind, "TextMesh", "get_font", 3229501585, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Font;

   Set_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Font_Size (Self : Godot.TextMesh.TextMesh; Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Font_Size_Bind, "TextMesh", "set_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], System.Null_Address);
   end Set_Font_Size;

   Get_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Font_Size (Self : Godot.TextMesh.TextMesh) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Font_Size_Bind, "TextMesh", "get_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Font_Size;

   Set_Line_Spacing_Bind : Runtime.Method_Cache;

   procedure Set_Line_Spacing (Self : Godot.TextMesh.TextMesh; Line_Spacing : Float) is
      Line_Spacing_Argument : aliased constant Long_Float := Long_Float (Line_Spacing);
   begin
      Runtime.Call (Set_Line_Spacing_Bind, "TextMesh", "set_line_spacing", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Spacing_Argument'Address], System.Null_Address);
   end Set_Line_Spacing;

   Get_Line_Spacing_Bind : Runtime.Method_Cache;

   function Get_Line_Spacing (Self : Godot.TextMesh.TextMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Spacing_Bind, "TextMesh", "get_line_spacing", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Line_Spacing;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode (Self : Godot.TextMesh.TextMesh; Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "TextMesh", "set_autowrap_mode", 3289138044,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Mode_Argument'Address], System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.AutowrapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "TextMesh", "get_autowrap_mode", 1549071663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Set_Justification_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Justification_Flags
     (Self                : Godot.TextMesh.TextMesh;
      Justification_Flags : Godot.TextServer.JustificationFlag) is
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
   begin
      Runtime.Call (Set_Justification_Flags_Bind, "TextMesh", "set_justification_flags", 2877345813,
         Runtime.Not_Null (Godot.Handle (Self)), [Justification_Flags_Argument'Address], System.Null_Address);
   end Set_Justification_Flags;

   Get_Justification_Flags_Bind : Runtime.Method_Cache;

   function Get_Justification_Flags (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.JustificationFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Justification_Flags_Bind, "TextMesh", "get_justification_flags", 1583363614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Justification_Flags;

   Set_Depth_Bind : Runtime.Method_Cache;

   procedure Set_Depth (Self : Godot.TextMesh.TextMesh; Depth : Float) is
      Depth_Argument : aliased constant Long_Float := Long_Float (Depth);
   begin
      Runtime.Call (Set_Depth_Bind, "TextMesh", "set_depth", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Depth_Argument'Address], System.Null_Address);
   end Set_Depth;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.TextMesh.TextMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bind, "TextMesh", "get_depth", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth;

   Set_Width_Bind : Runtime.Method_Cache;

   procedure Set_Width (Self : Godot.TextMesh.TextMesh; Width : Float) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Width_Bind, "TextMesh", "set_width", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address], System.Null_Address);
   end Set_Width;

   Get_Width_Bind : Runtime.Method_Cache;

   function Get_Width (Self : Godot.TextMesh.TextMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Width_Bind, "TextMesh", "get_width", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Width;

   Set_Pixel_Size_Bind : Runtime.Method_Cache;

   procedure Set_Pixel_Size (Self : Godot.TextMesh.TextMesh; Pixel_Size : Float) is
      Pixel_Size_Argument : aliased constant Long_Float := Long_Float (Pixel_Size);
   begin
      Runtime.Call (Set_Pixel_Size_Bind, "TextMesh", "set_pixel_size", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Pixel_Size_Argument'Address], System.Null_Address);
   end Set_Pixel_Size;

   Get_Pixel_Size_Bind : Runtime.Method_Cache;

   function Get_Pixel_Size (Self : Godot.TextMesh.TextMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Pixel_Size_Bind, "TextMesh", "get_pixel_size", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Pixel_Size;

   Set_Offset_Bind : Runtime.Method_Cache;

   procedure Set_Offset (Self : Godot.TextMesh.TextMesh; Offset : Godot.Vector2) is
      Offset_Argument : aliased constant Godot.Vector2 := Offset;
   begin
      Runtime.Call (Set_Offset_Bind, "TextMesh", "set_offset", 743155724, Runtime.Not_Null (Godot.Handle (Self)),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Offset;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.TextMesh.TextMesh) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "TextMesh", "get_offset", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Offset;

   Set_Curve_Step_Bind : Runtime.Method_Cache;

   procedure Set_Curve_Step (Self : Godot.TextMesh.TextMesh; Curve_Step : Float) is
      Curve_Step_Argument : aliased constant Long_Float := Long_Float (Curve_Step);
   begin
      Runtime.Call (Set_Curve_Step_Bind, "TextMesh", "set_curve_step", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Curve_Step_Argument'Address], System.Null_Address);
   end Set_Curve_Step;

   Get_Curve_Step_Bind : Runtime.Method_Cache;

   function Get_Curve_Step (Self : Godot.TextMesh.TextMesh) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Curve_Step_Bind, "TextMesh", "get_curve_step", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Curve_Step;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.TextMesh.TextMesh; Direction_Value : Godot.TextServer.Direction) is
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "TextMesh", "set_text_direction", 1418190634,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Value_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.Direction is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "TextMesh", "get_text_direction", 2516697328,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.Direction'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.TextMesh.TextMesh; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "TextMesh", "set_language", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.TextMesh.TextMesh) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "TextMesh", "get_language", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TextMesh.TextMesh;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "TextMesh", "set_structured_text_bidi_override", 55961453,
         Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.TextMesh.TextMesh) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "TextMesh", "get_structured_text_bidi_override",
         3385126229, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh; Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "TextMesh",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.TextMesh.TextMesh) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "TextMesh",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Uppercase_Bind : Runtime.Method_Cache;

   procedure Set_Uppercase (Self : Godot.TextMesh.TextMesh; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Uppercase_Bind, "TextMesh", "set_uppercase", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Uppercase;

   Is_Uppercase_Bind : Runtime.Method_Cache;

   function Is_Uppercase (Self : Godot.TextMesh.TextMesh) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Uppercase_Bind, "TextMesh", "is_uppercase", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Uppercase;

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
      Create_Mesh_Array_Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray := Create_Mesh_Array;
      procedure Create_Mesh_Array_Thunk
        is new Godot.Virtuals.PrimitiveMesh.Create_Mesh_Array
          (Extended, Create_Mesh_Array_Callback);
      Get_Surface_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Surface_Count;
      procedure Get_Surface_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Surface_Count
          (Extended, Get_Surface_Count_Callback);
      Surface_Get_Array_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Len;
      procedure Surface_Get_Array_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Len
          (Extended, Surface_Get_Array_Len_Callback);
      Surface_Get_Array_Index_Len_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Integer := Surface_Get_Array_Index_Len;
      procedure Surface_Get_Array_Index_Len_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Array_Index_Len
          (Extended, Surface_Get_Array_Index_Len_Callback);
      Surface_Get_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Arrays;
      procedure Surface_Get_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Arrays
          (Extended, Surface_Get_Arrays_Callback);
      Surface_Get_Blend_Shape_Arrays_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.GArray := Surface_Get_Blend_Shape_Arrays;
      procedure Surface_Get_Blend_Shape_Arrays_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Blend_Shape_Arrays
          (Extended, Surface_Get_Blend_Shape_Arrays_Callback);
      Surface_Get_Lods_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Dictionary := Surface_Get_Lods;
      procedure Surface_Get_Lods_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Lods
          (Extended, Surface_Get_Lods_Callback);
      Surface_Get_Format_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Format;
      procedure Surface_Get_Format_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Format
          (Extended, Surface_Get_Format_Callback);
      Surface_Get_Primitive_Type_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Interfaces.Unsigned_32 := Surface_Get_Primitive_Type;
      procedure Surface_Get_Primitive_Type_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Primitive_Type
          (Extended, Surface_Get_Primitive_Type_Callback);
      Surface_Set_Material_Callback :
        access procedure
          (Self           : in out Extended;
           Index          : Integer;
           Material_Value : Godot.Material.Material'Class) := Surface_Set_Material;
      procedure Surface_Set_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Set_Material
          (Extended, Surface_Set_Material_Callback);
      Surface_Get_Material_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.Material.Material'Class := Surface_Get_Material;
      procedure Surface_Get_Material_Thunk
        is new Godot.Virtuals.Mesh.Surface_Get_Material
          (Extended, Surface_Get_Material_Callback);
      Get_Blend_Shape_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Blend_Shape_Count;
      procedure Get_Blend_Shape_Count_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Count
          (Extended, Get_Blend_Shape_Count_Callback);
      Get_Blend_Shape_Name_Callback :
        access function
          (Self  : in out Extended;
           Index : Integer)
          return Godot.StringName := Get_Blend_Shape_Name;
      procedure Get_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Get_Blend_Shape_Name
          (Extended, Get_Blend_Shape_Name_Callback);
      Set_Blend_Shape_Name_Callback :
        access procedure
          (Self  : in out Extended;
           Index : Integer;
           Name  : Godot.StringName) := Set_Blend_Shape_Name;
      procedure Set_Blend_Shape_Name_Thunk
        is new Godot.Virtuals.Mesh.Set_Blend_Shape_Name
          (Extended, Set_Blend_Shape_Name_Callback);
      Get_Aabb_Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB := Get_Aabb;
      procedure Get_Aabb_Thunk
        is new Godot.Virtuals.Mesh.Get_Aabb
          (Extended, Get_Aabb_Callback);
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
         Class := Registry.New_Class (Name, "TextMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Create_Mesh_Array /= null then
            Registry.Add_Virtual (Class, "_create_mesh_array", Create_Mesh_Array_Thunk'Unrestricted_Access);
         end if;
         if Get_Surface_Count /= null then
            Registry.Add_Virtual (Class, "_get_surface_count", Get_Surface_Count_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_len", Surface_Get_Array_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Array_Index_Len /= null then
            Registry.Add_Virtual (Class, "_surface_get_array_index_len",
              Surface_Get_Array_Index_Len_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_arrays", Surface_Get_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Blend_Shape_Arrays /= null then
            Registry.Add_Virtual (Class, "_surface_get_blend_shape_arrays",
              Surface_Get_Blend_Shape_Arrays_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Lods /= null then
            Registry.Add_Virtual (Class, "_surface_get_lods", Surface_Get_Lods_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Format /= null then
            Registry.Add_Virtual (Class, "_surface_get_format", Surface_Get_Format_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Primitive_Type /= null then
            Registry.Add_Virtual (Class, "_surface_get_primitive_type",
              Surface_Get_Primitive_Type_Thunk'Unrestricted_Access);
         end if;
         if Surface_Set_Material /= null then
            Registry.Add_Virtual (Class, "_surface_set_material", Surface_Set_Material_Thunk'Unrestricted_Access);
         end if;
         if Surface_Get_Material /= null then
            Registry.Add_Virtual (Class, "_surface_get_material", Surface_Get_Material_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Count /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_count", Get_Blend_Shape_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_get_blend_shape_name", Get_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Set_Blend_Shape_Name /= null then
            Registry.Add_Virtual (Class, "_set_blend_shape_name", Set_Blend_Shape_Name_Thunk'Unrestricted_Access);
         end if;
         if Get_Aabb /= null then
            Registry.Add_Virtual (Class, "_get_aabb", Get_Aabb_Thunk'Unrestricted_Access);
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
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TextMesh", Godot.TextMesh.TextMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TextMesh;
