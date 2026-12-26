--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.Font;
with Godot.Node;
with Godot.Runtime;
with Godot.StyleBox;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.Tree;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TreeItem is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TreeItem.TreeItem do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Cell_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Cell_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.TreeItem.TreeCellMode) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.TreeItem.TreeCellMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Cell_Mode_Bind, "TreeItem", "set_cell_mode", 289920701,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Cell_Mode;

   Get_Cell_Mode_Bind : Runtime.Method_Cache;

   function Get_Cell_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TreeItem.TreeCellMode is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Cell_Mode_Bind, "TreeItem", "get_cell_mode", 3406114978,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeCellMode'Enum_Val (Result);
   end Get_Cell_Mode;

   Set_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.Node.AutoTranslateMode) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Auto_Translate_Mode_Bind, "TreeItem", "set_auto_translate_mode", 287402019,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Auto_Translate_Mode;

   Get_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Node.AutoTranslateMode is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Auto_Translate_Mode_Bind, "TreeItem", "get_auto_translate_mode", 906302372,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Auto_Translate_Mode;

   Set_Edit_Multiline_Bind : Runtime.Method_Cache;

   procedure Set_Edit_Multiline
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Multiline : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Multiline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Multiline);
   begin
      Runtime.Call (Set_Edit_Multiline_Bind, "TreeItem", "set_edit_multiline", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Multiline_Argument'Address],
         System.Null_Address);
   end Set_Edit_Multiline;

   Is_Edit_Multiline_Bind : Runtime.Method_Cache;

   function Is_Edit_Multiline (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Edit_Multiline_Bind, "TreeItem", "is_edit_multiline", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Edit_Multiline;

   Set_Checked_Bind : Runtime.Method_Cache;

   procedure Set_Checked
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Checked : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Checked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checked);
   begin
      Runtime.Call (Set_Checked_Bind, "TreeItem", "set_checked", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Checked_Argument'Address], System.Null_Address);
   end Set_Checked;

   Set_Indeterminate_Bind : Runtime.Method_Cache;

   procedure Set_Indeterminate
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Indeterminate : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Indeterminate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Indeterminate);
   begin
      Runtime.Call (Set_Indeterminate_Bind, "TreeItem", "set_indeterminate", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Indeterminate_Argument'Address],
         System.Null_Address);
   end Set_Indeterminate;

   Is_Checked_Bind : Runtime.Method_Cache;

   function Is_Checked (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Checked_Bind, "TreeItem", "is_checked", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Checked;

   Is_Indeterminate_Bind : Runtime.Method_Cache;

   function Is_Indeterminate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Indeterminate_Bind, "TreeItem", "is_indeterminate", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Indeterminate;

   Propagate_Check_Bind : Runtime.Method_Cache;

   procedure Propagate_Check
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Emit_Signal : Boolean := True) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Emit_Signal_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Emit_Signal);
   begin
      Runtime.Call (Propagate_Check_Bind, "TreeItem", "propagate_check", 972357352,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Emit_Signal_Argument'Address],
         System.Null_Address);
   end Propagate_Check;

   Set_Text_Bind : Runtime.Method_Cache;

   procedure Set_Text
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Text_Bind, "TreeItem", "set_text", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Text.Value.Native'Address], System.Null_Address);
   end Set_Text;

   Get_Text_Bind : Runtime.Method_Cache;

   function Get_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Text_Bind, "TreeItem", "get_text", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Text;

   Set_Description_Bind : Runtime.Method_Cache;

   procedure Set_Description
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Description : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Description_Bind, "TreeItem", "set_description", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Description.Value.Native'Address],
         System.Null_Address);
   end Set_Description;

   Get_Description_Bind : Runtime.Method_Cache;

   function Get_Description (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Description_Bind, "TreeItem", "get_description", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Description;

   Set_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Text_Direction
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Direction : Godot.Control.TextDirection) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Text_Direction_Bind, "TreeItem", "set_text_direction", 1707680378,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Set_Text_Direction;

   Get_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Text_Direction (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Control.TextDirection is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Direction_Bind, "TreeItem", "get_text_direction", 4235602388,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Text_Direction;

   Set_Autowrap_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Mode
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Autowrap_Mode : Godot.TextServer.AutowrapMode) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Autowrap_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.AutowrapMode'Enum_Rep (Autowrap_Mode);
   begin
      Runtime.Call (Set_Autowrap_Mode_Bind, "TreeItem", "set_autowrap_mode", 3633006561,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Autowrap_Mode_Argument'Address],
         System.Null_Address);
   end Set_Autowrap_Mode;

   Get_Autowrap_Mode_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TextServer.AutowrapMode is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Mode_Bind, "TreeItem", "get_autowrap_mode", 2902757236,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.TextServer.AutowrapMode'Enum_Val (Result);
   end Get_Autowrap_Mode;

   Set_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Flags  : Godot.TextServer.LineBreakFlag) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Autowrap_Trim_Flags_Bind, "TreeItem", "set_autowrap_trim_flags", 2186029660,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Flags_Argument'Address],
         System.Null_Address);
   end Set_Autowrap_Trim_Flags;

   Get_Autowrap_Trim_Flags_Bind : Runtime.Method_Cache;

   function Get_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.LineBreakFlag is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Autowrap_Trim_Flags_Bind, "TreeItem", "get_autowrap_trim_flags", 3513056523,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.TextServer.LineBreakFlag (Runtime.To_Unsigned_64 (Result));
   end Get_Autowrap_Trim_Flags;

   Set_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TreeItem.TreeItem;
      Column           : Integer;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Overrun_Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.OverrunBehavior'Enum_Rep (Overrun_Behavior);
   begin
      Runtime.Call (Set_Text_Overrun_Behavior_Bind, "TreeItem", "set_text_overrun_behavior", 1940772195,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Overrun_Behavior_Argument'Address],
         System.Null_Address);
   end Set_Text_Overrun_Behavior;

   Get_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   function Get_Text_Overrun_Behavior
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.OverrunBehavior is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Overrun_Behavior_Bind, "TreeItem", "get_text_overrun_behavior", 3782727860,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.TextServer.OverrunBehavior'Enum_Val (Result);
   end Get_Text_Overrun_Behavior;

   Set_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Parser : Godot.TextServer.StructuredTextParser) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Parser_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.StructuredTextParser'Enum_Rep (Parser);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Bind, "TreeItem", "set_structured_text_bidi_override",
         868756907, Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Parser_Argument'Address],
         System.Null_Address);
   end Set_Structured_Text_Bidi_Override;

   Get_Structured_Text_Bidi_Override_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.StructuredTextParser is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Bind, "TreeItem", "get_structured_text_bidi_override",
         3377823772, Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.TextServer.StructuredTextParser'Enum_Val (Result);
   end Get_Structured_Text_Bidi_Override;

   Set_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   procedure Set_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Args   : Godot.GArray) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Structured_Text_Bidi_Override_Options_Bind, "TreeItem",
         "set_structured_text_bidi_override_options", 537221740, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Args.Value.Native'Address], System.Null_Address);
   end Set_Structured_Text_Bidi_Override_Options;

   Get_Structured_Text_Bidi_Override_Options_Bind : Runtime.Method_Cache;

   function Get_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.GArray is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Structured_Text_Bidi_Override_Options_Bind, "TreeItem",
         "get_structured_text_bidi_override_options", 663333327, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Structured_Text_Bidi_Override_Options;

   Set_Language_Bind : Runtime.Method_Cache;

   procedure Set_Language
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Language : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Language_Bind, "TreeItem", "set_language", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Language.Value.Native'Address], System.Null_Address);
   end Set_Language;

   Get_Language_Bind : Runtime.Method_Cache;

   function Get_Language (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Language_Bind, "TreeItem", "get_language", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Language;

   Set_Suffix_Bind : Runtime.Method_Cache;

   procedure Set_Suffix
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Suffix_Bind, "TreeItem", "set_suffix", 501894301, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Text.Value.Native'Address], System.Null_Address);
   end Set_Suffix;

   Get_Suffix_Bind : Runtime.Method_Cache;

   function Get_Suffix (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Suffix_Bind, "TreeItem", "get_suffix", 844755477, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Suffix;

   Set_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Icon
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Icon_Bind, "TreeItem", "set_icon", 666127730, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Texture_Argument'Address], System.Null_Address);
   end Set_Icon;

   Get_Icon_Bind : Runtime.Method_Cache;

   function Get_Icon (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Texture2D.Texture2D'Class is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Icon_Bind, "TreeItem", "get_icon", 3536238170, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Icon;

   Set_Icon_Overlay_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Overlay
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Icon_Overlay_Bind, "TreeItem", "set_icon_overlay", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Texture_Argument'Address],
         System.Null_Address);
   end Set_Icon_Overlay;

   Get_Icon_Overlay_Bind : Runtime.Method_Cache;

   function Get_Icon_Overlay
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Texture2D.Texture2D'Class is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Icon_Overlay_Bind, "TreeItem", "get_icon_overlay", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Icon_Overlay;

   Set_Icon_Region_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Region
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Region : Godot.Rect2) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Region_Argument : aliased constant Godot.Rect2 := Region;
   begin
      Runtime.Call (Set_Icon_Region_Bind, "TreeItem", "set_icon_region", 1356297692,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Region_Argument'Address],
         System.Null_Address);
   end Set_Icon_Region;

   Get_Icon_Region_Bind : Runtime.Method_Cache;

   function Get_Icon_Region (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Rect2 is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Icon_Region_Bind, "TreeItem", "get_icon_region", 3327874267,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result;
   end Get_Icon_Region;

   Set_Icon_Max_Width_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Max_Width
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Width  : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Icon_Max_Width_Bind, "TreeItem", "set_icon_max_width", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Width_Argument'Address],
         System.Null_Address);
   end Set_Icon_Max_Width;

   Get_Icon_Max_Width_Bind : Runtime.Method_Cache;

   function Get_Icon_Max_Width (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Icon_Max_Width_Bind, "TreeItem", "get_icon_max_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Icon_Max_Width;

   Set_Icon_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Modulate
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Modulate : Godot.Color) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Icon_Modulate_Bind, "TreeItem", "set_icon_modulate", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Modulate_Argument'Address],
         System.Null_Address);
   end Set_Icon_Modulate;

   Get_Icon_Modulate_Bind : Runtime.Method_Cache;

   function Get_Icon_Modulate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Icon_Modulate_Bind, "TreeItem", "get_icon_modulate", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result;
   end Get_Icon_Modulate;

   Set_Range_Bind : Runtime.Method_Cache;

   procedure Set_Range
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Value  : Long_Float) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call (Set_Range_Bind, "TreeItem", "set_range", 1602489585, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Value_Argument'Address], System.Null_Address);
   end Set_Range;

   Get_Range_Bind : Runtime.Method_Cache;

   function Get_Range (Self : Godot.TreeItem.TreeItem; Column : Integer) return Long_Float is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Range_Bind, "TreeItem", "get_range", 2339986948, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Result;
   end Get_Range;

   Set_Range_Config_Bind : Runtime.Method_Cache;

   procedure Set_Range_Config
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Min    : Long_Float;
      Max    : Long_Float;
      Step   : Long_Float;
      Expr   : Boolean := False) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
      Step_Argument : aliased constant Long_Float := Step;
      Expr_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expr);
   begin
      Runtime.Call (Set_Range_Config_Bind, "TreeItem", "set_range_config", 1547181014,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Min_Argument'Address, Max_Argument'Address,
         Step_Argument'Address, Expr_Argument'Address], System.Null_Address);
   end Set_Range_Config;

   Get_Range_Config_Bind : Runtime.Method_Cache;

   function Get_Range_Config (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Dictionary is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Range_Config_Bind, "TreeItem", "get_range_config", 3554694381,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Range_Config;

   Set_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Metadata
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Meta   : Godot.Variant) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Metadata_Bind, "TreeItem", "set_metadata", 2152698145, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Meta.Value.Native'Address], System.Null_Address);
   end Set_Metadata;

   Get_Metadata_Bind : Runtime.Method_Cache;

   function Get_Metadata (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Variant is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Metadata_Bind, "TreeItem", "get_metadata", 4227898402, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Metadata;

   Set_Custom_Draw_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Draw
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Object_Value : Godot.Object.Object'Class;
      Callback     : Godot.StringName) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Set_Custom_Draw_Bind, "TreeItem", "set_custom_draw", 272420368,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Object_Value_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Set_Custom_Draw;

   Set_Custom_Draw_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Draw_Callback
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Callback : Godot.Callable) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Custom_Draw_Callback_Bind, "TreeItem", "set_custom_draw_callback", 957362965,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Set_Custom_Draw_Callback;

   Get_Custom_Draw_Callback_Bind : Runtime.Method_Cache;

   function Get_Custom_Draw_Callback (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Callable is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Custom_Draw_Callback_Bind, "TreeItem", "get_custom_draw_callback", 1317077508,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Draw_Callback;

   Set_Custom_Stylebox_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Stylebox
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Stylebox_Value_Argument : aliased constant System.Address := Godot.Handle (Stylebox_Value);
   begin
      Runtime.Call (Set_Custom_Stylebox_Bind, "TreeItem", "set_custom_stylebox", 1433009359,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Stylebox_Value_Argument'Address],
         System.Null_Address);
   end Set_Custom_Stylebox;

   Get_Custom_Stylebox_Bind : Runtime.Method_Cache;

   function Get_Custom_Stylebox
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.StyleBox.StyleBox'Class is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Custom_Stylebox_Bind, "TreeItem", "get_custom_stylebox", 3362509644,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.StyleBox.StyleBox'Class (Runtime.Wrap (Result, Godot.StyleBox.StyleBox'Tag, Owned => True));
   end Get_Custom_Stylebox;

   Set_Collapsed_Bind : Runtime.Method_Cache;

   procedure Set_Collapsed (Self : Godot.TreeItem.TreeItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collapsed_Bind, "TreeItem", "set_collapsed", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Collapsed;

   Is_Collapsed_Bind : Runtime.Method_Cache;

   function Is_Collapsed (Self : Godot.TreeItem.TreeItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collapsed_Bind, "TreeItem", "is_collapsed", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collapsed;

   Set_Collapsed_Recursive_Bind : Runtime.Method_Cache;

   procedure Set_Collapsed_Recursive (Self : Godot.TreeItem.TreeItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collapsed_Recursive_Bind, "TreeItem", "set_collapsed_recursive", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Collapsed_Recursive;

   Is_Any_Collapsed_Bind : Runtime.Method_Cache;

   function Is_Any_Collapsed (Self : Godot.TreeItem.TreeItem; Only_Visible : Boolean := False) return Boolean is
      Only_Visible_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Only_Visible);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Any_Collapsed_Bind, "TreeItem", "is_any_collapsed", 2595650253,
         Runtime.Not_Null (Godot.Handle (Self)), [Only_Visible_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Any_Collapsed;

   Set_Visible_Bind : Runtime.Method_Cache;

   procedure Set_Visible (Self : Godot.TreeItem.TreeItem; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Visible_Bind, "TreeItem", "set_visible", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Enable_Argument'Address], System.Null_Address);
   end Set_Visible;

   Is_Visible_Bind : Runtime.Method_Cache;

   function Is_Visible (Self : Godot.TreeItem.TreeItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_Bind, "TreeItem", "is_visible", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible;

   Is_Visible_In_Tree_Bind : Runtime.Method_Cache;

   function Is_Visible_In_Tree (Self : Godot.TreeItem.TreeItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Visible_In_Tree_Bind, "TreeItem", "is_visible_in_tree", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Visible_In_Tree;

   Uncollapse_Tree_Bind : Runtime.Method_Cache;

   procedure Uncollapse_Tree (Self : Godot.TreeItem.TreeItem) is
   begin
      Runtime.Call (Uncollapse_Tree_Bind, "TreeItem", "uncollapse_tree", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Uncollapse_Tree;

   Set_Custom_Minimum_Height_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem; Height : Integer) is
      Height_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Height);
   begin
      Runtime.Call (Set_Custom_Minimum_Height_Bind, "TreeItem", "set_custom_minimum_height", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Height_Argument'Address], System.Null_Address);
   end Set_Custom_Minimum_Height;

   Get_Custom_Minimum_Height_Bind : Runtime.Method_Cache;

   function Get_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Minimum_Height_Bind, "TreeItem", "get_custom_minimum_height", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Custom_Minimum_Height;

   Set_Selectable_Bind : Runtime.Method_Cache;

   procedure Set_Selectable
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Selectable : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Selectable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selectable);
   begin
      Runtime.Call (Set_Selectable_Bind, "TreeItem", "set_selectable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Selectable_Argument'Address],
         System.Null_Address);
   end Set_Selectable;

   Is_Selectable_Bind : Runtime.Method_Cache;

   function Is_Selectable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selectable_Bind, "TreeItem", "is_selectable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Selectable;

   Is_Selected_Bind : Runtime.Method_Cache;

   function Is_Selected (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selected_Bind, "TreeItem", "is_selected", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Selected;

   Select_Value_Bind : Runtime.Method_Cache;

   procedure Select_Value
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Set_As_Cursor : Boolean := True) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Set_As_Cursor_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Set_As_Cursor);
   begin
      Runtime.Call (Select_Value_Bind, "TreeItem", "select", 972357352, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Set_As_Cursor_Argument'Address], System.Null_Address);
   end Select_Value;

   Deselect_Bind : Runtime.Method_Cache;

   procedure Deselect (Self : Godot.TreeItem.TreeItem; Column : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Deselect_Bind, "TreeItem", "deselect", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], System.Null_Address);
   end Deselect;

   Set_Editable_Bind : Runtime.Method_Cache;

   procedure Set_Editable
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Enabled : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Editable_Bind, "TreeItem", "set_editable", 300928843, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Enabled_Argument'Address], System.Null_Address);
   end Set_Editable;

   Is_Editable_Bind : Runtime.Method_Cache;

   function Is_Editable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Editable_Bind, "TreeItem", "is_editable", 3067735520, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Editable;

   Set_Custom_Color_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Color
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Color_Value : Godot.Color) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Custom_Color_Bind, "TreeItem", "set_custom_color", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Color_Value_Argument'Address],
         System.Null_Address);
   end Set_Custom_Color;

   Get_Custom_Color_Bind : Runtime.Method_Cache;

   function Get_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Custom_Color_Bind, "TreeItem", "get_custom_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result;
   end Get_Custom_Color;

   Clear_Custom_Color_Bind : Runtime.Method_Cache;

   procedure Clear_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Clear_Custom_Color_Bind, "TreeItem", "clear_custom_color", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], System.Null_Address);
   end Clear_Custom_Color;

   Set_Custom_Font_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Font
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Font_Value : Godot.Font.Font'Class) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Font_Value_Argument : aliased constant System.Address := Godot.Handle (Font_Value);
   begin
      Runtime.Call (Set_Custom_Font_Bind, "TreeItem", "set_custom_font", 2637609184,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Font_Value_Argument'Address],
         System.Null_Address);
   end Set_Custom_Font;

   Get_Custom_Font_Bind : Runtime.Method_Cache;

   function Get_Custom_Font (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Font.Font'Class is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Custom_Font_Bind, "TreeItem", "get_custom_font", 4244553094,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Font.Font'Class (Runtime.Wrap (Result, Godot.Font.Font'Tag, Owned => True));
   end Get_Custom_Font;

   Set_Custom_Font_Size_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Font_Size
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Font_Size : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Font_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Font_Size);
   begin
      Runtime.Call (Set_Custom_Font_Size_Bind, "TreeItem", "set_custom_font_size", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Font_Size_Argument'Address],
         System.Null_Address);
   end Set_Custom_Font_Size;

   Get_Custom_Font_Size_Bind : Runtime.Method_Cache;

   function Get_Custom_Font_Size (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Custom_Font_Size_Bind, "TreeItem", "get_custom_font_size", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Custom_Font_Size;

   Set_Custom_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Bg_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Color_Value  : Godot.Color;
      Just_Outline : Boolean := False) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
      Just_Outline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Just_Outline);
   begin
      Runtime.Call (Set_Custom_Bg_Color_Bind, "TreeItem", "set_custom_bg_color", 894174518,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Color_Value_Argument'Address,
         Just_Outline_Argument'Address], System.Null_Address);
   end Set_Custom_Bg_Color;

   Clear_Custom_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Clear_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Clear_Custom_Bg_Color_Bind, "TreeItem", "clear_custom_bg_color", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], System.Null_Address);
   end Clear_Custom_Bg_Color;

   Get_Custom_Bg_Color_Bind : Runtime.Method_Cache;

   function Get_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Custom_Bg_Color_Bind, "TreeItem", "get_custom_bg_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result;
   end Get_Custom_Bg_Color;

   Set_Custom_As_Button_Bind : Runtime.Method_Cache;

   procedure Set_Custom_As_Button
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Custom_As_Button_Bind, "TreeItem", "set_custom_as_button", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Custom_As_Button;

   Is_Custom_Set_As_Button_Bind : Runtime.Method_Cache;

   function Is_Custom_Set_As_Button (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Custom_Set_As_Button_Bind, "TreeItem", "is_custom_set_as_button", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Custom_Set_As_Button;

   Clear_Buttons_Bind : Runtime.Method_Cache;

   procedure Clear_Buttons (Self : Godot.TreeItem.TreeItem) is
   begin
      Runtime.Call (Clear_Buttons_Bind, "TreeItem", "clear_buttons", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Buttons;

   Add_Button_Bind : Runtime.Method_Cache;

   procedure Add_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button       : Godot.Texture2D.Texture2D'Class;
      Id           : Integer := -1;
      Disabled     : Boolean := False;
      Tooltip_Text : Godot.GString := "";
      Description  : Godot.GString := "") is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Argument : aliased constant System.Address := Godot.Handle (Button);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Add_Button_Bind, "TreeItem", "add_button", 973481897, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Button_Argument'Address, Id_Argument'Address, Disabled_Argument'Address,
         Tooltip_Text.Value.Native'Address, Description.Value.Native'Address], System.Null_Address);
   end Add_Button;

   Get_Button_Count_Bind : Runtime.Method_Cache;

   function Get_Button_Count (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_Count_Bind, "TreeItem", "get_button_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Button_Count;

   Get_Button_Tooltip_Text_Bind : Runtime.Method_Cache;

   function Get_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Button_Tooltip_Text_Bind, "TreeItem", "get_button_tooltip_text", 1391810591,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Button_Tooltip_Text;

   Get_Button_Id_Bind : Runtime.Method_Cache;

   function Get_Button_Id
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_Id_Bind, "TreeItem", "get_button_id", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Get_Button_Id;

   Get_Button_By_Id_Bind : Runtime.Method_Cache;

   function Get_Button_By_Id
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Integer is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Button_By_Id_Bind, "TreeItem", "get_button_by_id", 3175239445,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Button_By_Id;

   Get_Button_Color_Bind : Runtime.Method_Cache;

   function Get_Button_Color
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Godot.Color is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Button_Color_Bind, "TreeItem", "get_button_color", 2165839948,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Id_Argument'Address], Result'Address);
      return Result;
   end Get_Button_Color;

   Get_Button_Bind : Runtime.Method_Cache;

   function Get_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.Texture2D.Texture2D'Class is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Button_Bind, "TreeItem", "get_button", 2584904275, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Button_Index_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Button;

   Set_Button_Tooltip_Text_Bind : Runtime.Method_Cache;

   procedure Set_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Tooltip      : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
   begin
      Runtime.Call (Set_Button_Tooltip_Text_Bind, "TreeItem", "set_button_tooltip_text", 2285447957,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address,
         Tooltip.Value.Native'Address], System.Null_Address);
   end Set_Button_Tooltip_Text;

   Set_Button_Bind : Runtime.Method_Cache;

   procedure Set_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Button       : Godot.Texture2D.Texture2D'Class) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Button_Argument : aliased constant System.Address := Godot.Handle (Button);
   begin
      Runtime.Call (Set_Button_Bind, "TreeItem", "set_button", 176101966, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Button_Index_Argument'Address, Button_Argument'Address], System.Null_Address);
   end Set_Button;

   Erase_Button_Bind : Runtime.Method_Cache;

   procedure Erase_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
   begin
      Runtime.Call (Erase_Button_Bind, "TreeItem", "erase_button", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Column_Argument'Address, Button_Index_Argument'Address], System.Null_Address);
   end Erase_Button;

   Set_Button_Description_Bind : Runtime.Method_Cache;

   procedure Set_Button_Description
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Description  : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
   begin
      Runtime.Call (Set_Button_Description_Bind, "TreeItem", "set_button_description", 2285447957,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address,
         Description.Value.Native'Address], System.Null_Address);
   end Set_Button_Description;

   Set_Button_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Disabled     : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Button_Disabled_Bind, "TreeItem", "set_button_disabled", 1383440665,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address,
         Disabled_Argument'Address], System.Null_Address);
   end Set_Button_Disabled;

   Set_Button_Color_Bind : Runtime.Method_Cache;

   procedure Set_Button_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Color_Value  : Godot.Color) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Button_Color_Bind, "TreeItem", "set_button_color", 3733378741,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Set_Button_Color;

   Is_Button_Disabled_Bind : Runtime.Method_Cache;

   function Is_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Button_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Button_Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Button_Disabled_Bind, "TreeItem", "is_button_disabled", 2522259332,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Button_Index_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Button_Disabled;

   Set_Tooltip_Text_Bind : Runtime.Method_Cache;

   procedure Set_Tooltip_Text
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Tooltip : Godot.GString) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
   begin
      Runtime.Call (Set_Tooltip_Text_Bind, "TreeItem", "set_tooltip_text", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Set_Tooltip_Text;

   Get_Tooltip_Text_Bind : Runtime.Method_Cache;

   function Get_Tooltip_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Tooltip_Text_Bind, "TreeItem", "get_tooltip_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Tooltip_Text;

   Set_Text_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Text_Alignment
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Text_Alignment : Godot.Global_Scope.HorizontalAlignment) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Text_Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Text_Alignment);
   begin
      Runtime.Call (Set_Text_Alignment_Bind, "TreeItem", "set_text_alignment", 3276431499,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Text_Alignment_Argument'Address],
         System.Null_Address);
   end Set_Text_Alignment;

   Get_Text_Alignment_Bind : Runtime.Method_Cache;

   function Get_Text_Alignment
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Alignment_Bind, "TreeItem", "get_text_alignment", 4171562184,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Godot.Global_Scope.HorizontalAlignment'Enum_Val (Result);
   end Get_Text_Alignment;

   Set_Expand_Right_Bind : Runtime.Method_Cache;

   procedure Set_Expand_Right
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean) is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Expand_Right_Bind, "TreeItem", "set_expand_right", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Expand_Right;

   Get_Expand_Right_Bind : Runtime.Method_Cache;

   function Get_Expand_Right (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean is
      Column_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Expand_Right_Bind, "TreeItem", "get_expand_right", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Column_Argument'Address], Result'Address);
      return Result /= 0;
   end Get_Expand_Right;

   Set_Disable_Folding_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Folding (Self : Godot.TreeItem.TreeItem; Disable : Boolean) is
      Disable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disable);
   begin
      Runtime.Call (Set_Disable_Folding_Bind, "TreeItem", "set_disable_folding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disable_Argument'Address], System.Null_Address);
   end Set_Disable_Folding;

   Is_Folding_Disabled_Bind : Runtime.Method_Cache;

   function Is_Folding_Disabled (Self : Godot.TreeItem.TreeItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Folding_Disabled_Bind, "TreeItem", "is_folding_disabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Folding_Disabled;

   Set_Accept_Children_Bind : Runtime.Method_Cache;

   procedure Set_Accept_Children (Self : Godot.TreeItem.TreeItem; Allowed : Boolean) is
      Allowed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allowed);
   begin
      Runtime.Call (Set_Accept_Children_Bind, "TreeItem", "set_accept_children", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allowed_Argument'Address], System.Null_Address);
   end Set_Accept_Children;

   Is_Accepting_Children_Bind : Runtime.Method_Cache;

   function Is_Accepting_Children (Self : Godot.TreeItem.TreeItem) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Accepting_Children_Bind, "TreeItem", "is_accepting_children", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Accepting_Children;

   Create_Child_Bind : Runtime.Method_Cache;

   function Create_Child (Self : Godot.TreeItem.TreeItem; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Child_Bind, "TreeItem", "create_child", 954243986, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Create_Child;

   Add_Child_Bind : Runtime.Method_Cache;

   procedure Add_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class) is
      Child_Argument : aliased constant System.Address := Godot.Handle (Child);
   begin
      Runtime.Call (Add_Child_Bind, "TreeItem", "add_child", 1819951137, Runtime.Not_Null (Godot.Handle (Self)),
         [Child_Argument'Address], System.Null_Address);
   end Add_Child;

   Remove_Child_Bind : Runtime.Method_Cache;

   procedure Remove_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class) is
      Child_Argument : aliased constant System.Address := Godot.Handle (Child);
   begin
      Runtime.Call (Remove_Child_Bind, "TreeItem", "remove_child", 1819951137, Runtime.Not_Null (Godot.Handle (Self)),
         [Child_Argument'Address], System.Null_Address);
   end Remove_Child;

   Get_Tree_Bind : Runtime.Method_Cache;

   function Get_Tree (Self : Godot.TreeItem.TreeItem) return Godot.Tree.Tree'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Tree_Bind, "TreeItem", "get_tree", 2243340556, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Tree.Tree'Class (Runtime.Wrap (Result, Godot.Tree.Tree'Tag, Owned => False));
   end Get_Tree;

   Get_Next_Bind : Runtime.Method_Cache;

   function Get_Next (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Bind, "TreeItem", "get_next", 1514277247, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Next;

   Get_Prev_Bind : Runtime.Method_Cache;

   function Get_Prev (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Prev_Bind, "TreeItem", "get_prev", 2768121250, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Prev;

   Get_Parent_Bind : Runtime.Method_Cache;

   function Get_Parent (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Parent_Bind, "TreeItem", "get_parent", 1514277247, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Parent;

   Get_First_Child_Bind : Runtime.Method_Cache;

   function Get_First_Child (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_First_Child_Bind, "TreeItem", "get_first_child", 1514277247,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_First_Child;

   Get_Next_In_Tree_Bind : Runtime.Method_Cache;

   function Get_Next_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class is
      Wrap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Wrap);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_In_Tree_Bind, "TreeItem", "get_next_in_tree", 1666920593,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Next_In_Tree;

   Get_Prev_In_Tree_Bind : Runtime.Method_Cache;

   function Get_Prev_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class is
      Wrap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Wrap);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Prev_In_Tree_Bind, "TreeItem", "get_prev_in_tree", 1666920593,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Prev_In_Tree;

   Get_Next_Visible_Bind : Runtime.Method_Cache;

   function Get_Next_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class is
      Wrap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Wrap);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Next_Visible_Bind, "TreeItem", "get_next_visible", 1666920593,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Next_Visible;

   Get_Prev_Visible_Bind : Runtime.Method_Cache;

   function Get_Prev_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class is
      Wrap_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Wrap);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Prev_Visible_Bind, "TreeItem", "get_prev_visible", 1666920593,
         Runtime.Not_Null (Godot.Handle (Self)), [Wrap_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Prev_Visible;

   Get_Child_Bind : Runtime.Method_Cache;

   function Get_Child (Self : Godot.TreeItem.TreeItem; Index : Integer) return Godot.TreeItem.TreeItem'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Child_Bind, "TreeItem", "get_child", 306700752, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Godot.TreeItem.TreeItem'Class (Runtime.Wrap (Result, Godot.TreeItem.TreeItem'Tag, Owned => False));
   end Get_Child;

   Get_Child_Count_Bind : Runtime.Method_Cache;

   function Get_Child_Count (Self : Godot.TreeItem.TreeItem) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Child_Count_Bind, "TreeItem", "get_child_count", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Child_Count;

   Get_Children_Bind : Runtime.Method_Cache;

   function Get_Children (Self : Godot.TreeItem.TreeItem) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Children_Bind, "TreeItem", "get_children", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Children;

   Get_Index_Bind : Runtime.Method_Cache;

   function Get_Index (Self : Godot.TreeItem.TreeItem) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Index_Bind, "TreeItem", "get_index", 2455072627, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Index;

   Move_Before_Bind : Runtime.Method_Cache;

   procedure Move_Before (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class) is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
   begin
      Runtime.Call (Move_Before_Bind, "TreeItem", "move_before", 1819951137, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address], System.Null_Address);
   end Move_Before;

   Move_After_Bind : Runtime.Method_Cache;

   procedure Move_After (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class) is
      Item_Argument : aliased constant System.Address := Godot.Handle (Item);
   begin
      Runtime.Call (Move_After_Bind, "TreeItem", "move_after", 1819951137, Runtime.Not_Null (Godot.Handle (Self)),
         [Item_Argument'Address], System.Null_Address);
   end Move_After;

   Call_Recursive_Bind : Runtime.Method_Cache;

   procedure Call_Recursive
     (Self      : Godot.TreeItem.TreeItem;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS) is
      Variants : constant Godot.Variant_Array := Godot.Variant_Array'[Godot.To_Variant (Method)] & Arguments;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call_Vararg (Call_Recursive_Bind, "TreeItem", "call_recursive", 2866548813,
         Runtime.Not_Null (Godot.Handle (Self)), Godot.Addresses (Variants), Result.Value.Native'Address);
   end Call_Recursive;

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
         Class := Registry.New_Class (Name, "TreeItem", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TreeItem", Godot.TreeItem.TreeItem'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.TreeItem;
