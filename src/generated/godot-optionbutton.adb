--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.PopupMenu;
with Godot.Runtime;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.BaseButton;
with Godot.Virtuals.CanvasItem;
with Godot.Virtuals.Control;
with Godot.Virtuals.Node;

package body Godot.OptionButton is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OptionButton.OptionButton do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OptionButton'Class is
   begin
      return OptionButton'Class (Runtime.Construct_Object ("OptionButton", OptionButton'Tag));
   end Create;

   Add_Item_Bind : Runtime.Method_Cache;

   procedure Add_Item
     (Self  : Godot.OptionButton.OptionButton;
      Label : Godot.GString;
      Id    : Integer := -1) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Item_Bind, "OptionButton", "add_item", 2697778442, Runtime.Not_Null (Godot.Handle (Self)),
         [Label.Value.Native'Address, Id_Argument'Address], System.Null_Address);
   end Add_Item;

   Add_Icon_Item_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Item
     (Self    : Godot.OptionButton.OptionButton;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Icon_Item_Bind, "OptionButton", "add_icon_item", 3781678508,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Label.Value.Native'Address,
         Id_Argument'Address], System.Null_Address);
   end Add_Icon_Item;

   Set_Item_Text_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Text : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Text_Bind, "OptionButton", "set_item_text", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Text.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Text;

   Set_Item_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Texture : Godot.Texture2D.Texture2D'Class) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
   begin
      Runtime.Call (Set_Item_Icon_Bind, "OptionButton", "set_item_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Texture_Argument'Address], System.Null_Address);
   end Set_Item_Icon;

   Set_Item_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Disabled
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Disabled : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Item_Disabled_Bind, "OptionButton", "set_item_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Set_Item_Disabled;

   Set_Item_Id_Bind : Runtime.Method_Cache;

   procedure Set_Item_Id
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Id   : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Item_Id_Bind, "OptionButton", "set_item_id", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Set_Item_Id;

   Set_Item_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Item_Metadata
     (Self     : Godot.OptionButton.OptionButton;
      Idx      : Integer;
      Metadata : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Metadata_Bind, "OptionButton", "set_item_metadata", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Metadata.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Metadata;

   Set_Item_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tooltip
     (Self    : Godot.OptionButton.OptionButton;
      Idx     : Integer;
      Tooltip : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Tooltip_Bind, "OptionButton", "set_item_tooltip", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Tooltip;

   Set_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Item_Auto_Translate_Mode_Bind, "OptionButton", "set_item_auto_translate_mode", 287402019,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Item_Auto_Translate_Mode;

   Set_Search_Bar_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Search_Bar_Enabled_Bind, "OptionButton", "set_search_bar_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Enabled;

   Set_Search_Bar_Min_Item_Count_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Search_Bar_Min_Item_Count_Bind, "OptionButton", "set_search_bar_min_item_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Min_Item_Count;

   Get_Search_Bar_Min_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Search_Bar_Min_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Search_Bar_Min_Item_Count_Bind, "OptionButton", "get_search_bar_min_item_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Search_Bar_Min_Item_Count;

   Set_Search_Bar_Fuzzy_Search_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Search_Bar_Fuzzy_Search_Enabled_Bind, "OptionButton", "set_search_bar_fuzzy_search_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Fuzzy_Search_Enabled;

   Is_Search_Bar_Fuzzy_Search_Enabled_Bind : Runtime.Method_Cache;

   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Search_Bar_Fuzzy_Search_Enabled_Bind, "OptionButton", "is_search_bar_fuzzy_search_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Search_Bar_Fuzzy_Search_Enabled;

   Set_Search_Bar_Fuzzy_Search_Max_Misses_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton; Max_Misses : Integer) is
      Max_Misses_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Misses);
   begin
      Runtime.Call (Set_Search_Bar_Fuzzy_Search_Max_Misses_Bind, "OptionButton",
         "set_search_bar_fuzzy_search_max_misses", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Misses_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Fuzzy_Search_Max_Misses;

   Get_Search_Bar_Fuzzy_Search_Max_Misses_Bind : Runtime.Method_Cache;

   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.OptionButton.OptionButton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Search_Bar_Fuzzy_Search_Max_Misses_Bind, "OptionButton",
         "get_search_bar_fuzzy_search_max_misses", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Search_Bar_Fuzzy_Search_Max_Misses;

   Get_Item_Text_Bind : Runtime.Method_Cache;

   function Get_Item_Text (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Text_Bind, "OptionButton", "get_item_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Text;

   Get_Item_Icon_Bind : Runtime.Method_Cache;

   function Get_Item_Icon
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Texture2D.Texture2D'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Icon_Bind, "OptionButton", "get_item_icon", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Item_Icon;

   Get_Item_Id_Bind : Runtime.Method_Cache;

   function Get_Item_Id (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Id_Bind, "OptionButton", "get_item_id", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Id;

   Get_Item_Index_Bind : Runtime.Method_Cache;

   function Get_Item_Index (Self : Godot.OptionButton.OptionButton; Id : Integer) return Integer is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Index_Bind, "OptionButton", "get_item_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Index;

   Get_Item_Metadata_Bind : Runtime.Method_Cache;

   function Get_Item_Metadata (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Item_Metadata_Bind, "OptionButton", "get_item_metadata", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Metadata;

   Get_Item_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Item_Tooltip (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Tooltip_Bind, "OptionButton", "get_item_tooltip", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Tooltip;

   Get_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Item_Auto_Translate_Mode
     (Self : Godot.OptionButton.OptionButton;
      Idx  : Integer) return Godot.Node.AutoTranslateMode is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Auto_Translate_Mode_Bind, "OptionButton", "get_item_auto_translate_mode", 906302372,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Item_Auto_Translate_Mode;

   Is_Item_Disabled_Bind : Runtime.Method_Cache;

   function Is_Item_Disabled (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Disabled_Bind, "OptionButton", "is_item_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Disabled;

   Is_Item_Separator_Bind : Runtime.Method_Cache;

   function Is_Item_Separator (Self : Godot.OptionButton.OptionButton; Idx : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Separator_Bind, "OptionButton", "is_item_separator", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Separator;

   Is_Search_Bar_Enabled_Bind : Runtime.Method_Cache;

   function Is_Search_Bar_Enabled (Self : Godot.OptionButton.OptionButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Search_Bar_Enabled_Bind, "OptionButton", "is_search_bar_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Search_Bar_Enabled;

   Add_Separator_Bind : Runtime.Method_Cache;

   procedure Add_Separator (Self : Godot.OptionButton.OptionButton; Text : Godot.GString := "") is
   begin
      Runtime.Call (Add_Separator_Bind, "OptionButton", "add_separator", 3005725572,
         Runtime.Not_Null (Godot.Handle (Self)), [Text.Value.Native'Address], System.Null_Address);
   end Add_Separator;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.OptionButton.OptionButton) is
   begin
      Runtime.Call (Clear_Bind, "OptionButton", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Select_Value_Bind : Runtime.Method_Cache;

   procedure Select_Value (Self : Godot.OptionButton.OptionButton; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Select_Value_Bind, "OptionButton", "select", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Idx_Argument'Address], System.Null_Address);
   end Select_Value;

   Get_Selected_Bind : Runtime.Method_Cache;

   function Get_Selected (Self : Godot.OptionButton.OptionButton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selected_Bind, "OptionButton", "get_selected", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selected;

   Get_Selected_Id_Bind : Runtime.Method_Cache;

   function Get_Selected_Id (Self : Godot.OptionButton.OptionButton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selected_Id_Bind, "OptionButton", "get_selected_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Selected_Id;

   Get_Selected_Metadata_Bind : Runtime.Method_Cache;

   function Get_Selected_Metadata (Self : Godot.OptionButton.OptionButton) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Selected_Metadata_Bind, "OptionButton", "get_selected_metadata", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Metadata;

   Remove_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Item (Self : Godot.OptionButton.OptionButton; Idx : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Item_Bind, "OptionButton", "remove_item", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], System.Null_Address);
   end Remove_Item;

   Get_Popup_Bind : Runtime.Method_Cache;

   function Get_Popup (Self : Godot.OptionButton.OptionButton) return Godot.PopupMenu.PopupMenu'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Popup_Bind, "OptionButton", "get_popup", 229722558, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Popup;

   Show_Popup_Bind : Runtime.Method_Cache;

   procedure Show_Popup (Self : Godot.OptionButton.OptionButton) is
   begin
      Runtime.Call (Show_Popup_Bind, "OptionButton", "show_popup", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show_Popup;

   Set_Item_Count_Bind : Runtime.Method_Cache;

   procedure Set_Item_Count (Self : Godot.OptionButton.OptionButton; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Item_Count_Bind, "OptionButton", "set_item_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Item_Count;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.OptionButton.OptionButton) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "OptionButton", "get_item_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Has_Selectable_Items_Bind : Runtime.Method_Cache;

   function Has_Selectable_Items (Self : Godot.OptionButton.OptionButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Selectable_Items_Bind, "OptionButton", "has_selectable_items", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Selectable_Items;

   Get_Selectable_Item_Bind : Runtime.Method_Cache;

   function Get_Selectable_Item (Self : Godot.OptionButton.OptionButton; From_Last : Boolean := False) return Integer is
      From_Last_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (From_Last);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Selectable_Item_Bind, "OptionButton", "get_selectable_item", 894402480,
         Runtime.Not_Null (Godot.Handle (Self)), [From_Last_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Selectable_Item;

   Set_Fit_To_Longest_Item_Bind : Runtime.Method_Cache;

   procedure Set_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton; Fit : Boolean) is
      Fit_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Fit);
   begin
      Runtime.Call (Set_Fit_To_Longest_Item_Bind, "OptionButton", "set_fit_to_longest_item", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Fit_Argument'Address], System.Null_Address);
   end Set_Fit_To_Longest_Item;

   Is_Fit_To_Longest_Item_Bind : Runtime.Method_Cache;

   function Is_Fit_To_Longest_Item (Self : Godot.OptionButton.OptionButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Fit_To_Longest_Item_Bind, "OptionButton", "is_fit_to_longest_item", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Fit_To_Longest_Item;

   Set_Allow_Reselect_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Reselect (Self : Godot.OptionButton.OptionButton; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Reselect_Bind, "OptionButton", "set_allow_reselect", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Reselect;

   Get_Allow_Reselect_Bind : Runtime.Method_Cache;

   function Get_Allow_Reselect (Self : Godot.OptionButton.OptionButton) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Reselect_Bind, "OptionButton", "get_allow_reselect", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Reselect;

   Set_Disable_Shortcuts_Bind : Runtime.Method_Cache;

   procedure Set_Disable_Shortcuts (Self : Godot.OptionButton.OptionButton; Disabled : Boolean) is
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Disable_Shortcuts_Bind, "OptionButton", "set_disable_shortcuts", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Disabled_Argument'Address], System.Null_Address);
   end Set_Disable_Shortcuts;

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
      Pressed_Callback :
        access procedure
          (Self : in out Extended) := Pressed;
      procedure Pressed_Thunk
        is new Godot.Virtuals.BaseButton.Pressed
          (Extended, Pressed_Callback);
      Toggled_Callback :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean) := Toggled;
      procedure Toggled_Thunk
        is new Godot.Virtuals.BaseButton.Toggled
          (Extended, Toggled_Callback);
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
         Class := Registry.New_Class (Name, "OptionButton", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Pressed /= null then
            Registry.Add_Virtual (Class, "_pressed", Pressed_Thunk'Unrestricted_Access);
         end if;
         if Toggled /= null then
            Registry.Add_Virtual (Class, "_toggled", Toggled_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("OptionButton", Godot.OptionButton.OptionButton'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.OptionButton;
