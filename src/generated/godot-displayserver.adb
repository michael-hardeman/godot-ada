--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Image;
with Godot.Resource;
with Godot.Runtime;
with Godot.Texture2D;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.DisplayServer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.DisplayServer.DisplayServer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return DisplayServer is
   begin
      return DisplayServer (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "DisplayServer"), DisplayServer'Tag,
        Owned => False));
   end Singleton;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature
     (Self          : Godot.DisplayServer.DisplayServer;
      Feature_Value : Godot.DisplayServer.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "DisplayServer", "has_feature", 334065950,
         Runtime.Not_Null (Godot.Handle (Self)), [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "DisplayServer", "get_name", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Help_Set_Search_Callbacks_Bind : Runtime.Method_Cache;

   procedure Help_Set_Search_Callbacks
     (Self            : Godot.DisplayServer.DisplayServer;
      Search_Callback : Godot.Callable;
      Action_Callback : Godot.Callable) is
   begin
      Runtime.Call (Help_Set_Search_Callbacks_Bind, "DisplayServer", "help_set_search_callbacks", 1687350599,
         Runtime.Not_Null (Godot.Handle (Self)), [Search_Callback.Value.Native'Address,
         Action_Callback.Value.Native'Address], System.Null_Address);
   end Help_Set_Search_Callbacks;

   Global_Menu_Set_Popup_Callbacks_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Popup_Callbacks
     (Self           : Godot.DisplayServer.DisplayServer;
      Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable) is
   begin
      Runtime.Call (Global_Menu_Set_Popup_Callbacks_Bind, "DisplayServer", "global_menu_set_popup_callbacks",
         3893727526, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address,
         Open_Callback.Value.Native'Address, Close_Callback.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Popup_Callbacks;

   Global_Menu_Add_Submenu_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Submenu_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Label     : Godot.GString;
      Submenu   : Godot.GString;
      Index     : Integer := -1) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Submenu_Item_Bind, "DisplayServer", "global_menu_add_submenu_item", 2828985934,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
         Submenu.Value.Native'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Submenu_Item;

   Global_Menu_Add_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Item_Bind, "DisplayServer", "global_menu_add_item", 3616842746,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Item;

   Global_Menu_Add_Check_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Check_Item_Bind, "DisplayServer", "global_menu_add_check_item", 3616842746,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Check_Item;

   Global_Menu_Add_Icon_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Icon_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Icon_Item_Bind, "DisplayServer", "global_menu_add_icon_item", 3867083847,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Icon_Argument'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Icon_Item;

   Global_Menu_Add_Icon_Check_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Icon_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Icon_Check_Item_Bind, "DisplayServer", "global_menu_add_icon_check_item",
         3867083847, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Icon_Argument'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Icon_Check_Item;

   Global_Menu_Add_Radio_Check_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Radio_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Radio_Check_Item_Bind, "DisplayServer", "global_menu_add_radio_check_item",
         3616842746, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Radio_Check_Item;

   Global_Menu_Add_Icon_Radio_Check_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Icon_Radio_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Icon_Radio_Check_Item_Bind, "DisplayServer",
         "global_menu_add_icon_radio_check_item", 3867083847, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Icon_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Icon_Radio_Check_Item;

   Global_Menu_Add_Multistate_Item_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Multistate_Item
     (Self          : Godot.DisplayServer.DisplayServer;
      Menu_Root     : Godot.GString;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer is
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
      Default_State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Default_State);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Multistate_Item_Bind, "DisplayServer", "global_menu_add_multistate_item",
         3297554655, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address,
         Label.Value.Native'Address, Max_States_Argument'Address, Default_State_Argument'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Multistate_Item;

   Global_Menu_Add_Separator_Bind : Runtime.Method_Cache;

   function Global_Menu_Add_Separator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Index     : Integer := -1) return Integer is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Add_Separator_Bind, "DisplayServer", "global_menu_add_separator", 3214812433,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Index_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Global_Menu_Add_Separator;

   Global_Menu_Get_Item_Index_From_Text_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Index_From_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Text      : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Index_From_Text_Bind, "DisplayServer",
         "global_menu_get_item_index_from_text", 2878152881, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Text.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_Index_From_Text;

   Global_Menu_Get_Item_Index_From_Tag_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Index_From_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Tag       : Godot.Variant) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Index_From_Tag_Bind, "DisplayServer", "global_menu_get_item_index_from_tag",
         2941063483, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address,
         Tag.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_Index_From_Tag;

   Global_Menu_Is_Item_Checked_Bind : Runtime.Method_Cache;

   function Global_Menu_Is_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Global_Menu_Is_Item_Checked_Bind, "DisplayServer", "global_menu_is_item_checked", 3511468594,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Global_Menu_Is_Item_Checked;

   Global_Menu_Is_Item_Checkable_Bind : Runtime.Method_Cache;

   function Global_Menu_Is_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Global_Menu_Is_Item_Checkable_Bind, "DisplayServer", "global_menu_is_item_checkable", 3511468594,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Global_Menu_Is_Item_Checkable;

   Global_Menu_Is_Item_Radio_Checkable_Bind : Runtime.Method_Cache;

   function Global_Menu_Is_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Global_Menu_Is_Item_Radio_Checkable_Bind, "DisplayServer", "global_menu_is_item_radio_checkable",
         3511468594, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Global_Menu_Is_Item_Radio_Checkable;

   Global_Menu_Get_Item_Callback_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Global_Menu_Get_Item_Callback_Bind, "DisplayServer", "global_menu_get_item_callback", 748666903,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Callback;

   Global_Menu_Get_Item_Key_Callback_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Key_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Global_Menu_Get_Item_Key_Callback_Bind, "DisplayServer", "global_menu_get_item_key_callback",
         748666903, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Key_Callback;

   Global_Menu_Get_Item_Tag_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Variant is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Global_Menu_Get_Item_Tag_Bind, "DisplayServer", "global_menu_get_item_tag", 330672633,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Tag;

   Global_Menu_Get_Item_Text_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Global_Menu_Get_Item_Text_Bind, "DisplayServer", "global_menu_get_item_text", 591067909,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Text;

   Global_Menu_Get_Item_Submenu_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Global_Menu_Get_Item_Submenu_Bind, "DisplayServer", "global_menu_get_item_submenu", 591067909,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Submenu;

   Global_Menu_Get_Item_Accelerator_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Global_Scope.Key is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Accelerator_Bind, "DisplayServer", "global_menu_get_item_accelerator",
         936065394, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Global_Menu_Get_Item_Accelerator;

   Global_Menu_Is_Item_Disabled_Bind : Runtime.Method_Cache;

   function Global_Menu_Is_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Global_Menu_Is_Item_Disabled_Bind, "DisplayServer", "global_menu_is_item_disabled", 3511468594,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Global_Menu_Is_Item_Disabled;

   Global_Menu_Is_Item_Hidden_Bind : Runtime.Method_Cache;

   function Global_Menu_Is_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Global_Menu_Is_Item_Hidden_Bind, "DisplayServer", "global_menu_is_item_hidden", 3511468594,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Global_Menu_Is_Item_Hidden;

   Global_Menu_Get_Item_Tooltip_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Global_Menu_Get_Item_Tooltip_Bind, "DisplayServer", "global_menu_get_item_tooltip", 591067909,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_Item_Tooltip;

   Global_Menu_Get_Item_State_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_State_Bind, "DisplayServer", "global_menu_get_item_state", 3422818498,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_State;

   Global_Menu_Get_Item_Max_States_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Max_States
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Max_States_Bind, "DisplayServer", "global_menu_get_item_max_states",
         3422818498, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_Max_States;

   Global_Menu_Get_Item_Icon_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Global_Menu_Get_Item_Icon_Bind, "DisplayServer", "global_menu_get_item_icon", 3591713183,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Global_Menu_Get_Item_Icon;

   Global_Menu_Get_Item_Indentation_Level_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Indentation_Level_Bind, "DisplayServer",
         "global_menu_get_item_indentation_level", 3422818498, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_Indentation_Level;

   Global_Menu_Set_Item_Checked_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checked   : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checked);
   begin
      Runtime.Call (Global_Menu_Set_Item_Checked_Bind, "DisplayServer", "global_menu_set_item_checked", 4108344793,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Checked_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Checked;

   Global_Menu_Set_Item_Checkable_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checkable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checkable);
   begin
      Runtime.Call (Global_Menu_Set_Item_Checkable_Bind, "DisplayServer", "global_menu_set_item_checkable",
         4108344793, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Checkable_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Checkable;

   Global_Menu_Set_Item_Radio_Checkable_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checkable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checkable);
   begin
      Runtime.Call (Global_Menu_Set_Item_Radio_Checkable_Bind, "DisplayServer",
         "global_menu_set_item_radio_checkable", 4108344793, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Idx_Argument'Address, Checkable_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Radio_Checkable;

   Global_Menu_Set_Item_Callback_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Callback_Bind, "DisplayServer", "global_menu_set_item_callback", 3809915389,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Callback;

   Global_Menu_Set_Item_Hover_Callbacks_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Hover_Callbacks
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Hover_Callbacks_Bind, "DisplayServer",
         "global_menu_set_item_hover_callbacks", 3809915389, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Idx_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Hover_Callbacks;

   Global_Menu_Set_Item_Key_Callback_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Key_Callback
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Idx          : Integer;
      Key_Callback : Godot.Callable) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Key_Callback_Bind, "DisplayServer", "global_menu_set_item_key_callback",
         3809915389, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Key_Callback.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Key_Callback;

   Global_Menu_Set_Item_Tag_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tag       : Godot.Variant) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Tag_Bind, "DisplayServer", "global_menu_set_item_tag", 453659863,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Tag.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Tag;

   Global_Menu_Set_Item_Text_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Text      : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Text_Bind, "DisplayServer", "global_menu_set_item_text", 965966136,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Text.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Text;

   Global_Menu_Set_Item_Submenu_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Submenu   : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Submenu_Bind, "DisplayServer", "global_menu_set_item_submenu", 965966136,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Submenu.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Submenu;

   Global_Menu_Set_Item_Accelerator_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
   begin
      Runtime.Call (Global_Menu_Set_Item_Accelerator_Bind, "DisplayServer", "global_menu_set_item_accelerator",
         566943293, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Keycode_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Accelerator;

   Global_Menu_Set_Item_Disabled_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Disabled  : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Global_Menu_Set_Item_Disabled_Bind, "DisplayServer", "global_menu_set_item_disabled", 4108344793,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Disabled_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Disabled;

   Global_Menu_Set_Item_Hidden_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Hidden    : Boolean) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Global_Menu_Set_Item_Hidden_Bind, "DisplayServer", "global_menu_set_item_hidden", 4108344793,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Hidden_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Hidden;

   Global_Menu_Set_Item_Tooltip_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tooltip   : Godot.GString) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Set_Item_Tooltip_Bind, "DisplayServer", "global_menu_set_item_tooltip", 965966136,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Tooltip.Value.Native'Address], System.Null_Address);
   end Global_Menu_Set_Item_Tooltip;

   Global_Menu_Set_Item_State_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      State     : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (State);
   begin
      Runtime.Call (Global_Menu_Set_Item_State_Bind, "DisplayServer", "global_menu_set_item_state", 3474840532,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         State_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_State;

   Global_Menu_Set_Item_Max_States_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Max_States
     (Self       : Godot.DisplayServer.DisplayServer;
      Menu_Root  : Godot.GString;
      Idx        : Integer;
      Max_States : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
   begin
      Runtime.Call (Global_Menu_Set_Item_Max_States_Bind, "DisplayServer", "global_menu_set_item_max_states",
         3474840532, Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Max_States_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Max_States;

   Global_Menu_Set_Item_Icon_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Global_Menu_Set_Item_Icon_Bind, "DisplayServer", "global_menu_set_item_icon", 3201338066,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
         Icon_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Icon;

   Global_Menu_Set_Item_Indentation_Level_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Level     : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
   begin
      Runtime.Call (Global_Menu_Set_Item_Indentation_Level_Bind, "DisplayServer",
         "global_menu_set_item_indentation_level", 3474840532, Runtime.Not_Null (Godot.Handle (Self)),
         [Menu_Root.Value.Native'Address, Idx_Argument'Address, Level_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Indentation_Level;

   Global_Menu_Get_Item_Count_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Count
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Count_Bind, "DisplayServer", "global_menu_get_item_count", 1321353865,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Global_Menu_Get_Item_Count;

   Global_Menu_Remove_Item_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Remove_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Global_Menu_Remove_Item_Bind, "DisplayServer", "global_menu_remove_item", 2956805083,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
         System.Null_Address);
   end Global_Menu_Remove_Item;

   Global_Menu_Clear_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Clear (Self : Godot.DisplayServer.DisplayServer; Menu_Root : Godot.GString) is
   begin
      Runtime.Call (Global_Menu_Clear_Bind, "DisplayServer", "global_menu_clear", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Root.Value.Native'Address], System.Null_Address);
   end Global_Menu_Clear;

   Global_Menu_Get_System_Menu_Roots_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_System_Menu_Roots (Self : Godot.DisplayServer.DisplayServer) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Global_Menu_Get_System_Menu_Roots_Bind, "DisplayServer", "global_menu_get_system_menu_roots",
         3102165223, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_System_Menu_Roots;

   Tts_Is_Speaking_Bind : Runtime.Method_Cache;

   function Tts_Is_Speaking (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Tts_Is_Speaking_Bind, "DisplayServer", "tts_is_speaking", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Tts_Is_Speaking;

   Tts_Is_Paused_Bind : Runtime.Method_Cache;

   function Tts_Is_Paused (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Tts_Is_Paused_Bind, "DisplayServer", "tts_is_paused", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Tts_Is_Paused;

   Tts_Get_Voices_Bind : Runtime.Method_Cache;

   function Tts_Get_Voices (Self : Godot.DisplayServer.DisplayServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Tts_Get_Voices_Bind, "DisplayServer", "tts_get_voices", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Tts_Get_Voices;

   Tts_Get_Voices_For_Language_Bind : Runtime.Method_Cache;

   function Tts_Get_Voices_For_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Language : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Tts_Get_Voices_For_Language_Bind, "DisplayServer", "tts_get_voices_for_language", 4291131558,
         Runtime.Not_Null (Godot.Handle (Self)), [Language.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Tts_Get_Voices_For_Language;

   Tts_Speak_Bind : Runtime.Method_Cache;

   procedure Tts_Speak
     (Self         : Godot.DisplayServer.DisplayServer;
      Text         : Godot.GString;
      Voice        : Godot.GString;
      Volume       : Integer := 50;
      Pitch        : Float := 1.0;
      Rate         : Float := 1.0;
      Utterance_Id : Long_Long_Integer := 0;
      Interrupt    : Boolean := False) is
      Volume_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Volume);
      Pitch_Argument : aliased constant Long_Float := Long_Float (Pitch);
      Rate_Argument : aliased constant Long_Float := Long_Float (Rate);
      Utterance_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Utterance_Id);
      Interrupt_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Interrupt);
   begin
      Runtime.Call (Tts_Speak_Bind, "DisplayServer", "tts_speak", 903992738, Runtime.Not_Null (Godot.Handle (Self)),
         [Text.Value.Native'Address, Voice.Value.Native'Address, Volume_Argument'Address, Pitch_Argument'Address,
         Rate_Argument'Address, Utterance_Id_Argument'Address, Interrupt_Argument'Address], System.Null_Address);
   end Tts_Speak;

   Tts_Pause_Bind : Runtime.Method_Cache;

   procedure Tts_Pause (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Pause_Bind, "DisplayServer", "tts_pause", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tts_Pause;

   Tts_Resume_Bind : Runtime.Method_Cache;

   procedure Tts_Resume (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Resume_Bind, "DisplayServer", "tts_resume", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tts_Resume;

   Tts_Stop_Bind : Runtime.Method_Cache;

   procedure Tts_Stop (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Stop_Bind, "DisplayServer", "tts_stop", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tts_Stop;

   Tts_Set_Utterance_Callback_Bind : Runtime.Method_Cache;

   procedure Tts_Set_Utterance_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable) is
      Event_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.TTSUtteranceEvent'Enum_Rep (Event);
   begin
      Runtime.Call (Tts_Set_Utterance_Callback_Bind, "DisplayServer", "tts_set_utterance_callback", 109679083,
         Runtime.Not_Null (Godot.Handle (Self)), [Event_Argument'Address, Callable_Value.Value.Native'Address],
         System.Null_Address);
   end Tts_Set_Utterance_Callback;

   Is_Dark_Mode_Supported_Bind : Runtime.Method_Cache;

   function Is_Dark_Mode_Supported (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dark_Mode_Supported_Bind, "DisplayServer", "is_dark_mode_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dark_Mode_Supported;

   Is_Dark_Mode_Bind : Runtime.Method_Cache;

   function Is_Dark_Mode (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dark_Mode_Bind, "DisplayServer", "is_dark_mode", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dark_Mode;

   Get_Accent_Color_Bind : Runtime.Method_Cache;

   function Get_Accent_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Accent_Color_Bind, "DisplayServer", "get_accent_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Accent_Color;

   Get_Base_Color_Bind : Runtime.Method_Cache;

   function Get_Base_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Base_Color_Bind, "DisplayServer", "get_base_color", 3444240500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Base_Color;

   Set_System_Theme_Change_Callback_Bind : Runtime.Method_Cache;

   procedure Set_System_Theme_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Set_System_Theme_Change_Callback_Bind, "DisplayServer", "set_system_theme_change_callback",
         1611583062, Runtime.Not_Null (Godot.Handle (Self)), [Callable_Value.Value.Native'Address],
         System.Null_Address);
   end Set_System_Theme_Change_Callback;

   Mouse_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Mouse_Set_Mode (Self : Godot.DisplayServer.DisplayServer; Mouse_Mode : Godot.DisplayServer.MouseMode) is
      Mouse_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.MouseMode'Enum_Rep (Mouse_Mode);
   begin
      Runtime.Call (Mouse_Set_Mode_Bind, "DisplayServer", "mouse_set_mode", 348288463,
         Runtime.Not_Null (Godot.Handle (Self)), [Mouse_Mode_Argument'Address], System.Null_Address);
   end Mouse_Set_Mode;

   Mouse_Get_Mode_Bind : Runtime.Method_Cache;

   function Mouse_Get_Mode (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.MouseMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mouse_Get_Mode_Bind, "DisplayServer", "mouse_get_mode", 1353961651,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.DisplayServer.MouseMode'Enum_Val (Result);
   end Mouse_Get_Mode;

   Warp_Mouse_Bind : Runtime.Method_Cache;

   procedure Warp_Mouse (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
   begin
      Runtime.Call (Warp_Mouse_Bind, "DisplayServer", "warp_mouse", 1130785943,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], System.Null_Address);
   end Warp_Mouse;

   Mouse_Get_Position_Bind : Runtime.Method_Cache;

   function Mouse_Get_Position (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Mouse_Get_Position_Bind, "DisplayServer", "mouse_get_position", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Mouse_Get_Position;

   Mouse_Get_Button_State_Bind : Runtime.Method_Cache;

   function Mouse_Get_Button_State
     (Self : Godot.DisplayServer.DisplayServer) return Godot.Global_Scope.MouseButtonMask is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mouse_Get_Button_State_Bind, "DisplayServer", "mouse_get_button_state", 2512161324,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MouseButtonMask (Runtime.To_Unsigned_64 (Result));
   end Mouse_Get_Button_State;

   Clipboard_Set_Bind : Runtime.Method_Cache;

   procedure Clipboard_Set (Self : Godot.DisplayServer.DisplayServer; Clipboard : Godot.GString) is
   begin
      Runtime.Call (Clipboard_Set_Bind, "DisplayServer", "clipboard_set", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Clipboard.Value.Native'Address], System.Null_Address);
   end Clipboard_Set;

   Clipboard_Get_Bind : Runtime.Method_Cache;

   function Clipboard_Get (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Clipboard_Get_Bind, "DisplayServer", "clipboard_get", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Clipboard_Get;

   Clipboard_Get_Image_Bind : Runtime.Method_Cache;

   function Clipboard_Get_Image (Self : Godot.DisplayServer.DisplayServer) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Clipboard_Get_Image_Bind, "DisplayServer", "clipboard_get_image", 4190603485,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Clipboard_Get_Image;

   Clipboard_Has_Bind : Runtime.Method_Cache;

   function Clipboard_Has (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Clipboard_Has_Bind, "DisplayServer", "clipboard_has", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Clipboard_Has;

   Clipboard_Has_Image_Bind : Runtime.Method_Cache;

   function Clipboard_Has_Image (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Clipboard_Has_Image_Bind, "DisplayServer", "clipboard_has_image", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Clipboard_Has_Image;

   Clipboard_Set_Primary_Bind : Runtime.Method_Cache;

   procedure Clipboard_Set_Primary (Self : Godot.DisplayServer.DisplayServer; Clipboard_Primary : Godot.GString) is
   begin
      Runtime.Call (Clipboard_Set_Primary_Bind, "DisplayServer", "clipboard_set_primary", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Clipboard_Primary.Value.Native'Address], System.Null_Address);
   end Clipboard_Set_Primary;

   Clipboard_Get_Primary_Bind : Runtime.Method_Cache;

   function Clipboard_Get_Primary (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Clipboard_Get_Primary_Bind, "DisplayServer", "clipboard_get_primary", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Clipboard_Get_Primary;

   Get_Display_Cutouts_Bind : Runtime.Method_Cache;

   function Get_Display_Cutouts
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.GArray is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Display_Cutouts_Bind, "DisplayServer", "get_display_cutouts", 1388654637,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Display_Cutouts;

   Get_Display_Safe_Area_Bind : Runtime.Method_Cache;

   function Get_Display_Safe_Area
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Get_Display_Safe_Area_Bind, "DisplayServer", "get_display_safe_area", 2439012528,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Result;
   end Get_Display_Safe_Area;

   Get_Screen_Count_Bind : Runtime.Method_Cache;

   function Get_Screen_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Count_Bind, "DisplayServer", "get_screen_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Screen_Count;

   Get_Primary_Screen_Bind : Runtime.Method_Cache;

   function Get_Primary_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Primary_Screen_Bind, "DisplayServer", "get_primary_screen", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Primary_Screen;

   Get_Keyboard_Focus_Screen_Bind : Runtime.Method_Cache;

   function Get_Keyboard_Focus_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Keyboard_Focus_Screen_Bind, "DisplayServer", "get_keyboard_focus_screen", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Keyboard_Focus_Screen;

   Get_Screen_From_Rect_Bind : Runtime.Method_Cache;

   function Get_Screen_From_Rect (Self : Godot.DisplayServer.DisplayServer; Rect : Godot.Rect2) return Integer is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_From_Rect_Bind, "DisplayServer", "get_screen_from_rect", 741354659,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Screen_From_Rect;

   Screen_Get_Position_Bind : Runtime.Method_Cache;

   function Screen_Get_Position
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Vector2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Screen_Get_Position_Bind, "DisplayServer", "screen_get_position", 1725937825,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Position;

   Screen_Get_Size_Bind : Runtime.Method_Cache;

   function Screen_Get_Size (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Godot.Vector2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Screen_Get_Size_Bind, "DisplayServer", "screen_get_size", 1725937825,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Size;

   Screen_Get_Usable_Rect_Bind : Runtime.Method_Cache;

   function Screen_Get_Usable_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Screen_Get_Usable_Rect_Bind, "DisplayServer", "screen_get_usable_rect", 2439012528,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Usable_Rect;

   Screen_Get_Dpi_Bind : Runtime.Method_Cache;

   function Screen_Get_Dpi (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Dpi_Bind, "DisplayServer", "screen_get_dpi", 181039630,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Integer (Result);
   end Screen_Get_Dpi;

   Screen_Get_Scale_Bind : Runtime.Method_Cache;

   function Screen_Get_Scale (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Scale_Bind, "DisplayServer", "screen_get_scale", 909105437,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Float (Result);
   end Screen_Get_Scale;

   Is_Touchscreen_Available_Bind : Runtime.Method_Cache;

   function Is_Touchscreen_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Touchscreen_Available_Bind, "DisplayServer", "is_touchscreen_available", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Touchscreen_Available;

   Screen_Get_Max_Scale_Bind : Runtime.Method_Cache;

   function Screen_Get_Max_Scale (Self : Godot.DisplayServer.DisplayServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Max_Scale_Bind, "DisplayServer", "screen_get_max_scale", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Screen_Get_Max_Scale;

   Screen_Get_Refresh_Rate_Bind : Runtime.Method_Cache;

   function Screen_Get_Refresh_Rate (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Refresh_Rate_Bind, "DisplayServer", "screen_get_refresh_rate", 909105437,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Float (Result);
   end Screen_Get_Refresh_Rate;

   Screen_Get_Pixel_Bind : Runtime.Method_Cache;

   function Screen_Get_Pixel (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) return Godot.Color is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Screen_Get_Pixel_Bind, "DisplayServer", "screen_get_pixel", 1532707496,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Pixel;

   Screen_Get_Image_Bind : Runtime.Method_Cache;

   function Screen_Get_Image
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Image.Image'Class is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Screen_Get_Image_Bind, "DisplayServer", "screen_get_image", 3813388802,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Screen_Get_Image;

   Screen_Get_Image_Rect_Bind : Runtime.Method_Cache;

   function Screen_Get_Image_Rect
     (Self : Godot.DisplayServer.DisplayServer;
      Rect : Godot.Rect2i) return Godot.Image.Image'Class is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Screen_Get_Image_Rect_Bind, "DisplayServer", "screen_get_image_rect", 2601441065,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Owned => True));
   end Screen_Get_Image_Rect;

   Screen_Set_Orientation_Bind : Runtime.Method_Cache;

   procedure Screen_Set_Orientation
     (Self        : Godot.DisplayServer.DisplayServer;
      Orientation : Godot.DisplayServer.ScreenOrientation;
      Screen      : Integer := -1) is
      Orientation_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.ScreenOrientation'Enum_Rep (Orientation);
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
   begin
      Runtime.Call (Screen_Set_Orientation_Bind, "DisplayServer", "screen_set_orientation", 2211511631,
         Runtime.Not_Null (Godot.Handle (Self)), [Orientation_Argument'Address, Screen_Argument'Address],
         System.Null_Address);
   end Screen_Set_Orientation;

   Screen_Get_Orientation_Bind : Runtime.Method_Cache;

   function Screen_Get_Orientation
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Orientation_Bind, "DisplayServer", "screen_get_orientation", 133818562,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address], Result'Address);
      return Godot.DisplayServer.ScreenOrientation'Enum_Val (Result);
   end Screen_Get_Orientation;

   Screen_Set_Keep_On_Bind : Runtime.Method_Cache;

   procedure Screen_Set_Keep_On (Self : Godot.DisplayServer.DisplayServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Screen_Set_Keep_On_Bind, "DisplayServer", "screen_set_keep_on", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Screen_Set_Keep_On;

   Screen_Is_Kept_On_Bind : Runtime.Method_Cache;

   function Screen_Is_Kept_On (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Screen_Is_Kept_On_Bind, "DisplayServer", "screen_is_kept_on", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Screen_Is_Kept_On;

   Get_Window_List_Bind : Runtime.Method_Cache;

   function Get_Window_List (Self : Godot.DisplayServer.DisplayServer) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Window_List_Bind, "DisplayServer", "get_window_list", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Window_List;

   Get_Window_At_Screen_Position_Bind : Runtime.Method_Cache;

   function Get_Window_At_Screen_Position
     (Self     : Godot.DisplayServer.DisplayServer;
      Position : Godot.Vector2i) return Integer is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Window_At_Screen_Position_Bind, "DisplayServer", "get_window_at_screen_position", 2485466453,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Window_At_Screen_Position;

   Window_Get_Native_Handle_Bind : Runtime.Method_Cache;

   function Window_Get_Native_Handle
     (Self        : Godot.DisplayServer.DisplayServer;
      Handle_Type : Godot.DisplayServer.HandleType;
      Window_Id   : Integer := 0) return Long_Long_Integer is
      Handle_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.HandleType'Enum_Rep (Handle_Type);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Native_Handle_Bind, "DisplayServer", "window_get_native_handle", 1096425680,
         Runtime.Not_Null (Godot.Handle (Self)), [Handle_Type_Argument'Address, Window_Id_Argument'Address],
         Result'Address);
      return Long_Long_Integer (Result);
   end Window_Get_Native_Handle;

   Window_Get_Active_Popup_Bind : Runtime.Method_Cache;

   function Window_Get_Active_Popup (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Active_Popup_Bind, "DisplayServer", "window_get_active_popup", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Window_Get_Active_Popup;

   Window_Set_Popup_Safe_Rect_Bind : Runtime.Method_Cache;

   procedure Window_Set_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer;
      Rect   : Godot.Rect2i) is
      Window_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window);
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
   begin
      Runtime.Call (Window_Set_Popup_Safe_Rect_Bind, "DisplayServer", "window_set_popup_safe_rect", 3317281434,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Window_Set_Popup_Safe_Rect;

   Window_Get_Popup_Safe_Rect_Bind : Runtime.Method_Cache;

   function Window_Get_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer) return Godot.Rect2i is
      Window_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Window_Get_Popup_Safe_Rect_Bind, "DisplayServer", "window_get_popup_safe_rect", 2161169500,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Popup_Safe_Rect;

   Window_Set_Title_Bind : Runtime.Method_Cache;

   procedure Window_Set_Title
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Title_Bind, "DisplayServer", "window_set_title", 441246282,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Title;

   Window_Get_Title_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Title_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Title_Size_Bind, "DisplayServer", "window_get_title_size", 2925301799,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Window_Id_Argument'Address],
         Result'Address);
      return Result;
   end Window_Get_Title_Size;

   Window_Set_Mouse_Passthrough_Bind : Runtime.Method_Cache;

   procedure Window_Set_Mouse_Passthrough
     (Self      : Godot.DisplayServer.DisplayServer;
      Region    : Godot.PackedVector2Array;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Mouse_Passthrough_Bind, "DisplayServer", "window_set_mouse_passthrough", 1993637420,
         Runtime.Not_Null (Godot.Handle (Self)), [Region.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Mouse_Passthrough;

   Window_Get_Current_Screen_Bind : Runtime.Method_Cache;

   function Window_Get_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Integer is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Current_Screen_Bind, "DisplayServer", "window_get_current_screen", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Window_Get_Current_Screen;

   Window_Set_Current_Screen_Bind : Runtime.Method_Cache;

   procedure Window_Set_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Screen    : Integer;
      Window_Id : Integer := 0) is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Current_Screen_Bind, "DisplayServer", "window_set_current_screen", 2230941749,
         Runtime.Not_Null (Godot.Handle (Self)), [Screen_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Current_Screen;

   Window_Get_Position_Bind : Runtime.Method_Cache;

   function Window_Get_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Position_Bind, "DisplayServer", "window_get_position", 763922886,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Position;

   Window_Get_Position_With_Decorations_Bind : Runtime.Method_Cache;

   function Window_Get_Position_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Position_With_Decorations_Bind, "DisplayServer",
         "window_get_position_with_decorations", 763922886, Runtime.Not_Null (Godot.Handle (Self)),
         [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Position_With_Decorations;

   Window_Set_Position_Bind : Runtime.Method_Cache;

   procedure Window_Set_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Position_Bind, "DisplayServer", "window_set_position", 2019273902,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Position;

   Window_Get_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Size_Bind, "DisplayServer", "window_get_size", 763922886,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Size;

   Window_Set_Size_Bind : Runtime.Method_Cache;

   procedure Window_Set_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Size      : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Size_Argument : aliased constant Godot.Vector2i := Size;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Size_Bind, "DisplayServer", "window_set_size", 2019273902,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Size;

   Window_Set_Rect_Changed_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Rect_Changed_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Rect_Changed_Callback_Bind, "DisplayServer", "window_set_rect_changed_callback",
         1091192925, Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Rect_Changed_Callback;

   Window_Set_Window_Event_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Window_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Window_Event_Callback_Bind, "DisplayServer", "window_set_window_event_callback",
         1091192925, Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Window_Event_Callback;

   Window_Set_Input_Event_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Input_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Input_Event_Callback_Bind, "DisplayServer", "window_set_input_event_callback",
         1091192925, Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Input_Event_Callback;

   Window_Set_Input_Text_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Input_Text_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Input_Text_Callback_Bind, "DisplayServer", "window_set_input_text_callback",
         1091192925, Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Input_Text_Callback;

   Window_Set_Drop_Files_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Drop_Files_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Drop_Files_Callback_Bind, "DisplayServer", "window_set_drop_files_callback",
         1091192925, Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Drop_Files_Callback;

   Window_Get_Attached_Instance_Id_Bind : Runtime.Method_Cache;

   function Window_Get_Attached_Instance_Id
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Interfaces.Unsigned_64 is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Attached_Instance_Id_Bind, "DisplayServer", "window_get_attached_instance_id",
         1591665591, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Window_Get_Attached_Instance_Id;

   Window_Get_Max_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Max_Size_Bind, "DisplayServer", "window_get_max_size", 763922886,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Max_Size;

   Window_Set_Max_Size_Bind : Runtime.Method_Cache;

   procedure Window_Set_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Max_Size  : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Max_Size_Argument : aliased constant Godot.Vector2i := Max_Size;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Max_Size_Bind, "DisplayServer", "window_set_max_size", 2019273902,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Size_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Max_Size;

   Window_Get_Min_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Min_Size_Bind, "DisplayServer", "window_get_min_size", 763922886,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Min_Size;

   Window_Set_Min_Size_Bind : Runtime.Method_Cache;

   procedure Window_Set_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Min_Size  : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Min_Size_Argument : aliased constant Godot.Vector2i := Min_Size;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Min_Size_Bind, "DisplayServer", "window_set_min_size", 2019273902,
         Runtime.Not_Null (Godot.Handle (Self)), [Min_Size_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Min_Size;

   Window_Get_Size_With_Decorations_Bind : Runtime.Method_Cache;

   function Window_Get_Size_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Size_With_Decorations_Bind, "DisplayServer", "window_get_size_with_decorations",
         763922886, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Size_With_Decorations;

   Window_Get_Mode_Bind : Runtime.Method_Cache;

   function Window_Get_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Mode_Bind, "DisplayServer", "window_get_mode", 2185728461,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Godot.DisplayServer.WindowMode'Enum_Val (Result);
   end Window_Get_Mode;

   Window_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Window_Set_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Mode      : Godot.DisplayServer.WindowMode;
      Window_Id : Integer := 0) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowMode'Enum_Rep (Mode);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Mode_Bind, "DisplayServer", "window_set_mode", 1319965401,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Mode;

   Window_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Window_Set_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Enabled   : Boolean;
      Window_Id : Integer := 0) is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowFlags'Enum_Rep (Flag);
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Flag_Bind, "DisplayServer", "window_set_flag", 254894155,
         Runtime.Not_Null (Godot.Handle (Self)), [Flag_Argument'Address, Enabled_Argument'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Flag;

   Window_Get_Flag_Bind : Runtime.Method_Cache;

   function Window_Get_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Window_Id : Integer := 0) return Boolean is
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowFlags'Enum_Rep (Flag);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Get_Flag_Bind, "DisplayServer", "window_get_flag", 802816991,
         Runtime.Not_Null (Godot.Handle (Self)), [Flag_Argument'Address, Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Get_Flag;

   Window_Set_Icon_Bind : Runtime.Method_Cache;

   procedure Window_Set_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Icon      : Godot.Image.Image'Class;
      Window_Id : Integer := 0) is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Icon_Bind, "DisplayServer", "window_set_icon", 2457502155,
         Runtime.Not_Null (Godot.Handle (Self)), [Icon_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Icon;

   Window_Set_Window_Buttons_Offset_Bind : Runtime.Method_Cache;

   procedure Window_Set_Window_Buttons_Offset
     (Self      : Godot.DisplayServer.DisplayServer;
      Offset    : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Offset_Argument : aliased constant Godot.Vector2i := Offset;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Window_Buttons_Offset_Bind, "DisplayServer", "window_set_window_buttons_offset",
         2019273902, Runtime.Not_Null (Godot.Handle (Self)), [Offset_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Window_Buttons_Offset;

   Window_Get_Safe_Title_Margins_Bind : Runtime.Method_Cache;

   function Window_Get_Safe_Title_Margins
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector3i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call (Window_Get_Safe_Title_Margins_Bind, "DisplayServer", "window_get_safe_title_margins", 2295066620,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Safe_Title_Margins;

   Window_Request_Attention_Bind : Runtime.Method_Cache;

   procedure Window_Request_Attention (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Request_Attention_Bind, "DisplayServer", "window_request_attention", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], System.Null_Address);
   end Window_Request_Attention;

   Window_Set_Taskbar_Progress_Value_Bind : Runtime.Method_Cache;

   procedure Window_Set_Taskbar_Progress_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Value     : Float;
      Window_Id : Integer := 0) is
      Value_Argument : aliased constant Long_Float := Long_Float (Value);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Taskbar_Progress_Value_Bind, "DisplayServer", "window_set_taskbar_progress_value",
         3506631519, Runtime.Not_Null (Godot.Handle (Self)), [Value_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Taskbar_Progress_Value;

   Window_Set_Taskbar_Progress_State_Bind : Runtime.Method_Cache;

   procedure Window_Set_Taskbar_Progress_State
     (Self      : Godot.DisplayServer.DisplayServer;
      State     : Godot.DisplayServer.ProgressState;
      Window_Id : Integer := 0) is
      State_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.ProgressState'Enum_Rep (State);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Taskbar_Progress_State_Bind, "DisplayServer", "window_set_taskbar_progress_state",
         4119882768, Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Taskbar_Progress_State;

   Window_Move_To_Foreground_Bind : Runtime.Method_Cache;

   procedure Window_Move_To_Foreground (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Move_To_Foreground_Bind, "DisplayServer", "window_move_to_foreground", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], System.Null_Address);
   end Window_Move_To_Foreground;

   Window_Is_Focused_Bind : Runtime.Method_Cache;

   function Window_Is_Focused (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Focused_Bind, "DisplayServer", "window_is_focused", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Focused;

   Window_Can_Draw_Bind : Runtime.Method_Cache;

   function Window_Can_Draw (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Can_Draw_Bind, "DisplayServer", "window_can_draw", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Can_Draw;

   Window_Set_Transient_Bind : Runtime.Method_Cache;

   procedure Window_Set_Transient
     (Self             : Godot.DisplayServer.DisplayServer;
      Window_Id        : Integer;
      Parent_Window_Id : Integer) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Parent_Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent_Window_Id);
   begin
      Runtime.Call (Window_Set_Transient_Bind, "DisplayServer", "window_set_transient", 3937882851,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Parent_Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Transient;

   Window_Set_Exclusive_Bind : Runtime.Method_Cache;

   procedure Window_Set_Exclusive
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Exclusive : Boolean) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Exclusive_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exclusive);
   begin
      Runtime.Call (Window_Set_Exclusive_Bind, "DisplayServer", "window_set_exclusive", 300928843,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Exclusive_Argument'Address],
         System.Null_Address);
   end Window_Set_Exclusive;

   Window_Set_Ime_Active_Bind : Runtime.Method_Cache;

   procedure Window_Set_Ime_Active
     (Self      : Godot.DisplayServer.DisplayServer;
      Active    : Boolean;
      Window_Id : Integer := 0) is
      Active_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Active);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Ime_Active_Bind, "DisplayServer", "window_set_ime_active", 1661950165,
         Runtime.Not_Null (Godot.Handle (Self)), [Active_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Ime_Active;

   Window_Set_Ime_Position_Bind : Runtime.Method_Cache;

   procedure Window_Set_Ime_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Ime_Position_Bind, "DisplayServer", "window_set_ime_position", 2019273902,
         Runtime.Not_Null (Godot.Handle (Self)), [Position_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Ime_Position;

   Window_Set_Ime_Rect_Bind : Runtime.Method_Cache;

   procedure Window_Set_Ime_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Rect      : Godot.Rect2i;
      Window_Id : Integer := 0) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Ime_Rect_Bind, "DisplayServer", "window_set_ime_rect", 2829673102,
         Runtime.Not_Null (Godot.Handle (Self)), [Rect_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Ime_Rect;

   Window_Set_Vsync_Mode_Bind : Runtime.Method_Cache;

   procedure Window_Set_Vsync_Mode
     (Self       : Godot.DisplayServer.DisplayServer;
      Vsync_Mode : Godot.DisplayServer.VSyncMode;
      Window_Id  : Integer := 0) is
      Vsync_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.VSyncMode'Enum_Rep (Vsync_Mode);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Vsync_Mode_Bind, "DisplayServer", "window_set_vsync_mode", 2179333492,
         Runtime.Not_Null (Godot.Handle (Self)), [Vsync_Mode_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Vsync_Mode;

   Window_Get_Vsync_Mode_Bind : Runtime.Method_Cache;

   function Window_Get_Vsync_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Vsync_Mode_Bind, "DisplayServer", "window_get_vsync_mode", 578873795,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Godot.DisplayServer.VSyncMode'Enum_Val (Result);
   end Window_Get_Vsync_Mode;

   Window_Is_Hdr_Output_Supported_Bind : Runtime.Method_Cache;

   function Window_Is_Hdr_Output_Supported
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Hdr_Output_Supported_Bind, "DisplayServer", "window_is_hdr_output_supported",
         1051549951, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Hdr_Output_Supported;

   Window_Request_Hdr_Output_Bind : Runtime.Method_Cache;

   procedure Window_Request_Hdr_Output
     (Self      : Godot.DisplayServer.DisplayServer;
      Enable    : Boolean;
      Window_Id : Integer := 0) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Request_Hdr_Output_Bind, "DisplayServer", "window_request_hdr_output", 1661950165,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Request_Hdr_Output;

   Window_Is_Hdr_Output_Requested_Bind : Runtime.Method_Cache;

   function Window_Is_Hdr_Output_Requested
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Hdr_Output_Requested_Bind, "DisplayServer", "window_is_hdr_output_requested",
         1051549951, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Hdr_Output_Requested;

   Window_Is_Hdr_Output_Enabled_Bind : Runtime.Method_Cache;

   function Window_Is_Hdr_Output_Enabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Hdr_Output_Enabled_Bind, "DisplayServer", "window_is_hdr_output_enabled", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Hdr_Output_Enabled;

   Window_Set_Hdr_Output_Reference_Luminance_Bind : Runtime.Method_Cache;

   procedure Window_Set_Hdr_Output_Reference_Luminance
     (Self                : Godot.DisplayServer.DisplayServer;
      Reference_Luminance : Float;
      Window_Id           : Integer := 0) is
      Reference_Luminance_Argument : aliased constant Long_Float := Long_Float (Reference_Luminance);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Hdr_Output_Reference_Luminance_Bind, "DisplayServer",
         "window_set_hdr_output_reference_luminance", 3506631519, Runtime.Not_Null (Godot.Handle (Self)),
         [Reference_Luminance_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Hdr_Output_Reference_Luminance;

   Window_Get_Hdr_Output_Reference_Luminance_Bind : Runtime.Method_Cache;

   function Window_Get_Hdr_Output_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Hdr_Output_Reference_Luminance_Bind, "DisplayServer",
         "window_get_hdr_output_reference_luminance", 218038398, Runtime.Not_Null (Godot.Handle (Self)),
         [Window_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Window_Get_Hdr_Output_Reference_Luminance;

   Window_Get_Hdr_Output_Current_Reference_Luminance_Bind : Runtime.Method_Cache;

   function Window_Get_Hdr_Output_Current_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Hdr_Output_Current_Reference_Luminance_Bind, "DisplayServer",
         "window_get_hdr_output_current_reference_luminance", 218038398, Runtime.Not_Null (Godot.Handle (Self)),
         [Window_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Window_Get_Hdr_Output_Current_Reference_Luminance;

   Window_Set_Hdr_Output_Max_Luminance_Bind : Runtime.Method_Cache;

   procedure Window_Set_Hdr_Output_Max_Luminance
     (Self          : Godot.DisplayServer.DisplayServer;
      Max_Luminance : Float;
      Window_Id     : Integer := 0) is
      Max_Luminance_Argument : aliased constant Long_Float := Long_Float (Max_Luminance);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Hdr_Output_Max_Luminance_Bind, "DisplayServer", "window_set_hdr_output_max_luminance",
         3506631519, Runtime.Not_Null (Godot.Handle (Self)), [Max_Luminance_Argument'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Hdr_Output_Max_Luminance;

   Window_Get_Hdr_Output_Max_Luminance_Bind : Runtime.Method_Cache;

   function Window_Get_Hdr_Output_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Hdr_Output_Max_Luminance_Bind, "DisplayServer", "window_get_hdr_output_max_luminance",
         218038398, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Window_Get_Hdr_Output_Max_Luminance;

   Window_Get_Hdr_Output_Current_Max_Luminance_Bind : Runtime.Method_Cache;

   function Window_Get_Hdr_Output_Current_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Hdr_Output_Current_Max_Luminance_Bind, "DisplayServer",
         "window_get_hdr_output_current_max_luminance", 218038398, Runtime.Not_Null (Godot.Handle (Self)),
         [Window_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Window_Get_Hdr_Output_Current_Max_Luminance;

   Window_Get_Output_Max_Linear_Value_Bind : Runtime.Method_Cache;

   function Window_Get_Output_Max_Linear_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Output_Max_Linear_Value_Bind, "DisplayServer", "window_get_output_max_linear_value",
         218038398, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Float (Result);
   end Window_Get_Output_Max_Linear_Value;

   Window_Is_Maximize_Allowed_Bind : Runtime.Method_Cache;

   function Window_Is_Maximize_Allowed
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Maximize_Allowed_Bind, "DisplayServer", "window_is_maximize_allowed", 1051549951,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Maximize_Allowed;

   Window_Maximize_On_Title_Dbl_Click_Bind : Runtime.Method_Cache;

   function Window_Maximize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Maximize_On_Title_Dbl_Click_Bind, "DisplayServer", "window_maximize_on_title_dbl_click",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Window_Maximize_On_Title_Dbl_Click;

   Window_Minimize_On_Title_Dbl_Click_Bind : Runtime.Method_Cache;

   function Window_Minimize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Minimize_On_Title_Dbl_Click_Bind, "DisplayServer", "window_minimize_on_title_dbl_click",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Window_Minimize_On_Title_Dbl_Click;

   Window_Start_Drag_Bind : Runtime.Method_Cache;

   procedure Window_Start_Drag (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Start_Drag_Bind, "DisplayServer", "window_start_drag", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], System.Null_Address);
   end Window_Start_Drag;

   Window_Start_Resize_Bind : Runtime.Method_Cache;

   procedure Window_Start_Resize
     (Self      : Godot.DisplayServer.DisplayServer;
      Edge      : Godot.DisplayServer.WindowResizeEdge;
      Window_Id : Integer := 0) is
      Edge_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowResizeEdge'Enum_Rep (Edge);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Start_Resize_Bind, "DisplayServer", "window_start_resize", 4009722312,
         Runtime.Not_Null (Godot.Handle (Self)), [Edge_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Start_Resize;

   Window_Set_Color_Bind : Runtime.Method_Cache;

   procedure Window_Set_Color (Self : Godot.DisplayServer.DisplayServer; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Window_Set_Color_Bind, "DisplayServer", "window_set_color", 2920490490,
         Runtime.Not_Null (Godot.Handle (Self)), [Color_Value_Argument'Address], System.Null_Address);
   end Window_Set_Color;

   Accessibility_Should_Increase_Contrast_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Increase_Contrast (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Increase_Contrast_Bind, "DisplayServer",
         "accessibility_should_increase_contrast", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Accessibility_Should_Increase_Contrast;

   Accessibility_Should_Reduce_Animation_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Reduce_Animation (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Reduce_Animation_Bind, "DisplayServer",
         "accessibility_should_reduce_animation", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Accessibility_Should_Reduce_Animation;

   Accessibility_Should_Reduce_Transparency_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Reduce_Transparency (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Reduce_Transparency_Bind, "DisplayServer",
         "accessibility_should_reduce_transparency", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Accessibility_Should_Reduce_Transparency;

   Accessibility_Screen_Reader_Active_Bind : Runtime.Method_Cache;

   function Accessibility_Screen_Reader_Active (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Screen_Reader_Active_Bind, "DisplayServer", "accessibility_screen_reader_active",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Accessibility_Screen_Reader_Active;

   Accessibility_Create_Element_Bind : Runtime.Method_Cache;

   function Accessibility_Create_Element
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Role      : Godot.DisplayServer.AccessibilityRole) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Role_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.AccessibilityRole'Enum_Rep (Role);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Accessibility_Create_Element_Bind, "DisplayServer", "accessibility_create_element", 2968347744,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Role_Argument'Address], Result'Address);
      return Result;
   end Accessibility_Create_Element;

   Accessibility_Create_Sub_Element_Bind : Runtime.Method_Cache;

   function Accessibility_Create_Sub_Element
     (Self       : Godot.DisplayServer.DisplayServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.DisplayServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID is
      Parent_Rid_Argument : aliased constant Godot.RID := Parent_Rid;
      Role_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.AccessibilityRole'Enum_Rep (Role);
      Insert_Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Insert_Pos);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Accessibility_Create_Sub_Element_Bind, "DisplayServer", "accessibility_create_sub_element",
         1949948826, Runtime.Not_Null (Godot.Handle (Self)), [Parent_Rid_Argument'Address, Role_Argument'Address,
         Insert_Pos_Argument'Address], Result'Address);
      return Result;
   end Accessibility_Create_Sub_Element;

   Accessibility_Create_Sub_Text_Edit_Elements_Bind : Runtime.Method_Cache;

   function Accessibility_Create_Sub_Text_Edit_Elements
     (Self         : Godot.DisplayServer.DisplayServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID is
      Parent_Rid_Argument : aliased constant Godot.RID := Parent_Rid;
      Shaped_Text_Argument : aliased constant Godot.RID := Shaped_Text;
      Min_Height_Argument : aliased constant Long_Float := Long_Float (Min_Height);
      Insert_Pos_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Insert_Pos);
      Is_Last_Line_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Last_Line);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Accessibility_Create_Sub_Text_Edit_Elements_Bind, "DisplayServer",
         "accessibility_create_sub_text_edit_elements", 2702009895, Runtime.Not_Null (Godot.Handle (Self)),
         [Parent_Rid_Argument'Address, Shaped_Text_Argument'Address, Min_Height_Argument'Address,
         Insert_Pos_Argument'Address, Is_Last_Line_Argument'Address], Result'Address);
      return Result;
   end Accessibility_Create_Sub_Text_Edit_Elements;

   Accessibility_Has_Element_Bind : Runtime.Method_Cache;

   function Accessibility_Has_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) return Boolean is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Accessibility_Has_Element_Bind, "DisplayServer", "accessibility_has_element", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Accessibility_Has_Element;

   Accessibility_Free_Element_Bind : Runtime.Method_Cache;

   procedure Accessibility_Free_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Free_Element_Bind, "DisplayServer", "accessibility_free_element", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Accessibility_Free_Element;

   Accessibility_Element_Set_Meta_Bind : Runtime.Method_Cache;

   procedure Accessibility_Element_Set_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Meta : Godot.Variant) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Element_Set_Meta_Bind, "DisplayServer", "accessibility_element_set_meta",
         3175752987, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Meta.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Element_Set_Meta;

   Accessibility_Element_Get_Meta_Bind : Runtime.Method_Cache;

   function Accessibility_Element_Get_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID) return Godot.Variant is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Accessibility_Element_Get_Meta_Bind, "DisplayServer", "accessibility_element_get_meta",
         4171304767, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Accessibility_Element_Get_Meta;

   Accessibility_Set_Window_Rect_Bind : Runtime.Method_Cache;

   procedure Accessibility_Set_Window_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Rect_Out_Argument : aliased constant Godot.Rect2 := Rect_Out;
      Rect_In_Argument : aliased constant Godot.Rect2 := Rect_In;
   begin
      Runtime.Call (Accessibility_Set_Window_Rect_Bind, "DisplayServer", "accessibility_set_window_rect", 2386961724,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Rect_Out_Argument'Address,
         Rect_In_Argument'Address], System.Null_Address);
   end Accessibility_Set_Window_Rect;

   Accessibility_Set_Window_Focused_Bind : Runtime.Method_Cache;

   procedure Accessibility_Set_Window_Focused
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Focused   : Boolean) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Focused_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Focused);
   begin
      Runtime.Call (Accessibility_Set_Window_Focused_Bind, "DisplayServer", "accessibility_set_window_focused",
         300928843, Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address, Focused_Argument'Address],
         System.Null_Address);
   end Accessibility_Set_Window_Focused;

   Accessibility_Update_Set_Focus_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Focus (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Focus_Bind, "DisplayServer", "accessibility_update_set_focus",
         2722037293, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Focus;

   Accessibility_Get_Window_Root_Bind : Runtime.Method_Cache;

   function Accessibility_Get_Window_Root
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Accessibility_Get_Window_Root_Bind, "DisplayServer", "accessibility_get_window_root", 495598643,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Accessibility_Get_Window_Root;

   Accessibility_Update_Set_Role_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Role
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Role : Godot.DisplayServer.AccessibilityRole) is
      Id_Argument : aliased constant Godot.RID := Id;
      Role_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.AccessibilityRole'Enum_Rep (Role);
   begin
      Runtime.Call (Accessibility_Update_Set_Role_Bind, "DisplayServer", "accessibility_update_set_role", 3352768215,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Role_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Role;

   Accessibility_Update_Set_Name_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Name
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Name_Bind, "DisplayServer", "accessibility_update_set_name", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Name;

   Accessibility_Update_Set_Extra_Info_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Extra_Info
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Extra_Info_Bind, "DisplayServer", "accessibility_update_set_extra_info",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Extra_Info;

   Accessibility_Update_Set_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Description_Bind, "DisplayServer",
         "accessibility_update_set_description", 2726140452, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Description;

   Accessibility_Update_Set_Value_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Value
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Value : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Value_Bind, "DisplayServer", "accessibility_update_set_value",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Value.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Value;

   Accessibility_Update_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Tooltip_Bind, "DisplayServer", "accessibility_update_set_tooltip",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Tooltip;

   Accessibility_Update_Set_Bounds_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Bounds
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2) is
      Id_Argument : aliased constant Godot.RID := Id;
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
   begin
      Runtime.Call (Accessibility_Update_Set_Bounds_Bind, "DisplayServer", "accessibility_update_set_bounds",
         1378122625, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Rect_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Bounds;

   Accessibility_Update_Set_Transform_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Transform
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D) is
      Id_Argument : aliased constant Godot.RID := Id;
      Transform_Argument : aliased constant Godot.Transform2D := Transform;
   begin
      Runtime.Call (Accessibility_Update_Set_Transform_Bind, "DisplayServer", "accessibility_update_set_transform",
         1246044741, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Transform;

   Accessibility_Update_Add_Child_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Child
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Child_Id_Argument : aliased constant Godot.RID := Child_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Child_Bind, "DisplayServer", "accessibility_update_add_child", 395945892,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Child_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Child;

   Accessibility_Update_Add_Related_Controls_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Controls
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Controls_Bind, "DisplayServer",
         "accessibility_update_add_related_controls", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Controls;

   Accessibility_Update_Add_Related_Details_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Details
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Details_Bind, "DisplayServer",
         "accessibility_update_add_related_details", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Details;

   Accessibility_Update_Add_Related_Described_By_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Described_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Described_By_Bind, "DisplayServer",
         "accessibility_update_add_related_described_by", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Described_By;

   Accessibility_Update_Add_Related_Flow_To_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Flow_To
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Flow_To_Bind, "DisplayServer",
         "accessibility_update_add_related_flow_to", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Flow_To;

   Accessibility_Update_Add_Related_Labeled_By_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Labeled_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Labeled_By_Bind, "DisplayServer",
         "accessibility_update_add_related_labeled_by", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Labeled_By;

   Accessibility_Update_Add_Related_Radio_Group_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Related_Radio_Group
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Related_Id_Argument : aliased constant Godot.RID := Related_Id;
   begin
      Runtime.Call (Accessibility_Update_Add_Related_Radio_Group_Bind, "DisplayServer",
         "accessibility_update_add_related_radio_group", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Related_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Add_Related_Radio_Group;

   Accessibility_Update_Set_Active_Descendant_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Active_Descendant
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Active_Descendant_Bind, "DisplayServer",
         "accessibility_update_set_active_descendant", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Active_Descendant;

   Accessibility_Update_Set_Next_On_Line_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Next_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Next_On_Line_Bind, "DisplayServer",
         "accessibility_update_set_next_on_line", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Next_On_Line;

   Accessibility_Update_Set_Previous_On_Line_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Previous_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Previous_On_Line_Bind, "DisplayServer",
         "accessibility_update_set_previous_on_line", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Previous_On_Line;

   Accessibility_Update_Set_Member_Of_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Member_Of
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Group_Id_Argument : aliased constant Godot.RID := Group_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Member_Of_Bind, "DisplayServer", "accessibility_update_set_member_of",
         395945892, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Group_Id_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Member_Of;

   Accessibility_Update_Set_In_Page_Link_Target_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_In_Page_Link_Target
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_In_Page_Link_Target_Bind, "DisplayServer",
         "accessibility_update_set_in_page_link_target", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_In_Page_Link_Target;

   Accessibility_Update_Set_Error_Message_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Error_Message
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
      Other_Id_Argument : aliased constant Godot.RID := Other_Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Error_Message_Bind, "DisplayServer",
         "accessibility_update_set_error_message", 395945892, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Other_Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Error_Message;

   Accessibility_Update_Set_Live_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Live
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Live : Godot.DisplayServer.AccessibilityLiveMode) is
      Id_Argument : aliased constant Godot.RID := Id;
      Live_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.AccessibilityLiveMode'Enum_Rep (Live);
   begin
      Runtime.Call (Accessibility_Update_Set_Live_Bind, "DisplayServer", "accessibility_update_set_live", 2683302212,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Live_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Live;

   Accessibility_Update_Add_Action_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Action
     (Self           : Godot.DisplayServer.DisplayServer;
      Id             : Godot.RID;
      Action         : Godot.DisplayServer.AccessibilityAction;
      Callable_Value : Godot.Callable) is
      Id_Argument : aliased constant Godot.RID := Id;
      Action_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.AccessibilityAction'Enum_Rep (Action);
   begin
      Runtime.Call (Accessibility_Update_Add_Action_Bind, "DisplayServer", "accessibility_update_add_action",
         2898696987, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Action_Argument'Address,
         Callable_Value.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Add_Action;

   Accessibility_Update_Add_Custom_Action_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Add_Custom_Action
     (Self               : Godot.DisplayServer.DisplayServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
      Action_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Action_Id);
   begin
      Runtime.Call (Accessibility_Update_Add_Custom_Action_Bind, "DisplayServer",
         "accessibility_update_add_custom_action", 4153150897, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Action_Id_Argument'Address, Action_Description.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Add_Custom_Action;

   Accessibility_Update_Set_Table_Row_Count_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Row_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Row_Count_Bind, "DisplayServer",
         "accessibility_update_set_table_row_count", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Count_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Row_Count;

   Accessibility_Update_Set_Table_Column_Count_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Column_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Count);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Column_Count_Bind, "DisplayServer",
         "accessibility_update_set_table_column_count", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Count_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Column_Count;

   Accessibility_Update_Set_Table_Row_Index_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Row_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Row_Index_Bind, "DisplayServer",
         "accessibility_update_set_table_row_index", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Row_Index;

   Accessibility_Update_Set_Table_Column_Index_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Column_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Column_Index_Bind, "DisplayServer",
         "accessibility_update_set_table_column_index", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Column_Index;

   Accessibility_Update_Set_Table_Cell_Position_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Cell_Position
     (Self         : Godot.DisplayServer.DisplayServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Row_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Row_Index);
      Column_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column_Index);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Cell_Position_Bind, "DisplayServer",
         "accessibility_update_set_table_cell_position", 4288446313, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Row_Index_Argument'Address, Column_Index_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Cell_Position;

   Accessibility_Update_Set_Table_Cell_Span_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Table_Cell_Span
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Row_Span_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Row_Span);
      Column_Span_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Column_Span);
   begin
      Runtime.Call (Accessibility_Update_Set_Table_Cell_Span_Bind, "DisplayServer",
         "accessibility_update_set_table_cell_span", 4288446313, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Row_Span_Argument'Address, Column_Span_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Table_Cell_Span;

   Accessibility_Update_Set_List_Item_Count_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Item_Count
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Size : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Item_Count_Bind, "DisplayServer",
         "accessibility_update_set_list_item_count", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Size_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Item_Count;

   Accessibility_Update_Set_List_Item_Index_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Item_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Item_Index_Bind, "DisplayServer",
         "accessibility_update_set_list_item_index", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Index_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Item_Index;

   Accessibility_Update_Set_List_Item_Level_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Item_Level
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Level : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Item_Level_Bind, "DisplayServer",
         "accessibility_update_set_list_item_level", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Level_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Item_Level;

   Accessibility_Update_Set_List_Item_Selected_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Item_Selected
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Selected : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Selected_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Selected);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Item_Selected_Bind, "DisplayServer",
         "accessibility_update_set_list_item_selected", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Selected_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Item_Selected;

   Accessibility_Update_Set_List_Item_Expanded_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Item_Expanded
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Expanded : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Expanded_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Expanded);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Item_Expanded_Bind, "DisplayServer",
         "accessibility_update_set_list_item_expanded", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Expanded_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Item_Expanded;

   Accessibility_Update_Set_Popup_Type_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Popup_Type
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Popup : Godot.DisplayServer.AccessibilityPopupType) is
      Id_Argument : aliased constant Godot.RID := Id;
      Popup_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.AccessibilityPopupType'Enum_Rep (Popup);
   begin
      Runtime.Call (Accessibility_Update_Set_Popup_Type_Bind, "DisplayServer", "accessibility_update_set_popup_type",
         2040885448, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Popup_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Popup_Type;

   Accessibility_Update_Set_Checked_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Checked
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Checekd : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Checekd_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checekd);
   begin
      Runtime.Call (Accessibility_Update_Set_Checked_Bind, "DisplayServer", "accessibility_update_set_checked",
         1265174801, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Checekd_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Checked;

   Accessibility_Update_Set_Num_Value_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Num_Value
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Accessibility_Update_Set_Num_Value_Bind, "DisplayServer", "accessibility_update_set_num_value",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Num_Value;

   Accessibility_Update_Set_Num_Range_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Num_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Accessibility_Update_Set_Num_Range_Bind, "DisplayServer", "accessibility_update_set_num_range",
         2513314492, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Min_Argument'Address,
         Max_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Num_Range;

   Accessibility_Update_Set_Num_Step_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Num_Step
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Step : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Step_Argument : aliased constant Long_Float := Step;
   begin
      Runtime.Call (Accessibility_Update_Set_Num_Step_Bind, "DisplayServer", "accessibility_update_set_num_step",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Step_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Num_Step;

   Accessibility_Update_Set_Num_Jump_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Num_Jump
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Jump : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Jump_Argument : aliased constant Long_Float := Jump;
   begin
      Runtime.Call (Accessibility_Update_Set_Num_Jump_Bind, "DisplayServer", "accessibility_update_set_num_jump",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Jump_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Num_Jump;

   Accessibility_Update_Set_Scroll_X_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Scroll_X
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Accessibility_Update_Set_Scroll_X_Bind, "DisplayServer", "accessibility_update_set_scroll_x",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Scroll_X;

   Accessibility_Update_Set_Scroll_X_Range_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Scroll_X_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Accessibility_Update_Set_Scroll_X_Range_Bind, "DisplayServer",
         "accessibility_update_set_scroll_x_range", 2513314492, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Scroll_X_Range;

   Accessibility_Update_Set_Scroll_Y_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Scroll_Y
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Position_Argument : aliased constant Long_Float := Position;
   begin
      Runtime.Call (Accessibility_Update_Set_Scroll_Y_Bind, "DisplayServer", "accessibility_update_set_scroll_y",
         1794382983, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Position_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Scroll_Y;

   Accessibility_Update_Set_Scroll_Y_Range_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Scroll_Y_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float) is
      Id_Argument : aliased constant Godot.RID := Id;
      Min_Argument : aliased constant Long_Float := Min;
      Max_Argument : aliased constant Long_Float := Max;
   begin
      Runtime.Call (Accessibility_Update_Set_Scroll_Y_Range_Bind, "DisplayServer",
         "accessibility_update_set_scroll_y_range", 2513314492, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Scroll_Y_Range;

   Accessibility_Update_Set_Text_Decorations_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Text_Decorations
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Underline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Underline);
      Strikethrough_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Strikethrough);
      Overline_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Overline);
   begin
      Runtime.Call (Accessibility_Update_Set_Text_Decorations_Bind, "DisplayServer",
         "accessibility_update_set_text_decorations", 1672422386, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Underline_Argument'Address, Strikethrough_Argument'Address, Overline_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Text_Decorations;

   Accessibility_Update_Set_Text_Align_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Text_Align
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment) is
      Id_Argument : aliased constant Godot.RID := Id;
      Align_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Global_Scope.HorizontalAlignment'Enum_Rep (Align);
   begin
      Runtime.Call (Accessibility_Update_Set_Text_Align_Bind, "DisplayServer", "accessibility_update_set_text_align",
         3725995085, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Align_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Text_Align;

   Accessibility_Update_Set_Text_Selection_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Text_Selection
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer) is
      Id_Argument : aliased constant Godot.RID := Id;
      Text_Start_Id_Argument : aliased constant Godot.RID := Text_Start_Id;
      Start_Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Start_Char);
      Text_End_Id_Argument : aliased constant Godot.RID := Text_End_Id;
      End_Char_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (End_Char);
   begin
      Runtime.Call (Accessibility_Update_Set_Text_Selection_Bind, "DisplayServer",
         "accessibility_update_set_text_selection", 3119144029, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Text_Start_Id_Argument'Address, Start_Char_Argument'Address,
         Text_End_Id_Argument'Address, End_Char_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Text_Selection;

   Accessibility_Update_Set_Flag_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Flag
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Flag  : Godot.DisplayServer.AccessibilityFlags;
      Value : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Flag_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.AccessibilityFlags'Enum_Rep (Flag);
      Value_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Value);
   begin
      Runtime.Call (Accessibility_Update_Set_Flag_Bind, "DisplayServer", "accessibility_update_set_flag", 3758675396,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Flag_Argument'Address, Value_Argument'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Flag;

   Accessibility_Update_Set_Classname_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Classname
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Classname : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Classname_Bind, "DisplayServer", "accessibility_update_set_classname",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Classname.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Classname;

   Accessibility_Update_Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Placeholder
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Placeholder_Bind, "DisplayServer",
         "accessibility_update_set_placeholder", 2726140452, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Placeholder.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Placeholder;

   Accessibility_Update_Set_Language_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Language : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Language_Bind, "DisplayServer", "accessibility_update_set_language",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Language.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Language;

   Accessibility_Update_Set_Text_Orientation_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Text_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Vertical_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Vertical);
   begin
      Runtime.Call (Accessibility_Update_Set_Text_Orientation_Bind, "DisplayServer",
         "accessibility_update_set_text_orientation", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Vertical_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Text_Orientation;

   Accessibility_Update_Set_List_Orientation_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_List_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean) is
      Id_Argument : aliased constant Godot.RID := Id;
      Vertical_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Vertical);
   begin
      Runtime.Call (Accessibility_Update_Set_List_Orientation_Bind, "DisplayServer",
         "accessibility_update_set_list_orientation", 1265174801, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Vertical_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Orientation;

   Accessibility_Update_Set_Shortcut_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Shortcut
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Shortcut_Bind, "DisplayServer", "accessibility_update_set_shortcut",
         2726140452, Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Shortcut.Value.Native'Address],
         System.Null_Address);
   end Accessibility_Update_Set_Shortcut;

   Accessibility_Update_Set_Url_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Url
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Url  : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Url_Bind, "DisplayServer", "accessibility_update_set_url", 2726140452,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Url.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Url;

   Accessibility_Update_Set_Role_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Role_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Role_Description_Bind, "DisplayServer",
         "accessibility_update_set_role_description", 2726140452, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Role_Description;

   Accessibility_Update_Set_State_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_State_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_State_Description_Bind, "DisplayServer",
         "accessibility_update_set_state_description", 2726140452, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Description.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_State_Description;

   Accessibility_Update_Set_Color_Value_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Color_Value
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Accessibility_Update_Set_Color_Value_Bind, "DisplayServer",
         "accessibility_update_set_color_value", 2948539648, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Color_Value;

   Accessibility_Update_Set_Background_Color_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Background_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Accessibility_Update_Set_Background_Color_Bind, "DisplayServer",
         "accessibility_update_set_background_color", 2948539648, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Background_Color;

   Accessibility_Update_Set_Foreground_Color_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Foreground_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color) is
      Id_Argument : aliased constant Godot.RID := Id;
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Accessibility_Update_Set_Foreground_Color_Bind, "DisplayServer",
         "accessibility_update_set_foreground_color", 2948539648, Runtime.Not_Null (Godot.Handle (Self)),
         [Id_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Foreground_Color;

   Ime_Get_Selection_Bind : Runtime.Method_Cache;

   function Ime_Get_Selection (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Ime_Get_Selection_Bind, "DisplayServer", "ime_get_selection", 3690982128,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ime_Get_Selection;

   Ime_Get_Text_Bind : Runtime.Method_Cache;

   function Ime_Get_Text (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Ime_Get_Text_Bind, "DisplayServer", "ime_get_text", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Ime_Get_Text;

   Virtual_Keyboard_Show_Bind : Runtime.Method_Cache;

   procedure Virtual_Keyboard_Show
     (Self          : Godot.DisplayServer.DisplayServer;
      Existing_Text : Godot.GString;
      Position      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Type_Value    : Godot.DisplayServer.VirtualKeyboardType := Godot.DisplayServer.KEYBOARD_TYPE_DEFAULT;
      Max_Length    : Integer := -1;
      Cursor_Start  : Integer := -1;
      Cursor_End    : Integer := -1) is
      Position_Argument : aliased constant Godot.Rect2 := Position;
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.VirtualKeyboardType'Enum_Rep (Type_Value);
      Max_Length_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Length);
      Cursor_Start_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cursor_Start);
      Cursor_End_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Cursor_End);
   begin
      Runtime.Call (Virtual_Keyboard_Show_Bind, "DisplayServer", "virtual_keyboard_show", 3042891259,
         Runtime.Not_Null (Godot.Handle (Self)), [Existing_Text.Value.Native'Address, Position_Argument'Address,
         Type_Value_Argument'Address, Max_Length_Argument'Address, Cursor_Start_Argument'Address,
         Cursor_End_Argument'Address], System.Null_Address);
   end Virtual_Keyboard_Show;

   Virtual_Keyboard_Hide_Bind : Runtime.Method_Cache;

   procedure Virtual_Keyboard_Hide (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Virtual_Keyboard_Hide_Bind, "DisplayServer", "virtual_keyboard_hide", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Virtual_Keyboard_Hide;

   Virtual_Keyboard_Get_Height_Bind : Runtime.Method_Cache;

   function Virtual_Keyboard_Get_Height (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Virtual_Keyboard_Get_Height_Bind, "DisplayServer", "virtual_keyboard_get_height", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Virtual_Keyboard_Get_Height;

   Has_Hardware_Keyboard_Bind : Runtime.Method_Cache;

   function Has_Hardware_Keyboard (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Hardware_Keyboard_Bind, "DisplayServer", "has_hardware_keyboard", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Hardware_Keyboard;

   Set_Hardware_Keyboard_Connection_Change_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Hardware_Keyboard_Connection_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Set_Hardware_Keyboard_Connection_Change_Callback_Bind, "DisplayServer",
         "set_hardware_keyboard_connection_change_callback", 1611583062, Runtime.Not_Null (Godot.Handle (Self)),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Set_Hardware_Keyboard_Connection_Change_Callback;

   Cursor_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Cursor_Set_Shape (Self : Godot.DisplayServer.DisplayServer; Shape : Godot.DisplayServer.CursorShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.CursorShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Cursor_Set_Shape_Bind, "DisplayServer", "cursor_set_shape", 2026291549,
         Runtime.Not_Null (Godot.Handle (Self)), [Shape_Argument'Address], System.Null_Address);
   end Cursor_Set_Shape;

   Cursor_Get_Shape_Bind : Runtime.Method_Cache;

   function Cursor_Get_Shape (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.CursorShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Cursor_Get_Shape_Bind, "DisplayServer", "cursor_get_shape", 1087724927,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.DisplayServer.CursorShape'Enum_Val (Result);
   end Cursor_Get_Shape;

   Cursor_Set_Custom_Image_Bind : Runtime.Method_Cache;

   procedure Cursor_Set_Custom_Image
     (Self    : Godot.DisplayServer.DisplayServer;
      Cursor  : Godot.Resource.Resource'Class;
      Shape   : Godot.DisplayServer.CursorShape := Godot.DisplayServer.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Cursor_Argument : aliased constant System.Address := Godot.Handle (Cursor);
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.CursorShape'Enum_Rep (Shape);
      Hotspot_Argument : aliased constant Godot.Vector2 := Hotspot;
   begin
      Runtime.Call (Cursor_Set_Custom_Image_Bind, "DisplayServer", "cursor_set_custom_image", 1816663697,
         Runtime.Not_Null (Godot.Handle (Self)), [Cursor_Argument'Address, Shape_Argument'Address,
         Hotspot_Argument'Address], System.Null_Address);
   end Cursor_Set_Custom_Image;

   Send_Toast_Notification_Bind : Runtime.Method_Cache;

   function Send_Toast_Notification
     (Self     : Godot.DisplayServer.DisplayServer;
      Title    : Godot.GString;
      Text     : Godot.GString;
      Image    : Godot.Texture2D.Texture2D'Class;
      Callback : Godot.Callable) return Integer is
      Image_Argument : aliased constant System.Address := Godot.Handle (Image);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Toast_Notification_Bind, "DisplayServer", "send_toast_notification", 3914862447,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Text.Value.Native'Address,
         Image_Argument'Address, Callback.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Send_Toast_Notification;

   Hide_Toast_Notification_Bind : Runtime.Method_Cache;

   procedure Hide_Toast_Notification (Self : Godot.DisplayServer.DisplayServer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Hide_Toast_Notification_Bind, "DisplayServer", "hide_toast_notification", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Hide_Toast_Notification;

   Get_Swap_Cancel_Ok_Bind : Runtime.Method_Cache;

   function Get_Swap_Cancel_Ok (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Swap_Cancel_Ok_Bind, "DisplayServer", "get_swap_cancel_ok", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Swap_Cancel_Ok;

   Enable_For_Stealing_Focus_Bind : Runtime.Method_Cache;

   procedure Enable_For_Stealing_Focus (Self : Godot.DisplayServer.DisplayServer; Process_Id : Long_Long_Integer) is
      Process_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Process_Id);
   begin
      Runtime.Call (Enable_For_Stealing_Focus_Bind, "DisplayServer", "enable_for_stealing_focus", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Process_Id_Argument'Address], System.Null_Address);
   end Enable_For_Stealing_Focus;

   Dialog_Show_Bind : Runtime.Method_Cache;

   function Dialog_Show
     (Self        : Godot.DisplayServer.DisplayServer;
      Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dialog_Show_Bind, "DisplayServer", "dialog_show", 4115553226,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Description.Value.Native'Address,
         Buttons.Value.Native'Address, Callback.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dialog_Show;

   procedure Dialog_Show
     (Self        : Godot.DisplayServer.DisplayServer;
      Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Dialog_Show (Self => Self, Title => Title,
        Description => Description, Buttons => Buttons, Callback => Callback);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DisplayServer.dialog_show: " & Status_Of_Call'Image;
      end if;
   end Dialog_Show;

   Dialog_Input_Text_Bind : Runtime.Method_Cache;

   function Dialog_Input_Text
     (Self          : Godot.DisplayServer.DisplayServer;
      Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dialog_Input_Text_Bind, "DisplayServer", "dialog_input_text", 3088703427,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Description.Value.Native'Address,
         Existing_Text.Value.Native'Address, Callback.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dialog_Input_Text;

   procedure Dialog_Input_Text
     (Self          : Godot.DisplayServer.DisplayServer;
      Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Dialog_Input_Text (Self => Self, Title => Title,
        Description => Description, Existing_Text => Existing_Text, Callback => Callback);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DisplayServer.dialog_input_text: " & Status_Of_Call'Image;
      end if;
   end Dialog_Input_Text;

   File_Dialog_Show_Bind : Runtime.Method_Cache;

   function File_Dialog_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error is
      Show_Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_Hidden);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.FileDialogMode'Enum_Rep (Mode);
      Parent_Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent_Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (File_Dialog_Show_Bind, "DisplayServer", "file_dialog_show", 1386825884,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Current_Directory.Value.Native'Address,
         Filename.Value.Native'Address, Show_Hidden_Argument'Address, Mode_Argument'Address,
         Filters.Value.Native'Address, Callback.Value.Native'Address, Parent_Window_Id_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end File_Dialog_Show;

   procedure File_Dialog_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := File_Dialog_Show (Self => Self, Title => Title,
        Current_Directory => Current_Directory, Filename => Filename, Show_Hidden => Show_Hidden, Mode => Mode,
        Filters => Filters, Callback => Callback, Parent_Window_Id => Parent_Window_Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DisplayServer.file_dialog_show: " & Status_Of_Call'Image;
      end if;
   end File_Dialog_Show;

   File_Dialog_With_Options_Show_Bind : Runtime.Method_Cache;

   function File_Dialog_With_Options_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error is
      Show_Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Show_Hidden);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.FileDialogMode'Enum_Rep (Mode);
      Parent_Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent_Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (File_Dialog_With_Options_Show_Bind, "DisplayServer", "file_dialog_with_options_show", 1448789813,
         Runtime.Not_Null (Godot.Handle (Self)), [Title.Value.Native'Address, Current_Directory.Value.Native'Address,
         Root.Value.Native'Address, Filename.Value.Native'Address, Show_Hidden_Argument'Address,
         Mode_Argument'Address, Filters.Value.Native'Address, Options.Value.Native'Address,
         Callback.Value.Native'Address, Parent_Window_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end File_Dialog_With_Options_Show;

   procedure File_Dialog_With_Options_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := File_Dialog_With_Options_Show (Self => Self,
        Title => Title, Current_Directory => Current_Directory, Root => Root, Filename => Filename,
        Show_Hidden => Show_Hidden, Mode => Mode, Filters => Filters, Options => Options, Callback => Callback,
        Parent_Window_Id => Parent_Window_Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "DisplayServer.file_dialog_with_options_show: " & Status_Of_Call'Image;
      end if;
   end File_Dialog_With_Options_Show;

   Beep_Bind : Runtime.Method_Cache;

   procedure Beep (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Beep_Bind, "DisplayServer", "beep", 4051624405, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Beep;

   Keyboard_Get_Layout_Count_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Layout_Count_Bind, "DisplayServer", "keyboard_get_layout_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Keyboard_Get_Layout_Count;

   Keyboard_Get_Current_Layout_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Current_Layout (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Current_Layout_Bind, "DisplayServer", "keyboard_get_current_layout", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Keyboard_Get_Current_Layout;

   Keyboard_Set_Current_Layout_Bind : Runtime.Method_Cache;

   procedure Keyboard_Set_Current_Layout (Self : Godot.DisplayServer.DisplayServer; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Keyboard_Set_Current_Layout_Bind, "DisplayServer", "keyboard_set_current_layout", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Keyboard_Set_Current_Layout;

   Keyboard_Get_Layout_Language_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Language
     (Self  : Godot.DisplayServer.DisplayServer;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Keyboard_Get_Layout_Language_Bind, "DisplayServer", "keyboard_get_layout_language", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Keyboard_Get_Layout_Language;

   Keyboard_Get_Layout_Name_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Name (Self : Godot.DisplayServer.DisplayServer; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Keyboard_Get_Layout_Name_Bind, "DisplayServer", "keyboard_get_layout_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Keyboard_Get_Layout_Name;

   Keyboard_Get_Keycode_From_Physical_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Keycode_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Keycode_From_Physical_Bind, "DisplayServer", "keyboard_get_keycode_from_physical",
         3447613187, Runtime.Not_Null (Godot.Handle (Self)), [Keycode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Keyboard_Get_Keycode_From_Physical;

   Keyboard_Get_Label_From_Physical_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Label_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Label_From_Physical_Bind, "DisplayServer", "keyboard_get_label_from_physical",
         3447613187, Runtime.Not_Null (Godot.Handle (Self)), [Keycode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Keyboard_Get_Label_From_Physical;

   Show_Emoji_And_Symbol_Picker_Bind : Runtime.Method_Cache;

   procedure Show_Emoji_And_Symbol_Picker (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Show_Emoji_And_Symbol_Picker_Bind, "DisplayServer", "show_emoji_and_symbol_picker", 4051624405,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show_Emoji_And_Symbol_Picker;

   Color_Picker_Bind : Runtime.Method_Cache;

   function Color_Picker (Self : Godot.DisplayServer.DisplayServer; Callback : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Color_Picker_Bind, "DisplayServer", "color_picker", 151643214,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Color_Picker;

   Process_Events_Bind : Runtime.Method_Cache;

   procedure Process_Events (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Process_Events_Bind, "DisplayServer", "process_events", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Process_Events;

   Force_Process_And_Drop_Events_Bind : Runtime.Method_Cache;

   procedure Force_Process_And_Drop_Events (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Force_Process_And_Drop_Events_Bind, "DisplayServer", "force_process_and_drop_events", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Process_And_Drop_Events;

   Set_Native_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Native_Icon (Self : Godot.DisplayServer.DisplayServer; Filename : Godot.GString) is
   begin
      Runtime.Call (Set_Native_Icon_Bind, "DisplayServer", "set_native_icon", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Filename.Value.Native'Address], System.Null_Address);
   end Set_Native_Icon;

   Set_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Icon (Self : Godot.DisplayServer.DisplayServer; Image_Value : Godot.Image.Image'Class) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
   begin
      Runtime.Call (Set_Icon_Bind, "DisplayServer", "set_icon", 532598488, Runtime.Not_Null (Godot.Handle (Self)),
         [Image_Value_Argument'Address], System.Null_Address);
   end Set_Icon;

   Create_Status_Indicator_Bind : Runtime.Method_Cache;

   function Create_Status_Indicator
     (Self     : Godot.DisplayServer.DisplayServer;
      Icon     : Godot.Texture2D.Texture2D'Class;
      Tooltip  : Godot.GString;
      Callback : Godot.Callable) return Integer is
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Status_Indicator_Bind, "DisplayServer", "create_status_indicator", 1904285171,
         Runtime.Not_Null (Godot.Handle (Self)), [Icon_Argument'Address, Tooltip.Value.Native'Address,
         Callback.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Create_Status_Indicator;

   Status_Indicator_Set_Icon_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Icon
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Integer;
      Icon : Godot.Texture2D.Texture2D'Class) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Status_Indicator_Set_Icon_Bind, "DisplayServer", "status_indicator_set_icon", 666127730,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Status_Indicator_Set_Icon;

   Status_Indicator_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Integer;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Status_Indicator_Set_Tooltip_Bind, "DisplayServer", "status_indicator_set_tooltip", 501894301,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
   end Status_Indicator_Set_Tooltip;

   Status_Indicator_Set_Menu_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Menu
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Menu_Rid : Godot.RID) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Menu_Rid_Argument : aliased constant Godot.RID := Menu_Rid;
   begin
      Runtime.Call (Status_Indicator_Set_Menu_Bind, "DisplayServer", "status_indicator_set_menu", 4040184819,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Menu_Rid_Argument'Address], System.Null_Address);
   end Status_Indicator_Set_Menu;

   Status_Indicator_Set_Callback_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Callback
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Callback : Godot.Callable) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Status_Indicator_Set_Callback_Bind, "DisplayServer", "status_indicator_set_callback", 957362965,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Status_Indicator_Set_Callback;

   Status_Indicator_Get_Rect_Bind : Runtime.Method_Cache;

   function Status_Indicator_Get_Rect (Self : Godot.DisplayServer.DisplayServer; Id : Integer) return Godot.Rect2 is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Status_Indicator_Get_Rect_Bind, "DisplayServer", "status_indicator_get_rect", 3327874267,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Result;
   end Status_Indicator_Get_Rect;

   Delete_Status_Indicator_Bind : Runtime.Method_Cache;

   procedure Delete_Status_Indicator (Self : Godot.DisplayServer.DisplayServer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Delete_Status_Indicator_Bind, "DisplayServer", "delete_status_indicator", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Delete_Status_Indicator;

   Tablet_Get_Driver_Count_Bind : Runtime.Method_Cache;

   function Tablet_Get_Driver_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Tablet_Get_Driver_Count_Bind, "DisplayServer", "tablet_get_driver_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Tablet_Get_Driver_Count;

   Tablet_Get_Driver_Name_Bind : Runtime.Method_Cache;

   function Tablet_Get_Driver_Name (Self : Godot.DisplayServer.DisplayServer; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tablet_Get_Driver_Name_Bind, "DisplayServer", "tablet_get_driver_name", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Tablet_Get_Driver_Name;

   Tablet_Get_Current_Driver_Bind : Runtime.Method_Cache;

   function Tablet_Get_Current_Driver (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tablet_Get_Current_Driver_Bind, "DisplayServer", "tablet_get_current_driver", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Tablet_Get_Current_Driver;

   Tablet_Set_Current_Driver_Bind : Runtime.Method_Cache;

   procedure Tablet_Set_Current_Driver (Self : Godot.DisplayServer.DisplayServer; Name : Godot.GString) is
   begin
      Runtime.Call (Tablet_Set_Current_Driver_Bind, "DisplayServer", "tablet_set_current_driver", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], System.Null_Address);
   end Tablet_Set_Current_Driver;

   Is_Window_Transparency_Available_Bind : Runtime.Method_Cache;

   function Is_Window_Transparency_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Window_Transparency_Available_Bind, "DisplayServer", "is_window_transparency_available",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Window_Transparency_Available;

   Register_Additional_Output_Bind : Runtime.Method_Cache;

   procedure Register_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Register_Additional_Output_Bind, "DisplayServer", "register_additional_output", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Register_Additional_Output;

   Unregister_Additional_Output_Bind : Runtime.Method_Cache;

   procedure Unregister_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Unregister_Additional_Output_Bind, "DisplayServer", "unregister_additional_output", 3975164845,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address], System.Null_Address);
   end Unregister_Additional_Output;

   Has_Additional_Outputs_Bind : Runtime.Method_Cache;

   function Has_Additional_Outputs (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Additional_Outputs_Bind, "DisplayServer", "has_additional_outputs", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Additional_Outputs;

   Is_In_Pip_Mode_Bind : Runtime.Method_Cache;

   function Is_In_Pip_Mode (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Pip_Mode_Bind, "DisplayServer", "is_in_pip_mode", 1885608816,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_In_Pip_Mode;

   Pip_Mode_Enter_Bind : Runtime.Method_Cache;

   procedure Pip_Mode_Enter (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Pip_Mode_Enter_Bind, "DisplayServer", "pip_mode_enter", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Window_Id_Argument'Address], System.Null_Address);
   end Pip_Mode_Enter;

   Pip_Mode_Set_Aspect_Ratio_Bind : Runtime.Method_Cache;

   procedure Pip_Mode_Set_Aspect_Ratio
     (Self        : Godot.DisplayServer.DisplayServer;
      Numerator   : Integer;
      Denominator : Integer;
      Window_Id   : Integer := 0) is
      Numerator_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Numerator);
      Denominator_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Denominator);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Pip_Mode_Set_Aspect_Ratio_Bind, "DisplayServer", "pip_mode_set_aspect_ratio", 3471927553,
         Runtime.Not_Null (Godot.Handle (Self)), [Numerator_Argument'Address, Denominator_Argument'Address,
         Window_Id_Argument'Address], System.Null_Address);
   end Pip_Mode_Set_Aspect_Ratio;

   Pip_Mode_Set_Auto_Enter_On_Background_Bind : Runtime.Method_Cache;

   procedure Pip_Mode_Set_Auto_Enter_On_Background
     (Self                     : Godot.DisplayServer.DisplayServer;
      Auto_Enter_On_Background : Boolean;
      Window_Id                : Integer := 0) is
      Auto_Enter_On_Background_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Auto_Enter_On_Background);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Pip_Mode_Set_Auto_Enter_On_Background_Bind, "DisplayServer",
         "pip_mode_set_auto_enter_on_background", 1661950165, Runtime.Not_Null (Godot.Handle (Self)),
         [Auto_Enter_On_Background_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Pip_Mode_Set_Auto_Enter_On_Background;

   function Has_Feature (Feature_Value : Godot.DisplayServer.Feature) return Boolean is
   begin
      return Has_Feature (Singleton, Feature_Value => Feature_Value);
   end Has_Feature;

   function Get_Name return Godot.GString is
   begin
      return Get_Name (Singleton);
   end Get_Name;

   procedure Help_Set_Search_Callbacks (Search_Callback : Godot.Callable; Action_Callback : Godot.Callable) is
   begin
      Help_Set_Search_Callbacks (Singleton, Search_Callback => Search_Callback, Action_Callback => Action_Callback);
   end Help_Set_Search_Callbacks;

   procedure Global_Menu_Set_Popup_Callbacks
     (Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable) is
   begin
      Global_Menu_Set_Popup_Callbacks (Singleton, Menu_Root => Menu_Root, Open_Callback => Open_Callback,
        Close_Callback => Close_Callback);
   end Global_Menu_Set_Popup_Callbacks;

   function Global_Menu_Add_Submenu_Item
     (Menu_Root : Godot.GString;
      Label     : Godot.GString;
      Submenu   : Godot.GString;
      Index     : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Submenu_Item (Singleton, Menu_Root => Menu_Root, Label => Label, Submenu => Submenu,
        Index => Index);
   end Global_Menu_Add_Submenu_Item;

   function Global_Menu_Add_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Item (Singleton, Menu_Root => Menu_Root, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Item;

   function Global_Menu_Add_Check_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Check_Item (Singleton, Menu_Root => Menu_Root, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Check_Item;

   function Global_Menu_Add_Icon_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Icon_Item (Singleton, Menu_Root => Menu_Root, Icon => Icon, Label => Label,
        Callback => Callback, Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Icon_Item;

   function Global_Menu_Add_Icon_Check_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Icon_Check_Item (Singleton, Menu_Root => Menu_Root, Icon => Icon, Label => Label,
        Callback => Callback, Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Icon_Check_Item;

   function Global_Menu_Add_Radio_Check_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Radio_Check_Item (Singleton, Menu_Root => Menu_Root, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Radio_Check_Item;

   function Global_Menu_Add_Icon_Radio_Check_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Icon_Radio_Check_Item (Singleton, Menu_Root => Menu_Root, Icon => Icon, Label => Label,
        Callback => Callback, Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Icon_Radio_Check_Item;

   function Global_Menu_Add_Multistate_Item
     (Menu_Root     : Godot.GString;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Multistate_Item (Singleton, Menu_Root => Menu_Root, Label => Label,
        Max_States => Max_States, Default_State => Default_State, Callback => Callback, Key_Callback => Key_Callback,
        Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Global_Menu_Add_Multistate_Item;

   function Global_Menu_Add_Separator (Menu_Root : Godot.GString; Index : Integer := -1) return Integer is
   begin
      return Global_Menu_Add_Separator (Singleton, Menu_Root => Menu_Root, Index => Index);
   end Global_Menu_Add_Separator;

   function Global_Menu_Get_Item_Index_From_Text (Menu_Root : Godot.GString; Text : Godot.GString) return Integer is
   begin
      return Global_Menu_Get_Item_Index_From_Text (Singleton, Menu_Root => Menu_Root, Text => Text);
   end Global_Menu_Get_Item_Index_From_Text;

   function Global_Menu_Get_Item_Index_From_Tag (Menu_Root : Godot.GString; Tag : Godot.Variant) return Integer is
   begin
      return Global_Menu_Get_Item_Index_From_Tag (Singleton, Menu_Root => Menu_Root, Tag => Tag);
   end Global_Menu_Get_Item_Index_From_Tag;

   function Global_Menu_Is_Item_Checked (Menu_Root : Godot.GString; Idx : Integer) return Boolean is
   begin
      return Global_Menu_Is_Item_Checked (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Is_Item_Checked;

   function Global_Menu_Is_Item_Checkable (Menu_Root : Godot.GString; Idx : Integer) return Boolean is
   begin
      return Global_Menu_Is_Item_Checkable (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Is_Item_Checkable;

   function Global_Menu_Is_Item_Radio_Checkable (Menu_Root : Godot.GString; Idx : Integer) return Boolean is
   begin
      return Global_Menu_Is_Item_Radio_Checkable (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Is_Item_Radio_Checkable;

   function Global_Menu_Get_Item_Callback (Menu_Root : Godot.GString; Idx : Integer) return Godot.Callable is
   begin
      return Global_Menu_Get_Item_Callback (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Callback;

   function Global_Menu_Get_Item_Key_Callback (Menu_Root : Godot.GString; Idx : Integer) return Godot.Callable is
   begin
      return Global_Menu_Get_Item_Key_Callback (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Key_Callback;

   function Global_Menu_Get_Item_Tag (Menu_Root : Godot.GString; Idx : Integer) return Godot.Variant is
   begin
      return Global_Menu_Get_Item_Tag (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Tag;

   function Global_Menu_Get_Item_Text (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString is
   begin
      return Global_Menu_Get_Item_Text (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Text;

   function Global_Menu_Get_Item_Submenu (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString is
   begin
      return Global_Menu_Get_Item_Submenu (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Submenu;

   function Global_Menu_Get_Item_Accelerator (Menu_Root : Godot.GString; Idx : Integer) return Godot.Global_Scope.Key is
   begin
      return Global_Menu_Get_Item_Accelerator (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Accelerator;

   function Global_Menu_Is_Item_Disabled (Menu_Root : Godot.GString; Idx : Integer) return Boolean is
   begin
      return Global_Menu_Is_Item_Disabled (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Is_Item_Disabled;

   function Global_Menu_Is_Item_Hidden (Menu_Root : Godot.GString; Idx : Integer) return Boolean is
   begin
      return Global_Menu_Is_Item_Hidden (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Is_Item_Hidden;

   function Global_Menu_Get_Item_Tooltip (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString is
   begin
      return Global_Menu_Get_Item_Tooltip (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Tooltip;

   function Global_Menu_Get_Item_State (Menu_Root : Godot.GString; Idx : Integer) return Integer is
   begin
      return Global_Menu_Get_Item_State (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_State;

   function Global_Menu_Get_Item_Max_States (Menu_Root : Godot.GString; Idx : Integer) return Integer is
   begin
      return Global_Menu_Get_Item_Max_States (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Max_States;

   function Global_Menu_Get_Item_Icon
     (Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class is
   begin
      return Global_Menu_Get_Item_Icon (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Icon;

   function Global_Menu_Get_Item_Indentation_Level (Menu_Root : Godot.GString; Idx : Integer) return Integer is
   begin
      return Global_Menu_Get_Item_Indentation_Level (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Get_Item_Indentation_Level;

   procedure Global_Menu_Set_Item_Checked
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checked   : Boolean) is
   begin
      Global_Menu_Set_Item_Checked (Singleton, Menu_Root => Menu_Root, Idx => Idx, Checked => Checked);
   end Global_Menu_Set_Item_Checked;

   procedure Global_Menu_Set_Item_Checkable
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean) is
   begin
      Global_Menu_Set_Item_Checkable (Singleton, Menu_Root => Menu_Root, Idx => Idx, Checkable => Checkable);
   end Global_Menu_Set_Item_Checkable;

   procedure Global_Menu_Set_Item_Radio_Checkable
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean) is
   begin
      Global_Menu_Set_Item_Radio_Checkable (Singleton, Menu_Root => Menu_Root, Idx => Idx, Checkable => Checkable);
   end Global_Menu_Set_Item_Radio_Checkable;

   procedure Global_Menu_Set_Item_Callback
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable) is
   begin
      Global_Menu_Set_Item_Callback (Singleton, Menu_Root => Menu_Root, Idx => Idx, Callback => Callback);
   end Global_Menu_Set_Item_Callback;

   procedure Global_Menu_Set_Item_Hover_Callbacks
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable) is
   begin
      Global_Menu_Set_Item_Hover_Callbacks (Singleton, Menu_Root => Menu_Root, Idx => Idx, Callback => Callback);
   end Global_Menu_Set_Item_Hover_Callbacks;

   procedure Global_Menu_Set_Item_Key_Callback
     (Menu_Root    : Godot.GString;
      Idx          : Integer;
      Key_Callback : Godot.Callable) is
   begin
      Global_Menu_Set_Item_Key_Callback (Singleton, Menu_Root => Menu_Root, Idx => Idx, Key_Callback => Key_Callback);
   end Global_Menu_Set_Item_Key_Callback;

   procedure Global_Menu_Set_Item_Tag
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Tag       : Godot.Variant) is
   begin
      Global_Menu_Set_Item_Tag (Singleton, Menu_Root => Menu_Root, Idx => Idx, Tag => Tag);
   end Global_Menu_Set_Item_Tag;

   procedure Global_Menu_Set_Item_Text
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Text      : Godot.GString) is
   begin
      Global_Menu_Set_Item_Text (Singleton, Menu_Root => Menu_Root, Idx => Idx, Text => Text);
   end Global_Menu_Set_Item_Text;

   procedure Global_Menu_Set_Item_Submenu
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Submenu   : Godot.GString) is
   begin
      Global_Menu_Set_Item_Submenu (Singleton, Menu_Root => Menu_Root, Idx => Idx, Submenu => Submenu);
   end Global_Menu_Set_Item_Submenu;

   procedure Global_Menu_Set_Item_Accelerator
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key) is
   begin
      Global_Menu_Set_Item_Accelerator (Singleton, Menu_Root => Menu_Root, Idx => Idx, Keycode => Keycode);
   end Global_Menu_Set_Item_Accelerator;

   procedure Global_Menu_Set_Item_Disabled
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Disabled  : Boolean) is
   begin
      Global_Menu_Set_Item_Disabled (Singleton, Menu_Root => Menu_Root, Idx => Idx, Disabled => Disabled);
   end Global_Menu_Set_Item_Disabled;

   procedure Global_Menu_Set_Item_Hidden
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Hidden    : Boolean) is
   begin
      Global_Menu_Set_Item_Hidden (Singleton, Menu_Root => Menu_Root, Idx => Idx, Hidden => Hidden);
   end Global_Menu_Set_Item_Hidden;

   procedure Global_Menu_Set_Item_Tooltip
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Tooltip   : Godot.GString) is
   begin
      Global_Menu_Set_Item_Tooltip (Singleton, Menu_Root => Menu_Root, Idx => Idx, Tooltip => Tooltip);
   end Global_Menu_Set_Item_Tooltip;

   procedure Global_Menu_Set_Item_State
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      State     : Integer) is
   begin
      Global_Menu_Set_Item_State (Singleton, Menu_Root => Menu_Root, Idx => Idx, State => State);
   end Global_Menu_Set_Item_State;

   procedure Global_Menu_Set_Item_Max_States
     (Menu_Root  : Godot.GString;
      Idx        : Integer;
      Max_States : Integer) is
   begin
      Global_Menu_Set_Item_Max_States (Singleton, Menu_Root => Menu_Root, Idx => Idx, Max_States => Max_States);
   end Global_Menu_Set_Item_Max_States;

   procedure Global_Menu_Set_Item_Icon
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class) is
   begin
      Global_Menu_Set_Item_Icon (Singleton, Menu_Root => Menu_Root, Idx => Idx, Icon => Icon);
   end Global_Menu_Set_Item_Icon;

   procedure Global_Menu_Set_Item_Indentation_Level
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Level     : Integer) is
   begin
      Global_Menu_Set_Item_Indentation_Level (Singleton, Menu_Root => Menu_Root, Idx => Idx, Level => Level);
   end Global_Menu_Set_Item_Indentation_Level;

   function Global_Menu_Get_Item_Count (Menu_Root : Godot.GString) return Integer is
   begin
      return Global_Menu_Get_Item_Count (Singleton, Menu_Root => Menu_Root);
   end Global_Menu_Get_Item_Count;

   procedure Global_Menu_Remove_Item (Menu_Root : Godot.GString; Idx : Integer) is
   begin
      Global_Menu_Remove_Item (Singleton, Menu_Root => Menu_Root, Idx => Idx);
   end Global_Menu_Remove_Item;

   procedure Global_Menu_Clear (Menu_Root : Godot.GString) is
   begin
      Global_Menu_Clear (Singleton, Menu_Root => Menu_Root);
   end Global_Menu_Clear;

   function Global_Menu_Get_System_Menu_Roots return Godot.Dictionary is
   begin
      return Global_Menu_Get_System_Menu_Roots (Singleton);
   end Global_Menu_Get_System_Menu_Roots;

   function Tts_Is_Speaking return Boolean is
   begin
      return Tts_Is_Speaking (Singleton);
   end Tts_Is_Speaking;

   function Tts_Is_Paused return Boolean is
   begin
      return Tts_Is_Paused (Singleton);
   end Tts_Is_Paused;

   function Tts_Get_Voices return Godot.GArray is
   begin
      return Tts_Get_Voices (Singleton);
   end Tts_Get_Voices;

   function Tts_Get_Voices_For_Language (Language : Godot.GString) return Godot.PackedStringArray is
   begin
      return Tts_Get_Voices_For_Language (Singleton, Language => Language);
   end Tts_Get_Voices_For_Language;

   procedure Tts_Speak
     (Text         : Godot.GString;
      Voice        : Godot.GString;
      Volume       : Integer := 50;
      Pitch        : Float := 1.0;
      Rate         : Float := 1.0;
      Utterance_Id : Long_Long_Integer := 0;
      Interrupt    : Boolean := False) is
   begin
      Tts_Speak (Singleton, Text => Text, Voice => Voice, Volume => Volume, Pitch => Pitch, Rate => Rate,
        Utterance_Id => Utterance_Id, Interrupt => Interrupt);
   end Tts_Speak;

   procedure Tts_Pause is
   begin
      Tts_Pause (Singleton);
   end Tts_Pause;

   procedure Tts_Resume is
   begin
      Tts_Resume (Singleton);
   end Tts_Resume;

   procedure Tts_Stop is
   begin
      Tts_Stop (Singleton);
   end Tts_Stop;

   procedure Tts_Set_Utterance_Callback
     (Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable) is
   begin
      Tts_Set_Utterance_Callback (Singleton, Event => Event, Callable_Value => Callable_Value);
   end Tts_Set_Utterance_Callback;

   function Is_Dark_Mode_Supported return Boolean is
   begin
      return Is_Dark_Mode_Supported (Singleton);
   end Is_Dark_Mode_Supported;

   function Is_Dark_Mode return Boolean is
   begin
      return Is_Dark_Mode (Singleton);
   end Is_Dark_Mode;

   function Get_Accent_Color return Godot.Color is
   begin
      return Get_Accent_Color (Singleton);
   end Get_Accent_Color;

   function Get_Base_Color return Godot.Color is
   begin
      return Get_Base_Color (Singleton);
   end Get_Base_Color;

   procedure Set_System_Theme_Change_Callback (Callable_Value : Godot.Callable) is
   begin
      Set_System_Theme_Change_Callback (Singleton, Callable_Value => Callable_Value);
   end Set_System_Theme_Change_Callback;

   procedure Mouse_Set_Mode (Mouse_Mode : Godot.DisplayServer.MouseMode) is
   begin
      Mouse_Set_Mode (Singleton, Mouse_Mode => Mouse_Mode);
   end Mouse_Set_Mode;

   function Mouse_Get_Mode return Godot.DisplayServer.MouseMode is
   begin
      return Mouse_Get_Mode (Singleton);
   end Mouse_Get_Mode;

   procedure Warp_Mouse (Position : Godot.Vector2i) is
   begin
      Warp_Mouse (Singleton, Position => Position);
   end Warp_Mouse;

   function Mouse_Get_Position return Godot.Vector2i is
   begin
      return Mouse_Get_Position (Singleton);
   end Mouse_Get_Position;

   function Mouse_Get_Button_State return Godot.Global_Scope.MouseButtonMask is
   begin
      return Mouse_Get_Button_State (Singleton);
   end Mouse_Get_Button_State;

   procedure Clipboard_Set (Clipboard : Godot.GString) is
   begin
      Clipboard_Set (Singleton, Clipboard => Clipboard);
   end Clipboard_Set;

   function Clipboard_Get return Godot.GString is
   begin
      return Clipboard_Get (Singleton);
   end Clipboard_Get;

   function Clipboard_Get_Image return Godot.Image.Image'Class is
   begin
      return Clipboard_Get_Image (Singleton);
   end Clipboard_Get_Image;

   function Clipboard_Has return Boolean is
   begin
      return Clipboard_Has (Singleton);
   end Clipboard_Has;

   function Clipboard_Has_Image return Boolean is
   begin
      return Clipboard_Has_Image (Singleton);
   end Clipboard_Has_Image;

   procedure Clipboard_Set_Primary (Clipboard_Primary : Godot.GString) is
   begin
      Clipboard_Set_Primary (Singleton, Clipboard_Primary => Clipboard_Primary);
   end Clipboard_Set_Primary;

   function Clipboard_Get_Primary return Godot.GString is
   begin
      return Clipboard_Get_Primary (Singleton);
   end Clipboard_Get_Primary;

   function Get_Display_Cutouts (Screen : Integer := -1) return Godot.GArray is
   begin
      return Get_Display_Cutouts (Singleton, Screen => Screen);
   end Get_Display_Cutouts;

   function Get_Display_Safe_Area (Screen : Integer := -1) return Godot.Rect2i is
   begin
      return Get_Display_Safe_Area (Singleton, Screen => Screen);
   end Get_Display_Safe_Area;

   function Get_Screen_Count return Integer is
   begin
      return Get_Screen_Count (Singleton);
   end Get_Screen_Count;

   function Get_Primary_Screen return Integer is
   begin
      return Get_Primary_Screen (Singleton);
   end Get_Primary_Screen;

   function Get_Keyboard_Focus_Screen return Integer is
   begin
      return Get_Keyboard_Focus_Screen (Singleton);
   end Get_Keyboard_Focus_Screen;

   function Get_Screen_From_Rect (Rect : Godot.Rect2) return Integer is
   begin
      return Get_Screen_From_Rect (Singleton, Rect => Rect);
   end Get_Screen_From_Rect;

   function Screen_Get_Position (Screen : Integer := -1) return Godot.Vector2i is
   begin
      return Screen_Get_Position (Singleton, Screen => Screen);
   end Screen_Get_Position;

   function Screen_Get_Size (Screen : Integer := -1) return Godot.Vector2i is
   begin
      return Screen_Get_Size (Singleton, Screen => Screen);
   end Screen_Get_Size;

   function Screen_Get_Usable_Rect (Screen : Integer := -1) return Godot.Rect2i is
   begin
      return Screen_Get_Usable_Rect (Singleton, Screen => Screen);
   end Screen_Get_Usable_Rect;

   function Screen_Get_Dpi (Screen : Integer := -1) return Integer is
   begin
      return Screen_Get_Dpi (Singleton, Screen => Screen);
   end Screen_Get_Dpi;

   function Screen_Get_Scale (Screen : Integer := -1) return Float is
   begin
      return Screen_Get_Scale (Singleton, Screen => Screen);
   end Screen_Get_Scale;

   function Is_Touchscreen_Available return Boolean is
   begin
      return Is_Touchscreen_Available (Singleton);
   end Is_Touchscreen_Available;

   function Screen_Get_Max_Scale return Float is
   begin
      return Screen_Get_Max_Scale (Singleton);
   end Screen_Get_Max_Scale;

   function Screen_Get_Refresh_Rate (Screen : Integer := -1) return Float is
   begin
      return Screen_Get_Refresh_Rate (Singleton, Screen => Screen);
   end Screen_Get_Refresh_Rate;

   function Screen_Get_Pixel (Position : Godot.Vector2i) return Godot.Color is
   begin
      return Screen_Get_Pixel (Singleton, Position => Position);
   end Screen_Get_Pixel;

   function Screen_Get_Image (Screen : Integer := -1) return Godot.Image.Image'Class is
   begin
      return Screen_Get_Image (Singleton, Screen => Screen);
   end Screen_Get_Image;

   function Screen_Get_Image_Rect (Rect : Godot.Rect2i) return Godot.Image.Image'Class is
   begin
      return Screen_Get_Image_Rect (Singleton, Rect => Rect);
   end Screen_Get_Image_Rect;

   procedure Screen_Set_Orientation (Orientation : Godot.DisplayServer.ScreenOrientation; Screen : Integer := -1) is
   begin
      Screen_Set_Orientation (Singleton, Orientation => Orientation, Screen => Screen);
   end Screen_Set_Orientation;

   function Screen_Get_Orientation (Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation is
   begin
      return Screen_Get_Orientation (Singleton, Screen => Screen);
   end Screen_Get_Orientation;

   procedure Screen_Set_Keep_On (Enable : Boolean) is
   begin
      Screen_Set_Keep_On (Singleton, Enable => Enable);
   end Screen_Set_Keep_On;

   function Screen_Is_Kept_On return Boolean is
   begin
      return Screen_Is_Kept_On (Singleton);
   end Screen_Is_Kept_On;

   function Get_Window_List return Godot.PackedInt32Array is
   begin
      return Get_Window_List (Singleton);
   end Get_Window_List;

   function Get_Window_At_Screen_Position (Position : Godot.Vector2i) return Integer is
   begin
      return Get_Window_At_Screen_Position (Singleton, Position => Position);
   end Get_Window_At_Screen_Position;

   function Window_Get_Native_Handle
     (Handle_Type : Godot.DisplayServer.HandleType;
      Window_Id   : Integer := 0) return Long_Long_Integer is
   begin
      return Window_Get_Native_Handle (Singleton, Handle_Type => Handle_Type, Window_Id => Window_Id);
   end Window_Get_Native_Handle;

   function Window_Get_Active_Popup return Integer is
   begin
      return Window_Get_Active_Popup (Singleton);
   end Window_Get_Active_Popup;

   procedure Window_Set_Popup_Safe_Rect (Window : Integer; Rect : Godot.Rect2i) is
   begin
      Window_Set_Popup_Safe_Rect (Singleton, Window => Window, Rect => Rect);
   end Window_Set_Popup_Safe_Rect;

   function Window_Get_Popup_Safe_Rect (Window : Integer) return Godot.Rect2i is
   begin
      return Window_Get_Popup_Safe_Rect (Singleton, Window => Window);
   end Window_Get_Popup_Safe_Rect;

   procedure Window_Set_Title (Title : Godot.GString; Window_Id : Integer := 0) is
   begin
      Window_Set_Title (Singleton, Title => Title, Window_Id => Window_Id);
   end Window_Set_Title;

   function Window_Get_Title_Size (Title : Godot.GString; Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Title_Size (Singleton, Title => Title, Window_Id => Window_Id);
   end Window_Get_Title_Size;

   procedure Window_Set_Mouse_Passthrough (Region : Godot.PackedVector2Array; Window_Id : Integer := 0) is
   begin
      Window_Set_Mouse_Passthrough (Singleton, Region => Region, Window_Id => Window_Id);
   end Window_Set_Mouse_Passthrough;

   function Window_Get_Current_Screen (Window_Id : Integer := 0) return Integer is
   begin
      return Window_Get_Current_Screen (Singleton, Window_Id => Window_Id);
   end Window_Get_Current_Screen;

   procedure Window_Set_Current_Screen (Screen : Integer; Window_Id : Integer := 0) is
   begin
      Window_Set_Current_Screen (Singleton, Screen => Screen, Window_Id => Window_Id);
   end Window_Set_Current_Screen;

   function Window_Get_Position (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Position (Singleton, Window_Id => Window_Id);
   end Window_Get_Position;

   function Window_Get_Position_With_Decorations (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Position_With_Decorations (Singleton, Window_Id => Window_Id);
   end Window_Get_Position_With_Decorations;

   procedure Window_Set_Position (Position : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Position (Singleton, Position => Position, Window_Id => Window_Id);
   end Window_Set_Position;

   function Window_Get_Size (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Size (Singleton, Window_Id => Window_Id);
   end Window_Get_Size;

   procedure Window_Set_Size (Size : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Size (Singleton, Size => Size, Window_Id => Window_Id);
   end Window_Set_Size;

   procedure Window_Set_Rect_Changed_Callback (Callback : Godot.Callable; Window_Id : Integer := 0) is
   begin
      Window_Set_Rect_Changed_Callback (Singleton, Callback => Callback, Window_Id => Window_Id);
   end Window_Set_Rect_Changed_Callback;

   procedure Window_Set_Window_Event_Callback (Callback : Godot.Callable; Window_Id : Integer := 0) is
   begin
      Window_Set_Window_Event_Callback (Singleton, Callback => Callback, Window_Id => Window_Id);
   end Window_Set_Window_Event_Callback;

   procedure Window_Set_Input_Event_Callback (Callback : Godot.Callable; Window_Id : Integer := 0) is
   begin
      Window_Set_Input_Event_Callback (Singleton, Callback => Callback, Window_Id => Window_Id);
   end Window_Set_Input_Event_Callback;

   procedure Window_Set_Input_Text_Callback (Callback : Godot.Callable; Window_Id : Integer := 0) is
   begin
      Window_Set_Input_Text_Callback (Singleton, Callback => Callback, Window_Id => Window_Id);
   end Window_Set_Input_Text_Callback;

   procedure Window_Set_Drop_Files_Callback (Callback : Godot.Callable; Window_Id : Integer := 0) is
   begin
      Window_Set_Drop_Files_Callback (Singleton, Callback => Callback, Window_Id => Window_Id);
   end Window_Set_Drop_Files_Callback;

   function Window_Get_Attached_Instance_Id (Window_Id : Integer := 0) return Interfaces.Unsigned_64 is
   begin
      return Window_Get_Attached_Instance_Id (Singleton, Window_Id => Window_Id);
   end Window_Get_Attached_Instance_Id;

   function Window_Get_Max_Size (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Max_Size (Singleton, Window_Id => Window_Id);
   end Window_Get_Max_Size;

   procedure Window_Set_Max_Size (Max_Size : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Max_Size (Singleton, Max_Size => Max_Size, Window_Id => Window_Id);
   end Window_Set_Max_Size;

   function Window_Get_Min_Size (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Min_Size (Singleton, Window_Id => Window_Id);
   end Window_Get_Min_Size;

   procedure Window_Set_Min_Size (Min_Size : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Min_Size (Singleton, Min_Size => Min_Size, Window_Id => Window_Id);
   end Window_Set_Min_Size;

   function Window_Get_Size_With_Decorations (Window_Id : Integer := 0) return Godot.Vector2i is
   begin
      return Window_Get_Size_With_Decorations (Singleton, Window_Id => Window_Id);
   end Window_Get_Size_With_Decorations;

   function Window_Get_Mode (Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode is
   begin
      return Window_Get_Mode (Singleton, Window_Id => Window_Id);
   end Window_Get_Mode;

   procedure Window_Set_Mode (Mode : Godot.DisplayServer.WindowMode; Window_Id : Integer := 0) is
   begin
      Window_Set_Mode (Singleton, Mode => Mode, Window_Id => Window_Id);
   end Window_Set_Mode;

   procedure Window_Set_Flag
     (Flag      : Godot.DisplayServer.WindowFlags;
      Enabled   : Boolean;
      Window_Id : Integer := 0) is
   begin
      Window_Set_Flag (Singleton, Flag => Flag, Enabled => Enabled, Window_Id => Window_Id);
   end Window_Set_Flag;

   function Window_Get_Flag (Flag : Godot.DisplayServer.WindowFlags; Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Get_Flag (Singleton, Flag => Flag, Window_Id => Window_Id);
   end Window_Get_Flag;

   procedure Window_Set_Icon (Icon : Godot.Image.Image'Class; Window_Id : Integer := 0) is
   begin
      Window_Set_Icon (Singleton, Icon => Icon, Window_Id => Window_Id);
   end Window_Set_Icon;

   procedure Window_Set_Window_Buttons_Offset (Offset : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Window_Buttons_Offset (Singleton, Offset => Offset, Window_Id => Window_Id);
   end Window_Set_Window_Buttons_Offset;

   function Window_Get_Safe_Title_Margins (Window_Id : Integer := 0) return Godot.Vector3i is
   begin
      return Window_Get_Safe_Title_Margins (Singleton, Window_Id => Window_Id);
   end Window_Get_Safe_Title_Margins;

   procedure Window_Request_Attention (Window_Id : Integer := 0) is
   begin
      Window_Request_Attention (Singleton, Window_Id => Window_Id);
   end Window_Request_Attention;

   procedure Window_Set_Taskbar_Progress_Value (Value : Float; Window_Id : Integer := 0) is
   begin
      Window_Set_Taskbar_Progress_Value (Singleton, Value => Value, Window_Id => Window_Id);
   end Window_Set_Taskbar_Progress_Value;

   procedure Window_Set_Taskbar_Progress_State (State : Godot.DisplayServer.ProgressState; Window_Id : Integer := 0) is
   begin
      Window_Set_Taskbar_Progress_State (Singleton, State => State, Window_Id => Window_Id);
   end Window_Set_Taskbar_Progress_State;

   procedure Window_Move_To_Foreground (Window_Id : Integer := 0) is
   begin
      Window_Move_To_Foreground (Singleton, Window_Id => Window_Id);
   end Window_Move_To_Foreground;

   function Window_Is_Focused (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Is_Focused (Singleton, Window_Id => Window_Id);
   end Window_Is_Focused;

   function Window_Can_Draw (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Can_Draw (Singleton, Window_Id => Window_Id);
   end Window_Can_Draw;

   procedure Window_Set_Transient (Window_Id : Integer; Parent_Window_Id : Integer) is
   begin
      Window_Set_Transient (Singleton, Window_Id => Window_Id, Parent_Window_Id => Parent_Window_Id);
   end Window_Set_Transient;

   procedure Window_Set_Exclusive (Window_Id : Integer; Exclusive : Boolean) is
   begin
      Window_Set_Exclusive (Singleton, Window_Id => Window_Id, Exclusive => Exclusive);
   end Window_Set_Exclusive;

   procedure Window_Set_Ime_Active (Active : Boolean; Window_Id : Integer := 0) is
   begin
      Window_Set_Ime_Active (Singleton, Active => Active, Window_Id => Window_Id);
   end Window_Set_Ime_Active;

   procedure Window_Set_Ime_Position (Position : Godot.Vector2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Ime_Position (Singleton, Position => Position, Window_Id => Window_Id);
   end Window_Set_Ime_Position;

   procedure Window_Set_Ime_Rect (Rect : Godot.Rect2i; Window_Id : Integer := 0) is
   begin
      Window_Set_Ime_Rect (Singleton, Rect => Rect, Window_Id => Window_Id);
   end Window_Set_Ime_Rect;

   procedure Window_Set_Vsync_Mode (Vsync_Mode : Godot.DisplayServer.VSyncMode; Window_Id : Integer := 0) is
   begin
      Window_Set_Vsync_Mode (Singleton, Vsync_Mode => Vsync_Mode, Window_Id => Window_Id);
   end Window_Set_Vsync_Mode;

   function Window_Get_Vsync_Mode (Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode is
   begin
      return Window_Get_Vsync_Mode (Singleton, Window_Id => Window_Id);
   end Window_Get_Vsync_Mode;

   function Window_Is_Hdr_Output_Supported (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Is_Hdr_Output_Supported (Singleton, Window_Id => Window_Id);
   end Window_Is_Hdr_Output_Supported;

   procedure Window_Request_Hdr_Output (Enable : Boolean; Window_Id : Integer := 0) is
   begin
      Window_Request_Hdr_Output (Singleton, Enable => Enable, Window_Id => Window_Id);
   end Window_Request_Hdr_Output;

   function Window_Is_Hdr_Output_Requested (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Is_Hdr_Output_Requested (Singleton, Window_Id => Window_Id);
   end Window_Is_Hdr_Output_Requested;

   function Window_Is_Hdr_Output_Enabled (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Is_Hdr_Output_Enabled (Singleton, Window_Id => Window_Id);
   end Window_Is_Hdr_Output_Enabled;

   procedure Window_Set_Hdr_Output_Reference_Luminance (Reference_Luminance : Float; Window_Id : Integer := 0) is
   begin
      Window_Set_Hdr_Output_Reference_Luminance (Singleton, Reference_Luminance => Reference_Luminance,
        Window_Id => Window_Id);
   end Window_Set_Hdr_Output_Reference_Luminance;

   function Window_Get_Hdr_Output_Reference_Luminance (Window_Id : Integer := 0) return Float is
   begin
      return Window_Get_Hdr_Output_Reference_Luminance (Singleton, Window_Id => Window_Id);
   end Window_Get_Hdr_Output_Reference_Luminance;

   function Window_Get_Hdr_Output_Current_Reference_Luminance (Window_Id : Integer := 0) return Float is
   begin
      return Window_Get_Hdr_Output_Current_Reference_Luminance (Singleton, Window_Id => Window_Id);
   end Window_Get_Hdr_Output_Current_Reference_Luminance;

   procedure Window_Set_Hdr_Output_Max_Luminance (Max_Luminance : Float; Window_Id : Integer := 0) is
   begin
      Window_Set_Hdr_Output_Max_Luminance (Singleton, Max_Luminance => Max_Luminance, Window_Id => Window_Id);
   end Window_Set_Hdr_Output_Max_Luminance;

   function Window_Get_Hdr_Output_Max_Luminance (Window_Id : Integer := 0) return Float is
   begin
      return Window_Get_Hdr_Output_Max_Luminance (Singleton, Window_Id => Window_Id);
   end Window_Get_Hdr_Output_Max_Luminance;

   function Window_Get_Hdr_Output_Current_Max_Luminance (Window_Id : Integer := 0) return Float is
   begin
      return Window_Get_Hdr_Output_Current_Max_Luminance (Singleton, Window_Id => Window_Id);
   end Window_Get_Hdr_Output_Current_Max_Luminance;

   function Window_Get_Output_Max_Linear_Value (Window_Id : Integer := 0) return Float is
   begin
      return Window_Get_Output_Max_Linear_Value (Singleton, Window_Id => Window_Id);
   end Window_Get_Output_Max_Linear_Value;

   function Window_Is_Maximize_Allowed (Window_Id : Integer := 0) return Boolean is
   begin
      return Window_Is_Maximize_Allowed (Singleton, Window_Id => Window_Id);
   end Window_Is_Maximize_Allowed;

   function Window_Maximize_On_Title_Dbl_Click return Boolean is
   begin
      return Window_Maximize_On_Title_Dbl_Click (Singleton);
   end Window_Maximize_On_Title_Dbl_Click;

   function Window_Minimize_On_Title_Dbl_Click return Boolean is
   begin
      return Window_Minimize_On_Title_Dbl_Click (Singleton);
   end Window_Minimize_On_Title_Dbl_Click;

   procedure Window_Start_Drag (Window_Id : Integer := 0) is
   begin
      Window_Start_Drag (Singleton, Window_Id => Window_Id);
   end Window_Start_Drag;

   procedure Window_Start_Resize (Edge : Godot.DisplayServer.WindowResizeEdge; Window_Id : Integer := 0) is
   begin
      Window_Start_Resize (Singleton, Edge => Edge, Window_Id => Window_Id);
   end Window_Start_Resize;

   procedure Window_Set_Color (Color_Value : Godot.Color) is
   begin
      Window_Set_Color (Singleton, Color_Value => Color_Value);
   end Window_Set_Color;

   function Accessibility_Should_Increase_Contrast return Integer is
   begin
      return Accessibility_Should_Increase_Contrast (Singleton);
   end Accessibility_Should_Increase_Contrast;

   function Accessibility_Should_Reduce_Animation return Integer is
   begin
      return Accessibility_Should_Reduce_Animation (Singleton);
   end Accessibility_Should_Reduce_Animation;

   function Accessibility_Should_Reduce_Transparency return Integer is
   begin
      return Accessibility_Should_Reduce_Transparency (Singleton);
   end Accessibility_Should_Reduce_Transparency;

   function Accessibility_Screen_Reader_Active return Integer is
   begin
      return Accessibility_Screen_Reader_Active (Singleton);
   end Accessibility_Screen_Reader_Active;

   function Accessibility_Create_Element
     (Window_Id : Integer;
      Role      : Godot.DisplayServer.AccessibilityRole) return Godot.RID is
   begin
      return Accessibility_Create_Element (Singleton, Window_Id => Window_Id, Role => Role);
   end Accessibility_Create_Element;

   function Accessibility_Create_Sub_Element
     (Parent_Rid : Godot.RID;
      Role       : Godot.DisplayServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID is
   begin
      return Accessibility_Create_Sub_Element (Singleton, Parent_Rid => Parent_Rid, Role => Role,
        Insert_Pos => Insert_Pos);
   end Accessibility_Create_Sub_Element;

   function Accessibility_Create_Sub_Text_Edit_Elements
     (Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID is
   begin
      return Accessibility_Create_Sub_Text_Edit_Elements (Singleton, Parent_Rid => Parent_Rid,
        Shaped_Text => Shaped_Text, Min_Height => Min_Height, Insert_Pos => Insert_Pos, Is_Last_Line => Is_Last_Line);
   end Accessibility_Create_Sub_Text_Edit_Elements;

   function Accessibility_Has_Element (Id : Godot.RID) return Boolean is
   begin
      return Accessibility_Has_Element (Singleton, Id => Id);
   end Accessibility_Has_Element;

   procedure Accessibility_Free_Element (Id : Godot.RID) is
   begin
      Accessibility_Free_Element (Singleton, Id => Id);
   end Accessibility_Free_Element;

   procedure Accessibility_Element_Set_Meta (Id : Godot.RID; Meta : Godot.Variant) is
   begin
      Accessibility_Element_Set_Meta (Singleton, Id => Id, Meta => Meta);
   end Accessibility_Element_Set_Meta;

   function Accessibility_Element_Get_Meta (Id : Godot.RID) return Godot.Variant is
   begin
      return Accessibility_Element_Get_Meta (Singleton, Id => Id);
   end Accessibility_Element_Get_Meta;

   procedure Accessibility_Set_Window_Rect
     (Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2) is
   begin
      Accessibility_Set_Window_Rect (Singleton, Window_Id => Window_Id, Rect_Out => Rect_Out, Rect_In => Rect_In);
   end Accessibility_Set_Window_Rect;

   procedure Accessibility_Set_Window_Focused (Window_Id : Integer; Focused : Boolean) is
   begin
      Accessibility_Set_Window_Focused (Singleton, Window_Id => Window_Id, Focused => Focused);
   end Accessibility_Set_Window_Focused;

   procedure Accessibility_Update_Set_Focus (Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Focus (Singleton, Id => Id);
   end Accessibility_Update_Set_Focus;

   function Accessibility_Get_Window_Root (Window_Id : Integer) return Godot.RID is
   begin
      return Accessibility_Get_Window_Root (Singleton, Window_Id => Window_Id);
   end Accessibility_Get_Window_Root;

   procedure Accessibility_Update_Set_Role (Id : Godot.RID; Role : Godot.DisplayServer.AccessibilityRole) is
   begin
      Accessibility_Update_Set_Role (Singleton, Id => Id, Role => Role);
   end Accessibility_Update_Set_Role;

   procedure Accessibility_Update_Set_Name (Id : Godot.RID; Name : Godot.GString) is
   begin
      Accessibility_Update_Set_Name (Singleton, Id => Id, Name => Name);
   end Accessibility_Update_Set_Name;

   procedure Accessibility_Update_Set_Extra_Info (Id : Godot.RID; Name : Godot.GString) is
   begin
      Accessibility_Update_Set_Extra_Info (Singleton, Id => Id, Name => Name);
   end Accessibility_Update_Set_Extra_Info;

   procedure Accessibility_Update_Set_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Accessibility_Update_Set_Description (Singleton, Id => Id, Description => Description);
   end Accessibility_Update_Set_Description;

   procedure Accessibility_Update_Set_Value (Id : Godot.RID; Value : Godot.GString) is
   begin
      Accessibility_Update_Set_Value (Singleton, Id => Id, Value => Value);
   end Accessibility_Update_Set_Value;

   procedure Accessibility_Update_Set_Tooltip (Id : Godot.RID; Tooltip : Godot.GString) is
   begin
      Accessibility_Update_Set_Tooltip (Singleton, Id => Id, Tooltip => Tooltip);
   end Accessibility_Update_Set_Tooltip;

   procedure Accessibility_Update_Set_Bounds (Id : Godot.RID; Rect : Godot.Rect2) is
   begin
      Accessibility_Update_Set_Bounds (Singleton, Id => Id, Rect => Rect);
   end Accessibility_Update_Set_Bounds;

   procedure Accessibility_Update_Set_Transform (Id : Godot.RID; Transform : Godot.Transform2D) is
   begin
      Accessibility_Update_Set_Transform (Singleton, Id => Id, Transform => Transform);
   end Accessibility_Update_Set_Transform;

   procedure Accessibility_Update_Add_Child (Id : Godot.RID; Child_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Child (Singleton, Id => Id, Child_Id => Child_Id);
   end Accessibility_Update_Add_Child;

   procedure Accessibility_Update_Add_Related_Controls (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Controls (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Controls;

   procedure Accessibility_Update_Add_Related_Details (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Details (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Details;

   procedure Accessibility_Update_Add_Related_Described_By (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Described_By (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Described_By;

   procedure Accessibility_Update_Add_Related_Flow_To (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Flow_To (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Flow_To;

   procedure Accessibility_Update_Add_Related_Labeled_By (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Labeled_By (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Labeled_By;

   procedure Accessibility_Update_Add_Related_Radio_Group (Id : Godot.RID; Related_Id : Godot.RID) is
   begin
      Accessibility_Update_Add_Related_Radio_Group (Singleton, Id => Id, Related_Id => Related_Id);
   end Accessibility_Update_Add_Related_Radio_Group;

   procedure Accessibility_Update_Set_Active_Descendant (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Active_Descendant (Singleton, Id => Id, Other_Id => Other_Id);
   end Accessibility_Update_Set_Active_Descendant;

   procedure Accessibility_Update_Set_Next_On_Line (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Next_On_Line (Singleton, Id => Id, Other_Id => Other_Id);
   end Accessibility_Update_Set_Next_On_Line;

   procedure Accessibility_Update_Set_Previous_On_Line (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Previous_On_Line (Singleton, Id => Id, Other_Id => Other_Id);
   end Accessibility_Update_Set_Previous_On_Line;

   procedure Accessibility_Update_Set_Member_Of (Id : Godot.RID; Group_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Member_Of (Singleton, Id => Id, Group_Id => Group_Id);
   end Accessibility_Update_Set_Member_Of;

   procedure Accessibility_Update_Set_In_Page_Link_Target (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_In_Page_Link_Target (Singleton, Id => Id, Other_Id => Other_Id);
   end Accessibility_Update_Set_In_Page_Link_Target;

   procedure Accessibility_Update_Set_Error_Message (Id : Godot.RID; Other_Id : Godot.RID) is
   begin
      Accessibility_Update_Set_Error_Message (Singleton, Id => Id, Other_Id => Other_Id);
   end Accessibility_Update_Set_Error_Message;

   procedure Accessibility_Update_Set_Live (Id : Godot.RID; Live : Godot.DisplayServer.AccessibilityLiveMode) is
   begin
      Accessibility_Update_Set_Live (Singleton, Id => Id, Live => Live);
   end Accessibility_Update_Set_Live;

   procedure Accessibility_Update_Add_Action
     (Id             : Godot.RID;
      Action         : Godot.DisplayServer.AccessibilityAction;
      Callable_Value : Godot.Callable) is
   begin
      Accessibility_Update_Add_Action (Singleton, Id => Id, Action => Action, Callable_Value => Callable_Value);
   end Accessibility_Update_Add_Action;

   procedure Accessibility_Update_Add_Custom_Action
     (Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString) is
   begin
      Accessibility_Update_Add_Custom_Action (Singleton, Id => Id, Action_Id => Action_Id,
        Action_Description => Action_Description);
   end Accessibility_Update_Add_Custom_Action;

   procedure Accessibility_Update_Set_Table_Row_Count (Id : Godot.RID; Count : Integer) is
   begin
      Accessibility_Update_Set_Table_Row_Count (Singleton, Id => Id, Count => Count);
   end Accessibility_Update_Set_Table_Row_Count;

   procedure Accessibility_Update_Set_Table_Column_Count (Id : Godot.RID; Count : Integer) is
   begin
      Accessibility_Update_Set_Table_Column_Count (Singleton, Id => Id, Count => Count);
   end Accessibility_Update_Set_Table_Column_Count;

   procedure Accessibility_Update_Set_Table_Row_Index (Id : Godot.RID; Index : Integer) is
   begin
      Accessibility_Update_Set_Table_Row_Index (Singleton, Id => Id, Index => Index);
   end Accessibility_Update_Set_Table_Row_Index;

   procedure Accessibility_Update_Set_Table_Column_Index (Id : Godot.RID; Index : Integer) is
   begin
      Accessibility_Update_Set_Table_Column_Index (Singleton, Id => Id, Index => Index);
   end Accessibility_Update_Set_Table_Column_Index;

   procedure Accessibility_Update_Set_Table_Cell_Position
     (Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer) is
   begin
      Accessibility_Update_Set_Table_Cell_Position (Singleton, Id => Id, Row_Index => Row_Index,
        Column_Index => Column_Index);
   end Accessibility_Update_Set_Table_Cell_Position;

   procedure Accessibility_Update_Set_Table_Cell_Span
     (Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer) is
   begin
      Accessibility_Update_Set_Table_Cell_Span (Singleton, Id => Id, Row_Span => Row_Span, Column_Span => Column_Span);
   end Accessibility_Update_Set_Table_Cell_Span;

   procedure Accessibility_Update_Set_List_Item_Count (Id : Godot.RID; Size : Integer) is
   begin
      Accessibility_Update_Set_List_Item_Count (Singleton, Id => Id, Size => Size);
   end Accessibility_Update_Set_List_Item_Count;

   procedure Accessibility_Update_Set_List_Item_Index (Id : Godot.RID; Index : Integer) is
   begin
      Accessibility_Update_Set_List_Item_Index (Singleton, Id => Id, Index => Index);
   end Accessibility_Update_Set_List_Item_Index;

   procedure Accessibility_Update_Set_List_Item_Level (Id : Godot.RID; Level : Integer) is
   begin
      Accessibility_Update_Set_List_Item_Level (Singleton, Id => Id, Level => Level);
   end Accessibility_Update_Set_List_Item_Level;

   procedure Accessibility_Update_Set_List_Item_Selected (Id : Godot.RID; Selected : Boolean) is
   begin
      Accessibility_Update_Set_List_Item_Selected (Singleton, Id => Id, Selected => Selected);
   end Accessibility_Update_Set_List_Item_Selected;

   procedure Accessibility_Update_Set_List_Item_Expanded (Id : Godot.RID; Expanded : Boolean) is
   begin
      Accessibility_Update_Set_List_Item_Expanded (Singleton, Id => Id, Expanded => Expanded);
   end Accessibility_Update_Set_List_Item_Expanded;

   procedure Accessibility_Update_Set_Popup_Type (Id : Godot.RID; Popup : Godot.DisplayServer.AccessibilityPopupType) is
   begin
      Accessibility_Update_Set_Popup_Type (Singleton, Id => Id, Popup => Popup);
   end Accessibility_Update_Set_Popup_Type;

   procedure Accessibility_Update_Set_Checked (Id : Godot.RID; Checekd : Boolean) is
   begin
      Accessibility_Update_Set_Checked (Singleton, Id => Id, Checekd => Checekd);
   end Accessibility_Update_Set_Checked;

   procedure Accessibility_Update_Set_Num_Value (Id : Godot.RID; Position : Long_Float) is
   begin
      Accessibility_Update_Set_Num_Value (Singleton, Id => Id, Position => Position);
   end Accessibility_Update_Set_Num_Value;

   procedure Accessibility_Update_Set_Num_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Accessibility_Update_Set_Num_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Accessibility_Update_Set_Num_Range;

   procedure Accessibility_Update_Set_Num_Step (Id : Godot.RID; Step : Long_Float) is
   begin
      Accessibility_Update_Set_Num_Step (Singleton, Id => Id, Step => Step);
   end Accessibility_Update_Set_Num_Step;

   procedure Accessibility_Update_Set_Num_Jump (Id : Godot.RID; Jump : Long_Float) is
   begin
      Accessibility_Update_Set_Num_Jump (Singleton, Id => Id, Jump => Jump);
   end Accessibility_Update_Set_Num_Jump;

   procedure Accessibility_Update_Set_Scroll_X (Id : Godot.RID; Position : Long_Float) is
   begin
      Accessibility_Update_Set_Scroll_X (Singleton, Id => Id, Position => Position);
   end Accessibility_Update_Set_Scroll_X;

   procedure Accessibility_Update_Set_Scroll_X_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Accessibility_Update_Set_Scroll_X_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Accessibility_Update_Set_Scroll_X_Range;

   procedure Accessibility_Update_Set_Scroll_Y (Id : Godot.RID; Position : Long_Float) is
   begin
      Accessibility_Update_Set_Scroll_Y (Singleton, Id => Id, Position => Position);
   end Accessibility_Update_Set_Scroll_Y;

   procedure Accessibility_Update_Set_Scroll_Y_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float) is
   begin
      Accessibility_Update_Set_Scroll_Y_Range (Singleton, Id => Id, Min => Min, Max => Max);
   end Accessibility_Update_Set_Scroll_Y_Range;

   procedure Accessibility_Update_Set_Text_Decorations
     (Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean) is
   begin
      Accessibility_Update_Set_Text_Decorations (Singleton, Id => Id, Underline => Underline,
        Strikethrough => Strikethrough, Overline => Overline);
   end Accessibility_Update_Set_Text_Decorations;

   procedure Accessibility_Update_Set_Text_Align (Id : Godot.RID; Align : Godot.Global_Scope.HorizontalAlignment) is
   begin
      Accessibility_Update_Set_Text_Align (Singleton, Id => Id, Align => Align);
   end Accessibility_Update_Set_Text_Align;

   procedure Accessibility_Update_Set_Text_Selection
     (Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer) is
   begin
      Accessibility_Update_Set_Text_Selection (Singleton, Id => Id, Text_Start_Id => Text_Start_Id,
        Start_Char => Start_Char, Text_End_Id => Text_End_Id, End_Char => End_Char);
   end Accessibility_Update_Set_Text_Selection;

   procedure Accessibility_Update_Set_Flag
     (Id    : Godot.RID;
      Flag  : Godot.DisplayServer.AccessibilityFlags;
      Value : Boolean) is
   begin
      Accessibility_Update_Set_Flag (Singleton, Id => Id, Flag => Flag, Value => Value);
   end Accessibility_Update_Set_Flag;

   procedure Accessibility_Update_Set_Classname (Id : Godot.RID; Classname : Godot.GString) is
   begin
      Accessibility_Update_Set_Classname (Singleton, Id => Id, Classname => Classname);
   end Accessibility_Update_Set_Classname;

   procedure Accessibility_Update_Set_Placeholder (Id : Godot.RID; Placeholder : Godot.GString) is
   begin
      Accessibility_Update_Set_Placeholder (Singleton, Id => Id, Placeholder => Placeholder);
   end Accessibility_Update_Set_Placeholder;

   procedure Accessibility_Update_Set_Language (Id : Godot.RID; Language : Godot.GString) is
   begin
      Accessibility_Update_Set_Language (Singleton, Id => Id, Language => Language);
   end Accessibility_Update_Set_Language;

   procedure Accessibility_Update_Set_Text_Orientation (Id : Godot.RID; Vertical : Boolean) is
   begin
      Accessibility_Update_Set_Text_Orientation (Singleton, Id => Id, Vertical => Vertical);
   end Accessibility_Update_Set_Text_Orientation;

   procedure Accessibility_Update_Set_List_Orientation (Id : Godot.RID; Vertical : Boolean) is
   begin
      Accessibility_Update_Set_List_Orientation (Singleton, Id => Id, Vertical => Vertical);
   end Accessibility_Update_Set_List_Orientation;

   procedure Accessibility_Update_Set_Shortcut (Id : Godot.RID; Shortcut : Godot.GString) is
   begin
      Accessibility_Update_Set_Shortcut (Singleton, Id => Id, Shortcut => Shortcut);
   end Accessibility_Update_Set_Shortcut;

   procedure Accessibility_Update_Set_Url (Id : Godot.RID; Url : Godot.GString) is
   begin
      Accessibility_Update_Set_Url (Singleton, Id => Id, Url => Url);
   end Accessibility_Update_Set_Url;

   procedure Accessibility_Update_Set_Role_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Accessibility_Update_Set_Role_Description (Singleton, Id => Id, Description => Description);
   end Accessibility_Update_Set_Role_Description;

   procedure Accessibility_Update_Set_State_Description (Id : Godot.RID; Description : Godot.GString) is
   begin
      Accessibility_Update_Set_State_Description (Singleton, Id => Id, Description => Description);
   end Accessibility_Update_Set_State_Description;

   procedure Accessibility_Update_Set_Color_Value (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Accessibility_Update_Set_Color_Value (Singleton, Id => Id, Color_Value => Color_Value);
   end Accessibility_Update_Set_Color_Value;

   procedure Accessibility_Update_Set_Background_Color (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Accessibility_Update_Set_Background_Color (Singleton, Id => Id, Color_Value => Color_Value);
   end Accessibility_Update_Set_Background_Color;

   procedure Accessibility_Update_Set_Foreground_Color (Id : Godot.RID; Color_Value : Godot.Color) is
   begin
      Accessibility_Update_Set_Foreground_Color (Singleton, Id => Id, Color_Value => Color_Value);
   end Accessibility_Update_Set_Foreground_Color;

   function Ime_Get_Selection return Godot.Vector2i is
   begin
      return Ime_Get_Selection (Singleton);
   end Ime_Get_Selection;

   function Ime_Get_Text return Godot.GString is
   begin
      return Ime_Get_Text (Singleton);
   end Ime_Get_Text;

   procedure Virtual_Keyboard_Show
     (Existing_Text : Godot.GString;
      Position      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Type_Value    : Godot.DisplayServer.VirtualKeyboardType := Godot.DisplayServer.KEYBOARD_TYPE_DEFAULT;
      Max_Length    : Integer := -1;
      Cursor_Start  : Integer := -1;
      Cursor_End    : Integer := -1) is
   begin
      Virtual_Keyboard_Show (Singleton, Existing_Text => Existing_Text, Position => Position, Type_Value => Type_Value,
        Max_Length => Max_Length, Cursor_Start => Cursor_Start, Cursor_End => Cursor_End);
   end Virtual_Keyboard_Show;

   procedure Virtual_Keyboard_Hide is
   begin
      Virtual_Keyboard_Hide (Singleton);
   end Virtual_Keyboard_Hide;

   function Virtual_Keyboard_Get_Height return Integer is
   begin
      return Virtual_Keyboard_Get_Height (Singleton);
   end Virtual_Keyboard_Get_Height;

   function Has_Hardware_Keyboard return Boolean is
   begin
      return Has_Hardware_Keyboard (Singleton);
   end Has_Hardware_Keyboard;

   procedure Set_Hardware_Keyboard_Connection_Change_Callback (Callable_Value : Godot.Callable) is
   begin
      Set_Hardware_Keyboard_Connection_Change_Callback (Singleton, Callable_Value => Callable_Value);
   end Set_Hardware_Keyboard_Connection_Change_Callback;

   procedure Cursor_Set_Shape (Shape : Godot.DisplayServer.CursorShape) is
   begin
      Cursor_Set_Shape (Singleton, Shape => Shape);
   end Cursor_Set_Shape;

   function Cursor_Get_Shape return Godot.DisplayServer.CursorShape is
   begin
      return Cursor_Get_Shape (Singleton);
   end Cursor_Get_Shape;

   procedure Cursor_Set_Custom_Image
     (Cursor  : Godot.Resource.Resource'Class;
      Shape   : Godot.DisplayServer.CursorShape := Godot.DisplayServer.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
   begin
      Cursor_Set_Custom_Image (Singleton, Cursor => Cursor, Shape => Shape, Hotspot => Hotspot);
   end Cursor_Set_Custom_Image;

   function Send_Toast_Notification
     (Title    : Godot.GString;
      Text     : Godot.GString;
      Image    : Godot.Texture2D.Texture2D'Class;
      Callback : Godot.Callable) return Integer is
   begin
      return Send_Toast_Notification (Singleton, Title => Title, Text => Text, Image => Image, Callback => Callback);
   end Send_Toast_Notification;

   procedure Hide_Toast_Notification (Id : Integer) is
   begin
      Hide_Toast_Notification (Singleton, Id => Id);
   end Hide_Toast_Notification;

   function Get_Swap_Cancel_Ok return Boolean is
   begin
      return Get_Swap_Cancel_Ok (Singleton);
   end Get_Swap_Cancel_Ok;

   procedure Enable_For_Stealing_Focus (Process_Id : Long_Long_Integer) is
   begin
      Enable_For_Stealing_Focus (Singleton, Process_Id => Process_Id);
   end Enable_For_Stealing_Focus;

   function Dialog_Show
     (Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) return Godot.Global_Scope.Error is
   begin
      return Dialog_Show (Singleton, Title => Title, Description => Description, Buttons => Buttons,
        Callback => Callback);
   end Dialog_Show;

   procedure Dialog_Show
     (Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) is
   begin
      Dialog_Show (Singleton, Title => Title, Description => Description, Buttons => Buttons, Callback => Callback);
   end Dialog_Show;

   function Dialog_Input_Text
     (Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) return Godot.Global_Scope.Error is
   begin
      return Dialog_Input_Text (Singleton, Title => Title, Description => Description, Existing_Text => Existing_Text,
        Callback => Callback);
   end Dialog_Input_Text;

   procedure Dialog_Input_Text
     (Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) is
   begin
      Dialog_Input_Text (Singleton, Title => Title, Description => Description, Existing_Text => Existing_Text,
        Callback => Callback);
   end Dialog_Input_Text;

   function File_Dialog_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error is
   begin
      return File_Dialog_Show (Singleton, Title => Title, Current_Directory => Current_Directory, Filename => Filename,
        Show_Hidden => Show_Hidden, Mode => Mode, Filters => Filters, Callback => Callback,
        Parent_Window_Id => Parent_Window_Id);
   end File_Dialog_Show;

   procedure File_Dialog_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) is
   begin
      File_Dialog_Show (Singleton, Title => Title, Current_Directory => Current_Directory, Filename => Filename,
        Show_Hidden => Show_Hidden, Mode => Mode, Filters => Filters, Callback => Callback,
        Parent_Window_Id => Parent_Window_Id);
   end File_Dialog_Show;

   function File_Dialog_With_Options_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error is
   begin
      return File_Dialog_With_Options_Show (Singleton, Title => Title, Current_Directory => Current_Directory,
        Root => Root, Filename => Filename, Show_Hidden => Show_Hidden, Mode => Mode, Filters => Filters,
        Options => Options, Callback => Callback, Parent_Window_Id => Parent_Window_Id);
   end File_Dialog_With_Options_Show;

   procedure File_Dialog_With_Options_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) is
   begin
      File_Dialog_With_Options_Show (Singleton, Title => Title, Current_Directory => Current_Directory, Root => Root,
        Filename => Filename, Show_Hidden => Show_Hidden, Mode => Mode, Filters => Filters, Options => Options,
        Callback => Callback, Parent_Window_Id => Parent_Window_Id);
   end File_Dialog_With_Options_Show;

   procedure Beep is
   begin
      Beep (Singleton);
   end Beep;

   function Keyboard_Get_Layout_Count return Integer is
   begin
      return Keyboard_Get_Layout_Count (Singleton);
   end Keyboard_Get_Layout_Count;

   function Keyboard_Get_Current_Layout return Integer is
   begin
      return Keyboard_Get_Current_Layout (Singleton);
   end Keyboard_Get_Current_Layout;

   procedure Keyboard_Set_Current_Layout (Index : Integer) is
   begin
      Keyboard_Set_Current_Layout (Singleton, Index => Index);
   end Keyboard_Set_Current_Layout;

   function Keyboard_Get_Layout_Language (Index : Integer) return Godot.GString is
   begin
      return Keyboard_Get_Layout_Language (Singleton, Index => Index);
   end Keyboard_Get_Layout_Language;

   function Keyboard_Get_Layout_Name (Index : Integer) return Godot.GString is
   begin
      return Keyboard_Get_Layout_Name (Singleton, Index => Index);
   end Keyboard_Get_Layout_Name;

   function Keyboard_Get_Keycode_From_Physical (Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key is
   begin
      return Keyboard_Get_Keycode_From_Physical (Singleton, Keycode => Keycode);
   end Keyboard_Get_Keycode_From_Physical;

   function Keyboard_Get_Label_From_Physical (Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key is
   begin
      return Keyboard_Get_Label_From_Physical (Singleton, Keycode => Keycode);
   end Keyboard_Get_Label_From_Physical;

   procedure Show_Emoji_And_Symbol_Picker is
   begin
      Show_Emoji_And_Symbol_Picker (Singleton);
   end Show_Emoji_And_Symbol_Picker;

   function Color_Picker (Callback : Godot.Callable) return Boolean is
   begin
      return Color_Picker (Singleton, Callback => Callback);
   end Color_Picker;

   procedure Process_Events is
   begin
      Process_Events (Singleton);
   end Process_Events;

   procedure Force_Process_And_Drop_Events is
   begin
      Force_Process_And_Drop_Events (Singleton);
   end Force_Process_And_Drop_Events;

   procedure Set_Native_Icon (Filename : Godot.GString) is
   begin
      Set_Native_Icon (Singleton, Filename => Filename);
   end Set_Native_Icon;

   procedure Set_Icon (Image_Value : Godot.Image.Image'Class) is
   begin
      Set_Icon (Singleton, Image_Value => Image_Value);
   end Set_Icon;

   function Create_Status_Indicator
     (Icon     : Godot.Texture2D.Texture2D'Class;
      Tooltip  : Godot.GString;
      Callback : Godot.Callable) return Integer is
   begin
      return Create_Status_Indicator (Singleton, Icon => Icon, Tooltip => Tooltip, Callback => Callback);
   end Create_Status_Indicator;

   procedure Status_Indicator_Set_Icon (Id : Integer; Icon : Godot.Texture2D.Texture2D'Class) is
   begin
      Status_Indicator_Set_Icon (Singleton, Id => Id, Icon => Icon);
   end Status_Indicator_Set_Icon;

   procedure Status_Indicator_Set_Tooltip (Id : Integer; Tooltip : Godot.GString) is
   begin
      Status_Indicator_Set_Tooltip (Singleton, Id => Id, Tooltip => Tooltip);
   end Status_Indicator_Set_Tooltip;

   procedure Status_Indicator_Set_Menu (Id : Integer; Menu_Rid : Godot.RID) is
   begin
      Status_Indicator_Set_Menu (Singleton, Id => Id, Menu_Rid => Menu_Rid);
   end Status_Indicator_Set_Menu;

   procedure Status_Indicator_Set_Callback (Id : Integer; Callback : Godot.Callable) is
   begin
      Status_Indicator_Set_Callback (Singleton, Id => Id, Callback => Callback);
   end Status_Indicator_Set_Callback;

   function Status_Indicator_Get_Rect (Id : Integer) return Godot.Rect2 is
   begin
      return Status_Indicator_Get_Rect (Singleton, Id => Id);
   end Status_Indicator_Get_Rect;

   procedure Delete_Status_Indicator (Id : Integer) is
   begin
      Delete_Status_Indicator (Singleton, Id => Id);
   end Delete_Status_Indicator;

   function Tablet_Get_Driver_Count return Integer is
   begin
      return Tablet_Get_Driver_Count (Singleton);
   end Tablet_Get_Driver_Count;

   function Tablet_Get_Driver_Name (Idx : Integer) return Godot.GString is
   begin
      return Tablet_Get_Driver_Name (Singleton, Idx => Idx);
   end Tablet_Get_Driver_Name;

   function Tablet_Get_Current_Driver return Godot.GString is
   begin
      return Tablet_Get_Current_Driver (Singleton);
   end Tablet_Get_Current_Driver;

   procedure Tablet_Set_Current_Driver (Name : Godot.GString) is
   begin
      Tablet_Set_Current_Driver (Singleton, Name => Name);
   end Tablet_Set_Current_Driver;

   function Is_Window_Transparency_Available return Boolean is
   begin
      return Is_Window_Transparency_Available (Singleton);
   end Is_Window_Transparency_Available;

   procedure Register_Additional_Output (Object_Value : Godot.Object.Object'Class) is
   begin
      Register_Additional_Output (Singleton, Object_Value => Object_Value);
   end Register_Additional_Output;

   procedure Unregister_Additional_Output (Object_Value : Godot.Object.Object'Class) is
   begin
      Unregister_Additional_Output (Singleton, Object_Value => Object_Value);
   end Unregister_Additional_Output;

   function Has_Additional_Outputs return Boolean is
   begin
      return Has_Additional_Outputs (Singleton);
   end Has_Additional_Outputs;

   function Is_In_Pip_Mode (Window_Id : Integer := 0) return Boolean is
   begin
      return Is_In_Pip_Mode (Singleton, Window_Id => Window_Id);
   end Is_In_Pip_Mode;

   procedure Pip_Mode_Enter (Window_Id : Integer := 0) is
   begin
      Pip_Mode_Enter (Singleton, Window_Id => Window_Id);
   end Pip_Mode_Enter;

   procedure Pip_Mode_Set_Aspect_Ratio
     (Numerator   : Integer;
      Denominator : Integer;
      Window_Id   : Integer := 0) is
   begin
      Pip_Mode_Set_Aspect_Ratio (Singleton, Numerator => Numerator, Denominator => Denominator, Window_Id => Window_Id);
   end Pip_Mode_Set_Aspect_Ratio;

   procedure Pip_Mode_Set_Auto_Enter_On_Background (Auto_Enter_On_Background : Boolean; Window_Id : Integer := 0) is
   begin
      Pip_Mode_Set_Auto_Enter_On_Background (Singleton, Auto_Enter_On_Background => Auto_Enter_On_Background,
        Window_Id => Window_Id);
   end Pip_Mode_Set_Auto_Enter_On_Background;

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
         Class := Registry.New_Class (Name, "DisplayServer", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("DisplayServer", Godot.DisplayServer.DisplayServer'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.DisplayServer;
