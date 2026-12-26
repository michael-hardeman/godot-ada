--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.JavaObject;
with Godot.Runtime;
with Godot.SubViewport;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;

package body Godot.OpenXRCompositionLayer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Layer_Viewport_Bind : Runtime.Method_Cache;

   procedure Set_Layer_Viewport
     (Self     : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Viewport : Godot.SubViewport.SubViewport'Class) is
      Viewport_Argument : aliased constant System.Address := Godot.Handle (Viewport);
   begin
      Runtime.Call (Set_Layer_Viewport_Bind, "OpenXRCompositionLayer", "set_layer_viewport", 3888077664,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Argument'Address], System.Null_Address);
   end Set_Layer_Viewport;

   Get_Layer_Viewport_Bind : Runtime.Method_Cache;

   function Get_Layer_Viewport
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.SubViewport.SubViewport'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Layer_Viewport_Bind, "OpenXRCompositionLayer", "get_layer_viewport", 3750751911,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.SubViewport.SubViewport'Class (Runtime.Wrap (Result, Godot.SubViewport.SubViewport'Tag,
         Owned => False));
   end Get_Layer_Viewport;

   Set_Use_Android_Surface_Bind : Runtime.Method_Cache;

   procedure Set_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Android_Surface_Bind, "OpenXRCompositionLayer", "set_use_android_surface", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Android_Surface;

   Get_Use_Android_Surface_Bind : Runtime.Method_Cache;

   function Get_Use_Android_Surface (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Android_Surface_Bind, "OpenXRCompositionLayer", "get_use_android_surface", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Android_Surface;

   Set_Android_Surface_Size_Bind : Runtime.Method_Cache;

   procedure Set_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Android_Surface_Size_Bind, "OpenXRCompositionLayer", "set_android_surface_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Android_Surface_Size;

   Get_Android_Surface_Size_Bind : Runtime.Method_Cache;

   function Get_Android_Surface_Size
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Android_Surface_Size_Bind, "OpenXRCompositionLayer", "get_android_surface_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Android_Surface_Size;

   Set_Enable_Hole_Punch_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Hole_Punch_Bind, "OpenXRCompositionLayer", "set_enable_hole_punch", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Hole_Punch;

   Get_Enable_Hole_Punch_Bind : Runtime.Method_Cache;

   function Get_Enable_Hole_Punch (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Enable_Hole_Punch_Bind, "OpenXRCompositionLayer", "get_enable_hole_punch", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Enable_Hole_Punch;

   Set_Sort_Order_Bind : Runtime.Method_Cache;

   procedure Set_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Order : Integer) is
      Order_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Order);
   begin
      Runtime.Call (Set_Sort_Order_Bind, "OpenXRCompositionLayer", "set_sort_order", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Order_Argument'Address], System.Null_Address);
   end Set_Sort_Order;

   Get_Sort_Order_Bind : Runtime.Method_Cache;

   function Get_Sort_Order (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Sort_Order_Bind, "OpenXRCompositionLayer", "get_sort_order", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Sort_Order;

   Set_Alpha_Blend_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Alpha_Blend_Bind, "OpenXRCompositionLayer", "set_alpha_blend", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Alpha_Blend;

   Get_Alpha_Blend_Bind : Runtime.Method_Cache;

   function Get_Alpha_Blend (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Alpha_Blend_Bind, "OpenXRCompositionLayer", "get_alpha_blend", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Alpha_Blend;

   Get_Android_Surface_Bind : Runtime.Method_Cache;

   function Get_Android_Surface
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.JavaObject.JavaObject'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Android_Surface_Bind, "OpenXRCompositionLayer", "get_android_surface", 3277089691,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.JavaObject.JavaObject'Class (Runtime.Wrap (Result, Godot.JavaObject.JavaObject'Tag, Owned => True));
   end Get_Android_Surface;

   Is_Natively_Supported_Bind : Runtime.Method_Cache;

   function Is_Natively_Supported (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Natively_Supported_Bind, "OpenXRCompositionLayer", "is_natively_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Natively_Supported;

   Is_Protected_Content_Bind : Runtime.Method_Cache;

   function Is_Protected_Content (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Protected_Content_Bind, "OpenXRCompositionLayer", "is_protected_content", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Protected_Content;

   Set_Protected_Content_Bind : Runtime.Method_Cache;

   procedure Set_Protected_Content
     (Self              : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Protected_Content : Boolean) is
      Protected_Content_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Protected_Content);
   begin
      Runtime.Call (Set_Protected_Content_Bind, "OpenXRCompositionLayer", "set_protected_content", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Protected_Content_Argument'Address], System.Null_Address);
   end Set_Protected_Content;

   Set_Min_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Filter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Min_Filter_Bind, "OpenXRCompositionLayer", "set_min_filter", 3653437593,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Min_Filter;

   Get_Min_Filter_Bind : Runtime.Method_Cache;

   function Get_Min_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Min_Filter_Bind, "OpenXRCompositionLayer", "get_min_filter", 845677307,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Filter'Enum_Val (Result);
   end Get_Min_Filter;

   Set_Mag_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Filter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Filter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Mag_Filter_Bind, "OpenXRCompositionLayer", "set_mag_filter", 3653437593,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Mag_Filter;

   Get_Mag_Filter_Bind : Runtime.Method_Cache;

   function Get_Mag_Filter
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Filter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mag_Filter_Bind, "OpenXRCompositionLayer", "get_mag_filter", 845677307,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Filter'Enum_Val (Result);
   end Get_Mag_Filter;

   Set_Mipmap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.MipmapMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.MipmapMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Mipmap_Mode_Bind, "OpenXRCompositionLayer", "set_mipmap_mode", 3271133183,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Mipmap_Mode;

   Get_Mipmap_Mode_Bind : Runtime.Method_Cache;

   function Get_Mipmap_Mode
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.MipmapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mipmap_Mode_Bind, "OpenXRCompositionLayer", "get_mipmap_mode", 3962697095,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.MipmapMode'Enum_Val (Result);
   end Get_Mipmap_Mode;

   Set_Horizontal_Wrap_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Wrap'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Horizontal_Wrap_Bind, "OpenXRCompositionLayer", "set_horizontal_wrap", 15634990,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Horizontal_Wrap;

   Get_Horizontal_Wrap_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Wrap_Bind, "OpenXRCompositionLayer", "get_horizontal_wrap", 2798816834,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Wrap'Enum_Val (Result);
   end Get_Horizontal_Wrap;

   Set_Vertical_Wrap_Bind : Runtime.Method_Cache;

   procedure Set_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Wrap) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Wrap'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Vertical_Wrap_Bind, "OpenXRCompositionLayer", "set_vertical_wrap", 15634990,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Vertical_Wrap;

   Get_Vertical_Wrap_Bind : Runtime.Method_Cache;

   function Get_Vertical_Wrap
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Wrap is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertical_Wrap_Bind, "OpenXRCompositionLayer", "get_vertical_wrap", 2798816834,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Wrap'Enum_Val (Result);
   end Get_Vertical_Wrap;

   Set_Red_Swizzle_Bind : Runtime.Method_Cache;

   procedure Set_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Swizzle'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Red_Swizzle_Bind, "OpenXRCompositionLayer", "set_red_swizzle", 741598951,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Red_Swizzle;

   Get_Red_Swizzle_Bind : Runtime.Method_Cache;

   function Get_Red_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Red_Swizzle_Bind, "OpenXRCompositionLayer", "get_red_swizzle", 2334776767,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Swizzle'Enum_Val (Result);
   end Get_Red_Swizzle;

   Set_Green_Swizzle_Bind : Runtime.Method_Cache;

   procedure Set_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Swizzle'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Green_Swizzle_Bind, "OpenXRCompositionLayer", "set_green_swizzle", 741598951,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Green_Swizzle;

   Get_Green_Swizzle_Bind : Runtime.Method_Cache;

   function Get_Green_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Green_Swizzle_Bind, "OpenXRCompositionLayer", "get_green_swizzle", 2334776767,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Swizzle'Enum_Val (Result);
   end Get_Green_Swizzle;

   Set_Blue_Swizzle_Bind : Runtime.Method_Cache;

   procedure Set_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Swizzle'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Blue_Swizzle_Bind, "OpenXRCompositionLayer", "set_blue_swizzle", 741598951,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Blue_Swizzle;

   Get_Blue_Swizzle_Bind : Runtime.Method_Cache;

   function Get_Blue_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Blue_Swizzle_Bind, "OpenXRCompositionLayer", "get_blue_swizzle", 2334776767,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Swizzle'Enum_Val (Result);
   end Get_Blue_Swizzle;

   Set_Alpha_Swizzle_Bind : Runtime.Method_Cache;

   procedure Set_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Mode : Godot.OpenXRCompositionLayer.Swizzle) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.OpenXRCompositionLayer.Swizzle'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Alpha_Swizzle_Bind, "OpenXRCompositionLayer", "set_alpha_swizzle", 741598951,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Alpha_Swizzle;

   Get_Alpha_Swizzle_Bind : Runtime.Method_Cache;

   function Get_Alpha_Swizzle
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.Swizzle is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Alpha_Swizzle_Bind, "OpenXRCompositionLayer", "get_alpha_swizzle", 2334776767,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.Swizzle'Enum_Val (Result);
   end Get_Alpha_Swizzle;

   Set_Max_Anisotropy_Bind : Runtime.Method_Cache;

   procedure Set_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Value : Float) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
   begin
      Runtime.Call (Set_Max_Anisotropy_Bind, "OpenXRCompositionLayer", "set_max_anisotropy", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address], System.Null_Address);
   end Set_Max_Anisotropy;

   Get_Max_Anisotropy_Bind : Runtime.Method_Cache;

   function Get_Max_Anisotropy (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Anisotropy_Bind, "OpenXRCompositionLayer", "get_max_anisotropy", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Anisotropy;

   Set_Border_Color_Bind : Runtime.Method_Cache;

   procedure Set_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Border_Color_Bind, "OpenXRCompositionLayer", "set_border_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Border_Color;

   Get_Border_Color_Bind : Runtime.Method_Cache;

   function Get_Border_Color (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Border_Color_Bind, "OpenXRCompositionLayer", "get_border_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Border_Color;

   Set_Eye_Visibility_Bind : Runtime.Method_Cache;

   procedure Set_Eye_Visibility
     (Self           : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Eye_Visibility : Godot.OpenXRCompositionLayer.EyeVisibility) is
      Eye_Visibility_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRCompositionLayer.EyeVisibility'Enum_Rep (Eye_Visibility);
   begin
      Runtime.Call (Set_Eye_Visibility_Bind, "OpenXRCompositionLayer", "set_eye_visibility", 156391336,
         Runtime.Not_Null (Godot.Handle (Self)), [Eye_Visibility_Argument'Address], System.Null_Address);
   end Set_Eye_Visibility;

   Get_Eye_Visibility_Bind : Runtime.Method_Cache;

   function Get_Eye_Visibility
     (Self : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer) return Godot.OpenXRCompositionLayer.EyeVisibility is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Eye_Visibility_Bind, "OpenXRCompositionLayer", "get_eye_visibility", 467669000,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRCompositionLayer.EyeVisibility'Enum_Val (Result);
   end Get_Eye_Visibility;

   Intersects_Ray_Bind : Runtime.Method_Cache;

   function Intersects_Ray
     (Self      : Godot.OpenXRCompositionLayer.OpenXRCompositionLayer;
      Origin    : Godot.Vector3;
      Direction : Godot.Vector3) return Godot.Vector2 is
      Origin_Argument : aliased constant Godot.Vector3 := Origin;
      Direction_Argument : aliased constant Godot.Vector3 := Direction;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Intersects_Ray_Bind, "OpenXRCompositionLayer", "intersects_ray", 1091262597,
         Runtime.Not_Null (Godot.Handle (Self)), [Origin_Argument'Address, Direction_Argument'Address], Result'Address);
      return Result;
   end Intersects_Ray;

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
      Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.Node.Process
          (Extended, Process_Callback);
      Physics_Process_Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := Physics_Process;
      procedure Physics_Process_Thunk
        is new Godot.Virtuals.Node.Physics_Process
          (Extended, Physics_Process_Callback);
      Enter_Tree_Callback :
        access procedure
          (Self : in out Extended) := Enter_Tree;
      procedure Enter_Tree_Thunk
        is new Godot.Virtuals.Node.Enter_Tree
          (Extended, Enter_Tree_Callback);
      Exit_Tree_Callback :
        access procedure
          (Self : in out Extended) := Exit_Tree;
      procedure Exit_Tree_Thunk
        is new Godot.Virtuals.Node.Exit_Tree
          (Extended, Exit_Tree_Callback);
      Ready_Callback :
        access procedure
          (Self : in out Extended) := Ready;
      procedure Ready_Thunk
        is new Godot.Virtuals.Node.Ready
          (Extended, Ready_Callback);
      Get_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Configuration_Warnings;
      procedure Get_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Configuration_Warnings
          (Extended, Get_Configuration_Warnings_Callback);
      Get_Accessibility_Configuration_Warnings_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Accessibility_Configuration_Warnings;
      procedure Get_Accessibility_Configuration_Warnings_Thunk
        is new Godot.Virtuals.Node.Get_Accessibility_Configuration_Warnings
          (Extended, Get_Accessibility_Configuration_Warnings_Callback);
      Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Input;
      procedure Input_Thunk
        is new Godot.Virtuals.Node.Input
          (Extended, Input_Callback);
      Shortcut_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Shortcut_Input;
      procedure Shortcut_Input_Thunk
        is new Godot.Virtuals.Node.Shortcut_Input
          (Extended, Shortcut_Input_Callback);
      Unhandled_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Input;
      procedure Unhandled_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Input
          (Extended, Unhandled_Input_Callback);
      Unhandled_Key_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Unhandled_Key_Input;
      procedure Unhandled_Key_Input_Thunk
        is new Godot.Virtuals.Node.Unhandled_Key_Input
          (Extended, Unhandled_Key_Input_Callback);
      Get_Focused_Accessibility_Element_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Focused_Accessibility_Element;
      procedure Get_Focused_Accessibility_Element_Thunk
        is new Godot.Virtuals.Node.Get_Focused_Accessibility_Element
          (Extended, Get_Focused_Accessibility_Element_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "OpenXRCompositionLayer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Process /= null then
            Registry.Add_Virtual (Class, "_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Physics_Process /= null then
            Registry.Add_Virtual (Class, "_physics_process", Physics_Process_Thunk'Unrestricted_Access);
         end if;
         if Enter_Tree /= null then
            Registry.Add_Virtual (Class, "_enter_tree", Enter_Tree_Thunk'Unrestricted_Access);
         end if;
         if Exit_Tree /= null then
            Registry.Add_Virtual (Class, "_exit_tree", Exit_Tree_Thunk'Unrestricted_Access);
         end if;
         if Ready /= null then
            Registry.Add_Virtual (Class, "_ready", Ready_Thunk'Unrestricted_Access);
         end if;
         if Get_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_configuration_warnings",
              Get_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Configuration_Warnings /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_configuration_warnings",
              Get_Accessibility_Configuration_Warnings_Thunk'Unrestricted_Access);
         end if;
         if Input /= null then
            Registry.Add_Virtual (Class, "_input", Input_Thunk'Unrestricted_Access);
         end if;
         if Shortcut_Input /= null then
            Registry.Add_Virtual (Class, "_shortcut_input", Shortcut_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_input", Unhandled_Input_Thunk'Unrestricted_Access);
         end if;
         if Unhandled_Key_Input /= null then
            Registry.Add_Virtual (Class, "_unhandled_key_input", Unhandled_Key_Input_Thunk'Unrestricted_Access);
         end if;
         if Get_Focused_Accessibility_Element /= null then
            Registry.Add_Virtual (Class, "_get_focused_accessibility_element",
              Get_Focused_Accessibility_Element_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("OpenXRCompositionLayer", Godot.OpenXRCompositionLayer.OpenXRCompositionLayer'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OpenXRCompositionLayer;
