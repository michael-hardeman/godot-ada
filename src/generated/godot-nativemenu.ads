--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Texture2D;

package Godot.NativeMenu is

   --  A server interface for OS native menus.
   --
   --  NativeMenu handles low-level access to the OS native global menu bar and popup menus.
   --  Note: This is low-level API, consider using MenuBar with MenuBar.prefer_global_menu set to true, and
   --  PopupMenu with PopupMenu.prefer_native_menu set to true.
   --  To create a menu, use Create_Menu, add menu items using add_*_item methods. To remove a menu, use
   --  Free_Menu.
   --
   --    var menu
   --
   --    func _menu_callback(item_id):
   --        if item_id == "ITEM_CUT":
   --            cut()
   --        elif item_id == "ITEM_COPY":
   --            copy()
   --        elif item_id == "ITEM_PASTE":
   --            paste()
   --
   --    func _enter_tree():
   --        # Create new menu and add items:
   --        menu = NativeMenu.create_menu()
   --        NativeMenu.add_item(menu, "Cut", _menu_callback, Callable(), "ITEM_CUT")
   --        NativeMenu.add_item(menu, "Copy", _menu_callback, Callable(), "ITEM_COPY")
   --        NativeMenu.add_separator(menu)
   --        NativeMenu.add_item(menu, "Paste", _menu_callback, Callable(), "ITEM_PASTE")
   --
   --    func _on_button_pressed():
   --        # Show popup menu at mouse position:
   --        NativeMenu.popup(menu, DisplayServer.mouse_get_position())
   --
   --    func _exit_tree():
   --        # Remove menu when it's no longer needed:
   --        NativeMenu.free_menu(menu)
   type NativeMenu is new Godot.Object.Object with null record;

   type Feature is
      --  NativeMenu supports native global main menu.
     (FEATURE_GLOBAL_MENU,
      --  NativeMenu supports native popup menus.
      FEATURE_POPUP_MENU,
      --  NativeMenu supports menu open and close callbacks.
      FEATURE_OPEN_CLOSE_CALLBACK,
      --  NativeMenu supports menu item hover callback.
      FEATURE_HOVER_CALLBACK,
      --  NativeMenu supports menu item accelerator/key callback.
      FEATURE_KEY_CALLBACK);
   for Feature use
     (FEATURE_GLOBAL_MENU => 0,
      FEATURE_POPUP_MENU => 1,
      FEATURE_OPEN_CLOSE_CALLBACK => 2,
      FEATURE_HOVER_CALLBACK => 3,
      FEATURE_KEY_CALLBACK => 4);
   for Feature'Size use 64;

   type SystemMenus is
      --  Invalid special system menu ID.
     (INVALID_MENU_ID,
      --  Global main menu ID.
      MAIN_MENU_ID,
      --  Application (first menu after "Apple" menu on macOS) menu ID.
      APPLICATION_MENU_ID,
      --  "Window" menu ID (on macOS this menu includes standard window control items and a list of open
      --  windows).
      WINDOW_MENU_ID,
      --  "Help" menu ID (on macOS this menu includes help search bar).
      HELP_MENU_ID,
      --  Dock icon right-click menu ID (on macOS this menu include standard application control items and a
      --  list of open windows).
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

   --  Returns true if the specified Feature is supported by the current NativeMenu, false otherwise.
   --  Note: This method is implemented on macOS and Windows.
   function Has_Feature (Self : Godot.NativeMenu.NativeMenu; Feature_Value : Godot.NativeMenu.Feature) return Boolean;

   --  Returns true if a special system menu is supported.
   --  Note: This method is implemented only on macOS.
   function Has_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Boolean;

   --  Returns RID of a special system menu.
   --  Note: This method is implemented only on macOS.
   function Get_System_Menu
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.RID;

   --  Returns readable name of a special system menu.
   --  Note: This method is implemented only on macOS.
   function Get_System_Menu_Name
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;

   --  Returns the text of the system menu item.
   --  Note: This method is implemented on macOS.
   function Get_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus) return Godot.GString;

   --  Sets the text of the system menu item.
   --  Note: This method is implemented on macOS.
   procedure Set_System_Menu_Text
     (Self    : Godot.NativeMenu.NativeMenu;
      Menu_Id : Godot.NativeMenu.SystemMenus;
      Name    : Godot.GString);

   --  Creates a new global menu object.
   --  Note: This method is implemented on macOS and Windows.
   function Create_Menu (Self : Godot.NativeMenu.NativeMenu) return Godot.RID;

   --  Returns true if Rid is valid global menu.
   --  Note: This method is implemented on macOS and Windows.
   function Has_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   --  Frees a global menu object created by this NativeMenu.
   --  Note: This method is implemented on macOS and Windows.
   procedure Free_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID);

   --  Returns global menu size.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Size (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Vector2;

   --  Shows the global menu at Position in the screen coordinates.
   --  Note: This method is implemented on macOS and Windows.
   procedure Popup
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Position  : Godot.Vector2i);

   --  Sets the menu text layout direction from right-to-left if Is_Rtl is true.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Interface_Direction
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Is_Rtl    : Boolean);

   --  Registers callable to emit after the menu is closed.
   --  Note: This method is implemented only on macOS.
   procedure Set_Popup_Open_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable);

   --  Returns global menu open callback.
   --  Note: This method is implemented only on macOS.
   function Get_Popup_Open_Callback (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Godot.Callable;

   --  Registers callable to emit when the menu is about to show.
   --  Note: The OS can simulate menu opening to track menu item changes and global shortcuts, in which case the
   --  corresponding close callback is not triggered. Use Is_Opened to check if the menu is currently opened.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Callback  : Godot.Callable);

   --  Returns global menu close callback.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Popup_Close_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID) return Godot.Callable;

   --  Sets the minimum width of the global menu.
   --  Note: This method is implemented only on macOS.
   procedure Set_Minimum_Width
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Width     : Float);

   --  Returns global menu minimum width.
   --  Note: This method is implemented only on macOS.
   function Get_Minimum_Width (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Float;

   --  Returns true if the menu is currently opened.
   --  Note: This method is implemented only on macOS.
   function Is_Opened (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   --  Adds an item that will act as a submenu of the global menu Rid. The Submenu_Rid argument is the RID of the
   --  global menu that will be shown when the item is clicked.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  Note: This method is implemented on macOS and Windows.
   function Add_Submenu_Item
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Label       : Godot.GString;
      Submenu_Rid : Godot.RID;
      Tag         : Godot.Variant := Godot.NIL;
      Index       : Integer := -1) return Integer;

   --  Adds a new item with text Label to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
   function Add_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new checkable item with text Label to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
   function Add_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new item with text Label and icon Icon to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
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

   --  Adds a new checkable item with text Label and icon Icon to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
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

   --  Adds a new radio-checkable item with text Label to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and
   --  must be checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
   function Add_Radio_Check_Item
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new radio-checkable item with text Label and icon Icon to the global menu Rid.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and
   --  must be checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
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

   --  Adds a new item with text Label to the global menu Rid.
   --  Contrarily to normal binary items, multistate items can have more than two states, as defined by
   --  Max_States. Each press or activate of the item will increase the state by one. The default value is
   --  defined by Default_State.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: By default, there's no indication of the current item state, it should be changed manually.
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: On Windows, Accelerator and Key_Callback are ignored.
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

   --  Adds a separator between items to the global menu Rid. Separators also occupy an index.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  Note: This method is implemented on macOS and Windows.
   function Add_Separator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Index     : Integer := -1) return Integer;

   --  Returns the index of the item with the specified Text. Indices are automatically assigned to each item by
   --  the engine.
   --  Note: This method is implemented on macOS and Windows.
   function Find_Item_Index_With_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Text      : Godot.GString) return Integer;

   --  Returns the index of the item with the specified Tag. Indices are automatically assigned to each item by
   --  the engine.
   --  Note: This method is implemented on macOS and Windows.
   function Find_Item_Index_With_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Tag       : Godot.Variant) return Integer;

   --  Returns the index of the item with the submenu specified by Submenu_Rid. Indices are automatically
   --  assigned to each item by the engine.
   --  Note: This method is implemented on macOS and Windows.
   function Find_Item_Index_With_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Submenu_Rid : Godot.RID) return Integer;

   --  Returns true if the item at index Idx is checked.
   --  Note: This method is implemented on macOS and Windows.
   function Is_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx is indeterminate.
   --  See Set_Item_Indeterminate for more info on how to set an item.
   --  Note: This method is implemented only on macOS.
   function Is_Item_Indeterminate
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx is checkable in some way, i.e. if it has a checkbox or radio button.
   --  Note: This method is implemented on macOS and Windows.
   function Is_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx has radio button-style checkability.
   --  Note: This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
   --  Note: This method is implemented on macOS and Windows.
   function Is_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns the callback of the item at index Idx.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable;

   --  Returns the callback of the item accelerator at index Idx.
   --  Note: This method is implemented only on macOS.
   function Get_Item_Key_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Callable;

   --  Returns the metadata of the specified item, which might be of any type. You can set it with Set_Item_Tag,
   --  which provides a simple way of assigning context data to items.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Variant;

   --  Returns the text of the item at index Idx.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString;

   --  Returns the submenu ID of the item at index Idx. See Add_Submenu_Item for more info on how to add a
   --  submenu.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Submenu
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.RID;

   --  Returns the accelerator of the item at index Idx. Accelerators are special combinations of keys that
   --  activate the item, no matter which control is focused.
   --  Note: This method is implemented only on macOS.
   function Get_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Global_Scope.Key;

   --  Returns true if the item at index Idx is disabled. When it is disabled it can't be selected, or its action
   --  invoked.
   --  See Set_Item_Disabled for more info on how to disable an item.
   --  Note: This method is implemented on macOS and Windows.
   function Is_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx is hidden.
   --  See Set_Item_Hidden for more info on how to hide an item.
   --  Note: This method is implemented only on macOS.
   function Is_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Boolean;

   --  Returns the tooltip associated with the specified index Idx.
   --  Note: This method is implemented only on macOS.
   function Get_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.GString;

   --  Returns the state of a multistate item. See Add_Multistate_Item for details.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   --  Returns number of states of a multistate item. See Add_Multistate_Item for details.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Max_States
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   --  Returns the icon of the item at index Idx.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Returns the horizontal offset of the item at the given Idx.
   --  Note: This method is implemented only on macOS.
   function Get_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer) return Integer;

   --  Sets the checkstate status of the item at index Idx.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Checked
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checked   : Boolean);

   --  Sets the indeterminate status of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Indeterminate
     (Self          : Godot.NativeMenu.NativeMenu;
      Rid_Value     : Godot.RID;
      Idx           : Integer;
      Indeterminate : Boolean);

   --  Sets whether the item at index Idx has a checkbox. If false, sets the type of the item to plain text.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);

   --  Sets the type of the item at the specified index Idx to radio button. If false, sets the type of the item
   --  to plain text.
   --  Note: This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Radio_Checkable
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Checkable : Boolean);

   --  Sets the callback of the item at index Idx. Callback is emitted when an item is pressed.
   --  Note: The Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Callback
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);

   --  Sets the callback of the item at index Idx. The callback is emitted when an item is hovered.
   --  Note: The Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Hover_Callbacks
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Callback  : Godot.Callable);

   --  Sets the callback of the item at index Idx. Callback is emitted when its accelerator is activated.
   --  Note: The Key_Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Key_Callback
     (Self         : Godot.NativeMenu.NativeMenu;
      Rid_Value    : Godot.RID;
      Idx          : Integer;
      Key_Callback : Godot.Callable);

   --  Sets the metadata of an item, which may be of any type. You can later get it with Get_Item_Tag, which
   --  provides a simple way of assigning context data to items.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Tag
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tag       : Godot.Variant);

   --  Sets the text of the item at index Idx.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Text
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Text      : Godot.GString);

   --  Sets the submenu RID of the item at index Idx. The submenu is a global menu that would be shown when the
   --  item is clicked.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Submenu
     (Self        : Godot.NativeMenu.NativeMenu;
      Rid_Value   : Godot.RID;
      Idx         : Integer;
      Submenu_Rid : Godot.RID);

   --  Sets the accelerator of the item at index Idx. Keycode can be a single Key, or a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Accelerator
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);

   --  Enables/disables the item at index Idx. When it is disabled, it can't be selected and its action can't be
   --  invoked.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Disabled
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Disabled  : Boolean);

   --  Hides/shows the item at index Idx. When it is hidden, an item does not appear in a menu and its action
   --  cannot be invoked.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Hidden
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Hidden    : Boolean);

   --  Sets the String tooltip of the item at the specified index Idx.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Tooltip
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Tooltip   : Godot.GString);

   --  Sets the state of a multistate item. See Add_Multistate_Item for details.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_State
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      State     : Integer);

   --  Sets number of state of a multistate item. See Add_Multistate_Item for details.
   --  Note: This method is implemented on macOS and Windows.
   procedure Set_Item_Max_States
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Max_States : Integer);

   --  Replaces the Texture2D icon of the specified Idx.
   --  Note: This method is implemented on macOS and Windows.
   --  Note: This method is not supported by macOS Dock menu items.
   procedure Set_Item_Icon
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);

   --  Sets the horizontal offset of the item at the given Idx.
   --  Note: This method is implemented only on macOS.
   procedure Set_Item_Indentation_Level
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer;
      Level     : Integer);

   --  Changes the index of the item at index Idx to be at index Target_Idx. This can be used to move an item
   --  above other items.
   --  Returns the new index of the moved item, it's not guaranteed to be the same as Target_Idx.
   --  Note: The indices of any items between index Idx and index Target_Idx will be shifted by one.
   --  Note: This method is implemented on macOS and Windows.
   function Set_Item_Index
     (Self       : Godot.NativeMenu.NativeMenu;
      Rid_Value  : Godot.RID;
      Idx        : Integer;
      Target_Idx : Integer) return Integer;

   --  Returns number of items in the global menu Rid.
   --  Note: This method is implemented on macOS and Windows.
   function Get_Item_Count (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Integer;

   --  Return true is global menu is a special system menu.
   --  Note: This method is implemented only on macOS.
   function Is_System_Menu (Self : Godot.NativeMenu.NativeMenu; Rid_Value : Godot.RID) return Boolean;

   --  Removes the item at index Idx from the global menu Rid.
   --  Note: The indices of items after the removed item will be shifted by one.
   --  Note: This method is implemented on macOS and Windows.
   procedure Remove_Item
     (Self      : Godot.NativeMenu.NativeMenu;
      Rid_Value : Godot.RID;
      Idx       : Integer);

   --  Removes all items from the global menu Rid.
   --  Note: This method is implemented on macOS and Windows.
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
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "NativeMenu", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.NativeMenu;
