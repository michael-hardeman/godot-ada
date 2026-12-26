--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.StyleBox;

package body Godot.StyleBoxTexture is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StyleBoxTexture.StyleBoxTexture do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StyleBoxTexture'Class is
   begin
      return StyleBoxTexture'Class (Runtime.Construct_Object ("StyleBoxTexture", StyleBoxTexture'Tag, Counted => True));
   end Create;

   Set_Texture_Bind : Runtime.Method_Cache;

   procedure Set_Texture (Self : Godot.StyleBoxTexture.StyleBoxTexture; Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Texture_Bind, "StyleBoxTexture", "set_texture", 4051416890, Godot.Handle (Self),
         [Texture_Argument'Address], System.Null_Address);
   end Set_Texture;

   Get_Texture_Bind : Runtime.Method_Cache;

   function Get_Texture (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Texture2D.Texture2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Texture_Bind, "StyleBoxTexture", "get_texture", 3635182373, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
   end Get_Texture;

   Set_Texture_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side;
      Size   : Float) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Texture_Margin_Bind, "StyleBoxTexture", "set_texture_margin", 4290182280, Godot.Handle (Self),
         [Margin_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Set_Texture_Margin;

   Set_Texture_Margin_All_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Margin_All (Self : Godot.StyleBoxTexture.StyleBoxTexture; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Texture_Margin_All_Bind, "StyleBoxTexture", "set_texture_margin_all", 373806689,
         Godot.Handle (Self), [Size_Argument'Address], System.Null_Address);
   end Set_Texture_Margin_All;

   Get_Texture_Margin_Bind : Runtime.Method_Cache;

   function Get_Texture_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Texture_Margin_Bind, "StyleBoxTexture", "get_texture_margin", 2869120046, Godot.Handle (Self),
         [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Texture_Margin;

   Set_Expand_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Expand_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side;
      Size   : Float) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Expand_Margin_Bind, "StyleBoxTexture", "set_expand_margin", 4290182280, Godot.Handle (Self),
         [Margin_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Set_Expand_Margin;

   Set_Expand_Margin_All_Bind : Runtime.Method_Cache;

   procedure Set_Expand_Margin_All (Self : Godot.StyleBoxTexture.StyleBoxTexture; Size : Float) is
      Size_Argument : aliased constant Long_Float := Long_Float (Size);
   begin
      Runtime.Call (Set_Expand_Margin_All_Bind, "StyleBoxTexture", "set_expand_margin_all", 373806689,
         Godot.Handle (Self), [Size_Argument'Address], System.Null_Address);
   end Set_Expand_Margin_All;

   Get_Expand_Margin_Bind : Runtime.Method_Cache;

   function Get_Expand_Margin
     (Self   : Godot.StyleBoxTexture.StyleBoxTexture;
      Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Expand_Margin_Bind, "StyleBoxTexture", "get_expand_margin", 2869120046, Godot.Handle (Self),
         [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Expand_Margin;

   Set_Region_Rect_Bind : Runtime.Method_Cache;

   procedure Set_Region_Rect (Self : Godot.StyleBoxTexture.StyleBoxTexture; Region : Godot.Rect2) is
      Region_Argument : aliased constant Godot.Rect2 := Region;
   begin
      Runtime.Call (Set_Region_Rect_Bind, "StyleBoxTexture", "set_region_rect", 2046264180, Godot.Handle (Self),
         [Region_Argument'Address], System.Null_Address);
   end Set_Region_Rect;

   Get_Region_Rect_Bind : Runtime.Method_Cache;

   function Get_Region_Rect (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Region_Rect_Bind, "StyleBoxTexture", "get_region_rect", 1639390495, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Region_Rect;

   Set_Draw_Center_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Center (Self : Godot.StyleBoxTexture.StyleBoxTexture; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Center_Bind, "StyleBoxTexture", "set_draw_center", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Center;

   Is_Draw_Center_Enabled_Bind : Runtime.Method_Cache;

   function Is_Draw_Center_Enabled (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Draw_Center_Enabled_Bind, "StyleBoxTexture", "is_draw_center_enabled", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Draw_Center_Enabled;

   Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Modulate (Self : Godot.StyleBoxTexture.StyleBoxTexture; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Modulate_Bind, "StyleBoxTexture", "set_modulate", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Modulate;

   Get_Modulate_Bind : Runtime.Method_Cache;

   function Get_Modulate (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Modulate_Bind, "StyleBoxTexture", "get_modulate", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Modulate;

   Set_H_Axis_Stretch_Mode_Bind : Runtime.Method_Cache;

   procedure Set_H_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture;
      Mode : Godot.StyleBoxTexture.AxisStretchMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.StyleBoxTexture.AxisStretchMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_H_Axis_Stretch_Mode_Bind, "StyleBoxTexture", "set_h_axis_stretch_mode", 2965538783,
         Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_H_Axis_Stretch_Mode;

   Get_H_Axis_Stretch_Mode_Bind : Runtime.Method_Cache;

   function Get_H_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.StyleBoxTexture.AxisStretchMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_H_Axis_Stretch_Mode_Bind, "StyleBoxTexture", "get_h_axis_stretch_mode", 3807744063,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StyleBoxTexture.AxisStretchMode'Enum_Val (Result);
   end Get_H_Axis_Stretch_Mode;

   Set_V_Axis_Stretch_Mode_Bind : Runtime.Method_Cache;

   procedure Set_V_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture;
      Mode : Godot.StyleBoxTexture.AxisStretchMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.StyleBoxTexture.AxisStretchMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_V_Axis_Stretch_Mode_Bind, "StyleBoxTexture", "set_v_axis_stretch_mode", 2965538783,
         Godot.Handle (Self), [Mode_Argument'Address], System.Null_Address);
   end Set_V_Axis_Stretch_Mode;

   Get_V_Axis_Stretch_Mode_Bind : Runtime.Method_Cache;

   function Get_V_Axis_Stretch_Mode
     (Self : Godot.StyleBoxTexture.StyleBoxTexture) return Godot.StyleBoxTexture.AxisStretchMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_V_Axis_Stretch_Mode_Bind, "StyleBoxTexture", "get_v_axis_stretch_mode", 3807744063,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StyleBoxTexture.AxisStretchMode'Enum_Val (Result);
   end Get_V_Axis_Stretch_Mode;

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
      Draw_Callback :
        access procedure
          (Self           : in out Extended;
           To_Canvas_Item : Godot.RID;
           Rect           : Godot.Rect2) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.StyleBox.Draw
          (Extended, Draw_Callback);
      Get_Draw_Rect_Callback :
        access function
          (Self : in out Extended;
           Rect : Godot.Rect2)
          return Godot.Rect2 := Get_Draw_Rect;
      procedure Get_Draw_Rect_Thunk
        is new Godot.Virtuals.StyleBox.Get_Draw_Rect
          (Extended, Get_Draw_Rect_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.StyleBox.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Test_Mask_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2;
           Rect  : Godot.Rect2)
          return Boolean := Test_Mask;
      procedure Test_Mask_Thunk
        is new Godot.Virtuals.StyleBox.Test_Mask
          (Extended, Test_Mask_Callback);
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
         Class := Registry.New_Class (Name, "StyleBoxTexture", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Get_Draw_Rect /= null then
            Registry.Add_Virtual (Class, "_get_draw_rect", Get_Draw_Rect_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Test_Mask /= null then
            Registry.Add_Virtual (Class, "_test_mask", Test_Mask_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("StyleBoxTexture", Godot.StyleBoxTexture.StyleBoxTexture'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StyleBoxTexture;
