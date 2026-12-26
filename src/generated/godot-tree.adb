--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Runtime;
with Godot.TreeItem;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.Tree is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Tree.Tree do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return Tree'Class is
   begin
      return Tree'Class (Runtime.Construct_Object ("Tree", Tree'Tag));
   end Create;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.Tree.Tree) is
   begin
      Runtime.Call (Clear_Bind, "Tree", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Create_Item_Bind : Runtime.Method_Cache;

   function Create_Item
     (Self   : Godot.Tree.Tree;
      Parent : Godot.TreeItem.TreeItem'Class;
      Index  : Integer := -1) return Godot.TreeItem.TreeItem'Class is
      Parent_Argument : aliased constant System.Address := Godot.Handle (Parent);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Item_Bind, "Tree", "create_item", 528467046, Runtime.Not_Null (Godot.Handle (Self)),
         [Parent_Argument'Address, Index_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Create_Item;

   function Create_Item (Self : Godot.Tree.Tree; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class is
      Parent_Argument : aliased constant System.Address := System.Null_Address;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Item_Bind, "Tree", "create_item", 528467046, Runtime.Not_Null (Godot.Handle (Self)),
         [Parent_Argument'Address, Index_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Create_Item;

   Get_Root_Bind : Runtime.Method_Cache;

   function Get_Root (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Root_Bind, "Tree", "get_root", 1514277247, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Root;

   Set_Column_Custom_Minimum_Width_Bind : Runtime.Method_Cache;

   procedure Set_Column_Custom_Minimum_Width
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Min_Width : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Min_Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Min_Width);
   begin
      Runtime.Call (Set_Column_Custom_Minimum_Width_Bind, "Tree", "set_column_custom_minimum_width", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Min_Width_Argument'Address],
         System.Null_Address);
   end Set_Column_Custom_Minimum_Width;

   Set_Column_Expand_Bind : Runtime.Method_Cache;

   procedure Set_Column_Expand
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Expand : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Expand_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expand);
   begin
      Runtime.Call (Set_Column_Expand_Bind, "Tree", "set_column_expand", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Expand_Argument'Address],
         System.Null_Address);
   end Set_Column_Expand;

   Set_Column_Expand_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Column_Expand_Ratio
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Ratio  : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Ratio_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Ratio);
   begin
      Runtime.Call (Set_Column_Expand_Ratio_Bind, "Tree", "set_column_expand_ratio", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Ratio_Argument'Address],
         System.Null_Address);
   end Set_Column_Expand_Ratio;

   Set_Column_Clip_Content_Bind : Runtime.Method_Cache;

   procedure Set_Column_Clip_Content
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Enable : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Column_Clip_Content_Bind, "Tree", "set_column_clip_content", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Column_Clip_Content;

   Is_Column_Expanding_Bind : Runtime.Method_Cache;

   function Is_Column_Expanding (Self : Godot.Tree.Tree; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Column_Expanding_Bind, "Tree", "is_column_expanding", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Column_Expanding;

   Is_Column_Clipping_Content_Bind : Runtime.Method_Cache;

   function Is_Column_Clipping_Content (Self : Godot.Tree.Tree; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Column_Clipping_Content_Bind, "Tree", "is_column_clipping_content", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Column_Clipping_Content;

   Get_Column_Expand_Ratio_Bind : Runtime.Method_Cache;

   function Get_Column_Expand_Ratio (Self : Godot.Tree.Tree; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Column_Expand_Ratio_Bind, "Tree", "get_column_expand_ratio", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Column_Expand_Ratio;

   Get_Column_Width_Bind : Runtime.Method_Cache;

   function Get_Column_Width (Self : Godot.Tree.Tree; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Column_Width_Bind, "Tree", "get_column_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Column_Width;

   Get_Custom_Drawing_Canvas_Item_Bind : Runtime.Method_Cache;

   function Get_Custom_Drawing_Canvas_Item (Self : Godot.Tree.Tree) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Custom_Drawing_Canvas_Item_Bind, "Tree", "get_custom_drawing_canvas_item", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Drawing_Canvas_Item;

   Set_Hide_Root_Bind : Runtime.Method_Cache;

   procedure Set_Hide_Root (Self : Godot.Tree.Tree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hide_Root_Bind, "Tree", "set_hide_root", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Hide_Root;

   Is_Root_Hidden_Bind : Runtime.Method_Cache;

   function Is_Root_Hidden (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Root_Hidden_Bind, "Tree", "is_root_hidden", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Root_Hidden;

   Get_Next_Selected_Bind : Runtime.Method_Cache;

   function Get_Next_Selected
     (Self : Godot.Tree.Tree;
      From : Godot.TreeItem.TreeItem'Class) return Godot.TreeItem.TreeItem'Class is
      From_Argument : aliased constant System.Address := Godot.Handle (From);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Selected_Bind, "Tree", "get_next_selected", 873446299,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Next_Selected;

   Get_Selected_Bind : Runtime.Method_Cache;

   function Get_Selected (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Selected_Bind, "Tree", "get_selected", 1514277247, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Selected;

   Set_Selected_Bind : Runtime.Method_Cache;

   procedure Set_Selected
     (Self   : Godot.Tree.Tree;
      Item   : Godot.TreeItem.TreeItem'Class;
      Column : Integer) is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Selected_Bind, "Tree", "set_selected", 2662547442, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Column_Argument'Address], System.Null_Address);
   end Set_Selected;

   Get_Selected_Column_Bind : Runtime.Method_Cache;

   function Get_Selected_Column (Self : Godot.Tree.Tree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selected_Column_Bind, "Tree", "get_selected_column", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selected_Column;

   Get_Pressed_Button_Bind : Runtime.Method_Cache;

   function Get_Pressed_Button (Self : Godot.Tree.Tree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Pressed_Button_Bind, "Tree", "get_pressed_button", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Pressed_Button;

   Set_Select_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Select_Mode (Self : Godot.Tree.Tree; Mode : Godot.Tree.SelectMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Tree.SelectMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Select_Mode_Bind, "Tree", "set_select_mode", 3223887270,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Select_Mode;

   Get_Select_Mode_Bind : Runtime.Method_Cache;

   function Get_Select_Mode (Self : Godot.Tree.Tree) return Godot.Tree.SelectMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Select_Mode_Bind, "Tree", "get_select_mode", 100748571,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tree.SelectMode'Enum_Val (Result);
   end Get_Select_Mode;

   Deselect_All_Bind : Runtime.Method_Cache;

   procedure Deselect_All (Self : Godot.Tree.Tree) is
   begin
      Runtime.Call (Deselect_All_Bind, "Tree", "deselect_all", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deselect_All;

   Set_Columns_Bind : Runtime.Method_Cache;

   procedure Set_Columns (Self : Godot.Tree.Tree; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Columns_Bind, "Tree", "set_columns", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Amount_Argument'Address], System.Null_Address);
   end Set_Columns;

   Get_Columns_Bind : Runtime.Method_Cache;

   function Get_Columns (Self : Godot.Tree.Tree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Columns_Bind, "Tree", "get_columns", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Columns;

   Get_Edited_Bind : Runtime.Method_Cache;

   function Get_Edited (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Edited_Bind, "Tree", "get_edited", 1514277247, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Edited;

   Get_Edited_Column_Bind : Runtime.Method_Cache;

   function Get_Edited_Column (Self : Godot.Tree.Tree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Edited_Column_Bind, "Tree", "get_edited_column", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Edited_Column;

   Edit_Selected_Bind : Runtime.Method_Cache;

   function Edit_Selected (Self : Godot.Tree.Tree; Force_Edit : Boolean := False) return Boolean is
      Force_Edit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force_Edit);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Edit_Selected_Bind, "Tree", "edit_selected", 2595650253, Runtime.Not_Null (Godot.Handle (Self)),
         [Force_Edit_Argument'Address], Result'Address);
      return Result /= 0;
   end Edit_Selected;

   Get_Custom_Popup_Rect_Bind : Runtime.Method_Cache;

   function Get_Custom_Popup_Rect (Self : Godot.Tree.Tree) return Godot.Rect2 is
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Custom_Popup_Rect_Bind, "Tree", "get_custom_popup_rect", 1639390495,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Custom_Popup_Rect;

   Get_Item_Area_Rect_Bind : Runtime.Method_Cache;

   function Get_Item_Area_Rect
     (Self         : Godot.Tree.Tree;
      Item         : Godot.TreeItem.TreeItem'Class;
      Column       : Integer := -1;
      Button_Index : Integer := -1) return Godot.Rect2 is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Item_Area_Rect_Bind, "Tree", "get_item_area_rect", 47968679,
         Runtime.Not_Null (Godot.Handle (Self)), [Item_Argument'Address, Column_Argument'Address,
         Button_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Area_Rect;

   Get_Item_At_Position_Bind : Runtime.Method_Cache;

   function Get_Item_At_Position
     (Self     : Godot.Tree.Tree;
      Position : Godot.Vector2) return Godot.TreeItem.TreeItem'Class is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_At_Position_Bind, "Tree", "get_item_at_position", 4193340126,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Item_At_Position;

   Get_Column_At_Position_Bind : Runtime.Method_Cache;

   function Get_Column_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Column_At_Position_Bind, "Tree", "get_column_at_position", 3820158470,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Column_At_Position;

   Get_Drop_Section_At_Position_Bind : Runtime.Method_Cache;

   function Get_Drop_Section_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Drop_Section_At_Position_Bind, "Tree", "get_drop_section_at_position", 3820158470,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Drop_Section_At_Position;

   Get_Button_Id_At_Position_Bind : Runtime.Method_Cache;

   function Get_Button_Id_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_Id_At_Position_Bind, "Tree", "get_button_id_at_position", 3820158470,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Button_Id_At_Position;

   Ensure_Cursor_Is_Visible_Bind : Runtime.Method_Cache;

   procedure Ensure_Cursor_Is_Visible (Self : Godot.Tree.Tree) is
   begin
      Runtime.Call (Ensure_Cursor_Is_Visible_Bind, "Tree", "ensure_cursor_is_visible", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Ensure_Cursor_Is_Visible;

   Set_Column_Titles_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Column_Titles_Visible (Self : Godot.Tree.Tree; Visible : Boolean) is
      Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Visible);
   begin
      Runtime.Call (Set_Column_Titles_Visible_Bind, "Tree", "set_column_titles_visible", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Visible_Argument'Address], System.Null_Address);
   end Set_Column_Titles_Visible;

   Are_Column_Titles_Visible_Bind : Runtime.Method_Cache;

   function Are_Column_Titles_Visible (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Are_Column_Titles_Visible_Bind, "Tree", "are_column_titles_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Are_Column_Titles_Visible;

   Set_Column_Title_Bind : Runtime.Method_Cache;

   procedure Set_Column_Title
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Title  : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Column_Title_Bind, "Tree", "set_column_title", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Title.Value.Native'Address],
         System.Null_Address);
   end Set_Column_Title;

   Get_Column_Title_Bind : Runtime.Method_Cache;

   function Get_Column_Title (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Column_Title_Bind, "Tree", "get_column_title", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Column_Title;

   Set_Column_Title_Tooltip_Text_Bind : Runtime.Method_Cache;

   procedure Set_Column_Title_Tooltip_Text
     (Self         : Godot.Tree.Tree;
      Column       : Integer;
      Tooltip_Text : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Column_Title_Tooltip_Text_Bind, "Tree", "set_column_title_tooltip_text", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Tooltip_Text.Value.Native'Address],
         System.Null_Address);
   end Set_Column_Title_Tooltip_Text;

   Get_Column_Title_Tooltip_Text_Bind : Runtime.Method_Cache;

   function Get_Column_Title_Tooltip_Text (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Column_Title_Tooltip_Text_Bind, "Tree", "get_column_title_tooltip_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Column_Title_Tooltip_Text;

   Set_Column_Title_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Column_Title_Alignment
     (Self            : Godot.Tree.Tree;
      Column          : Integer;
      Title_Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Title_Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Title_Alignment);
   begin
      Runtime.Call (Set_Column_Title_Alignment_Bind, "Tree", "set_column_title_alignment", 3276431499,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Title_Alignment_Argument'Address],
         System.Null_Address);
   end Set_Column_Title_Alignment;

   Get_Column_Title_Alignment_Bind : Runtime.Method_Cache;

   function Get_Column_Title_Alignment
     (Self   : Godot.Tree.Tree;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Column_Title_Alignment_Bind, "Tree", "get_column_title_alignment", 4171562184,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Column_Title_Alignment;

   Set_Column_Title_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Column_Title_Direction
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Direction : Godot.Control.TextDirection) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Column_Title_Direction_Bind, "Tree", "set_column_title_direction", 1707680378,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Set_Column_Title_Direction;

   Get_Column_Title_Direction_Bind : Runtime.Method_Cache;

   function Get_Column_Title_Direction (Self : Godot.Tree.Tree; Column : Integer) return Godot.Control.TextDirection is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Column_Title_Direction_Bind, "Tree", "get_column_title_direction", 4235602388,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Column_Title_Direction;

   Set_Column_Title_Language_Bind : Runtime.Method_Cache;

   procedure Set_Column_Title_Language
     (Self     : Godot.Tree.Tree;
      Column   : Integer;
      Language : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Column_Title_Language_Bind, "Tree", "set_column_title_language", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Language.Value.Native'Address],
         System.Null_Address);
   end Set_Column_Title_Language;

   Get_Column_Title_Language_Bind : Runtime.Method_Cache;

   function Get_Column_Title_Language (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Column_Title_Language_Bind, "Tree", "get_column_title_language", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Column_Title_Language;

   Get_Scroll_Bind : Runtime.Method_Cache;

   function Get_Scroll (Self : Godot.Tree.Tree) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Scroll_Bind, "Tree", "get_scroll", 3341600327, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Scroll;

   Scroll_To_Item_Bind : Runtime.Method_Cache;

   procedure Scroll_To_Item
     (Self           : Godot.Tree.Tree;
      Item           : Godot.TreeItem.TreeItem'Class;
      Center_On_Item : Boolean := False) is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
      Center_On_Item_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Center_On_Item);
   begin
      Runtime.Call (Scroll_To_Item_Bind, "Tree", "scroll_to_item", 1314737213, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address, Center_On_Item_Argument'Address], System.Null_Address);
   end Scroll_To_Item;

   Set_H_Scroll_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_H_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean) is
      H_Scroll_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (H_Scroll);
   begin
      Runtime.Call (Set_H_Scroll_Enabled_Bind, "Tree", "set_h_scroll_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [H_Scroll_Argument'Address], System.Null_Address);
   end Set_H_Scroll_Enabled;

   Is_H_Scroll_Enabled_Bind : Runtime.Method_Cache;

   function Is_H_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_H_Scroll_Enabled_Bind, "Tree", "is_h_scroll_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_H_Scroll_Enabled;

   Set_V_Scroll_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_V_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean) is
      H_Scroll_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (H_Scroll);
   begin
      Runtime.Call (Set_V_Scroll_Enabled_Bind, "Tree", "set_v_scroll_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [H_Scroll_Argument'Address], System.Null_Address);
   end Set_V_Scroll_Enabled;

   Is_V_Scroll_Enabled_Bind : Runtime.Method_Cache;

   function Is_V_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_V_Scroll_Enabled_Bind, "Tree", "is_v_scroll_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_V_Scroll_Enabled;

   Set_Scroll_Hint_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Hint_Mode (Self : Godot.Tree.Tree; Scroll_Hint_Mode : Godot.Tree.ScrollHintMode) is
      Scroll_Hint_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Tree.ScrollHintMode'Enum_Rep (Scroll_Hint_Mode);
   begin
      Runtime.Call (Set_Scroll_Hint_Mode_Bind, "Tree", "set_scroll_hint_mode", 415911924,
         Runtime.Not_Null (Godot.Handle (Self)), [Scroll_Hint_Mode_Argument'Address], System.Null_Address);
   end Set_Scroll_Hint_Mode;

   Get_Scroll_Hint_Mode_Bind : Runtime.Method_Cache;

   function Get_Scroll_Hint_Mode (Self : Godot.Tree.Tree) return Godot.Tree.ScrollHintMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scroll_Hint_Mode_Bind, "Tree", "get_scroll_hint_mode", 553087187,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tree.ScrollHintMode'Enum_Val (Result);
   end Get_Scroll_Hint_Mode;

   Set_Tile_Scroll_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Scroll_Hint (Self : Godot.Tree.Tree; Tile_Scroll_Hint : Boolean) is
      Tile_Scroll_Hint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Tile_Scroll_Hint);
   begin
      Runtime.Call (Set_Tile_Scroll_Hint_Bind, "Tree", "set_tile_scroll_hint", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Tile_Scroll_Hint_Argument'Address], System.Null_Address);
   end Set_Tile_Scroll_Hint;

   Is_Scroll_Hint_Tiled_Bind : Runtime.Method_Cache;

   function Is_Scroll_Hint_Tiled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Hint_Tiled_Bind, "Tree", "is_scroll_hint_tiled", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Hint_Tiled;

   Set_Hide_Folding_Bind : Runtime.Method_Cache;

   procedure Set_Hide_Folding (Self : Godot.Tree.Tree; Hide : Boolean) is
      Hide_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hide);
   begin
      Runtime.Call (Set_Hide_Folding_Bind, "Tree", "set_hide_folding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Hide_Argument'Address], System.Null_Address);
   end Set_Hide_Folding;

   Is_Folding_Hidden_Bind : Runtime.Method_Cache;

   function Is_Folding_Hidden (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Folding_Hidden_Bind, "Tree", "is_folding_hidden", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Folding_Hidden;

   Set_Enable_Recursive_Folding_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Recursive_Folding (Self : Godot.Tree.Tree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Recursive_Folding_Bind, "Tree", "set_enable_recursive_folding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Recursive_Folding;

   Is_Recursive_Folding_Enabled_Bind : Runtime.Method_Cache;

   function Is_Recursive_Folding_Enabled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Recursive_Folding_Enabled_Bind, "Tree", "is_recursive_folding_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Recursive_Folding_Enabled;

   Set_Enable_Drag_Unfolding_Bind : Runtime.Method_Cache;

   procedure Set_Enable_Drag_Unfolding (Self : Godot.Tree.Tree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Enable_Drag_Unfolding_Bind, "Tree", "set_enable_drag_unfolding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Enable_Drag_Unfolding;

   Is_Drag_Unfolding_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_Unfolding_Enabled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_Unfolding_Enabled_Bind, "Tree", "is_drag_unfolding_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_Unfolding_Enabled;

   Set_Drop_Mode_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Drop_Mode_Flags (Self : Godot.Tree.Tree; Flags : Integer) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
   begin
      Runtime.Call (Set_Drop_Mode_Flags_Bind, "Tree", "set_drop_mode_flags", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Drop_Mode_Flags;

   Get_Drop_Mode_Flags_Bind : Runtime.Method_Cache;

   function Get_Drop_Mode_Flags (Self : Godot.Tree.Tree) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Drop_Mode_Flags_Bind, "Tree", "get_drop_mode_flags", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Drop_Mode_Flags;

   Set_Allow_Rmb_Select_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Rmb_Select (Self : Godot.Tree.Tree; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Rmb_Select_Bind, "Tree", "set_allow_rmb_select", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Rmb_Select;

   Get_Allow_Rmb_Select_Bind : Runtime.Method_Cache;

   function Get_Allow_Rmb_Select (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Rmb_Select_Bind, "Tree", "get_allow_rmb_select", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Rmb_Select;

   Set_Allow_Reselect_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Reselect (Self : Godot.Tree.Tree; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Reselect_Bind, "Tree", "set_allow_reselect", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Reselect;

   Get_Allow_Reselect_Bind : Runtime.Method_Cache;

   function Get_Allow_Reselect (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Reselect_Bind, "Tree", "get_allow_reselect", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Reselect;

   Set_Allow_Search_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Search (Self : Godot.Tree.Tree; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Search_Bind, "Tree", "set_allow_search", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Search;

   Get_Allow_Search_Bind : Runtime.Method_Cache;

   function Get_Allow_Search (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Search_Bind, "Tree", "get_allow_search", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Search;

   Set_Auto_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Tooltip (Self : Godot.Tree.Tree; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Tooltip_Bind, "Tree", "set_auto_tooltip", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Tooltip;

   Is_Auto_Tooltip_Enabled_Bind : Runtime.Method_Cache;

   function Is_Auto_Tooltip_Enabled (Self : Godot.Tree.Tree) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Auto_Tooltip_Enabled_Bind, "Tree", "is_auto_tooltip_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Auto_Tooltip_Enabled;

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
      Has_Point_Callback :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := Has_Point;
      procedure Has_Point_Thunk
        is new Godot.Virtuals.Control.Has_Point
          (Extended, Has_Point_Callback);
      Structured_Text_Parser_Callback :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := Structured_Text_Parser;
      procedure Structured_Text_Parser_Thunk
        is new Godot.Virtuals.Control.Structured_Text_Parser
          (Extended, Structured_Text_Parser_Callback);
      Get_Maximum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Maximum_Size;
      procedure Get_Maximum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Maximum_Size
          (Extended, Get_Maximum_Size_Callback);
      Get_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Minimum_Size;
      procedure Get_Minimum_Size_Thunk
        is new Godot.Virtuals.Control.Get_Minimum_Size
          (Extended, Get_Minimum_Size_Callback);
      Get_Tooltip_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := Get_Tooltip;
      procedure Get_Tooltip_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip
          (Extended, Get_Tooltip_Callback);
      Get_Tooltip_Auto_Translate_Mode_At_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := Get_Tooltip_Auto_Translate_Mode_At;
      procedure Get_Tooltip_Auto_Translate_Mode_At_Thunk
        is new Godot.Virtuals.Control.Get_Tooltip_Auto_Translate_Mode_At
          (Extended, Get_Tooltip_Auto_Translate_Mode_At_Callback);
      Get_Drag_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := Get_Drag_Data;
      procedure Get_Drag_Data_Thunk
        is new Godot.Virtuals.Control.Get_Drag_Data
          (Extended, Get_Drag_Data_Callback);
      Can_Drop_Data_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := Can_Drop_Data;
      procedure Can_Drop_Data_Thunk
        is new Godot.Virtuals.Control.Can_Drop_Data
          (Extended, Can_Drop_Data_Callback);
      Drop_Data_Callback :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := Drop_Data;
      procedure Drop_Data_Thunk
        is new Godot.Virtuals.Control.Drop_Data
          (Extended, Drop_Data_Callback);
      Make_Custom_Tooltip_Callback :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := Make_Custom_Tooltip;
      procedure Make_Custom_Tooltip_Thunk
        is new Godot.Virtuals.Control.Make_Custom_Tooltip
          (Extended, Make_Custom_Tooltip_Callback);
      Get_Cursor_Shape_Callback :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := Get_Cursor_Shape;
      procedure Get_Cursor_Shape_Thunk
        is new Godot.Virtuals.Control.Get_Cursor_Shape
          (Extended, Get_Cursor_Shape_Callback);
      Accessibility_Get_Contextual_Info_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Accessibility_Get_Contextual_Info;
      procedure Accessibility_Get_Contextual_Info_Thunk
        is new Godot.Virtuals.Control.Accessibility_Get_Contextual_Info
          (Extended, Accessibility_Get_Contextual_Info_Callback);
      Get_Accessibility_Container_Name_Callback :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := Get_Accessibility_Container_Name;
      procedure Get_Accessibility_Container_Name_Thunk
        is new Godot.Virtuals.Control.Get_Accessibility_Container_Name
          (Extended, Get_Accessibility_Container_Name_Callback);
      Gui_Input_Callback :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := Gui_Input;
      procedure Gui_Input_Thunk
        is new Godot.Virtuals.Control.Gui_Input
          (Extended, Gui_Input_Callback);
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
         Class := Registry.New_Class (Name, "Tree", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Has_Point /= null then
            Registry.Add_Virtual (Class, "_has_point", Has_Point_Thunk'Unrestricted_Access);
         end if;
         if Structured_Text_Parser /= null then
            Registry.Add_Virtual (Class, "_structured_text_parser", Structured_Text_Parser_Thunk'Unrestricted_Access);
         end if;
         if Get_Maximum_Size /= null then
            Registry.Add_Virtual (Class, "_get_maximum_size", Get_Maximum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_minimum_size", Get_Minimum_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip /= null then
            Registry.Add_Virtual (Class, "_get_tooltip", Get_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Tooltip_Auto_Translate_Mode_At /= null then
            Registry.Add_Virtual (Class, "_get_tooltip_auto_translate_mode_at",
              Get_Tooltip_Auto_Translate_Mode_At_Thunk'Unrestricted_Access);
         end if;
         if Get_Drag_Data /= null then
            Registry.Add_Virtual (Class, "_get_drag_data", Get_Drag_Data_Thunk'Unrestricted_Access);
         end if;
         if Can_Drop_Data /= null then
            Registry.Add_Virtual (Class, "_can_drop_data", Can_Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Drop_Data /= null then
            Registry.Add_Virtual (Class, "_drop_data", Drop_Data_Thunk'Unrestricted_Access);
         end if;
         if Make_Custom_Tooltip /= null then
            Registry.Add_Virtual (Class, "_make_custom_tooltip", Make_Custom_Tooltip_Thunk'Unrestricted_Access);
         end if;
         if Get_Cursor_Shape /= null then
            Registry.Add_Virtual (Class, "_get_cursor_shape", Get_Cursor_Shape_Thunk'Unrestricted_Access);
         end if;
         if Accessibility_Get_Contextual_Info /= null then
            Registry.Add_Virtual (Class, "_accessibility_get_contextual_info",
              Accessibility_Get_Contextual_Info_Thunk'Unrestricted_Access);
         end if;
         if Get_Accessibility_Container_Name /= null then
            Registry.Add_Virtual (Class, "_get_accessibility_container_name",
              Get_Accessibility_Container_Name_Thunk'Unrestricted_Access);
         end if;
         if Gui_Input /= null then
            Registry.Add_Virtual (Class, "_gui_input", Gui_Input_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("Tree", Godot.Tree.Tree'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Tree;
