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
        Counted => False, Owned => False));
   end Singleton;

   function Create return NativeMenu'Class is
   begin
      return NativeMenu'Class (Runtime.Construct_Object ("NativeMenu", NativeMenu'Tag, Counted => False));
   end Create;

   Has_Feature_Bind : Runtime.Method_Cache;

   function Has_Feature (Self : Godot.NativeMenu.NativeMenu; Feature_Value : Godot.NativeMenu.Feature) return Boolean is
      Feature_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.NativeMenu.Feature'Enum_Rep (Feature_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Feature_Bind, "NativeMenu", "has_feature", 1708975490, Godot.Handle (Self),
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
      Runtime.Call (Has_System_Menu_Bind, "NativeMenu", "has_system_menu", 718213027, Godot.Handle (Self),
         [Menu_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_System_Menu;

   Get_System_Menu_Bind : Runtime.Method_Cache;

   function Get_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_System_Menu_Bind, "NativeMenu", "get_system_menu", 469707506, Godot.Handle (Self),
         [Menu_Id_Argument'Address], Result'Address);
      return Result;
   end Get_System_Menu;

   Get_System_Menu_Name_Bind : Runtime.Method_Cache;

   function Get_System_Menu_Name
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Menu_Name_Bind, "NativeMenu", "get_system_menu_name", 1281499290, Godot.Handle (Self),
         [Menu_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Menu_Name;

   Get_System_Menu_Text_Bind : Runtime.Method_Cache;

   function Get_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_System_Menu_Text_Bind, "NativeMenu", "get_system_menu_text", 1281499290, Godot.Handle (Self),
         [Menu_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_System_Menu_Text;

   Set_System_Menu_Text_Bind : Runtime.Method_Cache;

   procedure Set_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus;
      Name    : Godot.GString) is
      Menu_Id_Argument : aliased constant Interfaces.Integer_64 := Godot.NativeMenu.SystemMenus'Enum_Rep (Menu_Id);
   begin
      Runtime.Call (Set_System_Menu_Text_Bind, "NativeMenu", "set_system_menu_text", 3925225603, Godot.Handle (Self),
         [Menu_Id_Argument'Address, Name.Value.Native'Address], System.Null_Address);
   end Set_System_Menu_Text;

   Create_Menu_Bind : Runtime.Method_Cache;

   function Create_Menu (Self : Godot.NativeMenu.NativeMenu) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Create_Menu_Bind, "NativeMenu", "create_menu", 529393457, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Create_Menu;

   Has_Menu_Bind : Runtime.Method_Cache;

   function Has_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Menu_Bind, "NativeMenu", "has_menu", 4155700596, Godot.Handle (Self),
         [Rid_Value_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Menu;

   Free_Menu_Bind : Runtime.Method_Cache;

   procedure Free_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Free_Menu_Bind, "NativeMenu", "free_menu", 2722037293, Godot.Handle (Self),
         [Rid_Value_Argument'Address], System.Null_Address);
   end Free_Menu;

   Get_Size_Bind : Runtime.Method_Cache;

   function Get_Size (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Vector2 is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Size_Bind, "NativeMenu", "get_size", 2440833711, Godot.Handle (Self),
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
      Runtime.Call (Popup_Bind, "NativeMenu", "popup", 2450610377, Godot.Handle (Self), [Rid_Value_Argument'Address,
         Position_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Is_Rtl_Argument'Address], System.Null_Address);
   end Set_Interface_Direction;

   Set_Popup_Open_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Popup_Open_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Set_Popup_Open_Callback_Bind, "NativeMenu", "set_popup_open_callback", 3379118538,
         Godot.Handle (Self), [Rid_Value_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Set_Popup_Open_Callback;

   Get_Popup_Open_Callback_Bind : Runtime.Method_Cache;

   function Get_Popup_Open_Callback (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Popup_Open_Callback_Bind, "NativeMenu", "get_popup_open_callback", 3170603026,
         Godot.Handle (Self), [Rid_Value_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Set_Popup_Close_Callback;

   Get_Popup_Close_Callback_Bind : Runtime.Method_Cache;

   function Get_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID) return Godot.Callable is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Popup_Close_Callback_Bind, "NativeMenu", "get_popup_close_callback", 3170603026,
         Godot.Handle (Self), [Rid_Value_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Set_Minimum_Width_Bind, "NativeMenu", "set_minimum_width", 1794382983, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Width_Argument'Address], System.Null_Address);
   end Set_Minimum_Width;

   Get_Minimum_Width_Bind : Runtime.Method_Cache;

   function Get_Minimum_Width (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Float is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Minimum_Width_Bind, "NativeMenu", "get_minimum_width", 866169185, Godot.Handle (Self),
         [Rid_Value_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Minimum_Width;

   Is_Opened_Bind : Runtime.Method_Cache;

   function Is_Opened (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Opened_Bind, "NativeMenu", "is_opened", 4155700596, Godot.Handle (Self),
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
      Runtime.Call (Add_Submenu_Item_Bind, "NativeMenu", "add_submenu_item", 1002030223, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Label.Value.Native'Address, Submenu_Rid_Argument'Address,
         Tag.Value.Native'Address, Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Item_Bind, "NativeMenu", "add_item", 980552939, Godot.Handle (Self),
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
      Runtime.Call (Add_Check_Item_Bind, "NativeMenu", "add_check_item", 980552939, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Label.Value.Native'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Icon_Item_Bind, "NativeMenu", "add_icon_item", 1372188274, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Icon_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Icon_Check_Item_Bind, "NativeMenu", "add_icon_check_item", 1372188274, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Icon_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Radio_Check_Item_Bind, "NativeMenu", "add_radio_check_item", 980552939, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Label.Value.Native'Address, Callback.Value.Native'Address,
         Key_Callback.Value.Native'Address, Tag.Value.Native'Address, Accelerator_Argument'Address,
         Index_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Icon_Argument'Address, Label.Value.Native'Address,
         Callback.Value.Native'Address, Key_Callback.Value.Native'Address, Tag.Value.Native'Address,
         Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Multistate_Item_Bind, "NativeMenu", "add_multistate_item", 2674635658, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Label.Value.Native'Address, Max_States_Argument'Address,
         Default_State_Argument'Address, Callback.Value.Native'Address, Key_Callback.Value.Native'Address,
         Tag.Value.Native'Address, Accelerator_Argument'Address, Index_Argument'Address], Result'Address);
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
      Runtime.Call (Add_Separator_Bind, "NativeMenu", "add_separator", 448810126, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Index_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Text.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Tag.Value.Native'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Submenu_Rid_Argument'Address], Result'Address);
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
      Runtime.Call (Is_Item_Checked_Bind, "NativeMenu", "is_item_checked", 3120086654, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Is_Item_Checkable_Bind, "NativeMenu", "is_item_checkable", 3120086654, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Item_Callback_Bind, "NativeMenu", "get_item_callback", 1639989698, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Get_Item_Tag_Bind, "NativeMenu", "get_item_tag", 4069510997, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Get_Item_Text_Bind, "NativeMenu", "get_item_text", 1464764419, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Get_Item_Submenu_Bind, "NativeMenu", "get_item_submenu", 1066463050, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Item_Accelerator_Bind, "NativeMenu", "get_item_accelerator", 316800700, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Is_Item_Disabled_Bind, "NativeMenu", "is_item_disabled", 3120086654, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Is_Item_Hidden_Bind, "NativeMenu", "is_item_hidden", 3120086654, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Item_Tooltip_Bind, "NativeMenu", "get_item_tooltip", 1464764419, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result.Value.Native'Address);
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
      Runtime.Call (Get_Item_State_Bind, "NativeMenu", "get_item_state", 1120910005, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Item_Max_States_Bind, "NativeMenu", "get_item_max_states", 1120910005, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Get_Item_Icon_Bind, "NativeMenu", "get_item_icon", 3391850701, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
      return Godot.Texture2D.Texture2D'Class (Runtime.Wrap (Result, Godot.Texture2D.Texture2D'Tag, Counted => True,
         Owned => True));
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address], Result'Address);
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
      Runtime.Call (Set_Item_Checked_Bind, "NativeMenu", "set_item_checked", 2658558584, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Checked_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address, Indeterminate_Argument'Address],
         System.Null_Address);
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
      Runtime.Call (Set_Item_Checkable_Bind, "NativeMenu", "set_item_checkable", 2658558584, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Checkable_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address, Checkable_Argument'Address],
         System.Null_Address);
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
      Runtime.Call (Set_Item_Callback_Bind, "NativeMenu", "set_item_callback", 2779810226, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address, Key_Callback.Value.Native'Address],
         System.Null_Address);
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
      Runtime.Call (Set_Item_Tag_Bind, "NativeMenu", "set_item_tag", 2706844827, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Tag.Value.Native'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Text_Bind, "NativeMenu", "set_item_text", 4153150897, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Text.Value.Native'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Submenu_Bind, "NativeMenu", "set_item_submenu", 2310537182, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Submenu_Rid_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Accelerator_Bind, "NativeMenu", "set_item_accelerator", 786300043, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Keycode_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Disabled_Bind, "NativeMenu", "set_item_disabled", 2658558584, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Disabled_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Hidden_Bind, "NativeMenu", "set_item_hidden", 2658558584, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Hidden_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Tooltip_Bind, "NativeMenu", "set_item_tooltip", 4153150897, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Tooltip.Value.Native'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_State_Bind, "NativeMenu", "set_item_state", 4288446313, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, State_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Max_States_Bind, "NativeMenu", "set_item_max_states", 4288446313, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Max_States_Argument'Address], System.Null_Address);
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
      Runtime.Call (Set_Item_Icon_Bind, "NativeMenu", "set_item_icon", 1388763257, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Icon_Argument'Address], System.Null_Address);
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
         Godot.Handle (Self), [Rid_Value_Argument'Address, Idx_Argument'Address, Level_Argument'Address],
         System.Null_Address);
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
      Runtime.Call (Set_Item_Index_Bind, "NativeMenu", "set_item_index", 23951185, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address, Target_Idx_Argument'Address], Result'Address);
      return Integer (Result);
   end Set_Item_Index;

   Get_Item_Count_Bind : Runtime.Method_Cache;

   function Get_Item_Count (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Integer is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Item_Count_Bind, "NativeMenu", "get_item_count", 2198884583, Godot.Handle (Self),
         [Rid_Value_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Item_Count;

   Is_System_Menu_Bind : Runtime.Method_Cache;

   function Is_System_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_System_Menu_Bind, "NativeMenu", "is_system_menu", 4155700596, Godot.Handle (Self),
         [Rid_Value_Argument'Address], Result'Address);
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
      Runtime.Call (Remove_Item_Bind, "NativeMenu", "remove_item", 3411492887, Godot.Handle (Self),
         [Rid_Value_Argument'Address, Idx_Argument'Address], System.Null_Address);
   end Remove_Item;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) is
      Rid_Value_Argument : aliased constant Godot.RID := Rid_Value;
   begin
      Runtime.Call (Clear_Bind, "NativeMenu", "clear", 2722037293, Godot.Handle (Self), [Rid_Value_Argument'Address],
         System.Null_Address);
   end Clear;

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
         Class := Registry.New_Class (Name, "NativeMenu", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("NativeMenu", Godot.NativeMenu.NativeMenu'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.NativeMenu;
