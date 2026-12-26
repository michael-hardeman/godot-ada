--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
limited with Godot.Texture2D;

package Godot.NativeMenu is

   type NativeMenu is new Godot.Object.Object with null record;

   type Feature is
     (FEATURE_GLOBAL_MENU,
      FEATURE_POPUP_MENU,
      FEATURE_OPEN_CLOSE_CALLBACK,
      FEATURE_HOVER_CALLBACK,
      FEATURE_KEY_CALLBACK);
   for Feature use
     (FEATURE_GLOBAL_MENU => 0,
      FEATURE_POPUP_MENU => 1,
      FEATURE_OPEN_CLOSE_CALLBACK => 2,
      FEATURE_HOVER_CALLBACK => 3,
      FEATURE_KEY_CALLBACK => 4);
   for Feature'Size use 64;

   type SystemMenus is
     (INVALID_MENU_ID,
      MAIN_MENU_ID,
      APPLICATION_MENU_ID,
      WINDOW_MENU_ID,
      HELP_MENU_ID,
      DOCK_MENU_ID);
   for SystemMenus use
     (INVALID_MENU_ID => 0,
      MAIN_MENU_ID => 1,
      APPLICATION_MENU_ID => 2,
      WINDOW_MENU_ID => 3,
      HELP_MENU_ID => 4,
      DOCK_MENU_ID => 5);
   for SystemMenus'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return NativeMenu;

   --  A new NativeMenu, like NativeMenu.new () in GDScript.
   function Create return NativeMenu'Class;

   function Has_Feature (Self : Godot.NativeMenu.NativeMenu; Feature_Value : Godot.NativeMenu.Feature) return Boolean;

   function Has_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Boolean;

   function Get_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID;

   function Get_System_Menu_Name
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;

   function Get_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;

   procedure Set_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus;
      Name    : Godot.GString);

   function Create_Menu (Self : Godot.NativeMenu.NativeMenu) return Godot.RID;

   function Has_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   procedure Free_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID);

   function Get_Size (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Vector2;

   procedure Popup
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Position  : Godot.Vector2i);

   procedure Set_Interface_Direction
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Is_Rtl    : Boolean);

   procedure Set_Popup_Open_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable);

   function Get_Popup_Open_Callback (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Callable;

   procedure Set_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable);

   function Get_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID) return Godot.Callable;

   procedure Set_Minimum_Width
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Width     : Float);

   function Get_Minimum_Width (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Float;

   function Is_Opened (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   function Add_Submenu_Item
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Label       : Godot.GString;
      Submenu_Rid : Godot.RID;
      Tag         : Godot.Variant := Godot.NIL;
      Index       : Integer := -1) return Integer;

   function Add_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Add_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Add_Icon_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Add_Icon_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Add_Radio_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Add_Icon_Radio_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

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
      Index         : Integer := -1) return Integer;

   function Add_Separator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Index     : Integer := -1) return Integer;

   function Find_Item_Index_With_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Text      : Godot.GString) return Integer;

   function Find_Item_Index_With_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Tag       : Godot.Variant) return Integer;

   function Find_Item_Index_With_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Submenu_Rid : Godot.RID) return Integer;

   function Is_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Is_Item_Indeterminate
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Is_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Is_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Get_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable;

   function Get_Item_Key_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable;

   function Get_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Variant;

   function Get_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString;

   function Get_Item_Submenu
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.RID;

   function Get_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Global_Scope.Key;

   function Is_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Is_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   function Get_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString;

   function Get_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   function Get_Item_Max_States
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   function Get_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class;

   function Get_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   procedure Set_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checked   : Boolean);

   procedure Set_Item_Indeterminate
     (Self          : Godot.NativeMenu.NativeMenu;
      Rid_Value     : Godot.RID;
      Idx           : Integer;
      Indeterminate : Boolean);

   procedure Set_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);

   procedure Set_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);

   procedure Set_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);

   procedure Set_Item_Hover_Callbacks
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);

   procedure Set_Item_Key_Callback
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Idx          : Integer;
      Key_Callback : Godot.Callable);

   procedure Set_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tag       : Godot.Variant);

   procedure Set_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Text      : Godot.GString);

   procedure Set_Item_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Idx         : Integer;
      Submenu_Rid : Godot.RID);

   procedure Set_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);

   procedure Set_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Disabled  : Boolean);

   procedure Set_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Hidden    : Boolean);

   procedure Set_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tooltip   : Godot.GString);

   procedure Set_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      State     : Integer);

   procedure Set_Item_Max_States
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Max_States : Integer);

   procedure Set_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);

   procedure Set_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Level     : Integer);

   function Set_Item_Index
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Target_Idx : Integer) return Integer;

   function Get_Item_Count (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Integer;

   function Is_System_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   procedure Remove_Item
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer);

   procedure Clear (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID);

   --  The methods above, called on the Singleton.
   function Has_Feature (Feature_Value : Godot.NativeMenu.Feature) return Boolean;
   function Has_System_Menu (Menu_Id : Godot.NativeMenu.SystemMenus) return Boolean;
   function Get_System_Menu (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID;
   function Get_System_Menu_Name (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;
   function Get_System_Menu_Text (Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;
   procedure Set_System_Menu_Text (Menu_Id : Godot.NativeMenu.SystemMenus; Name : Godot.GString);
   function Create_Menu return Godot.RID;
   function Has_Menu (Rid_Value : Godot.RID) return Boolean;
   procedure Free_Menu (Rid_Value : Godot.RID);
   function Get_Size (Rid_Value : Godot.RID) return Godot.Vector2;
   procedure Popup (Rid_Value : Godot.RID; Position : Godot.Vector2i);
   procedure Set_Interface_Direction (Rid_Value : Godot.RID; Is_Rtl : Boolean);
   procedure Set_Popup_Open_Callback (Rid_Value : Godot.RID; Callback : Godot.Callable);
   function Get_Popup_Open_Callback (Rid_Value : Godot.RID) return Godot.Callable;
   procedure Set_Popup_Close_Callback (Rid_Value : Godot.RID; Callback : Godot.Callable);
   function Get_Popup_Close_Callback (Rid_Value : Godot.RID) return Godot.Callable;
   procedure Set_Minimum_Width (Rid_Value : Godot.RID; Width : Float);
   function Get_Minimum_Width (Rid_Value : Godot.RID) return Float;
   function Is_Opened (Rid_Value : Godot.RID) return Boolean;
   function Add_Submenu_Item
     (Rid_Value   : Godot.RID;
      Label       : Godot.GString;
      Submenu_Rid : Godot.RID;
      Tag         : Godot.Variant := Godot.NIL;
      Index       : Integer := -1) return Integer;
   function Add_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Check_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Icon_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Icon_Check_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Radio_Check_Item
     (Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Icon_Radio_Check_Item
     (Rid_Value    : Godot.RID;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Add_Multistate_Item
     (Rid_Value     : Godot.RID;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer;
   function Add_Separator (Rid_Value : Godot.RID; Index : Integer := -1) return Integer;
   function Find_Item_Index_With_Text (Rid_Value : Godot.RID; Text : Godot.GString) return Integer;
   function Find_Item_Index_With_Tag (Rid_Value : Godot.RID; Tag : Godot.Variant) return Integer;
   function Find_Item_Index_With_Submenu (Rid_Value : Godot.RID; Submenu_Rid : Godot.RID) return Integer;
   function Is_Item_Checked (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Is_Item_Indeterminate (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Is_Item_Checkable (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Is_Item_Radio_Checkable (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Get_Item_Callback (Rid_Value : Godot.RID; Idx : Integer) return Godot.Callable;
   function Get_Item_Key_Callback (Rid_Value : Godot.RID; Idx : Integer) return Godot.Callable;
   function Get_Item_Tag (Rid_Value : Godot.RID; Idx : Integer) return Godot.Variant;
   function Get_Item_Text (Rid_Value : Godot.RID; Idx : Integer) return Godot.GString;
   function Get_Item_Submenu (Rid_Value : Godot.RID; Idx : Integer) return Godot.RID;
   function Get_Item_Accelerator (Rid_Value : Godot.RID; Idx : Integer) return Godot.Global_Scope.Key;
   function Is_Item_Disabled (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Is_Item_Hidden (Rid_Value : Godot.RID; Idx : Integer) return Boolean;
   function Get_Item_Tooltip (Rid_Value : Godot.RID; Idx : Integer) return Godot.GString;
   function Get_Item_State (Rid_Value : Godot.RID; Idx : Integer) return Integer;
   function Get_Item_Max_States (Rid_Value : Godot.RID; Idx : Integer) return Integer;
   function Get_Item_Icon (Rid_Value : Godot.RID; Idx : Integer) return Godot.Texture2D.Texture2D'Class;
   function Get_Item_Indentation_Level (Rid_Value : Godot.RID; Idx : Integer) return Integer;
   procedure Set_Item_Checked
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checked   : Boolean);
   procedure Set_Item_Indeterminate
     (Rid_Value     : Godot.RID;
      Idx           : Integer;
      Indeterminate : Boolean);
   procedure Set_Item_Checkable
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);
   procedure Set_Item_Radio_Checkable
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);
   procedure Set_Item_Callback
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);
   procedure Set_Item_Hover_Callbacks
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);
   procedure Set_Item_Key_Callback
     (Rid_Value    : Godot.RID;
      Idx          : Integer;
      Key_Callback : Godot.Callable);
   procedure Set_Item_Tag
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Tag       : Godot.Variant);
   procedure Set_Item_Text
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Text      : Godot.GString);
   procedure Set_Item_Submenu
     (Rid_Value   : Godot.RID;
      Idx         : Integer;
      Submenu_Rid : Godot.RID);
   procedure Set_Item_Accelerator
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);
   procedure Set_Item_Disabled
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Disabled  : Boolean);
   procedure Set_Item_Hidden
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Hidden    : Boolean);
   procedure Set_Item_Tooltip
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Tooltip   : Godot.GString);
   procedure Set_Item_State
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      State     : Integer);
   procedure Set_Item_Max_States
     (Rid_Value  : Godot.RID;
      Idx        : Integer;
      Max_States : Integer);
   procedure Set_Item_Icon
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);
   procedure Set_Item_Indentation_Level
     (Rid_Value : Godot.RID;
      Idx       : Integer;
      Level     : Integer);
   function Set_Item_Index
     (Rid_Value  : Godot.RID;
      Idx        : Integer;
      Target_Idx : Integer) return Integer;
   function Get_Item_Count (Rid_Value : Godot.RID) return Integer;
   function Is_System_Menu (Rid_Value : Godot.RID) return Boolean;
   procedure Remove_Item (Rid_Value : Godot.RID; Idx : Integer);
   procedure Clear (Rid_Value : Godot.RID);

   --  Make Extended, an Ada type derived from NativeMenu, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.NativeMenu.NativeMenu with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
   package Extension is

      procedure Register;

      --  Add a signal to the class, as the signal keyword in GDScript. Call after Register.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS);

      type Method is access procedure (Self : in out Extended; Arguments : Godot.Variant_Array);

      --  A Callable running Call on Self, for Connect and anything else taking a Callable. It is tied to
      --  Self: when Self's engine object is freed, Godot disconnects it from every signal.
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable;

      --  Add Call as the method Method_Name of the class, for GDScript, Object.Call, signals connected in the
      --  editor and AnimationPlayer method tracks. Arguments name and type its arguments (TYPE_NIL: any
      --  Variant); Godot refuses a call with another number of arguments, or with one it cannot convert to
      --  the declared type. Defaults are the values of the last Defaults'Length arguments when a call leaves
      --  them out, as in GDScript's func jump (height := 2.0). Call after Register.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Function_Method is access procedure
        (Self : in out Extended; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      --  The same for a method giving a value of type Result (TYPE_NIL: any Variant), which Call sets.
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      --  Static methods, as static func in GDScript: called on the class (AdaPlayer.make ()), with no object.
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS);

      type Getter is access function (Self : Extended) return Godot.Variant;
      type Setter is access procedure (Self : in out Extended; Value : Godot.Variant);

      --  Add the property Property of type Kind, read by Get and written by Set (null: read-only), as
      --  @export does in GDScript. It is registered with the methods get_<Property> and set_<Property>. The
      --  inspector shows it and scenes save it, as Usage says; Hint and Hint_String refine how the editor
      --  edits it (PROPERTY_HINT_RANGE with "0,100,1" for @export_range (0, 100, 1)). Call after Register.
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);

      --  The Ada object of Item, or null if Item is not an instance of this class. It lives as long as the
      --  engine object: use it only while a wrapper such as Item keeps that alive, and not once another
      --  thread may have freed the object.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

      --  Typed methods, properties and signals: Ada values instead of Variants, named once, where you
      --  instantiate. Instantiate at library level, before Register runs (as the package elaborates):
      --  Register adds every one to the class, in the order they were instantiated. Nothing else need name
      --  the instance: with Unreferenced says so, and keeps GNAT from warning that it is not referenced.
      --
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, Boolean, Jump, "jump", "height") with Unreferenced;
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Property
      --       (Long_Float, Speed, Set_Speed, "speed") with Unreferenced;
      --     package Landed is new Player_Class.Signal_1 (Long_Float, "landed", "speed");
      --     ...  Landed.Emit (Self, 3.5);
      --
      --  Each Ada type needs From_Variant, To_Variant and Kind_Of (its Variant_Type), which default to the ones
      --  visible where you instantiate: Godot has them for Boolean, Long_Long_Integer, Long_Float, String,
      --  Variant (any value) and every built-in; instantiate Godot.Object_Values for an engine class.
      --  More than 4 arguments, defaults and static methods take Add_Method and its kin.

      --  The property Property_Name, read by Get and written by Set, as @export does in GDScript; Hint and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT;
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Property is
      private
         procedure Add_To_Class;
      end Property;

      --  The property Property_Name, read by Get, shown read-only in the inspector, as @export does in GDScript; Hint
      --  and
      --  Hint_String refine how the editor edits it (PROPERTY_HINT_RANGE with "0,100,1").
      generic
         type Value (<>) is private;
         with function Get (Self : Extended) return Value;
         Property_Name : Standard.String;
         Hint          : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String   : Standard.String := "";
         Usage         : Godot.Global_Scope.PropertyUsageFlags :=
           Godot.Global_Scope."or" (Godot.Global_Scope.PROPERTY_USAGE_EDITOR,
           Godot.Global_Scope.PROPERTY_USAGE_READ_ONLY);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function Kind_Of (Item : access Value) return Godot.Variant_Type is <>;
      package Read_Only_Property is
      private
         procedure Add_To_Class;
      end Read_Only_Property;

      generic
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended) return Result_Type;
         Method_Name : Standard.String;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_0 is
      private
         procedure Add_To_Class;
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_1 is
      private
         procedure Add_To_Class;
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Result_Type (<>) is private;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_2 is
      private
         procedure Add_To_Class;
      end Function_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_3 is
      private
         procedure Add_To_Class;
      end Function_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         type Result_Type (<>) is private;
         with function Call
           (Self :
             in out Extended; Item_1 :
             Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) return Result_Type;
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
         with function Kind_Of (Item : access Result_Type) return Godot.Variant_Type is <>;
      package Function_4 is
      private
         procedure Add_To_Class;
      end Function_4;

      generic
         with procedure Call (Self : in out Extended);
         Method_Name : Standard.String;
      package Procedure_0 is
      private
         procedure Add_To_Class;
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Procedure_1 is
      private
         procedure Add_To_Class;
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Procedure_2 is
      private
         procedure Add_To_Class;
      end Procedure_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Procedure_3 is
      private
         procedure Add_To_Class;
      end Procedure_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         with procedure Call
           (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
         Method_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_3 is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_4 is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Procedure_4 is
      private
         procedure Add_To_Class;
      end Procedure_4;

      --  A signal of the class, as the signal keyword in GDScript. Emit raises Godot_Error if Godot
      --  refuses it (connecting and emitting is Godot.Object's Connect and so on).

      generic
         Signal_Name : Standard.String;
      package Signal_0 is
         procedure Emit (Self : Extended);
      private
         procedure Add_To_Class;
      end Signal_0;

      generic
         type Argument_1 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
      package Signal_1 is
         procedure Emit (Self : Extended; Item_1 : Argument_1);
      private
         procedure Add_To_Class;
      end Signal_1;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
      package Signal_2 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2);
      private
         procedure Add_To_Class;
      end Signal_2;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
      package Signal_3 is
         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3);
      private
         procedure Add_To_Class;
      end Signal_3;

      generic
         type Argument_1 (<>) is private;
         type Argument_2 (<>) is private;
         type Argument_3 (<>) is private;
         type Argument_4 (<>) is private;
         Signal_Name : Standard.String;
         Name_1 : Standard.String := "arg_1";
         Name_2 : Standard.String := "arg_2";
         Name_3 : Standard.String := "arg_3";
         Name_4 : Standard.String := "arg_4";
         with function To_Variant (Item : Argument_1) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_1) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_2) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_2) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_3) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_3) return Godot.Variant_Type is <>;
         with function To_Variant (Item : Argument_4) return Godot.Variant is <>;
         with function Kind_Of (Item : access Argument_4) return Godot.Variant_Type is <>;
      package Signal_4 is
         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4);
      private
         procedure Add_To_Class;
      end Signal_4;
   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NativeMenu;
