--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.HScrollBar;
with Godot.InputEvent;
with Godot.Runtime;
with Godot.TextServer;
with Godot.Texture2D;
with Godot.VScrollBar;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.ItemList is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ItemList.ItemList do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ItemList'Class is
   begin
      return ItemList'Class (Runtime.Construct_Object ("ItemList", ItemList'Tag));
   end Create;

   Add_Item_Bind : Runtime.Method_Cache;

   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Selectable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selectable);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Item_Bind, "ItemList", "add_item", 359861678, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Icon_Argument'Address, Selectable_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Item;

   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Selectable : Boolean := True) return Integer is
      Icon_Argument : aliased constant System.Address := System.Null_Address;
      Selectable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selectable);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Item_Bind, "ItemList", "add_item", 359861678, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Icon_Argument'Address, Selectable_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Item;

   Add_Icon_Item_Bind : Runtime.Method_Cache;

   function Add_Icon_Item
     (Self       : Godot.ItemList.ItemList;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Selectable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selectable);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Icon_Item_Bind, "ItemList", "add_icon_item", 4256579627,
         Runtime.Not_Null (Godot.Handle (Self)), [Icon_Argument'Address, Selectable_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Icon_Item;

   Set_Item_Text_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Text : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Text_Bind, "ItemList", "set_item_text", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Text.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Text;

   Get_Item_Text_Bind : Runtime.Method_Cache;

   function Get_Item_Text (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Text_Bind, "ItemList", "get_item_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Text;

   Set_Item_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Icon : Godot.Texture2D.Texture2D'Class) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Item_Icon_Bind, "ItemList", "set_item_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Set_Item_Icon;

   Get_Item_Icon_Bind : Runtime.Method_Cache;

   function Get_Item_Icon (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Texture2D.Texture2D'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Icon_Bind, "ItemList", "get_item_icon", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Item_Icon;

   Set_Item_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text_Direction
     (Self      : Godot.ItemList.ItemList;
      Idx       : Integer;
      Direction : Godot.Control.TextDirection) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Item_Text_Direction_Bind, "ItemList", "set_item_text_direction", 1707680378,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Set_Item_Text_Direction;

   Get_Item_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Item_Text_Direction
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Control.TextDirection is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Text_Direction_Bind, "ItemList", "get_item_text_direction", 4235602388,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Item_Text_Direction;

   Set_Item_Language_Bind : Runtime.Method_Cache;

   procedure Set_Item_Language
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Language : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Language_Bind, "ItemList", "set_item_language", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Language.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Language;

   Get_Item_Language_Bind : Runtime.Method_Cache;

   function Get_Item_Language (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Language_Bind, "ItemList", "get_item_language", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Language;

   Set_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Item_Auto_Translate_Mode_Bind, "ItemList", "set_item_auto_translate_mode", 287402019,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Item_Auto_Translate_Mode;

   Get_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Node.AutoTranslateMode is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Auto_Translate_Mode_Bind, "ItemList", "get_item_auto_translate_mode", 906302372,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Item_Auto_Translate_Mode;

   Set_Item_Icon_Transposed_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon_Transposed
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Transposed : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Transposed_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Transposed);
   begin
      Runtime.Call (Set_Item_Icon_Transposed_Bind, "ItemList", "set_item_icon_transposed", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Transposed_Argument'Address],
         System.Null_Address);
   end Set_Item_Icon_Transposed;

   Is_Item_Icon_Transposed_Bind : Runtime.Method_Cache;

   function Is_Item_Icon_Transposed (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Icon_Transposed_Bind, "ItemList", "is_item_icon_transposed", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Icon_Transposed;

   Set_Item_Icon_Region_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon_Region
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Rect : Godot.Rect2) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Set_Item_Icon_Region_Bind, "ItemList", "set_item_icon_region", 1356297692,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Set_Item_Icon_Region;

   Get_Item_Icon_Region_Bind : Runtime.Method_Cache;

   function Get_Item_Icon_Region (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Rect2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Item_Icon_Region_Bind, "ItemList", "get_item_icon_region", 3327874267,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Icon_Region;

   Set_Item_Icon_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon_Modulate
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Modulate : Godot.Color) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Item_Icon_Modulate_Bind, "ItemList", "set_item_icon_modulate", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Modulate_Argument'Address],
         System.Null_Address);
   end Set_Item_Icon_Modulate;

   Get_Item_Icon_Modulate_Bind : Runtime.Method_Cache;

   function Get_Item_Icon_Modulate (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Item_Icon_Modulate_Bind, "ItemList", "get_item_icon_modulate", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Icon_Modulate;

   Set_Item_Selectable_Bind : Runtime.Method_Cache;

   procedure Set_Item_Selectable
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Selectable : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Selectable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selectable);
   begin
      Runtime.Call (Set_Item_Selectable_Bind, "ItemList", "set_item_selectable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Selectable_Argument'Address],
         System.Null_Address);
   end Set_Item_Selectable;

   Is_Item_Selectable_Bind : Runtime.Method_Cache;

   function Is_Item_Selectable (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Selectable_Bind, "ItemList", "is_item_selectable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Selectable;

   Set_Item_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Disabled
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Disabled : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Item_Disabled_Bind, "ItemList", "set_item_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Set_Item_Disabled;

   Is_Item_Disabled_Bind : Runtime.Method_Cache;

   function Is_Item_Disabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Disabled_Bind, "ItemList", "is_item_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Disabled;

   Set_Item_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Item_Metadata
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Metadata : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Metadata_Bind, "ItemList", "set_item_metadata", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Metadata.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Metadata;

   Get_Item_Metadata_Bind : Runtime.Method_Cache;

   function Get_Item_Metadata (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Item_Metadata_Bind, "ItemList", "get_item_metadata", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Metadata;

   Set_Item_Custom_Bg_Color_Bind : Runtime.Method_Cache;

   procedure Set_Item_Custom_Bg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Bg_Color : Godot.Color) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Custom_Bg_Color_Argument : aliased constant Godot.Color := Custom_Bg_Color;
   begin
      Runtime.Call (Set_Item_Custom_Bg_Color_Bind, "ItemList", "set_item_custom_bg_color", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Custom_Bg_Color_Argument'Address],
         System.Null_Address);
   end Set_Item_Custom_Bg_Color;

   Get_Item_Custom_Bg_Color_Bind : Runtime.Method_Cache;

   function Get_Item_Custom_Bg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Item_Custom_Bg_Color_Bind, "ItemList", "get_item_custom_bg_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Custom_Bg_Color;

   Set_Item_Custom_Fg_Color_Bind : Runtime.Method_Cache;

   procedure Set_Item_Custom_Fg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Fg_Color : Godot.Color) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Custom_Fg_Color_Argument : aliased constant Godot.Color := Custom_Fg_Color;
   begin
      Runtime.Call (Set_Item_Custom_Fg_Color_Bind, "ItemList", "set_item_custom_fg_color", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Custom_Fg_Color_Argument'Address],
         System.Null_Address);
   end Set_Item_Custom_Fg_Color;

   Get_Item_Custom_Fg_Color_Bind : Runtime.Method_Cache;

   function Get_Item_Custom_Fg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Item_Custom_Fg_Color_Bind, "ItemList", "get_item_custom_fg_color", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Custom_Fg_Color;

   Get_Item_Rect_Bind : Runtime.Method_Cache;

   function Get_Item_Rect
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Expand : Boolean := True) return Godot.Rect2 is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Expand_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expand);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Get_Item_Rect_Bind, "ItemList", "get_item_rect", 159227807,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Expand_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Rect;

   Set_Item_Tooltip_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tooltip_Enabled
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Enable : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Item_Tooltip_Enabled_Bind, "ItemList", "set_item_tooltip_enabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Item_Tooltip_Enabled;

   Is_Item_Tooltip_Enabled_Bind : Runtime.Method_Cache;

   function Is_Item_Tooltip_Enabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Tooltip_Enabled_Bind, "ItemList", "is_item_tooltip_enabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Tooltip_Enabled;

   Set_Item_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tooltip
     (Self    : Godot.ItemList.ItemList;
      Idx     : Integer;
      Tooltip : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Tooltip_Bind, "ItemList", "set_item_tooltip", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Tooltip;

   Get_Item_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Item_Tooltip (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Tooltip_Bind, "ItemList", "get_item_tooltip", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Tooltip;

   Select_Value_Bind : Runtime.Method_Cache;

   procedure Select_Value
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Single : Boolean := True) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Single_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Single);
   begin
      Runtime.Call (Select_Value_Bind, "ItemList", "select", 972357352, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address, Single_Argument'Address], System.Null_Address);
   end Select_Value;

   Deselect_Bind : Runtime.Method_Cache;

   procedure Deselect (Self : Godot.ItemList.ItemList; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Deselect_Bind, "ItemList", "deselect", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], System.Null_Address);
   end Deselect;

   Deselect_All_Bind : Runtime.Method_Cache;

   procedure Deselect_All (Self : Godot.ItemList.ItemList) is
   begin
      Runtime.Call (Deselect_All_Bind, "ItemList", "deselect_all", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Deselect_All;

   Is_Selected_Bind : Runtime.Method_Cache;

   function Is_Selected (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Selected_Bind, "ItemList", "is_selected", 1116898809, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Selected;

   Get_Selected_Items_Bind : Runtime.Method_Cache;

   function Get_Selected_Items (Self : Godot.ItemList.ItemList) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Selected_Items_Bind, "ItemList", "get_selected_items", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Items;

   Move_Item_Bind : Runtime.Method_Cache;

   procedure Move_Item
     (Self     : Godot.ItemList.ItemList;
      From_Idx : Integer;
      To_Idx   : Integer) is
      From_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (From_Idx);
      To_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (To_Idx);
   begin
      Runtime.Call (Move_Item_Bind, "ItemList", "move_item", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Idx_Argument'Address, To_Idx_Argument'Address], System.Null_Address);
   end Move_Item;

   Set_Item_Count_Bind : Runtime.Method_Cache;

   procedure Set_Item_Count (Self : Godot.ItemList.ItemList; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Item_Count_Bind, "ItemList", "set_item_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Item_Count;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.ItemList.ItemList) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "ItemList", "get_item_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Remove_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Item (Self : Godot.ItemList.ItemList; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Item_Bind, "ItemList", "remove_item", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], System.Null_Address);
   end Remove_Item;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.ItemList.ItemList) is
   begin
      Runtime.Call (Clear_Bind, "ItemList", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Sort_Items_By_Text_Bind : Runtime.Method_Cache;

   procedure Sort_Items_By_Text (Self : Godot.ItemList.ItemList) is
   begin
      Runtime.Call (Sort_Items_By_Text_Bind, "ItemList", "sort_items_by_text", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Sort_Items_By_Text;

   Set_Fixed_Column_Width_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Column_Width (Self : Godot.ItemList.ItemList; Width : Integer) is
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Fixed_Column_Width_Bind, "ItemList", "set_fixed_column_width", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Width_Argument'Address], System.Null_Address);
   end Set_Fixed_Column_Width;

   Get_Fixed_Column_Width_Bind : Runtime.Method_Cache;

   function Get_Fixed_Column_Width (Self : Godot.ItemList.ItemList) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Fixed_Column_Width_Bind, "ItemList", "get_fixed_column_width", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Fixed_Column_Width;

   Set_Same_Column_Width_Bind : Runtime.Method_Cache;

   procedure Set_Same_Column_Width (Self : Godot.ItemList.ItemList; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Same_Column_Width_Bind, "ItemList", "set_same_column_width", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Same_Column_Width;

   Is_Same_Column_Width_Bind : Runtime.Method_Cache;

   function Is_Same_Column_Width (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Same_Column_Width_Bind, "ItemList", "is_same_column_width", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Same_Column_Width;

   Set_Max_Text_Lines_Bind : Runtime.Method_Cache;

   procedure Set_Max_Text_Lines (Self : Godot.ItemList.ItemList; Lines : Integer) is
      Lines_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Lines);
   begin
      Runtime.Call (Set_Max_Text_Lines_Bind, "ItemList", "set_max_text_lines", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Lines_Argument'Address], System.Null_Address);
   end Set_Max_Text_Lines;

   Get_Max_Text_Lines_Bind : Runtime.Method_Cache;

   function Get_Max_Text_Lines (Self : Godot.ItemList.ItemList) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Text_Lines_Bind, "ItemList", "get_max_text_lines", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Text_Lines;

   Set_Max_Columns_Bind : Runtime.Method_Cache;

   procedure Set_Max_Columns (Self : Godot.ItemList.ItemList; Amount : Integer) is
      Amount_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Amount);
   begin
      Runtime.Call (Set_Max_Columns_Bind, "ItemList", "set_max_columns", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Amount_Argument'Address], System.Null_Address);
   end Set_Max_Columns;

   Get_Max_Columns_Bind : Runtime.Method_Cache;

   function Get_Max_Columns (Self : Godot.ItemList.ItemList) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Columns_Bind, "ItemList", "get_max_columns", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Columns;

   Set_Select_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Select_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.SelectMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.ItemList.SelectMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Select_Mode_Bind, "ItemList", "set_select_mode", 928267388,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Select_Mode;

   Get_Select_Mode_Bind : Runtime.Method_Cache;

   function Get_Select_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.SelectMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Select_Mode_Bind, "ItemList", "get_select_mode", 1191945842,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ItemList.SelectMode'Enum_Val (Result);
   end Get_Select_Mode;

   Set_Icon_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.IconMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.ItemList.IconMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Icon_Mode_Bind, "ItemList", "set_icon_mode", 2025053633,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Icon_Mode;

   Get_Icon_Mode_Bind : Runtime.Method_Cache;

   function Get_Icon_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.IconMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Icon_Mode_Bind, "ItemList", "get_icon_mode", 3353929232,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ItemList.IconMode'Enum_Val (Result);
   end Get_Icon_Mode;

   Set_Fixed_Icon_Size_Bind : Runtime.Method_Cache;

   procedure Set_Fixed_Icon_Size (Self : Godot.ItemList.ItemList; Size : Godot.Vector2i) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
   begin
      Runtime.Call (Set_Fixed_Icon_Size_Bind, "ItemList", "set_fixed_icon_size", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Fixed_Icon_Size;

   Get_Fixed_Icon_Size_Bind : Runtime.Method_Cache;

   function Get_Fixed_Icon_Size (Self : Godot.ItemList.ItemList) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Get_Fixed_Icon_Size_Bind, "ItemList", "get_fixed_icon_size", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Fixed_Icon_Size;

   Set_Icon_Scale_Bind : Runtime.Method_Cache;

   procedure Set_Icon_Scale (Self : Godot.ItemList.ItemList; Scale : Float) is
      Scale_Argument : aliased constant Long_Float := Long_Float (Scale);
   begin
      Runtime.Call (Set_Icon_Scale_Bind, "ItemList", "set_icon_scale", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Scale_Argument'Address], System.Null_Address);
   end Set_Icon_Scale;

   Get_Icon_Scale_Bind : Runtime.Method_Cache;

   function Get_Icon_Scale (Self : Godot.ItemList.ItemList) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Icon_Scale_Bind, "ItemList", "get_icon_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Icon_Scale;

   Set_Allow_Rmb_Select_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Rmb_Select (Self : Godot.ItemList.ItemList; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Rmb_Select_Bind, "ItemList", "set_allow_rmb_select", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Rmb_Select;

   Get_Allow_Rmb_Select_Bind : Runtime.Method_Cache;

   function Get_Allow_Rmb_Select (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Rmb_Select_Bind, "ItemList", "get_allow_rmb_select", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Rmb_Select;

   Set_Allow_Reselect_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Reselect (Self : Godot.ItemList.ItemList; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Reselect_Bind, "ItemList", "set_allow_reselect", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Reselect;

   Get_Allow_Reselect_Bind : Runtime.Method_Cache;

   function Get_Allow_Reselect (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Reselect_Bind, "ItemList", "get_allow_reselect", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Reselect;

   Set_Allow_Search_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Search (Self : Godot.ItemList.ItemList; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Search_Bind, "ItemList", "set_allow_search", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Search;

   Get_Allow_Search_Bind : Runtime.Method_Cache;

   function Get_Allow_Search (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Search_Bind, "ItemList", "get_allow_search", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Search;

   Set_Auto_Width_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Width (Self : Godot.ItemList.ItemList; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Width_Bind, "ItemList", "set_auto_width", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Width;

   Has_Auto_Width_Bind : Runtime.Method_Cache;

   function Has_Auto_Width (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Auto_Width_Bind, "ItemList", "has_auto_width", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Auto_Width;

   Set_Auto_Height_Bind : Runtime.Method_Cache;

   procedure Set_Auto_Height (Self : Godot.ItemList.ItemList; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Auto_Height_Bind, "ItemList", "set_auto_height", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Auto_Height;

   Has_Auto_Height_Bind : Runtime.Method_Cache;

   function Has_Auto_Height (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Auto_Height_Bind, "ItemList", "has_auto_height", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Auto_Height;

   Is_Anything_Selected_Bind : Runtime.Method_Cache;

   function Is_Anything_Selected (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Anything_Selected_Bind, "ItemList", "is_anything_selected", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Anything_Selected;

   Get_Item_At_Position_Bind : Runtime.Method_Cache;

   function Get_Item_At_Position
     (Self     : Godot.ItemList.ItemList;
      Position : Godot.Vector2;
      Exact    : Boolean := False) return Integer is
      Position_Argument : aliased constant Godot.Vector2 := Position;
      Exact_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_At_Position_Bind, "ItemList", "get_item_at_position", 2300324924,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Exact_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_At_Position;

   Ensure_Current_Is_Visible_Bind : Runtime.Method_Cache;

   procedure Ensure_Current_Is_Visible (Self : Godot.ItemList.ItemList) is
   begin
      Runtime.Call (Ensure_Current_Is_Visible_Bind, "ItemList", "ensure_current_is_visible", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Ensure_Current_Is_Visible;

   Center_On_Current_Bind : Runtime.Method_Cache;

   procedure Center_On_Current
     (Self                : Godot.ItemList.ItemList;
      Center_Verically    : Boolean := True;
      Center_Horizontally : Boolean := True) is
      Center_Verically_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Center_Verically);
      Center_Horizontally_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Center_Horizontally);
   begin
      Runtime.Call (Center_On_Current_Bind, "ItemList", "center_on_current", 3058350285,
         Runtime.Not_Null (Godot.Handle (Self)), [Center_Verically_Argument'Address,
         Center_Horizontally_Argument'Address], System.Null_Address);
   end Center_On_Current;

   Get_V_Scroll_Bar_Bind : Runtime.Method_Cache;

   function Get_V_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.VScrollBar.VScrollBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_V_Scroll_Bar_Bind, "ItemList", "get_v_scroll_bar", 2630340773,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.VScrollBar.VScrollBar'Class (Runtime.Wrap (Result, Godot.VScrollBar.VScrollBar'Tag, Owned => False));
   end Get_V_Scroll_Bar;

   Get_H_Scroll_Bar_Bind : Runtime.Method_Cache;

   function Get_H_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.HScrollBar.HScrollBar'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_H_Scroll_Bar_Bind, "ItemList", "get_h_scroll_bar", 4004517983,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.HScrollBar.HScrollBar'Class (Runtime.Wrap (Result, Godot.HScrollBar.HScrollBar'Tag, Owned => False));
   end Get_H_Scroll_Bar;

   Set_Scroll_Hint_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList; Scroll_Hint_Mode : Godot.ItemList.ScrollHintMode) is
      Scroll_Hint_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ItemList.ScrollHintMode'Enum_Rep (Scroll_Hint_Mode);
   begin
      Runtime.Call (Set_Scroll_Hint_Mode_Bind, "ItemList", "set_scroll_hint_mode", 2917787337,
         Runtime.Not_Null (Godot.Handle (Self)), [Scroll_Hint_Mode_Argument'Address], System.Null_Address);
   end Set_Scroll_Hint_Mode;

   Get_Scroll_Hint_Mode_Bind : Runtime.Method_Cache;

   function Get_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.ScrollHintMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Scroll_Hint_Mode_Bind, "ItemList", "get_scroll_hint_mode", 2522227939,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ItemList.ScrollHintMode'Enum_Val (Result);
   end Get_Scroll_Hint_Mode;

   Set_Tile_Scroll_Hint_Bind : Runtime.Method_Cache;

   procedure Set_Tile_Scroll_Hint (Self : Godot.ItemList.ItemList; Tile_Scroll_Hint : Boolean) is
      Tile_Scroll_Hint_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Tile_Scroll_Hint);
   begin
      Runtime.Call (Set_Tile_Scroll_Hint_Bind, "ItemList", "set_tile_scroll_hint", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Tile_Scroll_Hint_Argument'Address], System.Null_Address);
   end Set_Tile_Scroll_Hint;

   Is_Scroll_Hint_Tiled_Bind : Runtime.Method_Cache;

   function Is_Scroll_Hint_Tiled (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Scroll_Hint_Tiled_Bind, "ItemList", "is_scroll_hint_tiled", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Scroll_Hint_Tiled;

   Set_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.ItemList.ItemList;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior) is
      Overrun_Behavior_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.TextServer.OverrunBehavior'Enum_Rep (Overrun_Behavior);
   begin
      Runtime.Call (Set_Text_Overrun_Behavior_Bind, "ItemList", "set_text_overrun_behavior", 1008890932,
         Runtime.Not_Null (Godot.Handle (Self)), [Overrun_Behavior_Argument'Address], System.Null_Address);
   end Set_Text_Overrun_Behavior;

   Get_Text_Overrun_Behavior_Bind : Runtime.Method_Cache;

   function Get_Text_Overrun_Behavior (Self : Godot.ItemList.ItemList) return Godot.TextServer.OverrunBehavior is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Text_Overrun_Behavior_Bind, "ItemList", "get_text_overrun_behavior", 3779142101,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.OverrunBehavior'Enum_Val (Result);
   end Get_Text_Overrun_Behavior;

   Set_Wraparound_Items_Bind : Runtime.Method_Cache;

   procedure Set_Wraparound_Items (Self : Godot.ItemList.ItemList; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Wraparound_Items_Bind, "ItemList", "set_wraparound_items", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Wraparound_Items;

   Has_Wraparound_Items_Bind : Runtime.Method_Cache;

   function Has_Wraparound_Items (Self : Godot.ItemList.ItemList) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Wraparound_Items_Bind, "ItemList", "has_wraparound_items", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Wraparound_Items;

   Force_Update_List_Size_Bind : Runtime.Method_Cache;

   procedure Force_Update_List_Size (Self : Godot.ItemList.ItemList) is
   begin
      Runtime.Call (Force_Update_List_Size_Bind, "ItemList", "force_update_list_size", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Update_List_Size;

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
         Class := Registry.New_Class (Name, "ItemList", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ItemList", Godot.ItemList.ItemList'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.ItemList;
