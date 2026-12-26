--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CanvasItem;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;
with Godot.Virtuals.StyleBox;

package body Godot.StyleBox is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StyleBox.StyleBox do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StyleBox'Class is
   begin
      return StyleBox'Class (Runtime.Construct_Object ("StyleBox", StyleBox'Tag, Counted => True));
   end Create;

   Get_Minimum_Size_Bind : Runtime.Method_Cache;

   function Get_Minimum_Size (Self : Godot.StyleBox.StyleBox) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Minimum_Size_Bind, "StyleBox", "get_minimum_size", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Minimum_Size;

   Set_Content_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Content_Margin
     (Self   : Godot.StyleBox.StyleBox;
      Margin : Godot.Global_Scope.Side;
      Offset : Float) is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Content_Margin_Bind, "StyleBox", "set_content_margin", 4290182280, Godot.Handle (Self),
         [Margin_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Set_Content_Margin;

   Set_Content_Margin_All_Bind : Runtime.Method_Cache;

   procedure Set_Content_Margin_All (Self : Godot.StyleBox.StyleBox; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Content_Margin_All_Bind, "StyleBox", "set_content_margin_all", 373806689, Godot.Handle (Self),
         [Offset_Argument'Address], System.Null_Address);
   end Set_Content_Margin_All;

   Get_Content_Margin_Bind : Runtime.Method_Cache;

   function Get_Content_Margin (Self : Godot.StyleBox.StyleBox; Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Content_Margin_Bind, "StyleBox", "get_content_margin", 2869120046, Godot.Handle (Self),
         [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Content_Margin;

   Get_Margin_Bind : Runtime.Method_Cache;

   function Get_Margin (Self : Godot.StyleBox.StyleBox; Margin : Godot.Global_Scope.Side) return Float is
      Margin_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Side'Enum_Rep (Margin);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Margin_Bind, "StyleBox", "get_margin", 2869120046, Godot.Handle (Self),
         [Margin_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Margin;

   Get_Offset_Bind : Runtime.Method_Cache;

   function Get_Offset (Self : Godot.StyleBox.StyleBox) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Offset_Bind, "StyleBox", "get_offset", 3341600327, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Offset;

   Draw_Bind : Runtime.Method_Cache;

   procedure Draw
     (Self        : Godot.StyleBox.StyleBox;
      Canvas_Item : Godot.RID;
      Rect        : Godot.Rect2) is
      Canvas_Item_Argument : aliased constant Godot.RID := Canvas_Item;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Draw_Bind, "StyleBox", "draw", 2275962004, Godot.Handle (Self), [Canvas_Item_Argument'Address,
         Rect_Argument'Address], System.Null_Address);
   end Draw;

   Get_Current_Item_Drawn_Bind : Runtime.Method_Cache;

   function Get_Current_Item_Drawn (Self : Godot.StyleBox.StyleBox) return Godot.CanvasItem.CanvasItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Current_Item_Drawn_Bind, "StyleBox", "get_current_item_drawn", 3213695180,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItem.CanvasItem'Class (Runtime.Wrap (Result, Godot.CanvasItem.CanvasItem'Tag,
         Counted => False, Owned => True));
   end Get_Current_Item_Drawn;

   Test_Mask_Bind : Runtime.Method_Cache;

   function Test_Mask
     (Self  : Godot.StyleBox.StyleBox;
      Point : Godot.Vector2;
      Rect  : Godot.Rect2) return Boolean is
      Point_Argument : aliased constant Godot.Vector2 := Point;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Test_Mask_Bind, "StyleBox", "test_mask", 3735564539, Godot.Handle (Self), [Point_Argument'Address,
         Rect_Argument'Address], Result'Address);
      return Result /= 0;
   end Test_Mask;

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
         Class := Registry.New_Class (Name, "StyleBox", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("StyleBox", Godot.StyleBox.StyleBox'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.StyleBox;
