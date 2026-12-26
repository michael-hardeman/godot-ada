--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;
with Godot.Virtuals.StyleBox;

package body Godot.StyleBoxLine is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.StyleBoxLine.StyleBoxLine do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return StyleBoxLine'Class is
   begin
      return StyleBoxLine'Class (Runtime.Construct_Object ("StyleBoxLine", StyleBoxLine'Tag));
   end Create;

   Set_Color_Bind : Runtime.Method_Cache;

   procedure Set_Color (Self : Godot.StyleBoxLine.StyleBoxLine; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Color_Bind, "StyleBoxLine", "set_color", 2920490490, Runtime.Not_Null (Godot.Handle (Self)),
         [Color_Value_Argument'Address], System.Null_Address);
   end Set_Color;

   Get_Color_Bind : Runtime.Method_Cache;

   function Get_Color (Self : Godot.StyleBoxLine.StyleBoxLine) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Color_Bind, "StyleBoxLine", "get_color", 3444240500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Color;

   Set_Thickness_Bind : Runtime.Method_Cache;

   procedure Set_Thickness (Self : Godot.StyleBoxLine.StyleBoxLine; Thickness : Integer) is
      Thickness_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Thickness);
   begin
      Runtime.Call (Set_Thickness_Bind, "StyleBoxLine", "set_thickness", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Thickness_Argument'Address], System.Null_Address);
   end Set_Thickness;

   Get_Thickness_Bind : Runtime.Method_Cache;

   function Get_Thickness (Self : Godot.StyleBoxLine.StyleBoxLine) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Thickness_Bind, "StyleBoxLine", "get_thickness", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Thickness;

   Set_Grow_Begin_Bind : Runtime.Method_Cache;

   procedure Set_Grow_Begin (Self : Godot.StyleBoxLine.StyleBoxLine; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Grow_Begin_Bind, "StyleBoxLine", "set_grow_begin", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Grow_Begin;

   Get_Grow_Begin_Bind : Runtime.Method_Cache;

   function Get_Grow_Begin (Self : Godot.StyleBoxLine.StyleBoxLine) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Grow_Begin_Bind, "StyleBoxLine", "get_grow_begin", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Grow_Begin;

   Set_Grow_End_Bind : Runtime.Method_Cache;

   procedure Set_Grow_End (Self : Godot.StyleBoxLine.StyleBoxLine; Offset : Float) is
      Offset_Argument : aliased constant Long_Float := Long_Float (Offset);
   begin
      Runtime.Call (Set_Grow_End_Bind, "StyleBoxLine", "set_grow_end", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address], System.Null_Address);
   end Set_Grow_End;

   Get_Grow_End_Bind : Runtime.Method_Cache;

   function Get_Grow_End (Self : Godot.StyleBoxLine.StyleBoxLine) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Grow_End_Bind, "StyleBoxLine", "get_grow_end", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Grow_End;

   Set_Vertical_Bind : Runtime.Method_Cache;

   procedure Set_Vertical (Self : Godot.StyleBoxLine.StyleBoxLine; Vertical : Boolean) is
      Vertical_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Vertical);
   begin
      Runtime.Call (Set_Vertical_Bind, "StyleBoxLine", "set_vertical", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Vertical_Argument'Address], System.Null_Address);
   end Set_Vertical;

   Is_Vertical_Bind : Runtime.Method_Cache;

   function Is_Vertical (Self : Godot.StyleBoxLine.StyleBoxLine) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Vertical_Bind, "StyleBoxLine", "is_vertical", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Vertical;

   package body Extension is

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
         Shared.Start_Class;
         if Draw /= null then
            Shared.Add_Virtual ("_draw", Draw_Thunk'Unrestricted_Access);
         end if;
         if Get_Draw_Rect /= null then
            Shared.Add_Virtual ("_get_draw_rect", Get_Draw_Rect_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Shared.Add_Virtual ("_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Test_Mask /= null then
            Shared.Add_Virtual ("_test_mask", Test_Mask_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("StyleBoxLine", Godot.StyleBoxLine.StyleBoxLine'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.StyleBoxLine;
