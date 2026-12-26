--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Font;
with Godot.InputEvent;
with Godot.PopupMenu;
with Godot.RichTextEffect;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.VScrollBar;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.RichTextLabel is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RichTextLabel.RichTextLabel do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RichTextLabel'Class is
   begin
      return RichTextLabel'Class (Runtime.Construct_Object ("RichTextLabel", RichTextLabel'Tag));
   end Create;

   Get_Parsed_Text_Bind : Runtime.Method_Cache;

   function Get_Parsed_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Parsed_Text_Bind, "RichTextLabel", "get_parsed_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Parsed_Text;

   Add_Text_Bind : Runtime.Method_Cache;

   procedure Add_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString) is
   begin
      Runtime.Call (Add_Text_Bind, "RichTextLabel", "add_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Add_Text;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text (Self : Godot.RichTextLabel.RichTextLabel; Text : Godot.GString) is
   begin
      Runtime.Call (Set_Text_Bind, "RichTextLabel", "set_text", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Add_Hr_Bind : Runtime.Method_Cache;

   procedure Add_Hr
     (Self              : Godot.RichTextLabel.RichTextLabel;
      Width             : Integer := 90;
      Height            : Integer := 2;
      Color_Value       : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Alignment         : Godot.Global_Scope.HorizontalAlignment := Godot.Global_Scope.HORIZONTAL_ALIGNMENT_CENTER;
      Width_In_Percent  : Boolean := True;
      Height_In_Percent : Boolean := False) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Width_In_Percent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Width_In_Percent);
      Height_In_Percent_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Height_In_Percent);
   begin
      Runtime.Call (Add_Hr_Bind, "RichTextLabel", "add_hr", 16816895, Runtime.Not_Null (Godot.Handle (Self)),
         [Width_Argument'Address, Height_Argument'Address, Color_Value_Argument'Address, Alignment_Argument'Address,
         Width_In_Percent_Argument'Address, Height_In_Percent_Argument'Address], System.Null_Address);
   end Add_Hr;

   Add_Image_Bind : Runtime.Method_Cache;

   procedure Add_Image
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Image        : Godot.Texture2D.Texture2D'Class;
      Width        : Float := 0.0;
      Height       : Float := 0.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Region       : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Key          : Godot.Variant := Godot.NIL;
      Pad          : Boolean := False;
      Tooltip      : Godot.GString := "";
      Width_Unit   : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Height_Unit  : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Alt_Text     : Godot.GString := "") is
      Image_Argument : aliased constant System.Address := Godot.Handle (Image);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Region_Argument : aliased constant Godot.Rect2 := Region;
      Pad_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pad);
      Width_Unit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.ImageUnit'Enum_Rep (Width_Unit);
      Height_Unit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.ImageUnit'Enum_Rep (Height_Unit);
   begin
      Runtime.Call (Add_Image_Bind, "RichTextLabel", "add_image", 1980227702, Runtime.Not_Null (Godot.Handle (Self)),
         [Image_Argument'Address, Width_Argument'Address, Height_Argument'Address, Color_Value_Argument'Address,
         Inline_Align_Argument'Address, Region_Argument'Address, Key.Value.Native'Address, Pad_Argument'Address,
         Tooltip.Value.Native'Address, Width_Unit_Argument'Address, Height_Unit_Argument'Address,
         Alt_Text.Value.Native'Address], System.Null_Address);
   end Add_Image;

   Update_Image_Bind : Runtime.Method_Cache;

   procedure Update_Image
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Key          : Godot.Variant;
      Mask         : Godot.RichTextLabel.ImageUpdateMask;
      Image        : Godot.Texture2D.Texture2D'Class;
      Width        : Float := 0.0;
      Height       : Float := 0.0;
      Color_Value  : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_CENTER;
      Region       : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Pad          : Boolean := False;
      Tooltip      : Godot.GString := "";
      Width_Unit   : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL;
      Height_Unit  : Godot.RichTextLabel.ImageUnit := Godot.RichTextLabel.IMAGE_UNIT_PIXEL) is
      Mask_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Mask));
      Image_Argument : aliased constant System.Address := Godot.Handle (Image);
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
      Height_Argument : aliased constant Long_Float := Long_Float (Height);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Region_Argument : aliased constant Godot.Rect2 := Region;
      Pad_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Pad);
      Width_Unit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.ImageUnit'Enum_Rep (Width_Unit);
      Height_Unit_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.ImageUnit'Enum_Rep (Height_Unit);
   begin
      Runtime.Call (Update_Image_Bind, "RichTextLabel", "update_image", 202998225,
         Runtime.Not_Null (Godot.Handle (Self)), [Key.Value.Native'Address, Mask_Argument'Address,
         Image_Argument'Address, Width_Argument'Address, Height_Argument'Address, Color_Value_Argument'Address,
         Inline_Align_Argument'Address, Region_Argument'Address, Pad_Argument'Address, Tooltip.Value.Native'Address,
         Width_Unit_Argument'Address, Height_Unit_Argument'Address], System.Null_Address);
   end Update_Image;

   Newline_Bind : Runtime.Method_Cache;

   procedure Newline (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Newline_Bind, "RichTextLabel", "newline", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Newline;

   Remove_Paragraph_Bind : Runtime.Method_Cache;

   function Remove_Paragraph
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Paragraph     : Integer;
      No_Invalidate : Boolean := False) return Boolean is
      Paragraph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Paragraph);
      No_Invalidate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (No_Invalidate);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Remove_Paragraph_Bind, "RichTextLabel", "remove_paragraph", 3262369265,
         Runtime.Not_Null (Godot.Handle (Self)), [Paragraph_Argument'Address, No_Invalidate_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Remove_Paragraph;

   Invalidate_Paragraph_Bind : Runtime.Method_Cache;

   function Invalidate_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Boolean is
      Paragraph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Paragraph);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Invalidate_Paragraph_Bind, "RichTextLabel", "invalidate_paragraph", 3067735520,
         Runtime.Not_Null (Godot.Handle (Self)), [Paragraph_Argument'Address], Result'Address);
      return Result /= 0;
   end Invalidate_Paragraph;

   Push_Font_Bind : Runtime.Method_Cache;

   procedure Push_Font
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Font_Value : Godot.Font.Font'Class;
      Font_Size  : Integer := 0) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Push_Font_Bind, "RichTextLabel", "push_font", 2347424842, Runtime.Not_Null (Godot.Handle (Self)),
         [Font_Value_Argument'Address, Font_Size_Argument'Address], System.Null_Address);
   end Push_Font;

   Push_Font_Size_Bind : Runtime.Method_Cache;

   procedure Push_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Font_Size : Integer) is
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Push_Font_Size_Bind, "RichTextLabel", "push_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Font_Size_Argument'Address], System.Null_Address);
   end Push_Font_Size;

   Push_Normal_Bind : Runtime.Method_Cache;

   procedure Push_Normal (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Normal_Bind, "RichTextLabel", "push_normal", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Normal;

   Push_Bold_Bind : Runtime.Method_Cache;

   procedure Push_Bold (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Bold_Bind, "RichTextLabel", "push_bold", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Bold;

   Push_Bold_Italics_Bind : Runtime.Method_Cache;

   procedure Push_Bold_Italics (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Bold_Italics_Bind, "RichTextLabel", "push_bold_italics", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Bold_Italics;

   Push_Italics_Bind : Runtime.Method_Cache;

   procedure Push_Italics (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Italics_Bind, "RichTextLabel", "push_italics", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Italics;

   Push_Mono_Bind : Runtime.Method_Cache;

   procedure Push_Mono (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Mono_Bind, "RichTextLabel", "push_mono", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Mono;

   Push_Color_Bind : Runtime.Method_Cache;

   procedure Push_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Push_Color_Bind, "RichTextLabel", "push_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Push_Color;

   Push_Outline_Size_Bind : Runtime.Method_Cache;

   procedure Push_Outline_Size (Self : Godot.RichTextLabel.RichTextLabel; Outline_Size : Integer) is
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
   begin
      Runtime.Call (Push_Outline_Size_Bind, "RichTextLabel", "push_outline_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Outline_Size_Argument'Address], System.Null_Address);
   end Push_Outline_Size;

   Push_Outline_Color_Bind : Runtime.Method_Cache;

   procedure Push_Outline_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Push_Outline_Color_Bind, "RichTextLabel", "push_outline_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Push_Outline_Color;

   Push_Paragraph_Bind : Runtime.Method_Cache;

   procedure Push_Paragraph
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Alignment           : Godot.Global_Scope.HorizontalAlignment;
      Base_Direction      : Godot.Control.TextDirection := Godot.Control.TEXT_DIRECTION_AUTO;
      Language            : Godot.GString := "";
      St_Parser           : Godot.TextServer.StructuredTextParser;
      Justification_Flags : Godot.TextServer.JustificationFlag;
      Tab_Stops           : Godot.PackedFloat32Array := Godot.Empty) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Base_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.TextDirection'Enum_Rep (Base_Direction);
      St_Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (St_Parser);
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
   begin
      Runtime.Call (Push_Paragraph_Bind, "RichTextLabel", "push_paragraph", 3089306873,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address, Base_Direction_Argument'Address,
         Language.Value.Native'Address, St_Parser_Argument'Address, Justification_Flags_Argument'Address,
         Tab_Stops.Value.Native'Address], System.Null_Address);
   end Push_Paragraph;

   procedure Push_Paragraph
     (Self           : Godot.RichTextLabel.RichTextLabel;
      Alignment      : Godot.Global_Scope.HorizontalAlignment;
      Base_Direction : Godot.Control.TextDirection := Godot.Control.TEXT_DIRECTION_AUTO;
      Language       : Godot.GString := "";
      Tab_Stops      : Godot.PackedFloat32Array := Godot.Empty) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
      Base_Direction_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Control.TextDirection'Enum_Rep (Base_Direction);
      St_Parser_Argument : aliased constant Interfaces.Integer_64 := 0;
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 := 163;
   begin
      Runtime.Call (Push_Paragraph_Bind, "RichTextLabel", "push_paragraph", 3089306873,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address, Base_Direction_Argument'Address,
         Language.Value.Native'Address, St_Parser_Argument'Address, Justification_Flags_Argument'Address,
         Tab_Stops.Value.Native'Address], System.Null_Address);
   end Push_Paragraph;

   Push_Indent_Bind : Runtime.Method_Cache;

   procedure Push_Indent (Self : Godot.RichTextLabel.RichTextLabel; Level : Integer) is
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
   begin
      Runtime.Call (Push_Indent_Bind, "RichTextLabel", "push_indent", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Level_Argument'Address], System.Null_Address);
   end Push_Indent;

   Push_List_Bind : Runtime.Method_Cache;

   procedure Push_List
     (Self       : Godot.RichTextLabel.RichTextLabel;
      Level      : Integer;
      Type_Value : Godot.RichTextLabel.ListType;
      Capitalize : Boolean;
      Bullet     : Godot.GString := "•") is
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.ListType'Enum_Rep (Type_Value);
      Capitalize_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Capitalize);
   begin
      Runtime.Call (Push_List_Bind, "RichTextLabel", "push_list", 3017143144, Runtime.Not_Null (Godot.Handle (Self)),
         [Level_Argument'Address, Type_Value_Argument'Address, Capitalize_Argument'Address,
         Bullet.Value.Native'Address], System.Null_Address);
   end Push_List;

   Push_Meta_Bind : Runtime.Method_Cache;

   procedure Push_Meta
     (Self           : Godot.RichTextLabel.RichTextLabel;
      Data           : Godot.Variant;
      Underline_Mode : Godot.RichTextLabel.MetaUnderline := Godot.RichTextLabel.META_UNDERLINE_ALWAYS;
      Tooltip        : Godot.GString := "") is
      Underline_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.RichTextLabel.MetaUnderline'Enum_Rep (Underline_Mode);
   begin
      Runtime.Call (Push_Meta_Bind, "RichTextLabel", "push_meta", 3765356747, Runtime.Not_Null (Godot.Handle (Self)),
         [Data.Value.Native'Address, Underline_Mode_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Push_Meta;

   Push_Hint_Bind : Runtime.Method_Cache;

   procedure Push_Hint (Self : Godot.RichTextLabel.RichTextLabel; Description : Godot.GString) is
   begin
      Runtime.Call (Push_Hint_Bind, "RichTextLabel", "push_hint", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Description.Value.Native'Address], System.Null_Address);
   end Push_Hint;

   Push_Language_Bind : Runtime.Method_Cache;

   procedure Push_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString) is
   begin
      Runtime.Call (Push_Language_Bind, "RichTextLabel", "push_language", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], System.Null_Address);
   end Push_Language;

   Push_Underline_Bind : Runtime.Method_Cache;

   procedure Push_Underline
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0)) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Push_Underline_Bind, "RichTextLabel", "push_underline", 1458098034,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Push_Underline;

   Push_Strikethrough_Bind : Runtime.Method_Cache;

   procedure Push_Strikethrough
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Color_Value : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0)) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Push_Strikethrough_Bind, "RichTextLabel", "push_strikethrough", 1458098034,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Push_Strikethrough;

   Push_Table_Bind : Runtime.Method_Cache;

   procedure Push_Table
     (Self         : Godot.RichTextLabel.RichTextLabel;
      Columns      : Integer;
      Inline_Align : Godot.Global_Scope.InlineAlignment := Godot.Global_Scope.INLINE_ALIGNMENT_TOP_TO;
      Align_To_Row : Integer := -1;
      Name         : Godot.GString := "") is
      Columns_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Columns);
      Inline_Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.InlineAlignment'Enum_Rep (Inline_Align);
      Align_To_Row_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Align_To_Row);
   begin
      Runtime.Call (Push_Table_Bind, "RichTextLabel", "push_table", 3426862026,
         Runtime.Not_Null (Godot.Handle (Self)), [Columns_Argument'Address, Inline_Align_Argument'Address,
         Align_To_Row_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Push_Table;

   Push_Dropcap_Bind : Runtime.Method_Cache;

   procedure Push_Dropcap
     (Self            : Godot.RichTextLabel.RichTextLabel;
      String          : Godot.GString;
      Font_Value      : Godot.Font.Font'Class;
      Size            : Integer;
      Dropcap_Margins : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Color_Value     : Godot.Color := Godot.Color'(1.0, 1.0, 1.0, 1.0);
      Outline_Size    : Integer := 0;
      Outline_Color   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 0.0)) is
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
      Dropcap_Margins_Argument : aliased constant Godot.Rect2 := Dropcap_Margins;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Outline_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Outline_Size);
      Outline_Color_Argument : aliased constant Godot.Color := Outline_Color;
   begin
      Runtime.Call (Push_Dropcap_Bind, "RichTextLabel", "push_dropcap", 4061635501,
         Runtime.Not_Null (Godot.Handle (Self)), [String.Value.Native'Address, Font_Value_Argument'Address,
         Size_Argument'Address, Dropcap_Margins_Argument'Address, Color_Value_Argument'Address,
         Outline_Size_Argument'Address, Outline_Color_Argument'Address], System.Null_Address);
   end Push_Dropcap;

   Set_Table_Column_Expand_Bind : Runtime.Method_Cache;

   procedure Set_Table_Column_Expand
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Expand : Boolean;
      Ratio  : Integer := 1;
      Shrink : Boolean := True) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Expand_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expand);
      Ratio_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Ratio);
      Shrink_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Shrink);
   begin
      Runtime.Call (Set_Table_Column_Expand_Bind, "RichTextLabel", "set_table_column_expand", 117236061,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Expand_Argument'Address,
         Ratio_Argument'Address, Shrink_Argument'Address], System.Null_Address);
   end Set_Table_Column_Expand;

   Set_Table_Column_Name_Bind : Runtime.Method_Cache;

   procedure Set_Table_Column_Name
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Column : Integer;
      Name   : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Table_Column_Name_Bind, "RichTextLabel", "set_table_column_name", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_Table_Column_Name;

   Set_Cell_Row_Background_Color_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Row_Background_Color
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Odd_Row_Bg  : Godot.Color;
      Even_Row_Bg : Godot.Color) is
      Odd_Row_Bg_Argument : aliased constant Godot.Color := Odd_Row_Bg;
      Even_Row_Bg_Argument : aliased constant Godot.Color := Even_Row_Bg;
   begin
      Runtime.Call (Set_Cell_Row_Background_Color_Bind, "RichTextLabel", "set_cell_row_background_color", 3465483165,
         Runtime.Not_Null (Godot.Handle (Self)), [Odd_Row_Bg_Argument'Address, Even_Row_Bg_Argument'Address],
         System.Null_Address);
   end Set_Cell_Row_Background_Color;

   Set_Cell_Border_Color_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Border_Color (Self : Godot.RichTextLabel.RichTextLabel; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Cell_Border_Color_Bind, "RichTextLabel", "set_cell_border_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Set_Cell_Border_Color;

   Set_Cell_Size_Override_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Size_Override
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Min_Size : Godot.Vector2;
      Max_Size : Godot.Vector2) is
      Min_Size_Argument : aliased constant Godot.Vector2 := Min_Size;
      Max_Size_Argument : aliased constant Godot.Vector2 := Max_Size;
   begin
      Runtime.Call (Set_Cell_Size_Override_Bind, "RichTextLabel", "set_cell_size_override", 3108078480,
         Runtime.Not_Null (Godot.Handle (Self)), [Min_Size_Argument'Address, Max_Size_Argument'Address],
         System.Null_Address);
   end Set_Cell_Size_Override;

   Set_Cell_Padding_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Padding (Self : Godot.RichTextLabel.RichTextLabel; Padding : Godot.Rect2) is
      Padding_Argument : aliased constant Godot.Rect2 := Padding;
   begin
      Runtime.Call (Set_Cell_Padding_Bind, "RichTextLabel", "set_cell_padding", 2046264180,
         Runtime.Not_Null (Godot.Handle (Self)), [Padding_Argument'Address], System.Null_Address);
   end Set_Cell_Padding;

   Push_Cell_Bind : Runtime.Method_Cache;

   procedure Push_Cell (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Cell_Bind, "RichTextLabel", "push_cell", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Cell;

   Push_Fgcolor_Bind : Runtime.Method_Cache;

   procedure Push_Fgcolor (Self : Godot.RichTextLabel.RichTextLabel; Fgcolor : Godot.Color) is
      Fgcolor_Argument : aliased constant Godot.Color := Fgcolor;
   begin
      Runtime.Call (Push_Fgcolor_Bind, "RichTextLabel", "push_fgcolor", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Fgcolor_Argument'Address], System.Null_Address);
   end Push_Fgcolor;

   Push_Bgcolor_Bind : Runtime.Method_Cache;

   procedure Push_Bgcolor (Self : Godot.RichTextLabel.RichTextLabel; Bgcolor : Godot.Color) is
      Bgcolor_Argument : aliased constant Godot.Color := Bgcolor;
   begin
      Runtime.Call (Push_Bgcolor_Bind, "RichTextLabel", "push_bgcolor", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Bgcolor_Argument'Address], System.Null_Address);
   end Push_Bgcolor;

   Push_Customfx_Bind : Runtime.Method_Cache;

   procedure Push_Customfx
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Effect : Godot.RichTextEffect.RichTextEffect'Class;
      Env    : Godot.Dictionary) is
      Effect_Argument : aliased constant System.Address := Godot.Handle (Effect);
   begin
      Runtime.Call (Push_Customfx_Bind, "RichTextLabel", "push_customfx", 2337942958,
         Runtime.Not_Null (Godot.Handle (Self)), [Effect_Argument'Address, Env.Value.Native'Address],
         System.Null_Address);
   end Push_Customfx;

   Push_Context_Bind : Runtime.Method_Cache;

   procedure Push_Context (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Push_Context_Bind, "RichTextLabel", "push_context", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Push_Context;

   Pop_Context_Bind : Runtime.Method_Cache;

   procedure Pop_Context (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Pop_Context_Bind, "RichTextLabel", "pop_context", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pop_Context;

   Pop_Bind : Runtime.Method_Cache;

   procedure Pop (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Pop_Bind, "RichTextLabel", "pop", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pop;

   Pop_All_Bind : Runtime.Method_Cache;

   procedure Pop_All (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Pop_All_Bind, "RichTextLabel", "pop_all", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Pop_All;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Clear_Bind, "RichTextLabel", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.RichTextLabel.RichTextLabel;
      Parser : Godot.TextServer.StructuredTextParser) is
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "RichTextLabel", "set_structured_text_bidi_override",
         55961453, Runtime.Not_Null (Godot.Handle (Self)), [Parser_Argument'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.StructuredTextParser is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "RichTextLabel", "get_structured_text_bidi_override",
         3385126229, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options
     (Self : Godot.RichTextLabel.RichTextLabel;
      Args : Godot.GArray) is
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "RichTextLabel",
         "set_structured_text_bidi_override_options", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "RichTextLabel",
         "get_structured_text_bidi_override_options", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel; Direction : Godot.Control.TextDirection) is
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "RichTextLabel", "set_text_direction", 119160795,
         Runtime.Not_Null (Godot.Handle (Self)), [Direction_Argument'Address], System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Control.TextDirection is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "RichTextLabel", "get_text_direction", 797257663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language (Self : Godot.RichTextLabel.RichTextLabel; Language : Godot.GString) is
   begin
      Runtime.Call (Set_Language_Bind, "RichTextLabel", "set_language", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "RichTextLabel", "get_language", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Horizontal_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Horizontal_Alignment_Bind, "RichTextLabel", "set_horizontal_alignment", 2312603777,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Horizontal_Alignment;

   Get_Horizontal_Alignment_Bind : Runtime.Method_Cache;

   function Get_Horizontal_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.HorizontalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Horizontal_Alignment_Bind, "RichTextLabel", "get_horizontal_alignment", 341400642,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Horizontal_Alignment;

   Set_Vertical_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Vertical_Alignment
     (Self      : Godot.RichTextLabel.RichTextLabel;
      Alignment : Godot.Global_Scope.VerticalAlignment) is
      Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.VerticalAlignment'Enum_Rep (Alignment);
   begin
      Runtime.Call (Set_Vertical_Alignment_Bind, "RichTextLabel", "set_vertical_alignment", 1796458609,
         Runtime.Not_Null (Godot.Handle (Self)), [Alignment_Argument'Address], System.Null_Address);
   end Set_Vertical_Alignment;

   Get_Vertical_Alignment_Bind : Runtime.Method_Cache;

   function Get_Vertical_Alignment
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Global_Scope.VerticalAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Vertical_Alignment_Bind, "RichTextLabel", "get_vertical_alignment", 3274884059,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.VerticalAlignment'Enum_Val (Result);
   end Get_Vertical_Alignment;

   Set_Justification_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Justification_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Justification_Flags : Godot.TextServer.JustificationFlag) is
      Justification_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Justification_Flags));
   begin
      Runtime.Call (Set_Justification_Flags_Bind, "RichTextLabel", "set_justification_flags", 2877345813,
         Runtime.Not_Null (Godot.Handle (Self)), [Justification_Flags_Argument'Address], System.Null_Address);
   end Set_Justification_Flags;

   Get_Justification_Flags_Bind : Runtime.Method_Cache;

   function Get_Justification_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.JustificationFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Justification_Flags_Bind, "RichTextLabel", "get_justification_flags", 1583363614,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.JustificationFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Justification_Flags;

   Set_Tab_Stops_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel; Tab_Stops : Godot.PackedFloat32Array) is
   begin
      Runtime.Call (Set_Tab_Stops_Bind, "RichTextLabel", "set_tab_stops", 2899603908,
         Runtime.Not_Null (Godot.Handle (Self)), [Tab_Stops.Value.Native'Address], System.Null_Address);
   end Set_Tab_Stops;

   Get_Tab_Stops_Bind : Runtime.Method_Cache;

   function Get_Tab_Stops (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PackedFloat32Array is
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Get_Tab_Stops_Bind, "RichTextLabel", "get_tab_stops", 675695659,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Tab_Stops;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode
     (Self          : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "RichTextLabel", "set_autowrap_mode", 3289138044,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Mode_Argument'Address], System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.AutowrapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "RichTextLabel", "get_autowrap_mode", 1549071663,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Set_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Trim_Flags
     (Self                : Godot.RichTextLabel.RichTextLabel;
      Autowrap_Trim_Flags : Godot.TextServer.LineBreakFlag) is
      Autowrap_Trim_Flags_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Autowrap_Trim_Flags));
   begin
      Runtime.Call (Set_Autowrap_Trim_Flags_Bind, "RichTextLabel", "set_autowrap_trim_flags", 2809697122,
         Runtime.Not_Null (Godot.Handle (Self)), [Autowrap_Trim_Flags_Argument'Address], System.Null_Address);
   end Set_Autowrap_Trim_Flags;

   Get_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Trim_Flags (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.LineBreakFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Trim_Flags_Bind, "RichTextLabel", "get_autowrap_trim_flags", 2340632602,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Autowrap_Trim_Flags;

   Set_Meta_Underline_Bind : Runtime.Method_Cache;

   procedure Set_Meta_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Meta_Underline_Bind, "RichTextLabel", "set_meta_underline", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Meta_Underline;

   Is_Meta_Underlined_Bind : Runtime.Method_Cache;

   function Is_Meta_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Meta_Underlined_Bind, "RichTextLabel", "is_meta_underlined", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Meta_Underlined;

   Set_Hint_Underline_Bind : Runtime.Method_Cache;

   procedure Set_Hint_Underline (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hint_Underline_Bind, "RichTextLabel", "set_hint_underline", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Hint_Underline;

   Is_Hint_Underlined_Bind : Runtime.Method_Cache;

   function Is_Hint_Underlined (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hint_Underlined_Bind, "RichTextLabel", "is_hint_underlined", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hint_Underlined;

   Set_Scroll_Active_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel; Active : Boolean) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
   begin
      Runtime.Call (Set_Scroll_Active_Bind, "RichTextLabel", "set_scroll_active", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address], System.Null_Address);
   end Set_Scroll_Active;

   Is_Scroll_Active_Bind : Runtime.Method_Cache;

   function Is_Scroll_Active (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Active_Bind, "RichTextLabel", "is_scroll_active", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Active;

   Set_Scroll_Follow_Visible_Characters_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Follow_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean) is
      Follow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Follow);
   begin
      Runtime.Call (Set_Scroll_Follow_Visible_Characters_Bind, "RichTextLabel",
         "set_scroll_follow_visible_characters", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Follow_Argument'Address], System.Null_Address);
   end Set_Scroll_Follow_Visible_Characters;

   Is_Scroll_Following_Visible_Characters_Bind : Runtime.Method_Cache;

   function Is_Scroll_Following_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Following_Visible_Characters_Bind, "RichTextLabel",
         "is_scroll_following_visible_characters", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Following_Visible_Characters;

   Set_Scroll_Follow_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Follow (Self : Godot.RichTextLabel.RichTextLabel; Follow : Boolean) is
      Follow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Follow);
   begin
      Runtime.Call (Set_Scroll_Follow_Bind, "RichTextLabel", "set_scroll_follow", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Follow_Argument'Address], System.Null_Address);
   end Set_Scroll_Follow;

   Is_Scroll_Following_Bind : Runtime.Method_Cache;

   function Is_Scroll_Following (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Following_Bind, "RichTextLabel", "is_scroll_following", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Following;

   Get_V_Scroll_Bar_Bind : Runtime.Method_Cache;

   function Get_V_Scroll_Bar (Self : Godot.RichTextLabel.RichTextLabel) return Godot.VScrollBar.VScrollBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_V_Scroll_Bar_Bind, "RichTextLabel", "get_v_scroll_bar", 2630340773,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VScrollBar.VScrollBar'Class (Runtime.Wrap (Result, Godot.VScrollBar.VScrollBar'Tag, Owned => False));
   end Get_V_Scroll_Bar;

   Scroll_To_Line_Bind : Runtime.Method_Cache;

   procedure Scroll_To_Line (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
   begin
      Runtime.Call (Scroll_To_Line_Bind, "RichTextLabel", "scroll_to_line", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], System.Null_Address);
   end Scroll_To_Line;

   Scroll_To_Paragraph_Bind : Runtime.Method_Cache;

   procedure Scroll_To_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) is
      Paragraph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Paragraph);
   begin
      Runtime.Call (Scroll_To_Paragraph_Bind, "RichTextLabel", "scroll_to_paragraph", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Paragraph_Argument'Address], System.Null_Address);
   end Scroll_To_Paragraph;

   Scroll_To_Selection_Bind : Runtime.Method_Cache;

   procedure Scroll_To_Selection (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Scroll_To_Selection_Bind, "RichTextLabel", "scroll_to_selection", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Scroll_To_Selection;

   Set_Tab_Size_Bind : Runtime.Method_Cache;

   procedure Set_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel; Spaces : Integer) is
      Spaces_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Spaces);
   begin
      Runtime.Call (Set_Tab_Size_Bind, "RichTextLabel", "set_tab_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Spaces_Argument'Address], System.Null_Address);
   end Set_Tab_Size;

   Get_Tab_Size_Bind : Runtime.Method_Cache;

   function Get_Tab_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Tab_Size_Bind, "RichTextLabel", "get_tab_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Tab_Size;

   Set_Fit_Content_Bind : Runtime.Method_Cache;

   procedure Set_Fit_Content (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Fit_Content_Bind, "RichTextLabel", "set_fit_content", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Fit_Content;

   Is_Fit_Content_Enabled_Bind : Runtime.Method_Cache;

   function Is_Fit_Content_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fit_Content_Enabled_Bind, "RichTextLabel", "is_fit_content_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fit_Content_Enabled;

   Set_Resize_Font_To_Fit_Bind : Runtime.Method_Cache;

   procedure Set_Resize_Font_To_Fit (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Resize_Font_To_Fit_Bind, "RichTextLabel", "set_resize_font_to_fit", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Resize_Font_To_Fit;

   Is_Resize_Font_To_Fit_Enabled_Bind : Runtime.Method_Cache;

   function Is_Resize_Font_To_Fit_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Resize_Font_To_Fit_Enabled_Bind, "RichTextLabel", "is_resize_font_to_fit_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Resize_Font_To_Fit_Enabled;

   Set_Minimum_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Minimum_Font_Size_Bind, "RichTextLabel", "set_minimum_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Minimum_Font_Size;

   Get_Minimum_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Minimum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minimum_Font_Size_Bind, "RichTextLabel", "get_minimum_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Minimum_Font_Size;

   Set_Maximum_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Maximum_Font_Size_Bind, "RichTextLabel", "set_maximum_font_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Maximum_Font_Size;

   Get_Maximum_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Maximum_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Maximum_Font_Size_Bind, "RichTextLabel", "get_maximum_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Maximum_Font_Size;

   Get_Rendered_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Rendered_Font_Size (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Rendered_Font_Size_Bind, "RichTextLabel", "get_rendered_font_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Rendered_Font_Size;

   Set_Selection_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Selection_Enabled_Bind, "RichTextLabel", "set_selection_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Selection_Enabled;

   Is_Selection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selection_Enabled_Bind, "RichTextLabel", "is_selection_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Selection_Enabled;

   Set_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Context_Menu_Enabled_Bind, "RichTextLabel", "set_context_menu_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Context_Menu_Enabled;

   Is_Context_Menu_Enabled_Bind : Runtime.Method_Cache;

   function Is_Context_Menu_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Context_Menu_Enabled_Bind, "RichTextLabel", "is_context_menu_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Context_Menu_Enabled;

   Set_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Shortcut_Keys_Enabled_Bind, "RichTextLabel", "set_shortcut_keys_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Shortcut_Keys_Enabled;

   Is_Shortcut_Keys_Enabled_Bind : Runtime.Method_Cache;

   function Is_Shortcut_Keys_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Shortcut_Keys_Enabled_Bind, "RichTextLabel", "is_shortcut_keys_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Shortcut_Keys_Enabled;

   Set_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Deselect_On_Focus_Loss_Enabled_Bind, "RichTextLabel", "set_deselect_on_focus_loss_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Deselect_On_Focus_Loss_Enabled;

   Is_Deselect_On_Focus_Loss_Enabled_Bind : Runtime.Method_Cache;

   function Is_Deselect_On_Focus_Loss_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Deselect_On_Focus_Loss_Enabled_Bind, "RichTextLabel", "is_deselect_on_focus_loss_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Deselect_On_Focus_Loss_Enabled;

   Set_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Drag_And_Drop_Selection_Enabled_Bind, "RichTextLabel", "set_drag_and_drop_selection_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Drag_And_Drop_Selection_Enabled;

   Is_Drag_And_Drop_Selection_Enabled_Bind : Runtime.Method_Cache;

   function Is_Drag_And_Drop_Selection_Enabled (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Drag_And_Drop_Selection_Enabled_Bind, "RichTextLabel", "is_drag_and_drop_selection_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Drag_And_Drop_Selection_Enabled;

   Get_Selection_From_Bind : Runtime.Method_Cache;

   function Get_Selection_From (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_From_Bind, "RichTextLabel", "get_selection_from", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selection_From;

   Get_Selection_To_Bind : Runtime.Method_Cache;

   function Get_Selection_To (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selection_To_Bind, "RichTextLabel", "get_selection_to", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selection_To;

   Get_Selection_Line_Offset_Bind : Runtime.Method_Cache;

   function Get_Selection_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Selection_Line_Offset_Bind, "RichTextLabel", "get_selection_line_offset", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Selection_Line_Offset;

   Select_All_Bind : Runtime.Method_Cache;

   procedure Select_All (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Select_All_Bind, "RichTextLabel", "select_all", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Select_All;

   Get_Selected_Text_Bind : Runtime.Method_Cache;

   function Get_Selected_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Selected_Text_Bind, "RichTextLabel", "get_selected_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Text;

   Deselect_Bind : Runtime.Method_Cache;

   procedure Deselect (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Deselect_Bind, "RichTextLabel", "deselect", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deselect;

   Parse_Bbcode_Bind : Runtime.Method_Cache;

   procedure Parse_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString) is
   begin
      Runtime.Call (Parse_Bbcode_Bind, "RichTextLabel", "parse_bbcode", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Bbcode.Value.Native'Address], System.Null_Address);
   end Parse_Bbcode;

   Append_Text_Bind : Runtime.Method_Cache;

   procedure Append_Text (Self : Godot.RichTextLabel.RichTextLabel; Bbcode : Godot.GString) is
   begin
      Runtime.Call (Append_Text_Bind, "RichTextLabel", "append_text", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Bbcode.Value.Native'Address], System.Null_Address);
   end Append_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "RichTextLabel", "get_text", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Is_Ready_Bind : Runtime.Method_Cache;

   function Is_Ready (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ready_Bind, "RichTextLabel", "is_ready", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ready;

   Is_Finished_Bind : Runtime.Method_Cache;

   function Is_Finished (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Finished_Bind, "RichTextLabel", "is_finished", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Finished;

   Set_Threaded_Bind : Runtime.Method_Cache;

   procedure Set_Threaded (Self : Godot.RichTextLabel.RichTextLabel; Threaded : Boolean) is
      Threaded_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Threaded);
   begin
      Runtime.Call (Set_Threaded_Bind, "RichTextLabel", "set_threaded", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Threaded_Argument'Address], System.Null_Address);
   end Set_Threaded;

   Is_Threaded_Bind : Runtime.Method_Cache;

   function Is_Threaded (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Threaded_Bind, "RichTextLabel", "is_threaded", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Threaded;

   Set_Progress_Bar_Delay_Bind : Runtime.Method_Cache;

   procedure Set_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel; Delay_Ms : Integer) is
      Delay_Ms_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Delay_Ms);
   begin
      Runtime.Call (Set_Progress_Bar_Delay_Bind, "RichTextLabel", "set_progress_bar_delay", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Delay_Ms_Argument'Address], System.Null_Address);
   end Set_Progress_Bar_Delay;

   Get_Progress_Bar_Delay_Bind : Runtime.Method_Cache;

   function Get_Progress_Bar_Delay (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Progress_Bar_Delay_Bind, "RichTextLabel", "get_progress_bar_delay", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Progress_Bar_Delay;

   Set_Visible_Characters_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Visible_Characters_Bind, "RichTextLabel", "set_visible_characters", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Visible_Characters;

   Get_Visible_Characters_Bind : Runtime.Method_Cache;

   function Get_Visible_Characters (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Characters_Bind, "RichTextLabel", "get_visible_characters", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Characters;

   Get_Visible_Characters_Behavior_Bind : Runtime.Method_Cache;

   function Get_Visible_Characters_Behavior
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.TextServer.VisibleCharactersBehavior is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Characters_Behavior_Bind, "RichTextLabel", "get_visible_characters_behavior",
         258789322, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.VisibleCharactersBehavior'Enum_Val (Result);
   end Get_Visible_Characters_Behavior;

   Set_Visible_Characters_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Characters_Behavior
     (Self     : Godot.RichTextLabel.RichTextLabel;
      Behavior : Godot.TextServer.VisibleCharactersBehavior) is
      Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.VisibleCharactersBehavior'Enum_Rep (Behavior);
   begin
      Runtime.Call (Set_Visible_Characters_Behavior_Bind, "RichTextLabel", "set_visible_characters_behavior",
         3383839701, Runtime.Not_Null (Godot.Handle (Self)), [Behavior_Argument'Address], System.Null_Address);
   end Set_Visible_Characters_Behavior;

   Set_Visible_Ratio_Bind : Runtime.Method_Cache;

   procedure Set_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel; Ratio : Float) is
      Ratio_Argument : aliased constant Long_Float := Long_Float (Ratio);
   begin
      Runtime.Call (Set_Visible_Ratio_Bind, "RichTextLabel", "set_visible_ratio", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Ratio_Argument'Address], System.Null_Address);
   end Set_Visible_Ratio;

   Get_Visible_Ratio_Bind : Runtime.Method_Cache;

   function Get_Visible_Ratio (Self : Godot.RichTextLabel.RichTextLabel) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Visible_Ratio_Bind, "RichTextLabel", "get_visible_ratio", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Visible_Ratio;

   Get_Character_Line_Bind : Runtime.Method_Cache;

   function Get_Character_Line (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer is
      Character_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Character);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Character_Line_Bind, "RichTextLabel", "get_character_line", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Character_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Character_Line;

   Get_Character_Paragraph_Bind : Runtime.Method_Cache;

   function Get_Character_Paragraph (Self : Godot.RichTextLabel.RichTextLabel; Character : Integer) return Integer is
      Character_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Character);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Character_Paragraph_Bind, "RichTextLabel", "get_character_paragraph", 3744713108,
         Runtime.Not_Null (Godot.Handle (Self)), [Character_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Character_Paragraph;

   Get_Total_Character_Count_Bind : Runtime.Method_Cache;

   function Get_Total_Character_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Total_Character_Count_Bind, "RichTextLabel", "get_total_character_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Total_Character_Count;

   Set_Use_Bbcode_Bind : Runtime.Method_Cache;

   procedure Set_Use_Bbcode (Self : Godot.RichTextLabel.RichTextLabel; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Bbcode_Bind, "RichTextLabel", "set_use_bbcode", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Bbcode;

   Is_Using_Bbcode_Bind : Runtime.Method_Cache;

   function Is_Using_Bbcode (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Bbcode_Bind, "RichTextLabel", "is_using_bbcode", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Bbcode;

   Get_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Count_Bind, "RichTextLabel", "get_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Line_Count;

   Get_Line_Range_Bind : Runtime.Method_Cache;

   function Get_Line_Range (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Godot.Vector2i is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Line_Range_Bind, "RichTextLabel", "get_line_range", 3665014314,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Result;
   end Get_Line_Range;

   Get_Visible_Line_Count_Bind : Runtime.Method_Cache;

   function Get_Visible_Line_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Line_Count_Bind, "RichTextLabel", "get_visible_line_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Line_Count;

   Get_Paragraph_Count_Bind : Runtime.Method_Cache;

   function Get_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Paragraph_Count_Bind, "RichTextLabel", "get_paragraph_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Paragraph_Count;

   Get_Visible_Paragraph_Count_Bind : Runtime.Method_Cache;

   function Get_Visible_Paragraph_Count (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visible_Paragraph_Count_Bind, "RichTextLabel", "get_visible_paragraph_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Visible_Paragraph_Count;

   Get_Content_Height_Bind : Runtime.Method_Cache;

   function Get_Content_Height (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Content_Height_Bind, "RichTextLabel", "get_content_height", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Content_Height;

   Get_Content_Width_Bind : Runtime.Method_Cache;

   function Get_Content_Width (Self : Godot.RichTextLabel.RichTextLabel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Content_Width_Bind, "RichTextLabel", "get_content_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Content_Width;

   Get_Line_Height_Bind : Runtime.Method_Cache;

   function Get_Line_Height (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Height_Bind, "RichTextLabel", "get_line_height", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Height;

   Get_Line_Width_Bind : Runtime.Method_Cache;

   function Get_Line_Width (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Integer is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Line_Width_Bind, "RichTextLabel", "get_line_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Line_Width;

   Get_Visible_Content_Rect_Bind : Runtime.Method_Cache;

   function Get_Visible_Content_Rect (Self : Godot.RichTextLabel.RichTextLabel) return Godot.Rect2i is
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Visible_Content_Rect_Bind, "RichTextLabel", "get_visible_content_rect", 410525958,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Visible_Content_Rect;

   Get_Line_Offset_Bind : Runtime.Method_Cache;

   function Get_Line_Offset (Self : Godot.RichTextLabel.RichTextLabel; Line : Integer) return Float is
      Line_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Line);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Line_Offset_Bind, "RichTextLabel", "get_line_offset", 4025615559,
         Runtime.Not_Null (Godot.Handle (Self)), [Line_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Line_Offset;

   Get_Paragraph_Offset_Bind : Runtime.Method_Cache;

   function Get_Paragraph_Offset (Self : Godot.RichTextLabel.RichTextLabel; Paragraph : Integer) return Float is
      Paragraph_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Paragraph);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Paragraph_Offset_Bind, "RichTextLabel", "get_paragraph_offset", 4025615559,
         Runtime.Not_Null (Godot.Handle (Self)), [Paragraph_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Paragraph_Offset;

   Parse_Expressions_For_Values_Bind : Runtime.Method_Cache;

   function Parse_Expressions_For_Values
     (Self        : Godot.RichTextLabel.RichTextLabel;
      Expressions : Godot.PackedStringArray) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Parse_Expressions_For_Values_Bind, "RichTextLabel", "parse_expressions_for_values", 1522900837,
         Runtime.Not_Null (Godot.Handle (Self)), [Expressions.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Parse_Expressions_For_Values;

   Set_Effects_Bind : Runtime.Method_Cache;

   procedure Set_Effects (Self : Godot.RichTextLabel.RichTextLabel; Effects : Godot.GArray) is
   begin
      Runtime.Call (Set_Effects_Bind, "RichTextLabel", "set_effects", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Effects.Value.Native'Address], System.Null_Address);
   end Set_Effects;

   Get_Effects_Bind : Runtime.Method_Cache;

   function Get_Effects (Self : Godot.RichTextLabel.RichTextLabel) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Effects_Bind, "RichTextLabel", "get_effects", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Effects;

   Install_Effect_Bind : Runtime.Method_Cache;

   procedure Install_Effect (Self : Godot.RichTextLabel.RichTextLabel; Effect : Godot.Variant) is
   begin
      Runtime.Call (Install_Effect_Bind, "RichTextLabel", "install_effect", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Effect.Value.Native'Address], System.Null_Address);
   end Install_Effect;

   Reload_Effects_Bind : Runtime.Method_Cache;

   procedure Reload_Effects (Self : Godot.RichTextLabel.RichTextLabel) is
   begin
      Runtime.Call (Reload_Effects_Bind, "RichTextLabel", "reload_effects", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reload_Effects;

   Get_Menu_Bind : Runtime.Method_Cache;

   function Get_Menu (Self : Godot.RichTextLabel.RichTextLabel) return Godot.PopupMenu.PopupMenu'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Menu_Bind, "RichTextLabel", "get_menu", 229722558, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Menu;

   Is_Menu_Visible_Bind : Runtime.Method_Cache;

   function Is_Menu_Visible (Self : Godot.RichTextLabel.RichTextLabel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Menu_Visible_Bind, "RichTextLabel", "is_menu_visible", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Menu_Visible;

   Menu_Option_Bind : Runtime.Method_Cache;

   procedure Menu_Option (Self : Godot.RichTextLabel.RichTextLabel; Option : Integer) is
      Option_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Option);
   begin
      Runtime.Call (Menu_Option_Bind, "RichTextLabel", "menu_option", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Option_Argument'Address], System.Null_Address);
   end Menu_Option;

   Get_Resource_Access_Flags_Bind : Runtime.Method_Cache;

   function Get_Resource_Access_Flags
     (Self : Godot.RichTextLabel.RichTextLabel) return Godot.RichTextLabel.ResourceAccessFlag is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resource_Access_Flags_Bind, "RichTextLabel", "get_resource_access_flags", 2228477831,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RichTextLabel.ResourceAccessFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Resource_Access_Flags;

   Set_Resource_Access_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Resource_Access_Flags
     (Self  : Godot.RichTextLabel.RichTextLabel;
      Flags : Godot.RichTextLabel.ResourceAccessFlag) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Resource_Access_Flags_Bind, "RichTextLabel", "set_resource_access_flags", 4127961739,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Resource_Access_Flags;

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
         Class := Registry.New_Class (Name, "RichTextLabel", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RichTextLabel", Godot.RichTextLabel.RichTextLabel'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.RichTextLabel;
