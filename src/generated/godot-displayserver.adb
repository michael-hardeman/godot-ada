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
        Counted => False, Owned => False));
   end Singleton;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature
     (Self          : Godot.DisplayServer.DisplayServer;
      Feature_Value : Godot.DisplayServer.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "DisplayServer", "has_feature", 334065950, Godot.Handle (Self),
         [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Get_Name_Bind : Runtime.Method_Cache;

   function Get_Name (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Name_Bind, "DisplayServer", "get_name", 201670096, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Name;

   Help_Set_Search_Callbacks_Bind : Runtime.Method_Cache;

   procedure Help_Set_Search_Callbacks
     (Self            : Godot.DisplayServer.DisplayServer;
      Search_Callback : Godot.Callable;
      Action_Callback : Godot.Callable) is
   begin
      Runtime.Call (Help_Set_Search_Callbacks_Bind, "DisplayServer", "help_set_search_callbacks", 1687350599,
         Godot.Handle (Self), [Search_Callback.Value.Native'Address, Action_Callback.Value.Native'Address],
         System.Null_Address);
   end Help_Set_Search_Callbacks;

   Global_Menu_Set_Popup_Callbacks_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Set_Popup_Callbacks
     (Self           : Godot.DisplayServer.DisplayServer;
      Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable) is
   begin
      Runtime.Call (Global_Menu_Set_Popup_Callbacks_Bind, "DisplayServer", "global_menu_set_popup_callbacks",
         3893727526, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Open_Callback.Value.Native'Address,
         Close_Callback.Value.Native'Address], System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Icon_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
         3867083847, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Icon_Argument'Address,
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
         3616842746, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
         "global_menu_add_icon_radio_check_item", 3867083847, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Icon_Argument'Address, Label.Value.Native'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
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
         3297554655, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Label.Value.Native'Address,
         Max_States_Argument'Address, Default_State_Argument'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Index_Argument'Address], Result'Address);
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
         "global_menu_get_item_index_from_text", 2878152881, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Text.Value.Native'Address], Result'Address);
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
         2941063483, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Tag.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         3511468594, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         748666903, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address],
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         936065394, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         3422818498, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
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
         "global_menu_get_item_indentation_level", 3422818498, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Checked_Argument'Address],
         System.Null_Address);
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
         4108344793, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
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
         "global_menu_set_item_radio_checkable", 4108344793, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Idx_Argument'Address, Checkable_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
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
         "global_menu_set_item_hover_callbacks", 3809915389, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Idx_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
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
         3809915389, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Tag.Value.Native'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Text.Value.Native'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Submenu.Value.Native'Address],
         System.Null_Address);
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
         566943293, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Disabled_Argument'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Hidden_Argument'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Tooltip.Value.Native'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, State_Argument'Address],
         System.Null_Address);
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
         3474840532, Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address,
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address, Icon_Argument'Address],
         System.Null_Address);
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
         "global_menu_set_item_indentation_level", 3474840532, Godot.Handle (Self), [Menu_Root.Value.Native'Address,
         Idx_Argument'Address, Level_Argument'Address], System.Null_Address);
   end Global_Menu_Set_Item_Indentation_Level;

   Global_Menu_Get_Item_Count_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_Item_Count
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Global_Menu_Get_Item_Count_Bind, "DisplayServer", "global_menu_get_item_count", 1321353865,
         Godot.Handle (Self), [Menu_Root.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Menu_Root.Value.Native'Address, Idx_Argument'Address], System.Null_Address);
   end Global_Menu_Remove_Item;

   Global_Menu_Clear_Bind : Runtime.Method_Cache;

   procedure Global_Menu_Clear (Self : Godot.DisplayServer.DisplayServer; Menu_Root : Godot.GString) is
   begin
      Runtime.Call (Global_Menu_Clear_Bind, "DisplayServer", "global_menu_clear", 83702148, Godot.Handle (Self),
         [Menu_Root.Value.Native'Address], System.Null_Address);
   end Global_Menu_Clear;

   Global_Menu_Get_System_Menu_Roots_Bind : Runtime.Method_Cache;

   function Global_Menu_Get_System_Menu_Roots (Self : Godot.DisplayServer.DisplayServer) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Global_Menu_Get_System_Menu_Roots_Bind, "DisplayServer", "global_menu_get_system_menu_roots",
         3102165223, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Global_Menu_Get_System_Menu_Roots;

   Tts_Is_Speaking_Bind : Runtime.Method_Cache;

   function Tts_Is_Speaking (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Tts_Is_Speaking_Bind, "DisplayServer", "tts_is_speaking", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Tts_Is_Speaking;

   Tts_Is_Paused_Bind : Runtime.Method_Cache;

   function Tts_Is_Paused (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Tts_Is_Paused_Bind, "DisplayServer", "tts_is_paused", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Tts_Is_Paused;

   Tts_Get_Voices_Bind : Runtime.Method_Cache;

   function Tts_Get_Voices (Self : Godot.DisplayServer.DisplayServer) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Tts_Get_Voices_Bind, "DisplayServer", "tts_get_voices", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Tts_Get_Voices;

   Tts_Get_Voices_For_Language_Bind : Runtime.Method_Cache;

   function Tts_Get_Voices_For_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Language : Godot.GString) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Tts_Get_Voices_For_Language_Bind, "DisplayServer", "tts_get_voices_for_language", 4291131558,
         Godot.Handle (Self), [Language.Value.Native'Address], Result.Value.Native'Address);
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
      Runtime.Call (Tts_Speak_Bind, "DisplayServer", "tts_speak", 903992738, Godot.Handle (Self),
         [Text.Value.Native'Address, Voice.Value.Native'Address, Volume_Argument'Address, Pitch_Argument'Address,
         Rate_Argument'Address, Utterance_Id_Argument'Address, Interrupt_Argument'Address], System.Null_Address);
   end Tts_Speak;

   Tts_Pause_Bind : Runtime.Method_Cache;

   procedure Tts_Pause (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Pause_Bind, "DisplayServer", "tts_pause", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tts_Pause;

   Tts_Resume_Bind : Runtime.Method_Cache;

   procedure Tts_Resume (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Resume_Bind, "DisplayServer", "tts_resume", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Tts_Resume;

   Tts_Stop_Bind : Runtime.Method_Cache;

   procedure Tts_Stop (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Tts_Stop_Bind, "DisplayServer", "tts_stop", 3218959716, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Tts_Stop;

   Tts_Set_Utterance_Callback_Bind : Runtime.Method_Cache;

   procedure Tts_Set_Utterance_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable) is
      Event_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.TTSUtteranceEvent'Enum_Rep (Event);
   begin
      Runtime.Call (Tts_Set_Utterance_Callback_Bind, "DisplayServer", "tts_set_utterance_callback", 109679083,
         Godot.Handle (Self), [Event_Argument'Address, Callable_Value.Value.Native'Address], System.Null_Address);
   end Tts_Set_Utterance_Callback;

   Is_Dark_Mode_Supported_Bind : Runtime.Method_Cache;

   function Is_Dark_Mode_Supported (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dark_Mode_Supported_Bind, "DisplayServer", "is_dark_mode_supported", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dark_Mode_Supported;

   Is_Dark_Mode_Bind : Runtime.Method_Cache;

   function Is_Dark_Mode (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Dark_Mode_Bind, "DisplayServer", "is_dark_mode", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Dark_Mode;

   Get_Accent_Color_Bind : Runtime.Method_Cache;

   function Get_Accent_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Accent_Color_Bind, "DisplayServer", "get_accent_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Accent_Color;

   Get_Base_Color_Bind : Runtime.Method_Cache;

   function Get_Base_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color is
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Get_Base_Color_Bind, "DisplayServer", "get_base_color", 3444240500, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Base_Color;

   Set_System_Theme_Change_Callback_Bind : Runtime.Method_Cache;

   procedure Set_System_Theme_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Set_System_Theme_Change_Callback_Bind, "DisplayServer", "set_system_theme_change_callback",
         1611583062, Godot.Handle (Self), [Callable_Value.Value.Native'Address], System.Null_Address);
   end Set_System_Theme_Change_Callback;

   Mouse_Set_Mode_Bind : Runtime.Method_Cache;

   procedure Mouse_Set_Mode (Self : Godot.DisplayServer.DisplayServer; Mouse_Mode : Godot.DisplayServer.MouseMode) is
      Mouse_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.DisplayServer.MouseMode'Enum_Rep (Mouse_Mode);
   begin
      Runtime.Call (Mouse_Set_Mode_Bind, "DisplayServer", "mouse_set_mode", 348288463, Godot.Handle (Self),
         [Mouse_Mode_Argument'Address], System.Null_Address);
   end Mouse_Set_Mode;

   Mouse_Get_Mode_Bind : Runtime.Method_Cache;

   function Mouse_Get_Mode (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.MouseMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mouse_Get_Mode_Bind, "DisplayServer", "mouse_get_mode", 1353961651, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.DisplayServer.MouseMode'Enum_Val (Result);
   end Mouse_Get_Mode;

   Warp_Mouse_Bind : Runtime.Method_Cache;

   procedure Warp_Mouse (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) is
      Position_Argument : aliased constant Godot.Vector2i := Position;
   begin
      Runtime.Call (Warp_Mouse_Bind, "DisplayServer", "warp_mouse", 1130785943, Godot.Handle (Self),
         [Position_Argument'Address], System.Null_Address);
   end Warp_Mouse;

   Mouse_Get_Position_Bind : Runtime.Method_Cache;

   function Mouse_Get_Position (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Mouse_Get_Position_Bind, "DisplayServer", "mouse_get_position", 3690982128, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Mouse_Get_Position;

   Mouse_Get_Button_State_Bind : Runtime.Method_Cache;

   function Mouse_Get_Button_State
     (Self : Godot.DisplayServer.DisplayServer) return Godot.Global_Scope.MouseButtonMask is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Mouse_Get_Button_State_Bind, "DisplayServer", "mouse_get_button_state", 2512161324,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MouseButtonMask (Runtime.To_Unsigned_64 (Result));
   end Mouse_Get_Button_State;

   Clipboard_Set_Bind : Runtime.Method_Cache;

   procedure Clipboard_Set (Self : Godot.DisplayServer.DisplayServer; Clipboard : Godot.GString) is
   begin
      Runtime.Call (Clipboard_Set_Bind, "DisplayServer", "clipboard_set", 83702148, Godot.Handle (Self),
         [Clipboard.Value.Native'Address], System.Null_Address);
   end Clipboard_Set;

   Clipboard_Get_Bind : Runtime.Method_Cache;

   function Clipboard_Get (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Clipboard_Get_Bind, "DisplayServer", "clipboard_get", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Clipboard_Get;

   Clipboard_Get_Image_Bind : Runtime.Method_Cache;

   function Clipboard_Get_Image (Self : Godot.DisplayServer.DisplayServer) return Godot.Image.Image'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Clipboard_Get_Image_Bind, "DisplayServer", "clipboard_get_image", 4190603485, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Counted => True, Owned => True));
   end Clipboard_Get_Image;

   Clipboard_Has_Bind : Runtime.Method_Cache;

   function Clipboard_Has (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Clipboard_Has_Bind, "DisplayServer", "clipboard_has", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Clipboard_Has;

   Clipboard_Has_Image_Bind : Runtime.Method_Cache;

   function Clipboard_Has_Image (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Clipboard_Has_Image_Bind, "DisplayServer", "clipboard_has_image", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Clipboard_Has_Image;

   Clipboard_Set_Primary_Bind : Runtime.Method_Cache;

   procedure Clipboard_Set_Primary (Self : Godot.DisplayServer.DisplayServer; Clipboard_Primary : Godot.GString) is
   begin
      Runtime.Call (Clipboard_Set_Primary_Bind, "DisplayServer", "clipboard_set_primary", 83702148,
         Godot.Handle (Self), [Clipboard_Primary.Value.Native'Address], System.Null_Address);
   end Clipboard_Set_Primary;

   Clipboard_Get_Primary_Bind : Runtime.Method_Cache;

   function Clipboard_Get_Primary (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Clipboard_Get_Primary_Bind, "DisplayServer", "clipboard_get_primary", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Clipboard_Get_Primary;

   Get_Display_Cutouts_Bind : Runtime.Method_Cache;

   function Get_Display_Cutouts
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.GArray is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Display_Cutouts_Bind, "DisplayServer", "get_display_cutouts", 1388654637, Godot.Handle (Self),
         [Screen_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Screen_Argument'Address], Result'Address);
      return Result;
   end Get_Display_Safe_Area;

   Get_Screen_Count_Bind : Runtime.Method_Cache;

   function Get_Screen_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_Count_Bind, "DisplayServer", "get_screen_count", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Screen_Count;

   Get_Primary_Screen_Bind : Runtime.Method_Cache;

   function Get_Primary_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Primary_Screen_Bind, "DisplayServer", "get_primary_screen", 3905245786, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Primary_Screen;

   Get_Keyboard_Focus_Screen_Bind : Runtime.Method_Cache;

   function Get_Keyboard_Focus_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Keyboard_Focus_Screen_Bind, "DisplayServer", "get_keyboard_focus_screen", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Keyboard_Focus_Screen;

   Get_Screen_From_Rect_Bind : Runtime.Method_Cache;

   function Get_Screen_From_Rect (Self : Godot.DisplayServer.DisplayServer; Rect : Godot.Rect2) return Integer is
      Rect_Argument : aliased constant Godot.Rect2 := Rect;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Screen_From_Rect_Bind, "DisplayServer", "get_screen_from_rect", 741354659,
         Godot.Handle (Self), [Rect_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Screen_From_Rect;

   Screen_Get_Position_Bind : Runtime.Method_Cache;

   function Screen_Get_Position
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Vector2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Screen_Get_Position_Bind, "DisplayServer", "screen_get_position", 1725937825, Godot.Handle (Self),
         [Screen_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Position;

   Screen_Get_Size_Bind : Runtime.Method_Cache;

   function Screen_Get_Size (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Godot.Vector2i is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Screen_Get_Size_Bind, "DisplayServer", "screen_get_size", 1725937825, Godot.Handle (Self),
         [Screen_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Screen_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Usable_Rect;

   Screen_Get_Dpi_Bind : Runtime.Method_Cache;

   function Screen_Get_Dpi (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Integer is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Dpi_Bind, "DisplayServer", "screen_get_dpi", 181039630, Godot.Handle (Self),
         [Screen_Argument'Address], Result'Address);
      return Integer (Result);
   end Screen_Get_Dpi;

   Screen_Get_Scale_Bind : Runtime.Method_Cache;

   function Screen_Get_Scale (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Scale_Bind, "DisplayServer", "screen_get_scale", 909105437, Godot.Handle (Self),
         [Screen_Argument'Address], Result'Address);
      return Float (Result);
   end Screen_Get_Scale;

   Is_Touchscreen_Available_Bind : Runtime.Method_Cache;

   function Is_Touchscreen_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Touchscreen_Available_Bind, "DisplayServer", "is_touchscreen_available", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Touchscreen_Available;

   Screen_Get_Max_Scale_Bind : Runtime.Method_Cache;

   function Screen_Get_Max_Scale (Self : Godot.DisplayServer.DisplayServer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Max_Scale_Bind, "DisplayServer", "screen_get_max_scale", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Screen_Get_Max_Scale;

   Screen_Get_Refresh_Rate_Bind : Runtime.Method_Cache;

   function Screen_Get_Refresh_Rate (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Screen_Get_Refresh_Rate_Bind, "DisplayServer", "screen_get_refresh_rate", 909105437,
         Godot.Handle (Self), [Screen_Argument'Address], Result'Address);
      return Float (Result);
   end Screen_Get_Refresh_Rate;

   Screen_Get_Pixel_Bind : Runtime.Method_Cache;

   function Screen_Get_Pixel (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) return Godot.Color is
      Position_Argument : aliased constant Godot.Vector2i := Position;
      Result : aliased Godot.Color;
   begin
      Runtime.Call (Screen_Get_Pixel_Bind, "DisplayServer", "screen_get_pixel", 1532707496, Godot.Handle (Self),
         [Position_Argument'Address], Result'Address);
      return Result;
   end Screen_Get_Pixel;

   Screen_Get_Image_Bind : Runtime.Method_Cache;

   function Screen_Get_Image
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Image.Image'Class is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Screen_Get_Image_Bind, "DisplayServer", "screen_get_image", 3813388802, Godot.Handle (Self),
         [Screen_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Counted => True, Owned => True));
   end Screen_Get_Image;

   Screen_Get_Image_Rect_Bind : Runtime.Method_Cache;

   function Screen_Get_Image_Rect
     (Self : Godot.DisplayServer.DisplayServer;
      Rect : Godot.Rect2i) return Godot.Image.Image'Class is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Screen_Get_Image_Rect_Bind, "DisplayServer", "screen_get_image_rect", 2601441065,
         Godot.Handle (Self), [Rect_Argument'Address], Result'Address);
      return Godot.Image.Image'Class (Runtime.Wrap (Result, Godot.Image.Image'Tag, Counted => True, Owned => True));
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
         Godot.Handle (Self), [Orientation_Argument'Address, Screen_Argument'Address], System.Null_Address);
   end Screen_Set_Orientation;

   Screen_Get_Orientation_Bind : Runtime.Method_Cache;

   function Screen_Get_Orientation
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation is
      Screen_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Screen);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Screen_Get_Orientation_Bind, "DisplayServer", "screen_get_orientation", 133818562,
         Godot.Handle (Self), [Screen_Argument'Address], Result'Address);
      return Godot.DisplayServer.ScreenOrientation'Enum_Val (Result);
   end Screen_Get_Orientation;

   Screen_Set_Keep_On_Bind : Runtime.Method_Cache;

   procedure Screen_Set_Keep_On (Self : Godot.DisplayServer.DisplayServer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Screen_Set_Keep_On_Bind, "DisplayServer", "screen_set_keep_on", 2586408642, Godot.Handle (Self),
         [Enable_Argument'Address], System.Null_Address);
   end Screen_Set_Keep_On;

   Screen_Is_Kept_On_Bind : Runtime.Method_Cache;

   function Screen_Is_Kept_On (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Screen_Is_Kept_On_Bind, "DisplayServer", "screen_is_kept_on", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Screen_Is_Kept_On;

   Get_Window_List_Bind : Runtime.Method_Cache;

   function Get_Window_List (Self : Godot.DisplayServer.DisplayServer) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Window_List_Bind, "DisplayServer", "get_window_list", 1930428628, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
         Godot.Handle (Self), [Position_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Handle_Type_Argument'Address, Window_Id_Argument'Address], Result'Address);
      return Long_Long_Integer (Result);
   end Window_Get_Native_Handle;

   Window_Get_Active_Popup_Bind : Runtime.Method_Cache;

   function Window_Get_Active_Popup (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Active_Popup_Bind, "DisplayServer", "window_get_active_popup", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Window_Argument'Address, Rect_Argument'Address], System.Null_Address);
   end Window_Set_Popup_Safe_Rect;

   Window_Get_Popup_Safe_Rect_Bind : Runtime.Method_Cache;

   function Window_Get_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer) return Godot.Rect2i is
      Window_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window);
      Result : aliased Godot.Rect2i;
   begin
      Runtime.Call (Window_Get_Popup_Safe_Rect_Bind, "DisplayServer", "window_get_popup_safe_rect", 2161169500,
         Godot.Handle (Self), [Window_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Popup_Safe_Rect;

   Window_Set_Title_Bind : Runtime.Method_Cache;

   procedure Window_Set_Title
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Title_Bind, "DisplayServer", "window_set_title", 441246282, Godot.Handle (Self),
         [Title.Value.Native'Address, Window_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Title.Value.Native'Address, Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Region.Value.Native'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Mouse_Passthrough;

   Window_Get_Current_Screen_Bind : Runtime.Method_Cache;

   function Window_Get_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Integer is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Current_Screen_Bind, "DisplayServer", "window_get_current_screen", 1591665591,
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Screen_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Current_Screen;

   Window_Get_Position_Bind : Runtime.Method_Cache;

   function Window_Get_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Position_Bind, "DisplayServer", "window_get_position", 763922886, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
         "window_get_position_with_decorations", 763922886, Godot.Handle (Self), [Window_Id_Argument'Address],
         Result'Address);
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
      Runtime.Call (Window_Set_Position_Bind, "DisplayServer", "window_set_position", 2019273902, Godot.Handle (Self),
         [Position_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Position;

   Window_Get_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Size_Bind, "DisplayServer", "window_get_size", 763922886, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Window_Set_Size_Bind, "DisplayServer", "window_set_size", 2019273902, Godot.Handle (Self),
         [Size_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Size;

   Window_Set_Rect_Changed_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Rect_Changed_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Rect_Changed_Callback_Bind, "DisplayServer", "window_set_rect_changed_callback",
         1091192925, Godot.Handle (Self), [Callback.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Rect_Changed_Callback;

   Window_Set_Window_Event_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Window_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Window_Event_Callback_Bind, "DisplayServer", "window_set_window_event_callback",
         1091192925, Godot.Handle (Self), [Callback.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Window_Event_Callback;

   Window_Set_Input_Event_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Input_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Input_Event_Callback_Bind, "DisplayServer", "window_set_input_event_callback",
         1091192925, Godot.Handle (Self), [Callback.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Input_Event_Callback;

   Window_Set_Input_Text_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Input_Text_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Input_Text_Callback_Bind, "DisplayServer", "window_set_input_text_callback",
         1091192925, Godot.Handle (Self), [Callback.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Input_Text_Callback;

   Window_Set_Drop_Files_Callback_Bind : Runtime.Method_Cache;

   procedure Window_Set_Drop_Files_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Drop_Files_Callback_Bind, "DisplayServer", "window_set_drop_files_callback",
         1091192925, Godot.Handle (Self), [Callback.Value.Native'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Drop_Files_Callback;

   Window_Get_Attached_Instance_Id_Bind : Runtime.Method_Cache;

   function Window_Get_Attached_Instance_Id
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Interfaces.Unsigned_64 is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Attached_Instance_Id_Bind, "DisplayServer", "window_get_attached_instance_id",
         1591665591, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Window_Get_Attached_Instance_Id;

   Window_Get_Max_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Max_Size_Bind, "DisplayServer", "window_get_max_size", 763922886, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Window_Set_Max_Size_Bind, "DisplayServer", "window_set_max_size", 2019273902, Godot.Handle (Self),
         [Max_Size_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Max_Size;

   Window_Get_Min_Size_Bind : Runtime.Method_Cache;

   function Window_Get_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Min_Size_Bind, "DisplayServer", "window_get_min_size", 763922886, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Window_Set_Min_Size_Bind, "DisplayServer", "window_set_min_size", 2019273902, Godot.Handle (Self),
         [Min_Size_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Min_Size;

   Window_Get_Size_With_Decorations_Bind : Runtime.Method_Cache;

   function Window_Get_Size_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Window_Get_Size_With_Decorations_Bind, "DisplayServer", "window_get_size_with_decorations",
         763922886, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Size_With_Decorations;

   Window_Get_Mode_Bind : Runtime.Method_Cache;

   function Window_Get_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Mode_Bind, "DisplayServer", "window_get_mode", 2185728461, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Window_Set_Mode_Bind, "DisplayServer", "window_set_mode", 1319965401, Godot.Handle (Self),
         [Mode_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
      Runtime.Call (Window_Set_Flag_Bind, "DisplayServer", "window_set_flag", 254894155, Godot.Handle (Self),
         [Flag_Argument'Address, Enabled_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
      Runtime.Call (Window_Get_Flag_Bind, "DisplayServer", "window_get_flag", 802816991, Godot.Handle (Self),
         [Flag_Argument'Address, Window_Id_Argument'Address], Result'Address);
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
      Runtime.Call (Window_Set_Icon_Bind, "DisplayServer", "window_set_icon", 2457502155, Godot.Handle (Self),
         [Icon_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
         2019273902, Godot.Handle (Self), [Offset_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Window_Buttons_Offset;

   Window_Get_Safe_Title_Margins_Bind : Runtime.Method_Cache;

   function Window_Get_Safe_Title_Margins
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector3i is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.Vector3i;
   begin
      Runtime.Call (Window_Get_Safe_Title_Margins_Bind, "DisplayServer", "window_get_safe_title_margins", 2295066620,
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
      return Result;
   end Window_Get_Safe_Title_Margins;

   Window_Request_Attention_Bind : Runtime.Method_Cache;

   procedure Window_Request_Attention (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Request_Attention_Bind, "DisplayServer", "window_request_attention", 1995695955,
         Godot.Handle (Self), [Window_Id_Argument'Address], System.Null_Address);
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
         3506631519, Godot.Handle (Self), [Value_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
         4119882768, Godot.Handle (Self), [State_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Taskbar_Progress_State;

   Window_Move_To_Foreground_Bind : Runtime.Method_Cache;

   procedure Window_Move_To_Foreground (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Move_To_Foreground_Bind, "DisplayServer", "window_move_to_foreground", 1995695955,
         Godot.Handle (Self), [Window_Id_Argument'Address], System.Null_Address);
   end Window_Move_To_Foreground;

   Window_Is_Focused_Bind : Runtime.Method_Cache;

   function Window_Is_Focused (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Focused_Bind, "DisplayServer", "window_is_focused", 1051549951, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Focused;

   Window_Can_Draw_Bind : Runtime.Method_Cache;

   function Window_Can_Draw (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Can_Draw_Bind, "DisplayServer", "window_can_draw", 1051549951, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address, Parent_Window_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address, Exclusive_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Active_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Position_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Ime_Position;

   Window_Set_Ime_Rect_Bind : Runtime.Method_Cache;

   procedure Window_Set_Ime_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Rect      : Godot.Rect2i;
      Window_Id : Integer := 0) is
      Rect_Argument : aliased constant Godot.Rect2i := Rect;
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Set_Ime_Rect_Bind, "DisplayServer", "window_set_ime_rect", 2829673102, Godot.Handle (Self),
         [Rect_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Vsync_Mode_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Set_Vsync_Mode;

   Window_Get_Vsync_Mode_Bind : Runtime.Method_Cache;

   function Window_Get_Vsync_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Window_Get_Vsync_Mode_Bind, "DisplayServer", "window_get_vsync_mode", 578873795,
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         1051549951, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Enable_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Request_Hdr_Output;

   Window_Is_Hdr_Output_Requested_Bind : Runtime.Method_Cache;

   function Window_Is_Hdr_Output_Requested
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Is_Hdr_Output_Requested_Bind, "DisplayServer", "window_is_hdr_output_requested",
         1051549951, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         "window_set_hdr_output_reference_luminance", 3506631519, Godot.Handle (Self),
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
         "window_get_hdr_output_reference_luminance", 218038398, Godot.Handle (Self), [Window_Id_Argument'Address],
         Result'Address);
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
         "window_get_hdr_output_current_reference_luminance", 218038398, Godot.Handle (Self),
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
         3506631519, Godot.Handle (Self), [Max_Luminance_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
   end Window_Set_Hdr_Output_Max_Luminance;

   Window_Get_Hdr_Output_Max_Luminance_Bind : Runtime.Method_Cache;

   function Window_Get_Hdr_Output_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Window_Get_Hdr_Output_Max_Luminance_Bind, "DisplayServer", "window_get_hdr_output_max_luminance",
         218038398, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         "window_get_hdr_output_current_max_luminance", 218038398, Godot.Handle (Self), [Window_Id_Argument'Address],
         Result'Address);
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
         218038398, Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Window_Is_Maximize_Allowed;

   Window_Maximize_On_Title_Dbl_Click_Bind : Runtime.Method_Cache;

   function Window_Maximize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Maximize_On_Title_Dbl_Click_Bind, "DisplayServer", "window_maximize_on_title_dbl_click",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Window_Maximize_On_Title_Dbl_Click;

   Window_Minimize_On_Title_Dbl_Click_Bind : Runtime.Method_Cache;

   function Window_Minimize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Window_Minimize_On_Title_Dbl_Click_Bind, "DisplayServer", "window_minimize_on_title_dbl_click",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Window_Minimize_On_Title_Dbl_Click;

   Window_Start_Drag_Bind : Runtime.Method_Cache;

   procedure Window_Start_Drag (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Start_Drag_Bind, "DisplayServer", "window_start_drag", 1995695955, Godot.Handle (Self),
         [Window_Id_Argument'Address], System.Null_Address);
   end Window_Start_Drag;

   Window_Start_Resize_Bind : Runtime.Method_Cache;

   procedure Window_Start_Resize
     (Self      : Godot.DisplayServer.DisplayServer;
      Edge      : Godot.DisplayServer.WindowResizeEdge;
      Window_Id : Integer := 0) is
      Edge_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.WindowResizeEdge'Enum_Rep (Edge);
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Window_Start_Resize_Bind, "DisplayServer", "window_start_resize", 4009722312, Godot.Handle (Self),
         [Edge_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Window_Start_Resize;

   Window_Set_Color_Bind : Runtime.Method_Cache;

   procedure Window_Set_Color (Self : Godot.DisplayServer.DisplayServer; Color_Value : Godot.Color) is
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Window_Set_Color_Bind, "DisplayServer", "window_set_color", 2920490490, Godot.Handle (Self),
         [Color_Value_Argument'Address], System.Null_Address);
   end Window_Set_Color;

   Accessibility_Should_Increase_Contrast_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Increase_Contrast (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Increase_Contrast_Bind, "DisplayServer",
         "accessibility_should_increase_contrast", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Accessibility_Should_Increase_Contrast;

   Accessibility_Should_Reduce_Animation_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Reduce_Animation (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Reduce_Animation_Bind, "DisplayServer",
         "accessibility_should_reduce_animation", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Accessibility_Should_Reduce_Animation;

   Accessibility_Should_Reduce_Transparency_Bind : Runtime.Method_Cache;

   function Accessibility_Should_Reduce_Transparency (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Should_Reduce_Transparency_Bind, "DisplayServer",
         "accessibility_should_reduce_transparency", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Integer (Result);
   end Accessibility_Should_Reduce_Transparency;

   Accessibility_Screen_Reader_Active_Bind : Runtime.Method_Cache;

   function Accessibility_Screen_Reader_Active (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accessibility_Screen_Reader_Active_Bind, "DisplayServer", "accessibility_screen_reader_active",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address, Role_Argument'Address], Result'Address);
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
         1949948826, Godot.Handle (Self), [Parent_Rid_Argument'Address, Role_Argument'Address,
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
         "accessibility_create_sub_text_edit_elements", 2702009895, Godot.Handle (Self), [Parent_Rid_Argument'Address,
         Shaped_Text_Argument'Address, Min_Height_Argument'Address, Insert_Pos_Argument'Address,
         Is_Last_Line_Argument'Address], Result'Address);
      return Result;
   end Accessibility_Create_Sub_Text_Edit_Elements;

   Accessibility_Has_Element_Bind : Runtime.Method_Cache;

   function Accessibility_Has_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) return Boolean is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Accessibility_Has_Element_Bind, "DisplayServer", "accessibility_has_element", 4155700596,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Accessibility_Has_Element;

   Accessibility_Free_Element_Bind : Runtime.Method_Cache;

   procedure Accessibility_Free_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Free_Element_Bind, "DisplayServer", "accessibility_free_element", 2722037293,
         Godot.Handle (Self), [Id_Argument'Address], System.Null_Address);
   end Accessibility_Free_Element;

   Accessibility_Element_Set_Meta_Bind : Runtime.Method_Cache;

   procedure Accessibility_Element_Set_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Meta : Godot.Variant) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Element_Set_Meta_Bind, "DisplayServer", "accessibility_element_set_meta",
         3175752987, Godot.Handle (Self), [Id_Argument'Address, Meta.Value.Native'Address], System.Null_Address);
   end Accessibility_Element_Set_Meta;

   Accessibility_Element_Get_Meta_Bind : Runtime.Method_Cache;

   function Accessibility_Element_Get_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID) return Godot.Variant is
      Id_Argument : aliased constant Godot.RID := Id;
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Accessibility_Element_Get_Meta_Bind, "DisplayServer", "accessibility_element_get_meta",
         4171304767, Godot.Handle (Self), [Id_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Window_Id_Argument'Address, Rect_Out_Argument'Address, Rect_In_Argument'Address],
         System.Null_Address);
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
         300928843, Godot.Handle (Self), [Window_Id_Argument'Address, Focused_Argument'Address], System.Null_Address);
   end Accessibility_Set_Window_Focused;

   Accessibility_Update_Set_Focus_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Focus (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Focus_Bind, "DisplayServer", "accessibility_update_set_focus",
         2722037293, Godot.Handle (Self), [Id_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Focus;

   Accessibility_Get_Window_Root_Bind : Runtime.Method_Cache;

   function Accessibility_Get_Window_Root
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer) return Godot.RID is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Accessibility_Get_Window_Root_Bind, "DisplayServer", "accessibility_get_window_root", 495598643,
         Godot.Handle (Self), [Window_Id_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Role_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Role;

   Accessibility_Update_Set_Name_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Name
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Name_Bind, "DisplayServer", "accessibility_update_set_name", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Name;

   Accessibility_Update_Set_Extra_Info_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Extra_Info
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Extra_Info_Bind, "DisplayServer", "accessibility_update_set_extra_info",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Extra_Info;

   Accessibility_Update_Set_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Description_Bind, "DisplayServer",
         "accessibility_update_set_description", 2726140452, Godot.Handle (Self), [Id_Argument'Address,
         Description.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Description;

   Accessibility_Update_Set_Value_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Value
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Value : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Value_Bind, "DisplayServer", "accessibility_update_set_value",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Value.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Value;

   Accessibility_Update_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Tooltip_Bind, "DisplayServer", "accessibility_update_set_tooltip",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Tooltip.Value.Native'Address], System.Null_Address);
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
         1378122625, Godot.Handle (Self), [Id_Argument'Address, Rect_Argument'Address], System.Null_Address);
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
         1246044741, Godot.Handle (Self), [Id_Argument'Address, Transform_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Child_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_controls", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_details", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_described_by", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_flow_to", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_labeled_by", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_add_related_radio_group", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Related_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_active_descendant", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Other_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_next_on_line", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Other_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_previous_on_line", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Other_Id_Argument'Address], System.Null_Address);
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
         395945892, Godot.Handle (Self), [Id_Argument'Address, Group_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_in_page_link_target", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Other_Id_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_error_message", 395945892, Godot.Handle (Self), [Id_Argument'Address,
         Other_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Live_Argument'Address], System.Null_Address);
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
         2898696987, Godot.Handle (Self), [Id_Argument'Address, Action_Argument'Address,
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
         "accessibility_update_add_custom_action", 4153150897, Godot.Handle (Self), [Id_Argument'Address,
         Action_Id_Argument'Address, Action_Description.Value.Native'Address], System.Null_Address);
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
         "accessibility_update_set_table_row_count", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Count_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_table_column_count", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Count_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_table_row_index", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Index_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_table_column_index", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Index_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_table_cell_position", 4288446313, Godot.Handle (Self), [Id_Argument'Address,
         Row_Index_Argument'Address, Column_Index_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_table_cell_span", 4288446313, Godot.Handle (Self), [Id_Argument'Address,
         Row_Span_Argument'Address, Column_Span_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_item_count", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Size_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_item_index", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Index_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_item_level", 3411492887, Godot.Handle (Self), [Id_Argument'Address,
         Level_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_item_selected", 1265174801, Godot.Handle (Self), [Id_Argument'Address,
         Selected_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_item_expanded", 1265174801, Godot.Handle (Self), [Id_Argument'Address,
         Expanded_Argument'Address], System.Null_Address);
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
         2040885448, Godot.Handle (Self), [Id_Argument'Address, Popup_Argument'Address], System.Null_Address);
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
         1265174801, Godot.Handle (Self), [Id_Argument'Address, Checekd_Argument'Address], System.Null_Address);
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
         1794382983, Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         2513314492, Godot.Handle (Self), [Id_Argument'Address, Min_Argument'Address, Max_Argument'Address],
         System.Null_Address);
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
         1794382983, Godot.Handle (Self), [Id_Argument'Address, Step_Argument'Address], System.Null_Address);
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
         1794382983, Godot.Handle (Self), [Id_Argument'Address, Jump_Argument'Address], System.Null_Address);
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
         1794382983, Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_scroll_x_range", 2513314492, Godot.Handle (Self), [Id_Argument'Address,
         Min_Argument'Address, Max_Argument'Address], System.Null_Address);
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
         1794382983, Godot.Handle (Self), [Id_Argument'Address, Position_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_scroll_y_range", 2513314492, Godot.Handle (Self), [Id_Argument'Address,
         Min_Argument'Address, Max_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_text_decorations", 1672422386, Godot.Handle (Self), [Id_Argument'Address,
         Underline_Argument'Address, Strikethrough_Argument'Address, Overline_Argument'Address], System.Null_Address);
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
         3725995085, Godot.Handle (Self), [Id_Argument'Address, Align_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_text_selection", 3119144029, Godot.Handle (Self), [Id_Argument'Address,
         Text_Start_Id_Argument'Address, Start_Char_Argument'Address, Text_End_Id_Argument'Address,
         End_Char_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Flag_Argument'Address, Value_Argument'Address],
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
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Classname.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Classname;

   Accessibility_Update_Set_Placeholder_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Placeholder
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Placeholder_Bind, "DisplayServer",
         "accessibility_update_set_placeholder", 2726140452, Godot.Handle (Self), [Id_Argument'Address,
         Placeholder.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Placeholder;

   Accessibility_Update_Set_Language_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Language : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Language_Bind, "DisplayServer", "accessibility_update_set_language",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Language.Value.Native'Address], System.Null_Address);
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
         "accessibility_update_set_text_orientation", 1265174801, Godot.Handle (Self), [Id_Argument'Address,
         Vertical_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_list_orientation", 1265174801, Godot.Handle (Self), [Id_Argument'Address,
         Vertical_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_List_Orientation;

   Accessibility_Update_Set_Shortcut_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Shortcut
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Shortcut_Bind, "DisplayServer", "accessibility_update_set_shortcut",
         2726140452, Godot.Handle (Self), [Id_Argument'Address, Shortcut.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Shortcut;

   Accessibility_Update_Set_Url_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Url
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Url  : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Url_Bind, "DisplayServer", "accessibility_update_set_url", 2726140452,
         Godot.Handle (Self), [Id_Argument'Address, Url.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Url;

   Accessibility_Update_Set_Role_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_Role_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_Role_Description_Bind, "DisplayServer",
         "accessibility_update_set_role_description", 2726140452, Godot.Handle (Self), [Id_Argument'Address,
         Description.Value.Native'Address], System.Null_Address);
   end Accessibility_Update_Set_Role_Description;

   Accessibility_Update_Set_State_Description_Bind : Runtime.Method_Cache;

   procedure Accessibility_Update_Set_State_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString) is
      Id_Argument : aliased constant Godot.RID := Id;
   begin
      Runtime.Call (Accessibility_Update_Set_State_Description_Bind, "DisplayServer",
         "accessibility_update_set_state_description", 2726140452, Godot.Handle (Self), [Id_Argument'Address,
         Description.Value.Native'Address], System.Null_Address);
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
         "accessibility_update_set_color_value", 2948539648, Godot.Handle (Self), [Id_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_background_color", 2948539648, Godot.Handle (Self), [Id_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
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
         "accessibility_update_set_foreground_color", 2948539648, Godot.Handle (Self), [Id_Argument'Address,
         Color_Value_Argument'Address], System.Null_Address);
   end Accessibility_Update_Set_Foreground_Color;

   Ime_Get_Selection_Bind : Runtime.Method_Cache;

   function Ime_Get_Selection (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i is
      Result : aliased Godot.Vector2i;
   begin
      Runtime.Call (Ime_Get_Selection_Bind, "DisplayServer", "ime_get_selection", 3690982128, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Ime_Get_Selection;

   Ime_Get_Text_Bind : Runtime.Method_Cache;

   function Ime_Get_Text (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Ime_Get_Text_Bind, "DisplayServer", "ime_get_text", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
         Godot.Handle (Self), [Existing_Text.Value.Native'Address, Position_Argument'Address,
         Type_Value_Argument'Address, Max_Length_Argument'Address, Cursor_Start_Argument'Address,
         Cursor_End_Argument'Address], System.Null_Address);
   end Virtual_Keyboard_Show;

   Virtual_Keyboard_Hide_Bind : Runtime.Method_Cache;

   procedure Virtual_Keyboard_Hide (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Virtual_Keyboard_Hide_Bind, "DisplayServer", "virtual_keyboard_hide", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Virtual_Keyboard_Hide;

   Virtual_Keyboard_Get_Height_Bind : Runtime.Method_Cache;

   function Virtual_Keyboard_Get_Height (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Virtual_Keyboard_Get_Height_Bind, "DisplayServer", "virtual_keyboard_get_height", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Virtual_Keyboard_Get_Height;

   Has_Hardware_Keyboard_Bind : Runtime.Method_Cache;

   function Has_Hardware_Keyboard (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Hardware_Keyboard_Bind, "DisplayServer", "has_hardware_keyboard", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Hardware_Keyboard;

   Set_Hardware_Keyboard_Connection_Change_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Hardware_Keyboard_Connection_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable) is
   begin
      Runtime.Call (Set_Hardware_Keyboard_Connection_Change_Callback_Bind, "DisplayServer",
         "set_hardware_keyboard_connection_change_callback", 1611583062, Godot.Handle (Self),
         [Callable_Value.Value.Native'Address], System.Null_Address);
   end Set_Hardware_Keyboard_Connection_Change_Callback;

   Cursor_Set_Shape_Bind : Runtime.Method_Cache;

   procedure Cursor_Set_Shape (Self : Godot.DisplayServer.DisplayServer; Shape : Godot.DisplayServer.CursorShape) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.DisplayServer.CursorShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Cursor_Set_Shape_Bind, "DisplayServer", "cursor_set_shape", 2026291549, Godot.Handle (Self),
         [Shape_Argument'Address], System.Null_Address);
   end Cursor_Set_Shape;

   Cursor_Get_Shape_Bind : Runtime.Method_Cache;

   function Cursor_Get_Shape (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.CursorShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Cursor_Get_Shape_Bind, "DisplayServer", "cursor_get_shape", 1087724927, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Cursor_Argument'Address, Shape_Argument'Address, Hotspot_Argument'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Title.Value.Native'Address, Text.Value.Native'Address, Image_Argument'Address,
         Callback.Value.Native'Address], Result'Address);
      return Integer (Result);
   end Send_Toast_Notification;

   Hide_Toast_Notification_Bind : Runtime.Method_Cache;

   procedure Hide_Toast_Notification (Self : Godot.DisplayServer.DisplayServer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Hide_Toast_Notification_Bind, "DisplayServer", "hide_toast_notification", 1286410249,
         Godot.Handle (Self), [Id_Argument'Address], System.Null_Address);
   end Hide_Toast_Notification;

   Get_Swap_Cancel_Ok_Bind : Runtime.Method_Cache;

   function Get_Swap_Cancel_Ok (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Swap_Cancel_Ok_Bind, "DisplayServer", "get_swap_cancel_ok", 2240911060, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Swap_Cancel_Ok;

   Enable_For_Stealing_Focus_Bind : Runtime.Method_Cache;

   procedure Enable_For_Stealing_Focus (Self : Godot.DisplayServer.DisplayServer; Process_Id : Long_Long_Integer) is
      Process_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Process_Id);
   begin
      Runtime.Call (Enable_For_Stealing_Focus_Bind, "DisplayServer", "enable_for_stealing_focus", 1286410249,
         Godot.Handle (Self), [Process_Id_Argument'Address], System.Null_Address);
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
      Runtime.Call (Dialog_Show_Bind, "DisplayServer", "dialog_show", 4115553226, Godot.Handle (Self),
         [Title.Value.Native'Address, Description.Value.Native'Address, Buttons.Value.Native'Address,
         Callback.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (Dialog_Input_Text_Bind, "DisplayServer", "dialog_input_text", 3088703427, Godot.Handle (Self),
         [Title.Value.Native'Address, Description.Value.Native'Address, Existing_Text.Value.Native'Address,
         Callback.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
      Runtime.Call (File_Dialog_Show_Bind, "DisplayServer", "file_dialog_show", 1386825884, Godot.Handle (Self),
         [Title.Value.Native'Address, Current_Directory.Value.Native'Address, Filename.Value.Native'Address,
         Show_Hidden_Argument'Address, Mode_Argument'Address, Filters.Value.Native'Address,
         Callback.Value.Native'Address, Parent_Window_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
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
         Godot.Handle (Self), [Title.Value.Native'Address, Current_Directory.Value.Native'Address,
         Root.Value.Native'Address, Filename.Value.Native'Address, Show_Hidden_Argument'Address,
         Mode_Argument'Address, Filters.Value.Native'Address, Options.Value.Native'Address,
         Callback.Value.Native'Address, Parent_Window_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end File_Dialog_With_Options_Show;

   Beep_Bind : Runtime.Method_Cache;

   procedure Beep (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Beep_Bind, "DisplayServer", "beep", 4051624405, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         System.Null_Address);
   end Beep;

   Keyboard_Get_Layout_Count_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Layout_Count_Bind, "DisplayServer", "keyboard_get_layout_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Keyboard_Get_Layout_Count;

   Keyboard_Get_Current_Layout_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Current_Layout (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Keyboard_Get_Current_Layout_Bind, "DisplayServer", "keyboard_get_current_layout", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Keyboard_Get_Current_Layout;

   Keyboard_Set_Current_Layout_Bind : Runtime.Method_Cache;

   procedure Keyboard_Set_Current_Layout (Self : Godot.DisplayServer.DisplayServer; Index : Integer) is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
   begin
      Runtime.Call (Keyboard_Set_Current_Layout_Bind, "DisplayServer", "keyboard_set_current_layout", 1286410249,
         Godot.Handle (Self), [Index_Argument'Address], System.Null_Address);
   end Keyboard_Set_Current_Layout;

   Keyboard_Get_Layout_Language_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Language
     (Self  : Godot.DisplayServer.DisplayServer;
      Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Keyboard_Get_Layout_Language_Bind, "DisplayServer", "keyboard_get_layout_language", 844755477,
         Godot.Handle (Self), [Index_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Keyboard_Get_Layout_Language;

   Keyboard_Get_Layout_Name_Bind : Runtime.Method_Cache;

   function Keyboard_Get_Layout_Name (Self : Godot.DisplayServer.DisplayServer; Index : Integer) return Godot.GString is
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Keyboard_Get_Layout_Name_Bind, "DisplayServer", "keyboard_get_layout_name", 844755477,
         Godot.Handle (Self), [Index_Argument'Address], Result.Value.Native'Address);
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
         3447613187, Godot.Handle (Self), [Keycode_Argument'Address], Result'Address);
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
         3447613187, Godot.Handle (Self), [Keycode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Keyboard_Get_Label_From_Physical;

   Show_Emoji_And_Symbol_Picker_Bind : Runtime.Method_Cache;

   procedure Show_Emoji_And_Symbol_Picker (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Show_Emoji_And_Symbol_Picker_Bind, "DisplayServer", "show_emoji_and_symbol_picker", 4051624405,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Show_Emoji_And_Symbol_Picker;

   Color_Picker_Bind : Runtime.Method_Cache;

   function Color_Picker (Self : Godot.DisplayServer.DisplayServer; Callback : Godot.Callable) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Color_Picker_Bind, "DisplayServer", "color_picker", 151643214, Godot.Handle (Self),
         [Callback.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Color_Picker;

   Process_Events_Bind : Runtime.Method_Cache;

   procedure Process_Events (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Process_Events_Bind, "DisplayServer", "process_events", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Process_Events;

   Force_Process_And_Drop_Events_Bind : Runtime.Method_Cache;

   procedure Force_Process_And_Drop_Events (Self : Godot.DisplayServer.DisplayServer) is
   begin
      Runtime.Call (Force_Process_And_Drop_Events_Bind, "DisplayServer", "force_process_and_drop_events", 3218959716,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Force_Process_And_Drop_Events;

   Set_Native_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Native_Icon (Self : Godot.DisplayServer.DisplayServer; Filename : Godot.GString) is
   begin
      Runtime.Call (Set_Native_Icon_Bind, "DisplayServer", "set_native_icon", 83702148, Godot.Handle (Self),
         [Filename.Value.Native'Address], System.Null_Address);
   end Set_Native_Icon;

   Set_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Icon (Self : Godot.DisplayServer.DisplayServer; Image_Value : Godot.Image.Image'Class) is
      Image_Value_Argument : aliased constant System.Address := Godot.Handle (Image_Value);
   begin
      Runtime.Call (Set_Icon_Bind, "DisplayServer", "set_icon", 532598488, Godot.Handle (Self),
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
         Godot.Handle (Self), [Icon_Argument'Address, Tooltip.Value.Native'Address, Callback.Value.Native'Address],
         Result'Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Icon_Argument'Address], System.Null_Address);
   end Status_Indicator_Set_Icon;

   Status_Indicator_Set_Tooltip_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Integer;
      Tooltip : Godot.GString) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Status_Indicator_Set_Tooltip_Bind, "DisplayServer", "status_indicator_set_tooltip", 501894301,
         Godot.Handle (Self), [Id_Argument'Address, Tooltip.Value.Native'Address], System.Null_Address);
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
         Godot.Handle (Self), [Id_Argument'Address, Menu_Rid_Argument'Address], System.Null_Address);
   end Status_Indicator_Set_Menu;

   Status_Indicator_Set_Callback_Bind : Runtime.Method_Cache;

   procedure Status_Indicator_Set_Callback
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Callback : Godot.Callable) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Status_Indicator_Set_Callback_Bind, "DisplayServer", "status_indicator_set_callback", 957362965,
         Godot.Handle (Self), [Id_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Status_Indicator_Set_Callback;

   Status_Indicator_Get_Rect_Bind : Runtime.Method_Cache;

   function Status_Indicator_Get_Rect (Self : Godot.DisplayServer.DisplayServer; Id : Integer) return Godot.Rect2 is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.Rect2;
   begin
      Runtime.Call (Status_Indicator_Get_Rect_Bind, "DisplayServer", "status_indicator_get_rect", 3327874267,
         Godot.Handle (Self), [Id_Argument'Address], Result'Address);
      return Result;
   end Status_Indicator_Get_Rect;

   Delete_Status_Indicator_Bind : Runtime.Method_Cache;

   procedure Delete_Status_Indicator (Self : Godot.DisplayServer.DisplayServer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Delete_Status_Indicator_Bind, "DisplayServer", "delete_status_indicator", 1286410249,
         Godot.Handle (Self), [Id_Argument'Address], System.Null_Address);
   end Delete_Status_Indicator;

   Tablet_Get_Driver_Count_Bind : Runtime.Method_Cache;

   function Tablet_Get_Driver_Count (Self : Godot.DisplayServer.DisplayServer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Tablet_Get_Driver_Count_Bind, "DisplayServer", "tablet_get_driver_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Tablet_Get_Driver_Count;

   Tablet_Get_Driver_Name_Bind : Runtime.Method_Cache;

   function Tablet_Get_Driver_Name (Self : Godot.DisplayServer.DisplayServer; Idx : Integer) return Godot.GString is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tablet_Get_Driver_Name_Bind, "DisplayServer", "tablet_get_driver_name", 844755477,
         Godot.Handle (Self), [Idx_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Tablet_Get_Driver_Name;

   Tablet_Get_Current_Driver_Bind : Runtime.Method_Cache;

   function Tablet_Get_Current_Driver (Self : Godot.DisplayServer.DisplayServer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Tablet_Get_Current_Driver_Bind, "DisplayServer", "tablet_get_current_driver", 201670096,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Tablet_Get_Current_Driver;

   Tablet_Set_Current_Driver_Bind : Runtime.Method_Cache;

   procedure Tablet_Set_Current_Driver (Self : Godot.DisplayServer.DisplayServer; Name : Godot.GString) is
   begin
      Runtime.Call (Tablet_Set_Current_Driver_Bind, "DisplayServer", "tablet_set_current_driver", 83702148,
         Godot.Handle (Self), [Name.Value.Native'Address], System.Null_Address);
   end Tablet_Set_Current_Driver;

   Is_Window_Transparency_Available_Bind : Runtime.Method_Cache;

   function Is_Window_Transparency_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Window_Transparency_Available_Bind, "DisplayServer", "is_window_transparency_available",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Window_Transparency_Available;

   Register_Additional_Output_Bind : Runtime.Method_Cache;

   procedure Register_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Register_Additional_Output_Bind, "DisplayServer", "register_additional_output", 3975164845,
         Godot.Handle (Self), [Object_Value_Argument'Address], System.Null_Address);
   end Register_Additional_Output;

   Unregister_Additional_Output_Bind : Runtime.Method_Cache;

   procedure Unregister_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class) is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
   begin
      Runtime.Call (Unregister_Additional_Output_Bind, "DisplayServer", "unregister_additional_output", 3975164845,
         Godot.Handle (Self), [Object_Value_Argument'Address], System.Null_Address);
   end Unregister_Additional_Output;

   Has_Additional_Outputs_Bind : Runtime.Method_Cache;

   function Has_Additional_Outputs (Self : Godot.DisplayServer.DisplayServer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Additional_Outputs_Bind, "DisplayServer", "has_additional_outputs", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Additional_Outputs;

   Is_In_Pip_Mode_Bind : Runtime.Method_Cache;

   function Is_In_Pip_Mode (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_In_Pip_Mode_Bind, "DisplayServer", "is_in_pip_mode", 1885608816, Godot.Handle (Self),
         [Window_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_In_Pip_Mode;

   Pip_Mode_Enter_Bind : Runtime.Method_Cache;

   procedure Pip_Mode_Enter (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) is
      Window_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Window_Id);
   begin
      Runtime.Call (Pip_Mode_Enter_Bind, "DisplayServer", "pip_mode_enter", 1995695955, Godot.Handle (Self),
         [Window_Id_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Numerator_Argument'Address, Denominator_Argument'Address, Window_Id_Argument'Address],
         System.Null_Address);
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
         "pip_mode_set_auto_enter_on_background", 1661950165, Godot.Handle (Self),
         [Auto_Enter_On_Background_Argument'Address, Window_Id_Argument'Address], System.Null_Address);
   end Pip_Mode_Set_Auto_Enter_On_Background;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "DisplayServer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("DisplayServer", Godot.DisplayServer.DisplayServer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.DisplayServer;
