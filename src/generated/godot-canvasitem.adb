--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CanvasLayer;
with Godot.Font;
with Godot.InputEvent;
with Godot.Material;
with Godot.Mesh;
with Godot.MultiMesh;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.Virtuals;
with Godot.World2D;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Node;

package body Godot.CanvasItem is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.CanvasItem.CanvasItem do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Canvas_Item_Bind : Runtime.Method_Cache;

   function Get_Canvas_Item (Self : Godot.CanvasItem.CanvasItem) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Canvas_Item_Bind, "CanvasItem", "get_canvas_item", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Canvas_Item;

   Set_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Visible (Self : Godot.CanvasItem.CanvasItem; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Visible_Bind, "CanvasItem", "set_visible", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Visible_Argument'Address], System.Null_Address);
   end Set_Visible;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "CanvasItem", "is_visible", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

   Is_Visible_In_Tree_Bind : Runtime.Method_Cache;

   function Is_Visible_In_Tree (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_In_Tree_Bind, "CanvasItem", "is_visible_in_tree", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible_In_Tree;

   Show_Bind : Runtime.Method_Cache;

   procedure Show (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Show_Bind, "CanvasItem", "show", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show;

   Hide_Bind : Runtime.Method_Cache;

   procedure Hide (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Hide_Bind, "CanvasItem", "hide", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Hide;

   Queue_Redraw_Bind : Runtime.Method_Cache;

   procedure Queue_Redraw (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Queue_Redraw_Bind, "CanvasItem", "queue_redraw", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Queue_Redraw;

   Move_To_Front_Bind : Runtime.Method_Cache;

   procedure Move_To_Front (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Move_To_Front_Bind, "CanvasItem", "move_to_front", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Move_To_Front;

   Set_As_Top_Level_Bind : Runtime.Method_Cache;

   procedure Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_As_Top_Level_Bind, "CanvasItem", "set_as_top_level", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_As_Top_Level;

   Is_Set_As_Top_Level_Bind : Runtime.Method_Cache;

   function Is_Set_As_Top_Level (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Set_As_Top_Level_Bind, "CanvasItem", "is_set_as_top_level", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Set_As_Top_Level;

   Set_Light_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Light_Mask (Self : Godot.CanvasItem.CanvasItem; Light_Mask : Integer) is
      Light_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Light_Mask);
   begin
      Runtime.Call (Set_Light_Mask_Bind, "CanvasItem", "set_light_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Light_Mask_Argument'Address], System.Null_Address);
   end Set_Light_Mask;

   Get_Light_Mask_Bind : Runtime.Method_Cache;

   function Get_Light_Mask (Self : Godot.CanvasItem.CanvasItem) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Light_Mask_Bind, "CanvasItem", "get_light_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Light_Mask;

   Set_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Modulate (Self : Godot.CanvasItem.CanvasItem; Modulate : Godot.Color) is
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Modulate_Bind, "CanvasItem", "set_modulate", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Modulate_Argument'Address], System.Null_Address);
   end Set_Modulate;

   Get_Modulate_Bind : Runtime.Method_Cache;

   function Get_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Modulate_Bind, "CanvasItem", "get_modulate", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Modulate;

   Set_Self_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Self_Modulate (Self : Godot.CanvasItem.CanvasItem; Self_Modulate : Godot.Color) is
      Self_Modulate_Argument : aliased constant Godot.Color := Self_Modulate;
   begin
      Runtime.Call (Set_Self_Modulate_Bind, "CanvasItem", "set_self_modulate", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Self_Modulate_Argument'Address], System.Null_Address);
   end Set_Self_Modulate;

   Get_Self_Modulate_Bind : Runtime.Method_Cache;

   function Get_Self_Modulate (Self : Godot.CanvasItem.CanvasItem) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Self_Modulate_Bind, "CanvasItem", "get_self_modulate", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Self_Modulate;

   Set_Z_Index_Bind : Runtime.Method_Cache;

   procedure Set_Z_Index (Self : Godot.CanvasItem.CanvasItem; Z_Index : Integer) is
      Z_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Z_Index);
   begin
      Runtime.Call (Set_Z_Index_Bind, "CanvasItem", "set_z_index", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Z_Index_Argument'Address], System.Null_Address);
   end Set_Z_Index;

   Get_Z_Index_Bind : Runtime.Method_Cache;

   function Get_Z_Index (Self : Godot.CanvasItem.CanvasItem) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Z_Index_Bind, "CanvasItem", "get_z_index", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Z_Index;

   Set_Z_As_Relative_Bind : Runtime.Method_Cache;

   procedure Set_Z_As_Relative (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Z_As_Relative_Bind, "CanvasItem", "set_z_as_relative", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Z_As_Relative;

   Is_Z_Relative_Bind : Runtime.Method_Cache;

   function Is_Z_Relative (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Z_Relative_Bind, "CanvasItem", "is_z_relative", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Z_Relative;

   Set_Y_Sort_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Y_Sort_Enabled_Bind, "CanvasItem", "set_y_sort_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Y_Sort_Enabled;

   Is_Y_Sort_Enabled_Bind : Runtime.Method_Cache;

   function Is_Y_Sort_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Y_Sort_Enabled_Bind, "CanvasItem", "is_y_sort_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Y_Sort_Enabled;

   Set_Draw_Behind_Parent_Bind : Runtime.Method_Cache;

   procedure Set_Draw_Behind_Parent (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Draw_Behind_Parent_Bind, "CanvasItem", "set_draw_behind_parent", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Draw_Behind_Parent;

   Is_Draw_Behind_Parent_Enabled_Bind : Runtime.Method_Cache;

   function Is_Draw_Behind_Parent_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Draw_Behind_Parent_Enabled_Bind, "CanvasItem", "is_draw_behind_parent_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Draw_Behind_Parent_Enabled;

   Draw_Line_Bind : Runtime.Method_Cache;

   procedure Draw_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      From_Argument : aliased constant Godot.Vector2 := From;
      To_Argument : aliased constant Godot.Vector2 := To;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Line_Bind, "CanvasItem", "draw_line", 1562330099, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Argument'Address, To_Argument'Address, Color_Value_Argument'Address, Width_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Line;

   Draw_Dashed_Line_Bind : Runtime.Method_Cache;

   procedure Draw_Dashed_Line
     (Self        : Godot.CanvasItem.CanvasItem;
      From        : Godot.Vector2;
      To          : Godot.Vector2;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Dash        : Float := 2.0;
      Aligned     : Boolean := True;
      Antialiased : Boolean := False) is
      From_Argument : aliased constant Godot.Vector2 := From;
      To_Argument : aliased constant Godot.Vector2 := To;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Dash_Argument : aliased constant Long_Float := Long_Float (Dash);
      Aligned_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Aligned);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Dashed_Line_Bind, "CanvasItem", "draw_dashed_line", 3653831622,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address, To_Argument'Address,
         Color_Value_Argument'Address, Width_Argument'Address, Dash_Argument'Address, Aligned_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Dashed_Line;

   Draw_Polyline_Bind : Runtime.Method_Cache;

   procedure Draw_Polyline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Polyline_Bind, "CanvasItem", "draw_polyline", 3797364428,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Color_Value_Argument'Address,
         Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Draw_Polyline;

   Draw_Polyline_Colors_Bind : Runtime.Method_Cache;

   procedure Draw_Polyline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Polyline_Colors_Bind, "CanvasItem", "draw_polyline_colors", 2311979562,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Draw_Polyline_Colors;

   Draw_Ellipse_Arc_Bind : Runtime.Method_Cache;

   procedure Draw_Ellipse_Arc
     (Self        : Godot.CanvasItem.CanvasItem;
      Center      : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Start_Angle : Float;
      End_Angle   : Float;
      Point_Count : Integer;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Center_Argument : aliased constant Godot.Vector2 := Center;
      Major_Argument : aliased constant Long_Float := Long_Float (Major);
      Minor_Argument : aliased constant Long_Float := Long_Float (Minor);
      Start_Angle_Argument : aliased constant Long_Float := Long_Float (Start_Angle);
      End_Angle_Argument : aliased constant Long_Float := Long_Float (End_Angle);
      Point_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Count);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Ellipse_Arc_Bind, "CanvasItem", "draw_ellipse_arc", 936174114,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Argument'Address, Major_Argument'Address,
         Minor_Argument'Address, Start_Angle_Argument'Address, End_Angle_Argument'Address,
         Point_Count_Argument'Address, Color_Value_Argument'Address, Width_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Ellipse_Arc;

   Draw_Arc_Bind : Runtime.Method_Cache;

   procedure Draw_Arc
     (Self        : Godot.CanvasItem.CanvasItem;
      Center      : Godot.Vector2;
      Radius      : Float;
      Start_Angle : Float;
      End_Angle   : Float;
      Point_Count : Integer;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Center_Argument : aliased constant Godot.Vector2 := Center;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Start_Angle_Argument : aliased constant Long_Float := Long_Float (Start_Angle);
      End_Angle_Argument : aliased constant Long_Float := Long_Float (End_Angle);
      Point_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Point_Count);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Arc_Bind, "CanvasItem", "draw_arc", 4140652635, Runtime.Not_Null (Godot.Handle (Self)),
         [Center_Argument'Address, Radius_Argument'Address, Start_Angle_Argument'Address, End_Angle_Argument'Address,
         Point_Count_Argument'Address, Color_Value_Argument'Address, Width_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Arc;

   Draw_Multiline_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Multiline_Bind, "CanvasItem", "draw_multiline", 3797364428,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Color_Value_Argument'Address,
         Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Draw_Multiline;

   Draw_Multiline_Colors_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline_Colors
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Colors      : Godot.PackedColorArray;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Multiline_Colors_Bind, "CanvasItem", "draw_multiline_colors", 2311979562,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Draw_Multiline_Colors;

   Draw_Rect_Bind : Runtime.Method_Cache;

   procedure Draw_Rect
     (Self        : Godot.CanvasItem.CanvasItem;
      Rect        : Godot.Rect2;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Filled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Filled);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Rect_Bind, "CanvasItem", "draw_rect", 2773573813, Runtime.Not_Null (Godot.Handle (Self)),
         [Rect_Argument'Address, Color_Value_Argument'Address, Filled_Argument'Address, Width_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Rect;

   Draw_Circle_Bind : Runtime.Method_Cache;

   procedure Draw_Circle
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Radius      : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Filled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Filled);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Circle_Bind, "CanvasItem", "draw_circle", 3153026596, Runtime.Not_Null (Godot.Handle (Self)),
         [Position_Argument'Address, Radius_Argument'Address, Color_Value_Argument'Address, Filled_Argument'Address,
         Width_Argument'Address, Antialiased_Argument'Address], System.Null_Address);
   end Draw_Circle;

   Draw_Ellipse_Bind : Runtime.Method_Cache;

   procedure Draw_Ellipse
     (Self        : Godot.CanvasItem.CanvasItem;
      Position    : Godot.Vector2;
      Major       : Float;
      Minor       : Float;
      Color_Value : Godot.Color;
      Filled      : Boolean := True;
      Width       : Float := -1.0;
      Antialiased : Boolean := False) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Major_Argument : aliased constant Long_Float := Long_Float (Major);
      Minor_Argument : aliased constant Long_Float := Long_Float (Minor);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Filled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Filled);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Antialiased_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Antialiased);
   begin
      Runtime.Call (Draw_Ellipse_Bind, "CanvasItem", "draw_ellipse", 3790774806,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Major_Argument'Address,
         Minor_Argument'Address, Color_Value_Argument'Address, Filled_Argument'Address, Width_Argument'Address,
         Antialiased_Argument'Address], System.Null_Address);
   end Draw_Ellipse;

   Draw_Texture_Bind : Runtime.Method_Cache;

   procedure Draw_Texture
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Position : Godot.Vector2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Draw_Texture_Bind, "CanvasItem", "draw_texture", 520200117,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Position_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Draw_Texture;

   Draw_Texture_Rect_Bind : Runtime.Method_Cache;

   procedure Draw_Texture_Rect
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Tile      : Boolean;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Tile_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Tile);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
   begin
      Runtime.Call (Draw_Texture_Rect_Bind, "CanvasItem", "draw_texture_rect", 3832805018,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Rect_Argument'Address,
         Tile_Argument'Address, Modulate_Argument'Address, Transpose_Argument'Address], System.Null_Address);
   end Draw_Texture_Rect;

   Draw_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Draw_Texture_Rect_Region
     (Self      : Godot.CanvasItem.CanvasItem;
      Texture   : Godot.Texture2D.Texture2D'Class;
      Rect      : Godot.Rect2;
      Src_Rect  : Godot.Rect2;
      Modulate  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Transpose : Boolean := False;
      Clip_Uv   : Boolean := True) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Transpose_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transpose);
      Clip_Uv_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Clip_Uv);
   begin
      Runtime.Call (Draw_Texture_Rect_Region_Bind, "CanvasItem", "draw_texture_rect_region", 3883821411,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Rect_Argument'Address,
         Src_Rect_Argument'Address, Modulate_Argument'Address, Transpose_Argument'Address, Clip_Uv_Argument'Address],
         System.Null_Address);
   end Draw_Texture_Rect_Region;

   Draw_Msdf_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Draw_Msdf_Texture_Rect_Region
     (Self        : Godot.CanvasItem.CanvasItem;
      Texture     : Godot.Texture2D.Texture2D'Class;
      Rect        : Godot.Rect2;
      Src_Rect    : Godot.Rect2;
      Modulate    : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline     : Long_Float := 0.0;
      Pixel_Range : Long_Float := 4.0;
      Scale       : Long_Float := 1.0) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Outline_Argument : aliased constant Long_Float := Outline;
      Pixel_Range_Argument : aliased constant Long_Float := Pixel_Range;
      Scale_Argument : aliased constant Long_Float := Scale;
   begin
      Runtime.Call (Draw_Msdf_Texture_Rect_Region_Bind, "CanvasItem", "draw_msdf_texture_rect_region", 4219163252,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Rect_Argument'Address,
         Src_Rect_Argument'Address, Modulate_Argument'Address, Outline_Argument'Address, Pixel_Range_Argument'Address,
         Scale_Argument'Address], System.Null_Address);
   end Draw_Msdf_Texture_Rect_Region;

   Draw_Lcd_Texture_Rect_Region_Bind : Runtime.Method_Cache;

   procedure Draw_Lcd_Texture_Rect_Region
     (Self     : Godot.CanvasItem.CanvasItem;
      Texture  : Godot.Texture2D.Texture2D'Class;
      Rect     : Godot.Rect2;
      Src_Rect : Godot.Rect2;
      Modulate : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Src_Rect_Argument : aliased constant Godot.Rect2 := Src_Rect;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Draw_Lcd_Texture_Rect_Region_Bind, "CanvasItem", "draw_lcd_texture_rect_region", 3212350954,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Rect_Argument'Address,
         Src_Rect_Argument'Address, Modulate_Argument'Address], System.Null_Address);
   end Draw_Lcd_Texture_Rect_Region;

   Draw_Style_Box_Bind : Runtime.Method_Cache;

   procedure Draw_Style_Box
     (Self      : Godot.CanvasItem.CanvasItem;
      Style_Box : Godot.StyleBox.StyleBox'Class;
      Rect      : Godot.Rect2) is
      Style_Box_Argument : aliased constant System.Address := Godot.Handle (Style_Box);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Draw_Style_Box_Bind, "CanvasItem", "draw_style_box", 388176283,
         Runtime.Not_Null (Godot.Handle (Self)), [Style_Box_Argument'Address, Rect_Argument'Address],
         System.Null_Address);
   end Draw_Style_Box;

   Draw_Primitive_Bind : Runtime.Method_Cache;

   procedure Draw_Primitive
     (Self    : Godot.CanvasItem.CanvasItem;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Draw_Primitive_Bind, "CanvasItem", "draw_primitive", 3288481815,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Primitive;

   procedure Draw_Primitive
     (Self   : Godot.CanvasItem.CanvasItem;
      Points : Godot.PackedVector2Array;
      Colors : Godot.PackedColorArray;
      Uvs    : Godot.PackedVector2Array) is
      Texture_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Draw_Primitive_Bind, "CanvasItem", "draw_primitive", 3288481815,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Primitive;

   Draw_Polygon_Bind : Runtime.Method_Cache;

   procedure Draw_Polygon
     (Self    : Godot.CanvasItem.CanvasItem;
      Points  : Godot.PackedVector2Array;
      Colors  : Godot.PackedColorArray;
      Uvs     : Godot.PackedVector2Array := Godot.Empty;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Draw_Polygon_Bind, "CanvasItem", "draw_polygon", 974537912,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Polygon;

   procedure Draw_Polygon
     (Self   : Godot.CanvasItem.CanvasItem;
      Points : Godot.PackedVector2Array;
      Colors : Godot.PackedColorArray;
      Uvs    : Godot.PackedVector2Array := Godot.Empty) is
      Texture_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Draw_Polygon_Bind, "CanvasItem", "draw_polygon", 974537912,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Colors.Value.Native'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Polygon;

   Draw_Colored_Polygon_Bind : Runtime.Method_Cache;

   procedure Draw_Colored_Polygon
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Uvs         : Godot.PackedVector2Array := Godot.Empty;
      Texture     : Godot.Texture2D.Texture2D'Class) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Draw_Colored_Polygon_Bind, "CanvasItem", "draw_colored_polygon", 15245644,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Color_Value_Argument'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Colored_Polygon;

   procedure Draw_Colored_Polygon
     (Self        : Godot.CanvasItem.CanvasItem;
      Points      : Godot.PackedVector2Array;
      Color_Value : Godot.Color;
      Uvs         : Godot.PackedVector2Array := Godot.Empty) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Texture_Argument : aliased constant System.Address := System.Null_Address;
   begin
      Runtime.Call (Draw_Colored_Polygon_Bind, "CanvasItem", "draw_colored_polygon", 15245644,
         Runtime.Not_Null (Godot.Handle (Self)), [Points.Value.Native'Address, Color_Value_Argument'Address,
         Uvs.Value.Native'Address, Texture_Argument'Address], System.Null_Address);
   end Draw_Colored_Polygon;

   Draw_String_Bind : Runtime.Method_Cache;

   procedure Draw_String
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Bind, "CanvasItem", "draw_string", 719605945, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address, Pos_Argument'Address, Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Modulate_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_String;

   procedure Draw_String
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Bind, "CanvasItem", "draw_string", 719605945, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address, Pos_Argument'Address, Text.Value.Native'Address, Alignment_Argument'Address,
         Width_Argument'Address, Font_Size_Argument'Address, Modulate_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_String;

   Draw_Multiline_String_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline_String
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Brk_Flags));
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Bind, "CanvasItem", "draw_multiline_string", 2341488182,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String;

   procedure Draw_Multiline_String
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Bind, "CanvasItem", "draw_multiline_string", 2341488182,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String;

   Draw_String_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_String_Outline
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Outline_Bind, "CanvasItem", "draw_string_outline", 707403449,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Size_Argument'Address, Modulate_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Draw_String_Outline;

   procedure Draw_String_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_String_Outline_Bind, "CanvasItem", "draw_string_outline", 707403449,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Size_Argument'Address, Modulate_Argument'Address, Justification_Flags_Argument'Address,
         Direction_Value_Argument'Address, Orientation_Value_Argument'Address, Oversampling_Argument'Address],
         System.Null_Address);
   end Draw_String_Outline;

   Draw_Multiline_String_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Multiline_String_Outline
     (Self                : Godot.CanvasItem.CanvasItem;
      Font_Value          : Godot.Font.Font'Class;
      Pos                 : Godot.Vector2;
      Text                : Godot.GString;
      Alignment           : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width               : Float := -1.0;
      Font_Size           : Integer := 16;
      Max_Lines           : Integer := -1;
      Size                : Integer := 1;
      Modulate            : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Brk_Flags           : Godot.TextServer.LineBreakFlag;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Direction_Value     : Godot.TextServer.Direction;
      Orientation_Value   : Godot.TextServer.Orientation;
      Oversampling        : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Brk_Flags));
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Direction'Enum_Rep (Direction_Value);
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.Orientation'Enum_Rep (Orientation_Value);
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Outline_Bind, "CanvasItem", "draw_multiline_string_outline", 3050414441,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Size_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String_Outline;

   procedure Draw_Multiline_String_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Text         : Godot.GString;
      Alignment    : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_LEFT;
      Width        : Float := -1.0;
      Font_Size    : Integer := 16;
      Max_Lines    : Integer := -1;
      Size         : Integer := 1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Max_Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Lines);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Brk_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 3;
      Direction_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Orientation_Value_Argument : aliased constant Interfaces.Integer_64 := 0;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Multiline_String_Outline_Bind, "CanvasItem", "draw_multiline_string_outline", 3050414441,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Text.Value.Native'Address, Alignment_Argument'Address, Width_Argument'Address, Font_Size_Argument'Address,
         Max_Lines_Argument'Address, Size_Argument'Address, Modulate_Argument'Address, Brk_Flags_Argument'Address,
         Justification_Flags_Argument'Address, Direction_Value_Argument'Address, Orientation_Value_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Multiline_String_Outline;

   Draw_Char_Bind : Runtime.Method_Cache;

   procedure Draw_Char
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Char_Bind, "CanvasItem", "draw_char", 1336210142, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address, Pos_Argument'Address, Char.Value.Native'Address, Font_Size_Argument'Address,
         Modulate_Argument'Address, Oversampling_Argument'Address], System.Null_Address);
   end Draw_Char;

   Draw_Char_Outline_Bind : Runtime.Method_Cache;

   procedure Draw_Char_Outline
     (Self         : Godot.CanvasItem.CanvasItem;
      Font_Value   : Godot.Font.Font'Class;
      Pos          : Godot.Vector2;
      Char         : Godot.GString;
      Font_Size    : Integer := 16;
      Size         : Integer := -1;
      Modulate     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Oversampling : Float := 0.0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Pos_Argument : aliased constant Godot.Vector2 := Pos;
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
      Oversampling_Argument : aliased constant Long_Float := Long_Float (Oversampling);
   begin
      Runtime.Call (Draw_Char_Outline_Bind, "CanvasItem", "draw_char_outline", 1846384149,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Value_Argument'Address, Pos_Argument'Address,
         Char.Value.Native'Address, Font_Size_Argument'Address, Size_Argument'Address, Modulate_Argument'Address,
         Oversampling_Argument'Address], System.Null_Address);
   end Draw_Char_Outline;

   Draw_Mesh_Bind : Runtime.Method_Cache;

   procedure Draw_Mesh
     (Self       : Godot.CanvasItem.CanvasItem;
      Mesh_Value : Godot.Mesh.Mesh'Class;
      Texture    : Godot.Texture2D.Texture2D'Class;
      Transform  : Godot.Transform2D := Godot.Transform2D'((1.0, 0.0), (0.0, 1.0), (0.0, 0.0));
      Modulate   : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0)) is
      Mesh_Value_Argument : aliased constant System.Address := Godot.Handle (Mesh_Value);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Draw_Mesh_Bind, "CanvasItem", "draw_mesh", 153818295, Runtime.Not_Null (Godot.Handle (Self)),
         [Mesh_Value_Argument'Address, Texture_Argument'Address, Transform_Argument'Address,
         Modulate_Argument'Address], System.Null_Address);
   end Draw_Mesh;

   Draw_Multimesh_Bind : Runtime.Method_Cache;

   procedure Draw_Multimesh
     (Self            : Godot.CanvasItem.CanvasItem;
      Multimesh_Value : Godot.MultiMesh.MultiMesh'Class;
      Texture         : Godot.Texture2D.Texture2D'Class) is
      Multimesh_Value_Argument : aliased constant System.Address := Godot.Handle (Multimesh_Value);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Draw_Multimesh_Bind, "CanvasItem", "draw_multimesh", 937992368,
         Runtime.Not_Null (Godot.Handle (Self)), [Multimesh_Value_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Draw_Multimesh;

   Draw_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Draw_Set_Transform
     (Self     : Godot.CanvasItem.CanvasItem;
      Position : Godot.Vector2;
      Rotation : Float := 0.0;
      Scale    : Godot.Vector2 := Godot.Vector2'(1.0, 1.0)) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Rotation_Argument : aliased constant Long_Float := Long_Float (Rotation);
      Scale_Argument : aliased constant Godot.Vector2 := Scale;
   begin
      Runtime.Call (Draw_Set_Transform_Bind, "CanvasItem", "draw_set_transform", 288975085,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Rotation_Argument'Address,
         Scale_Argument'Address], System.Null_Address);
   end Draw_Set_Transform;

   Draw_Set_Transform_Matrix_Bind : Runtime.Method_Cache;

   procedure Draw_Set_Transform_Matrix (Self : Godot.CanvasItem.CanvasItem; Xform : Godot.Transform2D) is
      Xform_Argument : aliased constant Godot.Transform2D := Xform;
   begin
      Runtime.Call (Draw_Set_Transform_Matrix_Bind, "CanvasItem", "draw_set_transform_matrix", 2761652528,
         Runtime.Not_Null (Godot.Handle (Self)), [Xform_Argument'Address], System.Null_Address);
   end Draw_Set_Transform_Matrix;

   Draw_Animation_Slice_Bind : Runtime.Method_Cache;

   procedure Draw_Animation_Slice
     (Self             : Godot.CanvasItem.CanvasItem;
      Animation_Length : Long_Float;
      Slice_Begin      : Long_Float;
      Slice_End        : Long_Float;
      Offset           : Long_Float := 0.0) is
      Animation_Length_Argument : aliased constant Long_Float := Animation_Length;
      Slice_Begin_Argument : aliased constant Long_Float := Slice_Begin;
      Slice_End_Argument : aliased constant Long_Float := Slice_End;
      Offset_Argument : aliased constant Long_Float := Offset;
   begin
      Runtime.Call (Draw_Animation_Slice_Bind, "CanvasItem", "draw_animation_slice", 3112831842,
         Runtime.Not_Null (Godot.Handle (Self)), [Animation_Length_Argument'Address, Slice_Begin_Argument'Address,
         Slice_End_Argument'Address, Offset_Argument'Address], System.Null_Address);
   end Draw_Animation_Slice;

   Draw_End_Animation_Bind : Runtime.Method_Cache;

   procedure Draw_End_Animation (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Draw_End_Animation_Bind, "CanvasItem", "draw_end_animation", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Draw_End_Animation;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Transform_Bind, "CanvasItem", "get_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Get_Global_Transform_Bind : Runtime.Method_Cache;

   function Get_Global_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Global_Transform_Bind, "CanvasItem", "get_global_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Transform;

   Get_Global_Transform_With_Canvas_Bind : Runtime.Method_Cache;

   function Get_Global_Transform_With_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Global_Transform_With_Canvas_Bind, "CanvasItem", "get_global_transform_with_canvas",
         3814499831, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Transform_With_Canvas;

   Get_Viewport_Transform_Bind : Runtime.Method_Cache;

   function Get_Viewport_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Viewport_Transform_Bind, "CanvasItem", "get_viewport_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Viewport_Transform;

   Get_Viewport_Rect_Bind : Runtime.Method_Cache;

   function Get_Viewport_Rect (Self : Godot.CanvasItem.CanvasItem) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Viewport_Rect_Bind, "CanvasItem", "get_viewport_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Viewport_Rect;

   Get_Canvas_Transform_Bind : Runtime.Method_Cache;

   function Get_Canvas_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Canvas_Transform_Bind, "CanvasItem", "get_canvas_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Canvas_Transform;

   Get_Screen_Transform_Bind : Runtime.Method_Cache;

   function Get_Screen_Transform (Self : Godot.CanvasItem.CanvasItem) return Godot.Transform2D is
      Result : aliased Godot.Transform2D;
   begin
      Runtime.Call (Get_Screen_Transform_Bind, "CanvasItem", "get_screen_transform", 3814499831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Screen_Transform;

   Get_Local_Mouse_Position_Bind : Runtime.Method_Cache;

   function Get_Local_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Local_Mouse_Position_Bind, "CanvasItem", "get_local_mouse_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Local_Mouse_Position;

   Get_Global_Mouse_Position_Bind : Runtime.Method_Cache;

   function Get_Global_Mouse_Position (Self : Godot.CanvasItem.CanvasItem) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Global_Mouse_Position_Bind, "CanvasItem", "get_global_mouse_position", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Global_Mouse_Position;

   Get_Canvas_Bind : Runtime.Method_Cache;

   function Get_Canvas (Self : Godot.CanvasItem.CanvasItem) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Canvas_Bind, "CanvasItem", "get_canvas", 2944877500, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Canvas;

   Get_Canvas_Layer_Node_Bind : Runtime.Method_Cache;

   function Get_Canvas_Layer_Node (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasLayer.CanvasLayer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Canvas_Layer_Node_Bind, "CanvasItem", "get_canvas_layer_node", 2602762519,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasLayer.CanvasLayer'Class (Runtime.Wrap (Result, Godot.CanvasLayer.CanvasLayer'Tag,
         Owned => False));
   end Get_Canvas_Layer_Node;

   Get_World_2d_Bind : Runtime.Method_Cache;

   function Get_World_2d (Self : Godot.CanvasItem.CanvasItem) return Godot.World2D.World2D'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_World_2d_Bind, "CanvasItem", "get_world_2d", 2339128592,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.World2D.World2D'Class (Runtime.Wrap (Result, Godot.World2D.World2D'Tag, Owned => True));
   end Get_World_2d;

   Set_Material_Bind : Runtime.Method_Cache;

   procedure Set_Material (Self : Godot.CanvasItem.CanvasItem; Material_Value : Godot.Material.Material'Class) is
      Material_Value_Argument : aliased constant System.Address := Godot.Handle (Material_Value);
   begin
      Runtime.Call (Set_Material_Bind, "CanvasItem", "set_material", 2757459619,
         Runtime.Not_Null (Godot.Handle (Self)), [Material_Value_Argument'Address], System.Null_Address);
   end Set_Material;

   Get_Material_Bind : Runtime.Method_Cache;

   function Get_Material (Self : Godot.CanvasItem.CanvasItem) return Godot.Material.Material'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Material_Bind, "CanvasItem", "get_material", 5934680, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Material.Material'Class (Runtime.Wrap (Result, Godot.Material.Material'Tag, Owned => True));
   end Get_Material;

   Set_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   procedure Set_Instance_Shader_Parameter
     (Self  : Godot.CanvasItem.CanvasItem;
      Name  : Godot.StringName;
      Value : Godot.Variant) is
   begin
      Runtime.Call (Set_Instance_Shader_Parameter_Bind, "CanvasItem", "set_instance_shader_parameter", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Set_Instance_Shader_Parameter;

   Get_Instance_Shader_Parameter_Bind : Runtime.Method_Cache;

   function Get_Instance_Shader_Parameter
     (Self : Godot.CanvasItem.CanvasItem;
      Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Instance_Shader_Parameter_Bind, "CanvasItem", "get_instance_shader_parameter", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Instance_Shader_Parameter;

   Set_Use_Parent_Material_Bind : Runtime.Method_Cache;

   procedure Set_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Parent_Material_Bind, "CanvasItem", "set_use_parent_material", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Parent_Material;

   Get_Use_Parent_Material_Bind : Runtime.Method_Cache;

   function Get_Use_Parent_Material (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Parent_Material_Bind, "CanvasItem", "get_use_parent_material", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Parent_Material;

   Set_Notify_Local_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Notify_Local_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Notify_Local_Transform_Bind, "CanvasItem", "set_notify_local_transform", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Notify_Local_Transform;

   Is_Local_Transform_Notification_Enabled_Bind : Runtime.Method_Cache;

   function Is_Local_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Local_Transform_Notification_Enabled_Bind, "CanvasItem",
         "is_local_transform_notification_enabled", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Local_Transform_Notification_Enabled;

   Set_Notify_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Notify_Transform (Self : Godot.CanvasItem.CanvasItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Notify_Transform_Bind, "CanvasItem", "set_notify_transform", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Notify_Transform;

   Is_Transform_Notification_Enabled_Bind : Runtime.Method_Cache;

   function Is_Transform_Notification_Enabled (Self : Godot.CanvasItem.CanvasItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Transform_Notification_Enabled_Bind, "CanvasItem", "is_transform_notification_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Transform_Notification_Enabled;

   Force_Update_Transform_Bind : Runtime.Method_Cache;

   procedure Force_Update_Transform (Self : Godot.CanvasItem.CanvasItem) is
   begin
      Runtime.Call (Force_Update_Transform_Bind, "CanvasItem", "force_update_transform", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Update_Transform;

   Make_Canvas_Position_Local_Bind : Runtime.Method_Cache;

   function Make_Canvas_Position_Local
     (Self           : Godot.CanvasItem.CanvasItem;
      Viewport_Point : Godot.Vector2) return Godot.Vector2 is
      Viewport_Point_Argument : aliased constant Godot.Vector2 := Viewport_Point;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Make_Canvas_Position_Local_Bind, "CanvasItem", "make_canvas_position_local", 2656412154,
         Runtime.Not_Null (Godot.Handle (Self)), [Viewport_Point_Argument'Address], Result'Address);
      return Result;
   end Make_Canvas_Position_Local;

   Make_Input_Local_Bind : Runtime.Method_Cache;

   function Make_Input_Local
     (Self  : Godot.CanvasItem.CanvasItem;
      Event : Godot.InputEvent.InputEvent'Class) return Godot.InputEvent.InputEvent'Class is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Make_Input_Local_Bind, "CanvasItem", "make_input_local", 811130057,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address], Result'Address);
      return Godot.InputEvent.InputEvent'Class (Runtime.Wrap (Result, Godot.InputEvent.InputEvent'Tag, Owned => True));
   end Make_Input_Local;

   Set_Visibility_Layer_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem; Layer : Interfaces.Unsigned_32) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
   begin
      Runtime.Call (Set_Visibility_Layer_Bind, "CanvasItem", "set_visibility_layer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], System.Null_Address);
   end Set_Visibility_Layer;

   Get_Visibility_Layer_Bind : Runtime.Method_Cache;

   function Get_Visibility_Layer (Self : Godot.CanvasItem.CanvasItem) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visibility_Layer_Bind, "CanvasItem", "get_visibility_layer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Visibility_Layer;

   Set_Visibility_Layer_Bit_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Layer_Bit
     (Self    : Godot.CanvasItem.CanvasItem;
      Layer   : Interfaces.Unsigned_32;
      Enabled : Boolean) is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Visibility_Layer_Bit_Bind, "CanvasItem", "set_visibility_layer_bit", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address, Enabled_Argument'Address],
         System.Null_Address);
   end Set_Visibility_Layer_Bit;

   Get_Visibility_Layer_Bit_Bind : Runtime.Method_Cache;

   function Get_Visibility_Layer_Bit
     (Self  : Godot.CanvasItem.CanvasItem;
      Layer : Interfaces.Unsigned_32) return Boolean is
      Layer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Layer);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Visibility_Layer_Bit_Bind, "CanvasItem", "get_visibility_layer_bit", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Layer_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Visibility_Layer_Bit;

   Set_Texture_Filter_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Filter (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureFilter) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.CanvasItem.TextureFilter'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Filter_Bind, "CanvasItem", "set_texture_filter", 1037999706,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Filter;

   Get_Texture_Filter_Bind : Runtime.Method_Cache;

   function Get_Texture_Filter (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureFilter is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Filter_Bind, "CanvasItem", "get_texture_filter", 121960042,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItem.TextureFilter'Enum_Val (Result);
   end Get_Texture_Filter;

   Set_Texture_Repeat_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.TextureRepeat) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.CanvasItem.TextureRepeat'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Texture_Repeat_Bind, "CanvasItem", "set_texture_repeat", 1716472974,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Repeat;

   Get_Texture_Repeat_Bind : Runtime.Method_Cache;

   function Get_Texture_Repeat (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.TextureRepeat is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Repeat_Bind, "CanvasItem", "get_texture_repeat", 2667158319,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItem.TextureRepeat'Enum_Val (Result);
   end Get_Texture_Repeat;

   Set_Clip_Children_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem; Mode : Godot.CanvasItem.ClipChildrenMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.CanvasItem.ClipChildrenMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Clip_Children_Mode_Bind, "CanvasItem", "set_clip_children_mode", 1319393776,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Clip_Children_Mode;

   Get_Clip_Children_Mode_Bind : Runtime.Method_Cache;

   function Get_Clip_Children_Mode (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.ClipChildrenMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Clip_Children_Mode_Bind, "CanvasItem", "get_clip_children_mode", 3581808349,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItem.ClipChildrenMode'Enum_Val (Result);
   end Get_Clip_Children_Mode;

   Set_Oversampling_With_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Oversampling_With_Scale
     (Self    : Godot.CanvasItem.CanvasItem;
      Enabled : Godot.CanvasItem.OversamplingWithScale) is
      Enabled_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.CanvasItem.OversamplingWithScale'Enum_Rep (Enabled);
   begin
      Runtime.Call (Set_Oversampling_With_Scale_Bind, "CanvasItem", "set_oversampling_with_scale", 872218804,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Oversampling_With_Scale;

   Get_Oversampling_With_Scale_Bind : Runtime.Method_Cache;

   function Get_Oversampling_With_Scale
     (Self : Godot.CanvasItem.CanvasItem) return Godot.CanvasItem.OversamplingWithScale is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Oversampling_With_Scale_Bind, "CanvasItem", "get_oversampling_with_scale", 2026097197,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.CanvasItem.OversamplingWithScale'Enum_Val (Result);
   end Get_Oversampling_With_Scale;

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
      Draw_Callback :
        access procedure
          (Self : in out Extended) := Draw;
      procedure Draw_Thunk
        is new Godot.Virtuals.CanvasItem.Draw
          (Extended, Draw_Callback);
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
         Class := Registry.New_Class (Name, "CanvasItem", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Draw /= null then
            Registry.Add_Virtual (Class, "_draw", Draw_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("CanvasItem", Godot.CanvasItem.CanvasItem'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.CanvasItem;
