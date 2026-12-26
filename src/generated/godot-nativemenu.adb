--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Texture2D;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NativeMenu is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NativeMenu.NativeMenu do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return NativeMenu is
   begin
      return NativeMenu (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "NativeMenu"), NativeMenu'Tag,
        Owned => False));
   end Singleton;

   function Create return NativeMenu'Class is
   begin
      return NativeMenu'Class (Runtime.Construct_Object ("NativeMenu", NativeMenu'Tag));
   end Create;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature (Self : Godot.NativeMenu.NativeMenu; Feature_Value : Godot.NativeMenu.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NativeMenu.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "NativeMenu", "has_feature", 1708975490, Runtime.Not_Null (Godot.Handle (Self)),
         [Feature_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Feature;

   Has_System_Menu_Bind : Runtime.Method_Cache;

   function Has_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Boolean is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_System_Menu_Bind, "NativeMenu", "has_system_menu", 718213027,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_System_Menu;

   Get_System_Menu_Bind : Runtime.Method_Cache;

   function Get_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_System_Menu_Bind, "NativeMenu", "get_system_menu", 469707506,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Id_Argument'Address], Result'Address);
      return Result;
   end Get_System_Menu;

   Get_System_Menu_Name_Bind : Runtime.Method_Cache;

   function Get_System_Menu_Name
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Menu_Name_Bind, "NativeMenu", "get_system_menu_name", 1281499290,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Menu_Name;

   Get_System_Menu_Text_Bind : Runtime.Method_Cache;

   function Get_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Menu_Text_Bind, "NativeMenu", "get_system_menu_text", 1281499290,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Menu_Text;

   Set_System_Menu_Text_Bind : Runtime.Method_Cache;

   procedure Set_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus;
      Name    : Godot.GString) is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
   begin
      Runtime.Call (Set_System_Menu_Text_Bind, "NativeMenu", "set_system_menu_text", 3925225603,
         Runtime.Not_Null (Godot.Handle (Self)), [Menu_Id_Argument'Address, Name.Value.Native'Address],
         System.Null_Address);
   end Set_System_Menu_Text;

   Create_Menu_Bind : Runtime.Method_Cache;

   function Create_Menu (Self : Godot.NativeMenu.NativeMenu) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Menu_Bind, "NativeMenu", "create_menu", 529393457, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Create_Menu;

   Has_Menu_Bind : Runtime.Method_Cache;

   function Has_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Menu_Bind, "NativeMenu", "has_menu", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Menu;

   Free_Menu_Bind : Runtime.Method_Cache;

   procedure Free_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Menu_Bind, "NativeMenu", "free_menu", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Menu;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Vector2 is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "NativeMenu", "get_size", 2440833711, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Size;

   Popup_Bind : Runtime.Method_Cache;

   procedure Popup
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Position  : Godot.Vector2i) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Position_Argument : aliased constant Godot.Vector2i := Position;
   begin
      Runtime.Call (Popup_Bind, "NativeMenu", "popup", 2450610377, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address, Position_Argument'Address], System.Null_Address);
   end Popup;

   Set_Interface_Direction_Bind : Runtime.Method_Cache;

   procedure Set_Interface_Direction
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Is_Rtl    : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Is_Rtl_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Is_Rtl);
   begin
      Runtime.Call (Set_Interface_Direction_Bind, "NativeMenu", "set_interface_direction", 1265174801,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Is_Rtl_Argument'Address],
         System.Null_Address);
   end Set_Interface_Direction;

   Set_Popup_Open_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Popup_Open_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Set_Popup_Open_Callback_Bind, "NativeMenu", "set_popup_open_callback", 3379118538,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Set_Popup_Open_Callback;

   Get_Popup_Open_Callback_Bind : Runtime.Method_Cache;

   function Get_Popup_Open_Callback (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Popup_Open_Callback_Bind, "NativeMenu", "get_popup_open_callback", 3170603026,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Popup_Open_Callback;

   Set_Popup_Close_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Set_Popup_Close_Callback_Bind, "NativeMenu", "set_popup_close_callback", 3379118538,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Set_Popup_Close_Callback;

   Get_Popup_Close_Callback_Bind : Runtime.Method_Cache;

   function Get_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Popup_Close_Callback_Bind, "NativeMenu", "get_popup_close_callback", 3170603026,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Popup_Close_Callback;

   Set_Minimum_Width_Bind : Runtime.Method_Cache;

   procedure Set_Minimum_Width
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Width     : Float) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Width_Argument : aliased constant Long_Float := Long_Float (Width);
   begin
      Runtime.Call (Set_Minimum_Width_Bind, "NativeMenu", "set_minimum_width", 1794382983,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Width_Argument'Address],
         System.Null_Address);
   end Set_Minimum_Width;

   Get_Minimum_Width_Bind : Runtime.Method_Cache;

   function Get_Minimum_Width (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Float is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Minimum_Width_Bind, "NativeMenu", "get_minimum_width", 866169185,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Minimum_Width;

   Is_Opened_Bind : Runtime.Method_Cache;

   function Is_Opened (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Opened_Bind, "NativeMenu", "is_opened", 4155700596, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Opened;

   Add_Submenu_Item_Bind : Runtime.Method_Cache;

   function Add_Submenu_Item
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Label       : Godot.GString;
      Submenu_Rid : Godot.RID;
      Tag         : Godot.Variant := Godot.NIL;
      Index       : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Submenu_Rid_Argument : aliased constant Godot.RID := Submenu_Rid;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Submenu_Item_Bind, "NativeMenu", "add_submenu_item", 1002030223,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Label.Value.Native'Address,
         Submenu_Rid_Argument'Address, Tag.Value.Native'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Submenu_Item;

   Add_Item_Bind : Runtime.Method_Cache;

   function Add_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Item_Bind, "NativeMenu", "add_item", 980552939, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address, Label.Value.Native'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Item;

   Add_Check_Item_Bind : Runtime.Method_Cache;

   function Add_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Check_Item_Bind, "NativeMenu", "add_check_item", 980552939,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Check_Item;

   Add_Icon_Item_Bind : Runtime.Method_Cache;

   function Add_Icon_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Icon_Item_Bind, "NativeMenu", "add_icon_item", 1372188274,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Icon_Argument'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Icon_Item;

   Add_Icon_Check_Item_Bind : Runtime.Method_Cache;

   function Add_Icon_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Icon_Check_Item_Bind, "NativeMenu", "add_icon_check_item", 1372188274,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Icon_Argument'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Icon_Check_Item;

   Add_Radio_Check_Item_Bind : Runtime.Method_Cache;

   function Add_Radio_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Radio_Check_Item_Bind, "NativeMenu", "add_radio_check_item", 980552939,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Radio_Check_Item;

   Add_Icon_Radio_Check_Item_Bind : Runtime.Method_Cache;

   function Add_Icon_Radio_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Icon_Radio_Check_Item_Bind, "NativeMenu", "add_icon_radio_check_item", 1372188274,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Icon_Argument'Address,
         Label.Value.Native'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Icon_Radio_Check_Item;

   Add_Multistate_Item_Bind : Runtime.Method_Cache;

   function Add_Multistate_Item
     (Self          : Godot.NativeMenu.NativeMenu;
      Rid_Value     : Godot.RID;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
      Default_State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Default_State);
      Accelerator_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Accelerator);
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Multistate_Item_Bind, "NativeMenu", "add_multistate_item", 2674635658,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Label.Value.Native'Address,
         Max_States_Argument'Address, Default_State_Argument'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Multistate_Item;

   Add_Separator_Bind : Runtime.Method_Cache;

   function Add_Separator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Index     : Integer := -1) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Separator_Bind, "NativeMenu", "add_separator", 448810126,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Add_Separator;

   Find_Item_Index_With_Text_Bind : Runtime.Method_Cache;

   function Find_Item_Index_With_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Text      : Godot.GString) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Item_Index_With_Text_Bind, "NativeMenu", "find_item_index_with_text", 1362438794,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Text.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Find_Item_Index_With_Text;

   Find_Item_Index_With_Tag_Bind : Runtime.Method_Cache;

   function Find_Item_Index_With_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Tag       : Godot.Variant) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Item_Index_With_Tag_Bind, "NativeMenu", "find_item_index_with_tag", 1260085030,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Tag.Value.Native'Address],
         Result'Address);
      return Integer (Result);
   end Find_Item_Index_With_Tag;

   Find_Item_Index_With_Submenu_Bind : Runtime.Method_Cache;

   function Find_Item_Index_With_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Submenu_Rid : Godot.RID) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Submenu_Rid_Argument : aliased constant Godot.RID := Submenu_Rid;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Find_Item_Index_With_Submenu_Bind, "NativeMenu", "find_item_index_with_submenu", 893635918,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Submenu_Rid_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Find_Item_Index_With_Submenu;

   Is_Item_Checked_Bind : Runtime.Method_Cache;

   function Is_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Checked_Bind, "NativeMenu", "is_item_checked", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Checked;

   Is_Item_Indeterminate_Bind : Runtime.Method_Cache;

   function Is_Item_Indeterminate
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Indeterminate_Bind, "NativeMenu", "is_item_indeterminate", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Indeterminate;

   Is_Item_Checkable_Bind : Runtime.Method_Cache;

   function Is_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Checkable_Bind, "NativeMenu", "is_item_checkable", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Checkable;

   Is_Item_Radio_Checkable_Bind : Runtime.Method_Cache;

   function Is_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Radio_Checkable_Bind, "NativeMenu", "is_item_radio_checkable", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Radio_Checkable;

   Get_Item_Callback_Bind : Runtime.Method_Cache;

   function Get_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Item_Callback_Bind, "NativeMenu", "get_item_callback", 1639989698,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Item_Callback;

   Get_Item_Key_Callback_Bind : Runtime.Method_Cache;

   function Get_Item_Key_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Item_Key_Callback_Bind, "NativeMenu", "get_item_key_callback", 1639989698,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Item_Key_Callback;

   Get_Item_Tag_Bind : Runtime.Method_Cache;

   function Get_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Variant is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Item_Tag_Bind, "NativeMenu", "get_item_tag", 4069510997,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Item_Tag;

   Get_Item_Text_Bind : Runtime.Method_Cache;

   function Get_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Text_Bind, "NativeMenu", "get_item_text", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Item_Text;

   Get_Item_Submenu_Bind : Runtime.Method_Cache;

   function Get_Item_Submenu
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.RID is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Item_Submenu_Bind, "NativeMenu", "get_item_submenu", 1066463050,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result;
   end Get_Item_Submenu;

   Get_Item_Accelerator_Bind : Runtime.Method_Cache;

   function Get_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Global_Scope.Key is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Accelerator_Bind, "NativeMenu", "get_item_accelerator", 316800700,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Godot.Global_Scope.Key'Enum_Val (Result);
   end Get_Item_Accelerator;

   Is_Item_Disabled_Bind : Runtime.Method_Cache;

   function Is_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Disabled_Bind, "NativeMenu", "is_item_disabled", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Disabled;

   Is_Item_Hidden_Bind : Runtime.Method_Cache;

   function Is_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Item_Hidden_Bind, "NativeMenu", "is_item_hidden", 3120086654,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Item_Hidden;

   Get_Item_Tooltip_Bind : Runtime.Method_Cache;

   function Get_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Item_Tooltip_Bind, "NativeMenu", "get_item_tooltip", 1464764419,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Get_Item_Tooltip;

   Get_Item_State_Bind : Runtime.Method_Cache;

   function Get_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_State_Bind, "NativeMenu", "get_item_state", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_State;

   Get_Item_Max_States_Bind : Runtime.Method_Cache;

   function Get_Item_Max_States
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Max_States_Bind, "NativeMenu", "get_item_max_states", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Max_States;

   Get_Item_Icon_Bind : Runtime.Method_Cache;

   function Get_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Item_Icon_Bind, "NativeMenu", "get_item_icon", 3391850701,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Owned => True));
   end Get_Item_Icon;

   Get_Item_Indentation_Level_Bind : Runtime.Method_Cache;

   function Get_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Indentation_Level_Bind, "NativeMenu", "get_item_indentation_level", 1120910005,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Indentation_Level;

   Set_Item_Checked_Bind : Runtime.Method_Cache;

   procedure Set_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checked   : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checked_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checked);
   begin
      Runtime.Call (Set_Item_Checked_Bind, "NativeMenu", "set_item_checked", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Checked_Argument'Address], System.Null_Address);
   end Set_Item_Checked;

   Set_Item_Indeterminate_Bind : Runtime.Method_Cache;

   procedure Set_Item_Indeterminate
     (Self          : Godot.NativeMenu.NativeMenu;
      Rid_Value     : Godot.RID;
      Idx           : Integer;
      Indeterminate : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Indeterminate_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Indeterminate);
   begin
      Runtime.Call (Set_Item_Indeterminate_Bind, "NativeMenu", "set_item_indeterminate", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Indeterminate_Argument'Address], System.Null_Address);
   end Set_Item_Indeterminate;

   Set_Item_Checkable_Bind : Runtime.Method_Cache;

   procedure Set_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checkable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checkable);
   begin
      Runtime.Call (Set_Item_Checkable_Bind, "NativeMenu", "set_item_checkable", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Checkable_Argument'Address], System.Null_Address);
   end Set_Item_Checkable;

   Set_Item_Radio_Checkable_Bind : Runtime.Method_Cache;

   procedure Set_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Checkable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Checkable);
   begin
      Runtime.Call (Set_Item_Radio_Checkable_Bind, "NativeMenu", "set_item_radio_checkable", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Checkable_Argument'Address], System.Null_Address);
   end Set_Item_Radio_Checkable;

   Set_Item_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Callback_Bind, "NativeMenu", "set_item_callback", 2779810226,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Set_Item_Callback;

   Set_Item_Hover_Callbacks_Bind : Runtime.Method_Cache;

   procedure Set_Item_Hover_Callbacks
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Hover_Callbacks_Bind, "NativeMenu", "set_item_hover_callbacks", 2779810226,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Callback.Value.Native'Address], System.Null_Address);
   end Set_Item_Hover_Callbacks;

   Set_Item_Key_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Item_Key_Callback
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Idx          : Integer;
      Key_Callback : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Key_Callback_Bind, "NativeMenu", "set_item_key_callback", 2779810226,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Key_Callback.Value.Native'Address], System.Null_Address);
   end Set_Item_Key_Callback;

   Set_Item_Tag_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tag       : Godot.Variant) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Tag_Bind, "NativeMenu", "set_item_tag", 2706844827,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Tag.Value.Native'Address], System.Null_Address);
   end Set_Item_Tag;

   Set_Item_Text_Bind : Runtime.Method_Cache;

   procedure Set_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Text      : Godot.GString) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Text_Bind, "NativeMenu", "set_item_text", 4153150897,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Text.Value.Native'Address], System.Null_Address);
   end Set_Item_Text;

   Set_Item_Submenu_Bind : Runtime.Method_Cache;

   procedure Set_Item_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Idx         : Integer;
      Submenu_Rid : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Submenu_Rid_Argument : aliased constant Godot.RID := Submenu_Rid;
   begin
      Runtime.Call (Set_Item_Submenu_Bind, "NativeMenu", "set_item_submenu", 2310537182,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Submenu_Rid_Argument'Address], System.Null_Address);
   end Set_Item_Submenu;

   Set_Item_Accelerator_Bind : Runtime.Method_Cache;

   procedure Set_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
   begin
      Runtime.Call (Set_Item_Accelerator_Bind, "NativeMenu", "set_item_accelerator", 786300043,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Keycode_Argument'Address], System.Null_Address);
   end Set_Item_Accelerator;

   Set_Item_Disabled_Bind : Runtime.Method_Cache;

   procedure Set_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Disabled  : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Disabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Disabled);
   begin
      Runtime.Call (Set_Item_Disabled_Bind, "NativeMenu", "set_item_disabled", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Disabled_Argument'Address], System.Null_Address);
   end Set_Item_Disabled;

   Set_Item_Hidden_Bind : Runtime.Method_Cache;

   procedure Set_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Hidden    : Boolean) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Hidden_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Hidden);
   begin
      Runtime.Call (Set_Item_Hidden_Bind, "NativeMenu", "set_item_hidden", 2658558584,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Hidden_Argument'Address], System.Null_Address);
   end Set_Item_Hidden;

   Set_Item_Tooltip_Bind : Runtime.Method_Cache;

   procedure Set_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tooltip   : Godot.GString) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Set_Item_Tooltip_Bind, "NativeMenu", "set_item_tooltip", 4153150897,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Tooltip.Value.Native'Address], System.Null_Address);
   end Set_Item_Tooltip;

   Set_Item_State_Bind : Runtime.Method_Cache;

   procedure Set_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      State     : Integer) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      State_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (State);
   begin
      Runtime.Call (Set_Item_State_Bind, "NativeMenu", "set_item_state", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         State_Argument'Address], System.Null_Address);
   end Set_Item_State;

   Set_Item_Max_States_Bind : Runtime.Method_Cache;

   procedure Set_Item_Max_States
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Max_States : Integer) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Max_States_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_States);
   begin
      Runtime.Call (Set_Item_Max_States_Bind, "NativeMenu", "set_item_max_states", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Max_States_Argument'Address], System.Null_Address);
   end Set_Item_Max_States;

   Set_Item_Icon_Bind : Runtime.Method_Cache;

   procedure Set_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Icon_Argument : aliased constant System.Address := Godot.Handle (Icon);
   begin
      Runtime.Call (Set_Item_Icon_Bind, "NativeMenu", "set_item_icon", 1388763257,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Icon_Argument'Address], System.Null_Address);
   end Set_Item_Icon;

   Set_Item_Indentation_Level_Bind : Runtime.Method_Cache;

   procedure Set_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Level     : Integer) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Level_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Level);
   begin
      Runtime.Call (Set_Item_Indentation_Level_Bind, "NativeMenu", "set_item_indentation_level", 4288446313,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Level_Argument'Address], System.Null_Address);
   end Set_Item_Indentation_Level;

   Set_Item_Index_Bind : Runtime.Method_Cache;

   function Set_Item_Index
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Target_Idx : Integer) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Target_Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Target_Idx);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Set_Item_Index_Bind, "NativeMenu", "set_item_index", 23951185,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address, Idx_Argument'Address,
         Target_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Set_Item_Index;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "NativeMenu", "get_item_count", 2198884583,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Is_System_Menu_Bind : Runtime.Method_Cache;

   function Is_System_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_System_Menu_Bind, "NativeMenu", "is_system_menu", 4155700596,
         Runtime.Not_Null (Godot.Handle (Self)), [Rid_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_System_Menu;

   Remove_Item_Bind : Runtime.Method_Cache;

   procedure Remove_Item
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
   begin
      Runtime.Call (Remove_Item_Bind, "NativeMenu", "remove_item", 3411492887, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address, Idx_Argument'Address], System.Null_Address);
   end Remove_Item;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Clear_Bind, "NativeMenu", "clear", 2722037293, Runtime.Not_Null (Godot.Handle (Self)),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Clear;

   function Has_Feature (Feature_Value : Godot.NativeMenu.Feature) return Boolean is
   begin
      return Has_Feature (Singleton, Feature_Value => Feature_Value);
   end Has_Feature;

   function Has_System_Menu (Menu_Id : Godot.NativeMenu.SystemMenus) return Boolean is
   begin
      return Has_System_Menu (Singleton, Menu_Id => Menu_Id);
   end Has_System_Menu;

   function Get_System_Menu (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID is
   begin
      return Get_System_Menu (Singleton, Menu_Id => Menu_Id);
   end Get_System_Menu;

   function Get_System_Menu_Name (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
   begin
      return Get_System_Menu_Name (Singleton, Menu_Id => Menu_Id);
   end Get_System_Menu_Name;

   function Get_System_Menu_Text (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
   begin
      return Get_System_Menu_Text (Singleton, Menu_Id => Menu_Id);
   end Get_System_Menu_Text;

   procedure Set_System_Menu_Text (Menu_Id : Godot.NativeMenu.SystemMenus; Name : Godot.GString) is
   begin
      Set_System_Menu_Text (Singleton, Menu_Id => Menu_Id, Name => Name);
   end Set_System_Menu_Text;

   function Create_Menu return Godot.RID is
   begin
      return Create_Menu (Singleton);
   end Create_Menu;

   function Has_Menu (Rid_Value : Godot.RID) return Boolean is
   begin
      return Has_Menu (Singleton, Rid_Value => Rid_Value);
   end Has_Menu;

   procedure Free_Menu (Rid_Value : Godot.RID) is
   begin
      Free_Menu (Singleton, Rid_Value => Rid_Value);
   end Free_Menu;

   function Get_Size (Rid_Value : Godot.RID) return Godot.Vector2 is
   begin
      return Get_Size (Singleton, Rid_Value => Rid_Value);
   end Get_Size;

   procedure Popup (Rid_Value : Godot.RID; Position : Godot.Vector2i) is
   begin
      Popup (Singleton, Rid_Value => Rid_Value, Position => Position);
   end Popup;

   procedure Set_Interface_Direction (Rid_Value : Godot.RID; Is_Rtl : Boolean) is
   begin
      Set_Interface_Direction (Singleton, Rid_Value => Rid_Value, Is_Rtl => Is_Rtl);
   end Set_Interface_Direction;

   procedure Set_Popup_Open_Callback (Rid_Value : Godot.RID; Callback : Godot.Callable) is
   begin
      Set_Popup_Open_Callback (Singleton, Rid_Value => Rid_Value, Callback => Callback);
   end Set_Popup_Open_Callback;

   function Get_Popup_Open_Callback (Rid_Value : Godot.RID) return Godot.Callable is
   begin
      return Get_Popup_Open_Callback (Singleton, Rid_Value => Rid_Value);
   end Get_Popup_Open_Callback;

   procedure Set_Popup_Close_Callback (Rid_Value : Godot.RID; Callback : Godot.Callable) is
   begin
      Set_Popup_Close_Callback (Singleton, Rid_Value => Rid_Value, Callback => Callback);
   end Set_Popup_Close_Callback;

   function Get_Popup_Close_Callback (Rid_Value : Godot.RID) return Godot.Callable is
   begin
      return Get_Popup_Close_Callback (Singleton, Rid_Value => Rid_Value);
   end Get_Popup_Close_Callback;

   procedure Set_Minimum_Width (Rid_Value : Godot.RID; Width : Float) is
   begin
      Set_Minimum_Width (Singleton, Rid_Value => Rid_Value, Width => Width);
   end Set_Minimum_Width;

   function Get_Minimum_Width (Rid_Value : Godot.RID) return Float is
   begin
      return Get_Minimum_Width (Singleton, Rid_Value => Rid_Value);
   end Get_Minimum_Width;

   function Is_Opened (Rid_Value : Godot.RID) return Boolean is
   begin
      return Is_Opened (Singleton, Rid_Value => Rid_Value);
   end Is_Opened;

   function Add_Submenu_Item
     (Rid_Value   : Godot.RID;
      Label       : Godot.GString;
      Submenu_Rid : Godot.RID;
      Tag         : Godot.Variant := Godot.NIL;
      Index       : Integer := -1) return Integer is
   begin
      return Add_Submenu_Item (Singleton, Rid_Value => Rid_Value, Label => Label, Submenu_Rid => Submenu_Rid,
        Tag => Tag, Index => Index);
   end Add_Submenu_Item;

   function Add_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Item (Singleton, Rid_Value => Rid_Value, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Item;

   function Add_Check_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Check_Item (Singleton, Rid_Value => Rid_Value, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Check_Item;

   function Add_Icon_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Icon_Item (Singleton, Rid_Value => Rid_Value, Icon => Icon, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Icon_Item;

   function Add_Icon_Check_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Icon_Check_Item (Singleton, Rid_Value => Rid_Value, Icon => Icon, Label => Label,
        Callback => Callback, Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Icon_Check_Item;

   function Add_Radio_Check_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Radio_Check_Item (Singleton, Rid_Value => Rid_Value, Label => Label, Callback => Callback,
        Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Radio_Check_Item;

   function Add_Icon_Radio_Check_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer is
   begin
      return Add_Icon_Radio_Check_Item (Singleton, Rid_Value => Rid_Value, Icon => Icon, Label => Label,
        Callback => Callback, Key_Callback => Key_Callback, Tag => Tag, Accelerator => Accelerator, Index => Index);
   end Add_Icon_Radio_Check_Item;

   function Add_Multistate_Item
     (Rid_Value     : Godot.RID;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer is
   begin
      return Add_Multistate_Item (Singleton, Rid_Value => Rid_Value, Label => Label, Max_States => Max_States,
        Default_State => Default_State, Callback => Callback, Key_Callback => Key_Callback, Tag => Tag,
        Accelerator => Accelerator, Index => Index);
   end Add_Multistate_Item;

   function Add_Separator (Rid_Value : Godot.RID; Index : Integer := -1) return Integer is
   begin
      return Add_Separator (Singleton, Rid_Value => Rid_Value, Index => Index);
   end Add_Separator;

   function Find_Item_Index_With_Text (Rid_Value : Godot.RID; Text : Godot.GString) return Integer is
   begin
      return Find_Item_Index_With_Text (Singleton, Rid_Value => Rid_Value, Text => Text);
   end Find_Item_Index_With_Text;

   function Find_Item_Index_With_Tag (Rid_Value : Godot.RID; Tag : Godot.Variant) return Integer is
   begin
      return Find_Item_Index_With_Tag (Singleton, Rid_Value => Rid_Value, Tag => Tag);
   end Find_Item_Index_With_Tag;

   function Find_Item_Index_With_Submenu (Rid_Value : Godot.RID; Submenu_Rid : Godot.RID) return Integer is
   begin
      return Find_Item_Index_With_Submenu (Singleton, Rid_Value => Rid_Value, Submenu_Rid => Submenu_Rid);
   end Find_Item_Index_With_Submenu;

   function Is_Item_Checked (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Checked (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Checked;

   function Is_Item_Indeterminate (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Indeterminate (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Indeterminate;

   function Is_Item_Checkable (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Checkable (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Checkable;

   function Is_Item_Radio_Checkable (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Radio_Checkable (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Radio_Checkable;

   function Get_Item_Callback (Rid_Value : Godot.RID; Idx : Integer) return Godot.Callable is
   begin
      return Get_Item_Callback (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Callback;

   function Get_Item_Key_Callback (Rid_Value : Godot.RID; Idx : Integer) return Godot.Callable is
   begin
      return Get_Item_Key_Callback (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Key_Callback;

   function Get_Item_Tag (Rid_Value : Godot.RID; Idx : Integer) return Godot.Variant is
   begin
      return Get_Item_Tag (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Tag;

   function Get_Item_Text (Rid_Value : Godot.RID; Idx : Integer) return Godot.GString is
   begin
      return Get_Item_Text (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Text;

   function Get_Item_Submenu (Rid_Value : Godot.RID; Idx : Integer) return Godot.RID is
   begin
      return Get_Item_Submenu (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Submenu;

   function Get_Item_Accelerator (Rid_Value : Godot.RID; Idx : Integer) return Godot.Global_Scope.Key is
   begin
      return Get_Item_Accelerator (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Accelerator;

   function Is_Item_Disabled (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Disabled (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Disabled;

   function Is_Item_Hidden (Rid_Value : Godot.RID; Idx : Integer) return Boolean is
   begin
      return Is_Item_Hidden (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Is_Item_Hidden;

   function Get_Item_Tooltip (Rid_Value : Godot.RID; Idx : Integer) return Godot.GString is
   begin
      return Get_Item_Tooltip (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Tooltip;

   function Get_Item_State (Rid_Value : Godot.RID; Idx : Integer) return Integer is
   begin
      return Get_Item_State (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_State;

   function Get_Item_Max_States (Rid_Value : Godot.RID; Idx : Integer) return Integer is
   begin
      return Get_Item_Max_States (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Max_States;

   function Get_Item_Icon (Rid_Value : Godot.RID; Idx : Integer) return Godot.Texture2D.Texture2D'Class is
   begin
      return Get_Item_Icon (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Icon;

   function Get_Item_Indentation_Level (Rid_Value : Godot.RID; Idx : Integer) return Integer is
   begin
      return Get_Item_Indentation_Level (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Get_Item_Indentation_Level;

   procedure Set_Item_Checked
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checked   : Boolean) is
   begin
      Set_Item_Checked (Singleton, Rid_Value => Rid_Value, Idx => Idx, Checked => Checked);
   end Set_Item_Checked;

   procedure Set_Item_Indeterminate
     (Rid_Value     : Godot.RID;
      Idx           : Integer;
      Indeterminate : Boolean) is
   begin
      Set_Item_Indeterminate (Singleton, Rid_Value => Rid_Value, Idx => Idx, Indeterminate => Indeterminate);
   end Set_Item_Indeterminate;

   procedure Set_Item_Checkable
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean) is
   begin
      Set_Item_Checkable (Singleton, Rid_Value => Rid_Value, Idx => Idx, Checkable => Checkable);
   end Set_Item_Checkable;

   procedure Set_Item_Radio_Checkable
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean) is
   begin
      Set_Item_Radio_Checkable (Singleton, Rid_Value => Rid_Value, Idx => Idx, Checkable => Checkable);
   end Set_Item_Radio_Checkable;

   procedure Set_Item_Callback
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable) is
   begin
      Set_Item_Callback (Singleton, Rid_Value => Rid_Value, Idx => Idx, Callback => Callback);
   end Set_Item_Callback;

   procedure Set_Item_Hover_Callbacks
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable) is
   begin
      Set_Item_Hover_Callbacks (Singleton, Rid_Value => Rid_Value, Idx => Idx, Callback => Callback);
   end Set_Item_Hover_Callbacks;

   procedure Set_Item_Key_Callback
     (Rid_Value    : Godot.RID;
      Idx          : Integer;
      Key_Callback : Godot.Callable) is
   begin
      Set_Item_Key_Callback (Singleton, Rid_Value => Rid_Value, Idx => Idx, Key_Callback => Key_Callback);
   end Set_Item_Key_Callback;

   procedure Set_Item_Tag
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Tag       : Godot.Variant) is
   begin
      Set_Item_Tag (Singleton, Rid_Value => Rid_Value, Idx => Idx, Tag => Tag);
   end Set_Item_Tag;

   procedure Set_Item_Text
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Text      : Godot.GString) is
   begin
      Set_Item_Text (Singleton, Rid_Value => Rid_Value, Idx => Idx, Text => Text);
   end Set_Item_Text;

   procedure Set_Item_Submenu
     (Rid_Value   : Godot.RID;
      Idx         : Integer;
      Submenu_Rid : Godot.RID) is
   begin
      Set_Item_Submenu (Singleton, Rid_Value => Rid_Value, Idx => Idx, Submenu_Rid => Submenu_Rid);
   end Set_Item_Submenu;

   procedure Set_Item_Accelerator
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key) is
   begin
      Set_Item_Accelerator (Singleton, Rid_Value => Rid_Value, Idx => Idx, Keycode => Keycode);
   end Set_Item_Accelerator;

   procedure Set_Item_Disabled
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Disabled  : Boolean) is
   begin
      Set_Item_Disabled (Singleton, Rid_Value => Rid_Value, Idx => Idx, Disabled => Disabled);
   end Set_Item_Disabled;

   procedure Set_Item_Hidden
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Hidden    : Boolean) is
   begin
      Set_Item_Hidden (Singleton, Rid_Value => Rid_Value, Idx => Idx, Hidden => Hidden);
   end Set_Item_Hidden;

   procedure Set_Item_Tooltip
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Tooltip   : Godot.GString) is
   begin
      Set_Item_Tooltip (Singleton, Rid_Value => Rid_Value, Idx => Idx, Tooltip => Tooltip);
   end Set_Item_Tooltip;

   procedure Set_Item_State
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      State     : Integer) is
   begin
      Set_Item_State (Singleton, Rid_Value => Rid_Value, Idx => Idx, State => State);
   end Set_Item_State;

   procedure Set_Item_Max_States
     (Rid_Value  : Godot.RID;
      Idx        : Integer;
      Max_States : Integer) is
   begin
      Set_Item_Max_States (Singleton, Rid_Value => Rid_Value, Idx => Idx, Max_States => Max_States);
   end Set_Item_Max_States;

   procedure Set_Item_Icon
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class) is
   begin
      Set_Item_Icon (Singleton, Rid_Value => Rid_Value, Idx => Idx, Icon => Icon);
   end Set_Item_Icon;

   procedure Set_Item_Indentation_Level
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Level     : Integer) is
   begin
      Set_Item_Indentation_Level (Singleton, Rid_Value => Rid_Value, Idx => Idx, Level => Level);
   end Set_Item_Indentation_Level;

   function Set_Item_Index
     (Rid_Value  : Godot.RID;
      Idx        : Integer;
      Target_Idx : Integer) return Integer is
   begin
      return Set_Item_Index (Singleton, Rid_Value => Rid_Value, Idx => Idx, Target_Idx => Target_Idx);
   end Set_Item_Index;

   function Get_Item_Count (Rid_Value : Godot.RID) return Integer is
   begin
      return Get_Item_Count (Singleton, Rid_Value => Rid_Value);
   end Get_Item_Count;

   function Is_System_Menu (Rid_Value : Godot.RID) return Boolean is
   begin
      return Is_System_Menu (Singleton, Rid_Value => Rid_Value);
   end Is_System_Menu;

   procedure Remove_Item (Rid_Value : Godot.RID; Idx : Integer) is
   begin
      Remove_Item (Singleton, Rid_Value => Rid_Value, Idx => Idx);
   end Remove_Item;

   procedure Clear (Rid_Value : Godot.RID) is
   begin
      Clear (Singleton, Rid_Value => Rid_Value);
   end Clear;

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
         Class := Registry.New_Class (Name, "NativeMenu", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("NativeMenu", Godot.NativeMenu.NativeMenu'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.NativeMenu;
