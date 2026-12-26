--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Control;
with Godot.InputEvent;
with Godot.NativeMenu;
with Godot.Runtime;
with Godot.Shortcut;
with Godot.Texture2D;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Node;
with Godot.Virtuals.Window;

package body Godot.PopupMenu is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PopupMenu.PopupMenu do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PopupMenu'Class is
   begin
      return PopupMenu'Class (Runtime.Construct_Object ("PopupMenu", PopupMenu'Tag));
   end Create;

   Activate_Item_By_Event_Bind : Runtime.Method_Cache;

   function Activate_Item_By_Event
     (Self            : Godot.PopupMenu.PopupMenu;
      Event           : Godot.InputEvent.InputEvent'Class;
      For_Global_Only : Boolean := False) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      For_Global_Only_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (For_Global_Only);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Activate_Item_By_Event_Bind, "PopupMenu", "activate_item_by_event", 3716412023,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address, For_Global_Only_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Activate_Item_By_Event;

   Set_Prefer_Native_Menu_Bind : Runtime.Method_Cache;

   procedure Set_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Prefer_Native_Menu_Bind, "PopupMenu", "set_prefer_native_menu", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Prefer_Native_Menu;

   Is_Prefer_Native_Menu_Bind : Runtime.Method_Cache;

   function Is_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Prefer_Native_Menu_Bind, "PopupMenu", "is_prefer_native_menu", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Prefer_Native_Menu;

   Is_Native_Menu_Bind : Runtime.Method_Cache;

   function Is_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Native_Menu_Bind, "PopupMenu", "is_native_menu", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Native_Menu;

   Add_Item_Bind : Runtime.Method_Cache;

   procedure Add_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Item_Bind, "PopupMenu", "add_item", 3674230041, Runtime.Not_Null (Godot.Handle (Self)),
         [Label.Value.Native'Address, Id_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Add_Item;

   Add_Icon_Item_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Icon_Item_Bind, "PopupMenu", "add_icon_item", 1086190128,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Label.Value.Native'Address,
         Id_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Add_Icon_Item;

   Add_Check_Item_Bind : Runtime.Method_Cache;

   procedure Add_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Check_Item_Bind, "PopupMenu", "add_check_item", 3674230041,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Id_Argument'Address,
         Accel_Argument'Address], System.Null_Address);
   end Add_Check_Item;

   Add_Icon_Check_Item_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Icon_Check_Item_Bind, "PopupMenu", "add_icon_check_item", 1086190128,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Label.Value.Native'Address,
         Id_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Add_Icon_Check_Item;

   Add_Radio_Check_Item_Bind : Runtime.Method_Cache;

   procedure Add_Radio_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Radio_Check_Item_Bind, "PopupMenu", "add_radio_check_item", 3674230041,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Id_Argument'Address,
         Accel_Argument'Address], System.Null_Address);
   end Add_Radio_Check_Item;

   Add_Icon_Radio_Check_Item_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Radio_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Icon_Radio_Check_Item_Bind, "PopupMenu", "add_icon_radio_check_item", 1086190128,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Label.Value.Native'Address,
         Id_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Add_Icon_Radio_Check_Item;

   Add_Multistate_Item_Bind : Runtime.Method_Cache;

   procedure Add_Multistate_Item
     (Self          : Godot.PopupMenu.PopupMenu;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer := 0;
      Id            : Integer := -1;
      Accel         : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE) is
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
      Default_State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Default_State);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Add_Multistate_Item_Bind, "PopupMenu", "add_multistate_item", 150780458,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Max_States_Argument'Address,
         Default_State_Argument'Address, Id_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Add_Multistate_Item;

   Add_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
      Allow_Echo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Echo);
   begin
      Runtime.Call (Add_Shortcut_Bind, "PopupMenu", "add_shortcut", 3451850107,
         Runtime.Not_Null (Godot.Handle (Self)), [Shortcut_Value_Argument'Address, Id_Argument'Address,
         Global_Argument'Address, Allow_Echo_Argument'Address], System.Null_Address);
   end Add_Shortcut;

   Add_Icon_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
      Allow_Echo_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Echo);
   begin
      Runtime.Call (Add_Icon_Shortcut_Bind, "PopupMenu", "add_icon_shortcut", 2997871092,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Shortcut_Value_Argument'Address,
         Id_Argument'Address, Global_Argument'Address, Allow_Echo_Argument'Address], System.Null_Address);
   end Add_Icon_Shortcut;

   Add_Check_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
   begin
      Runtime.Call (Add_Check_Shortcut_Bind, "PopupMenu", "add_check_shortcut", 1642193386,
         Runtime.Not_Null (Godot.Handle (Self)), [Shortcut_Value_Argument'Address, Id_Argument'Address,
         Global_Argument'Address], System.Null_Address);
   end Add_Check_Shortcut;

   Add_Icon_Check_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
   begin
      Runtime.Call (Add_Icon_Check_Shortcut_Bind, "PopupMenu", "add_icon_check_shortcut", 3856247530,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Shortcut_Value_Argument'Address,
         Id_Argument'Address, Global_Argument'Address], System.Null_Address);
   end Add_Icon_Check_Shortcut;

   Add_Radio_Check_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False) is
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
   begin
      Runtime.Call (Add_Radio_Check_Shortcut_Bind, "PopupMenu", "add_radio_check_shortcut", 1642193386,
         Runtime.Not_Null (Godot.Handle (Self)), [Shortcut_Value_Argument'Address, Id_Argument'Address,
         Global_Argument'Address], System.Null_Address);
   end Add_Radio_Check_Shortcut;

   Add_Icon_Radio_Check_Shortcut_Bind : Runtime.Method_Cache;

   procedure Add_Icon_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False) is
      Texture_Argument : aliased constant System.Address := Godot.Handle (Texture);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
   begin
      Runtime.Call (Add_Icon_Radio_Check_Shortcut_Bind, "PopupMenu", "add_icon_radio_check_shortcut", 3856247530,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Argument'Address, Shortcut_Value_Argument'Address,
         Id_Argument'Address, Global_Argument'Address], System.Null_Address);
   end Add_Icon_Radio_Check_Shortcut;

   Add_Submenu_Item_Bind : Runtime.Method_Cache;

   procedure Add_Submenu_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.GString;
      Id      : Integer := -1) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Submenu_Item_Bind, "PopupMenu", "add_submenu_item", 2979222410,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Submenu.Value.Native'Address,
         Id_Argument'Address], System.Null_Address);
   end Add_Submenu_Item;

   Add_Submenu_Node_Item_Bind : Runtime.Method_Cache;

   procedure Add_Submenu_Node_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class;
      Id      : Integer := -1) is
      Submenu_Argument : aliased constant System.Address := Godot.Handle (Submenu);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Submenu_Node_Item_Bind, "PopupMenu", "add_submenu_node_item", 1325455216,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Submenu_Argument'Address,
         Id_Argument'Address], System.Null_Address);
   end Add_Submenu_Node_Item;

   Set_Item_Text_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Text  : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Item_Text_Bind, "PopupMenu", "set_item_text", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Text.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Text;

   Set_Item_Text_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text_Direction
     (Self      : Godot.PopupMenu.PopupMenu;
      Index     : Integer;
      Direction : Godot.Control.TextDirection) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Direction_Argument : aliased constant Interfaces.Integer_64 := Godot.Control.TextDirection'Enum_Rep (Direction);
   begin
      Runtime.Call (Set_Item_Text_Direction_Bind, "PopupMenu", "set_item_text_direction", 1707680378,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Direction_Argument'Address],
         System.Null_Address);
   end Set_Item_Text_Direction;

   Set_Item_Language_Bind : Runtime.Method_Cache;

   procedure Set_Item_Language
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Language : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Item_Language_Bind, "PopupMenu", "set_item_language", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Language.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Language;

   Set_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Mode  : Godot.Node.AutoTranslateMode) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Node.AutoTranslateMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Item_Auto_Translate_Mode_Bind, "PopupMenu", "set_item_auto_translate_mode", 287402019,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Mode_Argument'Address], System.Null_Address);
   end Set_Item_Auto_Translate_Mode;

   Set_Item_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Icon  : Godot.Texture2D.Texture2D'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Item_Icon_Bind, "PopupMenu", "set_item_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Set_Item_Icon;

   Set_Item_Icon_Max_Width_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon_Max_Width
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Width : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Width_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Width);
   begin
      Runtime.Call (Set_Item_Icon_Max_Width_Bind, "PopupMenu", "set_item_icon_max_width", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Width_Argument'Address], System.Null_Address);
   end Set_Item_Icon_Max_Width;

   Set_Item_Icon_Modulate_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon_Modulate
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Modulate : Godot.Color) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Modulate_Argument : aliased constant Godot.Color := Modulate;
   begin
      Runtime.Call (Set_Item_Icon_Modulate_Bind, "PopupMenu", "set_item_icon_modulate", 2878471219,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Modulate_Argument'Address],
         System.Null_Address);
   end Set_Item_Icon_Modulate;

   Set_Item_Checked_Bind : Runtime.Method_Cache;

   procedure Set_Item_Checked
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Checked : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Checked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checked);
   begin
      Runtime.Call (Set_Item_Checked_Bind, "PopupMenu", "set_item_checked", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Checked_Argument'Address],
         System.Null_Address);
   end Set_Item_Checked;

   Set_Item_Indeterminate_Bind : Runtime.Method_Cache;

   procedure Set_Item_Indeterminate
     (Self          : Godot.PopupMenu.PopupMenu;
      Index         : Integer;
      Indeterminate : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Indeterminate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Indeterminate);
   begin
      Runtime.Call (Set_Item_Indeterminate_Bind, "PopupMenu", "set_item_indeterminate", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Indeterminate_Argument'Address],
         System.Null_Address);
   end Set_Item_Indeterminate;

   Set_Item_Id_Bind : Runtime.Method_Cache;

   procedure Set_Item_Id
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Id    : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Item_Id_Bind, "PopupMenu", "set_item_id", 3937882851, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address, Id_Argument'Address], System.Null_Address);
   end Set_Item_Id;

   Set_Item_Accelerator_Bind : Runtime.Method_Cache;

   procedure Set_Item_Accelerator
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Accel : Godot.Global_Scope.Key) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Accel_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accel);
   begin
      Runtime.Call (Set_Item_Accelerator_Bind, "PopupMenu", "set_item_accelerator", 2992817551,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Accel_Argument'Address], System.Null_Address);
   end Set_Item_Accelerator;

   Set_Item_Metadata_Bind : Runtime.Method_Cache;

   procedure Set_Item_Metadata
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Metadata : Godot.Variant) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Item_Metadata_Bind, "PopupMenu", "set_item_metadata", 2152698145,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Metadata.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Metadata;

   Set_Item_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Item_Disabled_Bind, "PopupMenu", "set_item_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Set_Item_Disabled;

   Set_Item_Submenu_Bind : Runtime.Method_Cache;

   procedure Set_Item_Submenu
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Item_Submenu_Bind, "PopupMenu", "set_item_submenu", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Submenu.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Submenu;

   Set_Item_Submenu_Node_Bind : Runtime.Method_Cache;

   procedure Set_Item_Submenu_Node
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.PopupMenu.PopupMenu'Class) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Submenu_Argument : aliased constant System.Address := Godot.Handle (Submenu);
   begin
      Runtime.Call (Set_Item_Submenu_Node_Bind, "PopupMenu", "set_item_submenu_node", 1068370740,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Submenu_Argument'Address],
         System.Null_Address);
   end Set_Item_Submenu_Node;

   Set_Item_As_Separator_Bind : Runtime.Method_Cache;

   procedure Set_Item_As_Separator
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Item_As_Separator_Bind, "PopupMenu", "set_item_as_separator", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Item_As_Separator;

   Set_Item_As_Checkable_Bind : Runtime.Method_Cache;

   procedure Set_Item_As_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Item_As_Checkable_Bind, "PopupMenu", "set_item_as_checkable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Item_As_Checkable;

   Set_Item_As_Radio_Checkable_Bind : Runtime.Method_Cache;

   procedure Set_Item_As_Radio_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Item_As_Radio_Checkable_Bind, "PopupMenu", "set_item_as_radio_checkable", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Enable_Argument'Address],
         System.Null_Address);
   end Set_Item_As_Radio_Checkable;

   Set_Item_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tooltip
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Tooltip : Godot.GString) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Item_Tooltip_Bind, "PopupMenu", "set_item_tooltip", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Set_Item_Tooltip;

   Set_Item_Shortcut_Bind : Runtime.Method_Cache;

   procedure Set_Item_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Index          : Integer;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Global         : Boolean := False) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Shortcut_Value_Argument : aliased constant System.Address := Godot.Handle (Shortcut_Value);
      Global_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Global);
   begin
      Runtime.Call (Set_Item_Shortcut_Bind, "PopupMenu", "set_item_shortcut", 825127832,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Shortcut_Value_Argument'Address,
         Global_Argument'Address], System.Null_Address);
   end Set_Item_Shortcut;

   Set_Item_Indent_Bind : Runtime.Method_Cache;

   procedure Set_Item_Indent
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Indent : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Indent_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Indent);
   begin
      Runtime.Call (Set_Item_Indent_Bind, "PopupMenu", "set_item_indent", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Indent_Argument'Address],
         System.Null_Address);
   end Set_Item_Indent;

   Set_Item_Multistate_Bind : Runtime.Method_Cache;

   procedure Set_Item_Multistate
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      State : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (State);
   begin
      Runtime.Call (Set_Item_Multistate_Bind, "PopupMenu", "set_item_multistate", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, State_Argument'Address], System.Null_Address);
   end Set_Item_Multistate;

   Set_Item_Multistate_Max_Bind : Runtime.Method_Cache;

   procedure Set_Item_Multistate_Max
     (Self       : Godot.PopupMenu.PopupMenu;
      Index      : Integer;
      Max_States : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
   begin
      Runtime.Call (Set_Item_Multistate_Max_Bind, "PopupMenu", "set_item_multistate_max", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Max_States_Argument'Address],
         System.Null_Address);
   end Set_Item_Multistate_Max;

   Set_Item_Shortcut_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Shortcut_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Item_Shortcut_Disabled_Bind, "PopupMenu", "set_item_shortcut_disabled", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
   end Set_Item_Shortcut_Disabled;

   Set_Item_Index_Bind : Runtime.Method_Cache;

   procedure Set_Item_Index
     (Self         : Godot.PopupMenu.PopupMenu;
      Index        : Integer;
      Target_Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Target_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Target_Index);
   begin
      Runtime.Call (Set_Item_Index_Bind, "PopupMenu", "set_item_index", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address, Target_Index_Argument'Address],
         System.Null_Address);
   end Set_Item_Index;

   Toggle_Item_Checked_Bind : Runtime.Method_Cache;

   procedure Toggle_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Toggle_Item_Checked_Bind, "PopupMenu", "toggle_item_checked", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Toggle_Item_Checked;

   Toggle_Item_Multistate_Bind : Runtime.Method_Cache;

   procedure Toggle_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Toggle_Item_Multistate_Bind, "PopupMenu", "toggle_item_multistate", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Toggle_Item_Multistate;

   Get_Item_Text_Bind : Runtime.Method_Cache;

   function Get_Item_Text (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Text_Bind, "PopupMenu", "get_item_text", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Text;

   Get_Item_Text_Direction_Bind : Runtime.Method_Cache;

   function Get_Item_Text_Direction
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Control.TextDirection is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Text_Direction_Bind, "PopupMenu", "get_item_text_direction", 4235602388,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Control.TextDirection'Enum_Val (Result);
   end Get_Item_Text_Direction;

   Get_Item_Language_Bind : Runtime.Method_Cache;

   function Get_Item_Language (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Language_Bind, "PopupMenu", "get_item_language", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Language;

   Get_Item_Auto_Translate_Mode_Bind : Runtime.Method_Cache;

   function Get_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Node.AutoTranslateMode is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Auto_Translate_Mode_Bind, "PopupMenu", "get_item_auto_translate_mode", 906302372,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Node.AutoTranslateMode'Enum_Val (Result);
   end Get_Item_Auto_Translate_Mode;

   Get_Item_Icon_Bind : Runtime.Method_Cache;

   function Get_Item_Icon (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Texture2D.Texture2D'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Icon_Bind, "PopupMenu", "get_item_icon", 3536238170,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Item_Icon;

   Get_Item_Icon_Max_Width_Bind : Runtime.Method_Cache;

   function Get_Item_Icon_Max_Width (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Icon_Max_Width_Bind, "PopupMenu", "get_item_icon_max_width", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Icon_Max_Width;

   Get_Item_Icon_Modulate_Bind : Runtime.Method_Cache;

   function Get_Item_Icon_Modulate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Color is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Item_Icon_Modulate_Bind, "PopupMenu", "get_item_icon_modulate", 3457211756,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Icon_Modulate;

   Is_Item_Checked_Bind : Runtime.Method_Cache;

   function Is_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Checked_Bind, "PopupMenu", "is_item_checked", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Checked;

   Is_Item_Indeterminate_Bind : Runtime.Method_Cache;

   function Is_Item_Indeterminate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Indeterminate_Bind, "PopupMenu", "is_item_indeterminate", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Indeterminate;

   Get_Item_Id_Bind : Runtime.Method_Cache;

   function Get_Item_Id (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Id_Bind, "PopupMenu", "get_item_id", 923996154, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Id;

   Get_Item_Index_Bind : Runtime.Method_Cache;

   function Get_Item_Index (Self : Godot.PopupMenu.PopupMenu; Id : Integer) return Integer is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Index_Bind, "PopupMenu", "get_item_index", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Index;

   Get_Item_Accelerator_Bind : Runtime.Method_Cache;

   function Get_Item_Accelerator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Global_Scope.Key is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Accelerator_Bind, "PopupMenu", "get_item_accelerator", 253789942,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Item_Accelerator;

   Get_Item_Metadata_Bind : Runtime.Method_Cache;

   function Get_Item_Metadata (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Variant is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Item_Metadata_Bind, "PopupMenu", "get_item_metadata", 4227898402,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Metadata;

   Is_Item_Disabled_Bind : Runtime.Method_Cache;

   function Is_Item_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Disabled_Bind, "PopupMenu", "is_item_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Disabled;

   Get_Item_Submenu_Bind : Runtime.Method_Cache;

   function Get_Item_Submenu (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Submenu_Bind, "PopupMenu", "get_item_submenu", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Submenu;

   Get_Item_Submenu_Node_Bind : Runtime.Method_Cache;

   function Get_Item_Submenu_Node
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.PopupMenu.PopupMenu'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Submenu_Node_Bind, "PopupMenu", "get_item_submenu_node", 2100501353,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.PopupMenu.PopupMenu'Class (Runtime.Wrap (Result, Godot.PopupMenu.PopupMenu'Tag, Owned => False));
   end Get_Item_Submenu_Node;

   Is_Item_Separator_Bind : Runtime.Method_Cache;

   function Is_Item_Separator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Separator_Bind, "PopupMenu", "is_item_separator", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Separator;

   Is_Item_Checkable_Bind : Runtime.Method_Cache;

   function Is_Item_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Checkable_Bind, "PopupMenu", "is_item_checkable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Checkable;

   Is_Item_Radio_Checkable_Bind : Runtime.Method_Cache;

   function Is_Item_Radio_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Radio_Checkable_Bind, "PopupMenu", "is_item_radio_checkable", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Radio_Checkable;

   Is_Item_Shortcut_Disabled_Bind : Runtime.Method_Cache;

   function Is_Item_Shortcut_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Shortcut_Disabled_Bind, "PopupMenu", "is_item_shortcut_disabled", 1116898809,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Shortcut_Disabled;

   Get_Item_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Item_Tooltip (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Tooltip_Bind, "PopupMenu", "get_item_tooltip", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Item_Tooltip;

   Get_Item_Shortcut_Bind : Runtime.Method_Cache;

   function Get_Item_Shortcut
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Shortcut.Shortcut'Class is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Shortcut_Bind, "PopupMenu", "get_item_shortcut", 1449483325,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Godot.Shortcut.Shortcut'Class (Runtime.Wrap (Result, Godot.Shortcut.Shortcut'Tag, Owned => True));
   end Get_Item_Shortcut;

   Get_Item_Indent_Bind : Runtime.Method_Cache;

   function Get_Item_Indent (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Indent_Bind, "PopupMenu", "get_item_indent", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Indent;

   Get_Item_Multistate_Max_Bind : Runtime.Method_Cache;

   function Get_Item_Multistate_Max (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Multistate_Max_Bind, "PopupMenu", "get_item_multistate_max", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Multistate_Max;

   Get_Item_Multistate_Bind : Runtime.Method_Cache;

   function Get_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Multistate_Bind, "PopupMenu", "get_item_multistate", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Multistate;

   Set_Focused_Item_Bind : Runtime.Method_Cache;

   procedure Set_Focused_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Set_Focused_Item_Bind, "PopupMenu", "set_focused_item", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Focused_Item;

   Get_Focused_Item_Bind : Runtime.Method_Cache;

   function Get_Focused_Item (Self : Godot.PopupMenu.PopupMenu) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Focused_Item_Bind, "PopupMenu", "get_focused_item", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Focused_Item;

   Set_Item_Count_Bind : Runtime.Method_Cache;

   procedure Set_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Item_Count_Bind, "PopupMenu", "set_item_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Item_Count;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "PopupMenu", "get_item_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Scroll_To_Item_Bind : Runtime.Method_Cache;

   procedure Scroll_To_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Scroll_To_Item_Bind, "PopupMenu", "scroll_to_item", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Scroll_To_Item;

   Remove_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Remove_Item_Bind, "PopupMenu", "remove_item", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Index_Argument'Address], System.Null_Address);
   end Remove_Item;

   Add_Separator_Bind : Runtime.Method_Cache;

   procedure Add_Separator
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString := "";
      Id    : Integer := -1) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Add_Separator_Bind, "PopupMenu", "add_separator", 2266703459,
         Runtime.Not_Null (Godot.Handle (Self)), [Label.Value.Native'Address, Id_Argument'Address],
         System.Null_Address);
   end Add_Separator;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.PopupMenu.PopupMenu; Free_Submenus : Boolean := False) is
      Free_Submenus_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Free_Submenus);
   begin
      Runtime.Call (Clear_Bind, "PopupMenu", "clear", 107499316, Runtime.Not_Null (Godot.Handle (Self)),
         [Free_Submenus_Argument'Address], System.Null_Address);
   end Clear;

   Set_Hide_On_Item_Selection_Bind : Runtime.Method_Cache;

   procedure Set_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hide_On_Item_Selection_Bind, "PopupMenu", "set_hide_on_item_selection", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Hide_On_Item_Selection;

   Is_Hide_On_Item_Selection_Bind : Runtime.Method_Cache;

   function Is_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hide_On_Item_Selection_Bind, "PopupMenu", "is_hide_on_item_selection", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hide_On_Item_Selection;

   Set_Hide_On_Checkable_Item_Selection_Bind : Runtime.Method_Cache;

   procedure Set_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hide_On_Checkable_Item_Selection_Bind, "PopupMenu", "set_hide_on_checkable_item_selection",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Hide_On_Checkable_Item_Selection;

   Is_Hide_On_Checkable_Item_Selection_Bind : Runtime.Method_Cache;

   function Is_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hide_On_Checkable_Item_Selection_Bind, "PopupMenu", "is_hide_on_checkable_item_selection",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hide_On_Checkable_Item_Selection;

   Set_Hide_On_State_Item_Selection_Bind : Runtime.Method_Cache;

   procedure Set_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hide_On_State_Item_Selection_Bind, "PopupMenu", "set_hide_on_state_item_selection",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Hide_On_State_Item_Selection;

   Is_Hide_On_State_Item_Selection_Bind : Runtime.Method_Cache;

   function Is_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hide_On_State_Item_Selection_Bind, "PopupMenu", "is_hide_on_state_item_selection", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hide_On_State_Item_Selection;

   Set_Submenu_Popup_Delay_Bind : Runtime.Method_Cache;

   procedure Set_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu; Seconds : Float) is
      Seconds_Argument : aliased constant Long_Float := Long_Float (Seconds);
   begin
      Runtime.Call (Set_Submenu_Popup_Delay_Bind, "PopupMenu", "set_submenu_popup_delay", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Seconds_Argument'Address], System.Null_Address);
   end Set_Submenu_Popup_Delay;

   Get_Submenu_Popup_Delay_Bind : Runtime.Method_Cache;

   function Get_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Submenu_Popup_Delay_Bind, "PopupMenu", "get_submenu_popup_delay", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Submenu_Popup_Delay;

   Set_Allow_Search_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Search (Self : Godot.PopupMenu.PopupMenu; Allow : Boolean) is
      Allow_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow);
   begin
      Runtime.Call (Set_Allow_Search_Bind, "PopupMenu", "set_allow_search", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Allow_Argument'Address], System.Null_Address);
   end Set_Allow_Search;

   Get_Allow_Search_Bind : Runtime.Method_Cache;

   function Get_Allow_Search (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Allow_Search_Bind, "PopupMenu", "get_allow_search", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Allow_Search;

   Is_System_Menu_Bind : Runtime.Method_Cache;

   function Is_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_System_Menu_Bind, "PopupMenu", "is_system_menu", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_System_Menu;

   Set_System_Menu_Bind : Runtime.Method_Cache;

   procedure Set_System_Menu (Self : Godot.PopupMenu.PopupMenu; System_Menu_Id : Godot.NativeMenu.SystemMenus) is
      System_Menu_Id_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NativeMenu.SystemMenus'Enum_Rep (System_Menu_Id);
   begin
      Runtime.Call (Set_System_Menu_Bind, "PopupMenu", "set_system_menu", 600639674,
         Runtime.Not_Null (Godot.Handle (Self)), [System_Menu_Id_Argument'Address], System.Null_Address);
   end Set_System_Menu;

   Get_System_Menu_Bind : Runtime.Method_Cache;

   function Get_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Godot.NativeMenu.SystemMenus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_System_Menu_Bind, "PopupMenu", "get_system_menu", 1222557358,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.NativeMenu.SystemMenus'Enum_Val (Result);
   end Get_System_Menu;

   Set_Search_Bar_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Search_Bar_Enabled_Bind, "PopupMenu", "set_search_bar_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Enabled;

   Is_Search_Bar_Enabled_Bind : Runtime.Method_Cache;

   function Is_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Search_Bar_Enabled_Bind, "PopupMenu", "is_search_bar_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Search_Bar_Enabled;

   Set_Search_Bar_Min_Item_Count_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer) is
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Set_Search_Bar_Min_Item_Count_Bind, "PopupMenu", "set_search_bar_min_item_count", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Count_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Min_Item_Count;

   Get_Search_Bar_Min_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Search_Bar_Min_Item_Count_Bind, "PopupMenu", "get_search_bar_min_item_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Search_Bar_Min_Item_Count;

   Set_Search_Bar_Fuzzy_Search_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Search_Bar_Fuzzy_Search_Enabled_Bind, "PopupMenu", "set_search_bar_fuzzy_search_enabled",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Fuzzy_Search_Enabled;

   Is_Search_Bar_Fuzzy_Search_Enabled_Bind : Runtime.Method_Cache;

   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Search_Bar_Fuzzy_Search_Enabled_Bind, "PopupMenu", "is_search_bar_fuzzy_search_enabled",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Search_Bar_Fuzzy_Search_Enabled;

   Set_Search_Bar_Fuzzy_Search_Max_Misses_Bind : Runtime.Method_Cache;

   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu; Max_Misses : Integer) is
      Max_Misses_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Misses);
   begin
      Runtime.Call (Set_Search_Bar_Fuzzy_Search_Max_Misses_Bind, "PopupMenu",
         "set_search_bar_fuzzy_search_max_misses", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Misses_Argument'Address], System.Null_Address);
   end Set_Search_Bar_Fuzzy_Search_Max_Misses;

   Get_Search_Bar_Fuzzy_Search_Max_Misses_Bind : Runtime.Method_Cache;

   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Search_Bar_Fuzzy_Search_Max_Misses_Bind, "PopupMenu",
         "get_search_bar_fuzzy_search_max_misses", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Search_Bar_Fuzzy_Search_Max_Misses;

   Set_Shrink_Height_Bind : Runtime.Method_Cache;

   procedure Set_Shrink_Height (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean) is
      Shrink_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Shrink);
   begin
      Runtime.Call (Set_Shrink_Height_Bind, "PopupMenu", "set_shrink_height", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Shrink_Argument'Address], System.Null_Address);
   end Set_Shrink_Height;

   Get_Shrink_Height_Bind : Runtime.Method_Cache;

   function Get_Shrink_Height (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Shrink_Height_Bind, "PopupMenu", "get_shrink_height", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Shrink_Height;

   Set_Shrink_Width_Bind : Runtime.Method_Cache;

   procedure Set_Shrink_Width (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean) is
      Shrink_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Shrink);
   begin
      Runtime.Call (Set_Shrink_Width_Bind, "PopupMenu", "set_shrink_width", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Shrink_Argument'Address], System.Null_Address);
   end Set_Shrink_Width;

   Get_Shrink_Width_Bind : Runtime.Method_Cache;

   function Get_Shrink_Width (Self : Godot.PopupMenu.PopupMenu) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Shrink_Width_Bind, "PopupMenu", "get_shrink_width", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Shrink_Width;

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
      Get_Contents_Minimum_Size_Callback :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := Get_Contents_Minimum_Size;
      procedure Get_Contents_Minimum_Size_Thunk
        is new Godot.Virtuals.Window.Get_Contents_Minimum_Size
          (Extended, Get_Contents_Minimum_Size_Callback);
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
         Class := Registry.New_Class (Name, "PopupMenu", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Contents_Minimum_Size /= null then
            Registry.Add_Virtual (Class, "_get_contents_minimum_size",
              Get_Contents_Minimum_Size_Thunk'Unrestricted_Access);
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
      Runtime.Register_Class ("PopupMenu", Godot.PopupMenu.PopupMenu'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PopupMenu;
