--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Popup;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Control;
limited with Godot.InputEvent;
limited with Godot.NativeMenu;
limited with Godot.Shortcut;
limited with Godot.Texture2D;

package Godot.PopupMenu is

   --  A modal window used to display a list of options.
   --
   --  PopupMenu is a modal window used to display a list of options. Useful for toolbars and context menus.
   --  The size of a PopupMenu can be limited by using Window.max_size. If the height of the list of items is
   --  larger than the maximum height of the PopupMenu, a ScrollContainer within the popup will allow the user to
   --  scroll the contents. If no maximum size is set, or if it is set to 0, the PopupMenu height will be limited
   --  by its parent rect.
   --  All set_* methods allow negative item indices, i.e. -1 to access the last item, -2 to select the
   --  second-to-last item, and so on.
   --  Incremental search: Like ItemList and Tree, PopupMenu supports searching within the list while the control
   --  is focused. Press a key that matches the first letter of an item's name to select the first item starting
   --  with the given letter. After that point, there are two ways to perform incremental search: 1) Press the
   --  same key again before the timeout duration to select the next item starting with the same letter. 2) Press
   --  letter keys that match the rest of the word before the timeout duration to match to select the item in
   --  question directly. Both of these actions will be reset to the beginning of the list if the timeout
   --  duration has passed since the last keystroke was registered. You can adjust the timeout duration by
   --  changing ProjectSettings.gui/timers/incremental_search_max_interval_msec.
   --  Note: PopupMenu is invisible by default. To make it visible, call one of the popup_* methods from Window
   --  on the node, such as Window.Popup_Centered_Clamped.
   --  Note: The ID values used for items are limited to 32 bits, not full 64 bits of int. This has a range of
   --  -2^32 to 2^32 - 1, i.e. -2147483648 to 2147483647.
   type PopupMenu is new Godot.Popup.Popup with null record;

   --  A new PopupMenu, like PopupMenu.new () in GDScript.
   function Create return PopupMenu'Class;

   --  Checks the provided Event against the PopupMenu's shortcuts and accelerators, and activates the first item
   --  with matching events. If For_Global_Only is true, only shortcuts and accelerators with global set to true
   --  will be called.
   --  Returns true if an item was successfully activated.
   --  Note: Certain Controls, such as MenuButton, will call this method automatically.
   function Activate_Item_By_Event
     (Self            : Godot.PopupMenu.PopupMenu;
      Event           : Godot.InputEvent.InputEvent'Class;
      For_Global_Only : Boolean := False) return Boolean;

   --  If true, MenuBar will use native menu when supported.
   --  Note: If PopupMenu is linked to StatusIndicator, MenuBar, or another PopupMenu item it can use native menu
   --  regardless of this property, use Is_Native_Menu to check it.
   procedure Set_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   --  If true, MenuBar will use native menu when supported.
   --  Note: If PopupMenu is linked to StatusIndicator, MenuBar, or another PopupMenu item it can use native menu
   --  regardless of this property, use Is_Native_Menu to check it.
   function Is_Prefer_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Returns true if the system native menu is supported and currently used by this PopupMenu.
   function Is_Native_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Adds a new item with text Label.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   --  Note: The provided Id is used only in id_pressed and id_focused signals. It's not related to the index
   --  arguments in e.g. Set_Item_Checked.
   procedure Add_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a new item with text Label and icon Texture.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   procedure Add_Icon_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a new checkable item with text Label.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a new checkable item with text Label and icon Texture.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Icon_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a new radio check button with text Label.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Radio_Check_Item
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString;
      Id    : Integer := -1;
      Accel : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Same as Add_Icon_Check_Item, but uses a radio check button.
   procedure Add_Icon_Radio_Check_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Texture : Godot.Texture2D.Texture2D'Class;
      Label   : Godot.GString;
      Id      : Integer := -1;
      Accel   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a new multistate item with text Label.
   --  Contrarily to normal binary items, multistate items can have more than two states, as defined by
   --  Max_States. The default value is defined by Default_State.
   --  An Id can optionally be provided, as well as an accelerator (Accel). If no Id is provided, one will be
   --  created from the index. If no Accel is provided, then the default value of 0 (corresponding to
   --  @GlobalScope.KEY_NONE) will be assigned to the item (which means it won't have any accelerator). See
   --  Get_Item_Accelerator for more info on accelerators.
   --
   --    func _ready():
   --        add_multistate_item("Item", 3, 0)
   --
   --        index_pressed.connect(func(index: int):
   --                toggle_item_multistate(index)
   --                match get_item_multistate(index):
   --                    0:
   --                        print("First state")
   --                    1:
   --                        print("Second state")
   --                    2:
   --                        print("Third state")
   --            )
   --
   --  Note: Multistate items don't update their state automatically and must be done manually. See
   --  Toggle_Item_Multistate, Set_Item_Multistate and Get_Item_Multistate for more info on how to control it.
   procedure Add_Multistate_Item
     (Self          : Godot.PopupMenu.PopupMenu;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer := 0;
      Id            : Integer := -1;
      Accel         : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE);

   --  Adds a Shortcut.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   --  If Allow_Echo is true, the shortcut can be activated with echo events.
   procedure Add_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False);

   --  Adds a new item and assigns the specified Shortcut and icon Texture to it. Sets the label of the checkbox
   --  to the Shortcut's name.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   --  If Allow_Echo is true, the shortcut can be activated with echo events.
   procedure Add_Icon_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False;
      Allow_Echo     : Boolean := False);

   --  Adds a new checkable item and assigns the specified Shortcut to it. Sets the label of the checkbox to the
   --  Shortcut's name.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   --  Adds a new checkable item and assigns the specified Shortcut and icon Texture to it. Sets the label of the
   --  checkbox to the Shortcut's name.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Icon_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   --  Adds a new radio check button and assigns a Shortcut to it. Sets the label of the checkbox to the
   --  Shortcut's name.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually. See Set_Item_Checked for more info on how to control it.
   procedure Add_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   --  Same as Add_Icon_Check_Shortcut, but uses a radio check button.
   procedure Add_Icon_Radio_Check_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Texture        : Godot.Texture2D.Texture2D'Class;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Id             : Integer := -1;
      Global         : Boolean := False);

   --  Adds an item that will act as a submenu of the parent PopupMenu node when clicked. The Submenu argument
   --  must be the name of an existing PopupMenu that has been added as a child to this node. This submenu will
   --  be shown when the item is clicked, hovered for long enough, or activated using the ui_select or ui_right
   --  input actions.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   procedure Add_Submenu_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.GString;
      Id      : Integer := -1);

   --  Adds an item that will act as a submenu of the parent PopupMenu node when clicked. This submenu will be
   --  shown when the item is clicked, hovered for long enough, or activated using the ui_select or ui_right
   --  input actions.
   --  Submenu must be either child of this PopupMenu or has no parent node (in which case it will be
   --  automatically added as a child). If the Submenu popup has another parent, this method will fail.
   --  An Id can optionally be provided. If no Id is provided, one will be created from the index.
   procedure Add_Submenu_Node_Item
     (Self    : Godot.PopupMenu.PopupMenu;
      Label   : Godot.GString;
      Submenu : Godot.PopupMenu.PopupMenu'Class;
      Id      : Integer := -1);

   --  Sets the text of the item at the given Index.
   procedure Set_Item_Text
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Text  : Godot.GString);

   --  Sets item's text base writing direction.
   procedure Set_Item_Text_Direction
     (Self      : Godot.PopupMenu.PopupMenu;
      Index     : Integer;
      Direction : Godot.Control.TextDirection);

   --  Sets the language code of the text for the item at the given index to Language. This is used for
   --  line-breaking and text shaping algorithms. If Language is empty, the current locale is used.
   procedure Set_Item_Language
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Language : Godot.GString);

   --  Sets the auto translate mode of the item at the given Index.
   --  Items use Node.AUTO_TRANSLATE_MODE_INHERIT by default, which uses the same auto translate mode as the
   --  PopupMenu itself.
   procedure Set_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Mode  : Godot.Node.AutoTranslateMode);

   --  Replaces the Texture2D icon of the item at the given Index.
   procedure Set_Item_Icon
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Icon  : Godot.Texture2D.Texture2D'Class);

   --  Sets the maximum allowed width of the icon for the item at the given Index. This limit is applied on top
   --  of the default size of the icon and on top of icon_max_width. The height is adjusted according to the
   --  icon's ratio.
   procedure Set_Item_Icon_Max_Width
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Width : Integer);

   --  Sets a modulating Color of the item's icon at the given Index.
   procedure Set_Item_Icon_Modulate
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Modulate : Godot.Color);

   --  Sets the checkstate status of the item at the given Index.
   procedure Set_Item_Checked
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Checked : Boolean);

   --  Sets the indeterminate status of the item at the given Index. This only applies to checkable items and is
   --  represented visually by a horizontal line instead of a checkmark or radio button.
   --  Note: Indeterminate items just display a horizontal line, but don't have any built-in behavior and must be
   --  set as indeterminate manually.
   procedure Set_Item_Indeterminate
     (Self          : Godot.PopupMenu.PopupMenu;
      Index         : Integer;
      Indeterminate : Boolean);

   --  Sets the Id of the item at the given Index.
   --  The Id is used in id_pressed and id_focused signals.
   procedure Set_Item_Id
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Id    : Integer);

   --  Sets the accelerator of the item at the given Index. An accelerator is a keyboard shortcut that can be
   --  pressed to trigger the menu button even if it's not currently open. Accel is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   procedure Set_Item_Accelerator
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      Accel : Godot.Global_Scope.Key);

   --  Sets the metadata of an item, which may be of any type. You can later get it with Get_Item_Metadata, which
   --  provides a simple way of assigning context data to items.
   procedure Set_Item_Metadata
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Metadata : Godot.Variant);

   --  Enables/disables the item at the given Index. When it is disabled, it can't be selected and its action
   --  can't be invoked.
   procedure Set_Item_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean);

   --  Sets the submenu of the item at the given Index. The submenu is the name of a child PopupMenu node that
   --  would be shown when the item is clicked.
   procedure Set_Item_Submenu
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.GString);

   --  Sets the submenu of the item at the given Index. The submenu is a PopupMenu node that would be shown when
   --  the item is clicked. It must either be a child of this PopupMenu or has no parent (in which case it will
   --  be automatically added as a child). If the Submenu popup has another parent, this method will fail.
   procedure Set_Item_Submenu_Node
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Submenu : Godot.PopupMenu.PopupMenu'Class);

   --  Mark the item at the given Index as a separator, which means that it would be displayed as a line. If
   --  false, sets the type of the item to plain text.
   procedure Set_Item_As_Separator
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   --  Sets whether the item at the given Index has a checkbox. If false, sets the type of the item to plain
   --  text.
   --  Note: Checkable items just display a checkmark, but don't have any built-in checking behavior and must be
   --  checked/unchecked manually.
   procedure Set_Item_As_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   --  Sets the type of the item at the given Index to radio button. If false, sets the type of the item to plain
   --  text.
   procedure Set_Item_As_Radio_Checkable
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Enable : Boolean);

   --  Sets the String tooltip of the item at the given Index.
   procedure Set_Item_Tooltip
     (Self    : Godot.PopupMenu.PopupMenu;
      Index   : Integer;
      Tooltip : Godot.GString);

   --  Sets a Shortcut for the item at the given Index.
   procedure Set_Item_Shortcut
     (Self           : Godot.PopupMenu.PopupMenu;
      Index          : Integer;
      Shortcut_Value : Godot.Shortcut.Shortcut'Class;
      Global         : Boolean := False);

   --  Sets the horizontal offset of the item at the given Index.
   procedure Set_Item_Indent
     (Self   : Godot.PopupMenu.PopupMenu;
      Index  : Integer;
      Indent : Integer);

   --  Sets the state of a multistate item. See Add_Multistate_Item for details.
   procedure Set_Item_Multistate
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer;
      State : Integer);

   --  Sets the max states of a multistate item. See Add_Multistate_Item for details.
   procedure Set_Item_Multistate_Max
     (Self       : Godot.PopupMenu.PopupMenu;
      Index      : Integer;
      Max_States : Integer);

   --  Disables the Shortcut of the item at the given Index.
   procedure Set_Item_Shortcut_Disabled
     (Self     : Godot.PopupMenu.PopupMenu;
      Index    : Integer;
      Disabled : Boolean);

   --  Changes the index of the item at index Index to be at index Target_Index. This can be used to move an item
   --  above other items. The moved item will keep the same ID, even if it was generated from the original index.
   --  Note: The indices of any items between index Index and index Target_Index will be shifted by one.
   procedure Set_Item_Index
     (Self         : Godot.PopupMenu.PopupMenu;
      Index        : Integer;
      Target_Index : Integer);

   --  Toggles the check state of the item at the given Index.
   procedure Toggle_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   --  Cycle to the next state of a multistate item. See Add_Multistate_Item for details.
   procedure Toggle_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   --  Returns the text of the item at the given Index.
   function Get_Item_Text (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   --  Returns item's text base writing direction.
   function Get_Item_Text_Direction
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Control.TextDirection;

   --  Returns item's text language code.
   function Get_Item_Language (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   --  Returns the auto translate mode of the item at the given Index.
   function Get_Item_Auto_Translate_Mode
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Node.AutoTranslateMode;

   --  Returns the icon of the item at the given Index.
   function Get_Item_Icon (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Returns the maximum allowed width of the icon for the item at the given Index.
   function Get_Item_Icon_Max_Width (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   --  Returns a Color modulating the item's icon at the given Index.
   function Get_Item_Icon_Modulate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Color;

   --  Returns true if the item at the given Index is checked.
   function Is_Item_Checked (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns true if the item at the given Index is in an indeterminate state. This only applies to checkable
   --  items and is represented visually by a horizontal line instead of a checkmark or radio button.
   --  See Set_Item_Indeterminate for more info on how to set an item as indeterminate.
   --  Note: Indeterminate items just display a horizontal line, but don't have any built-in behavior and must be
   --  set as indeterminate manually.
   function Is_Item_Indeterminate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns the ID of the item at the given Index.
   function Get_Item_Id (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   --  Returns the index of the item containing the specified Id. The index is automatically assigned to each
   --  item by the engine when added and represents the order items will be displayed.
   function Get_Item_Index (Self : Godot.PopupMenu.PopupMenu; Id : Integer) return Integer;

   --  Returns the accelerator of the item at the given Index. An accelerator is a keyboard shortcut that can be
   --  pressed to trigger the menu button even if it's not currently open. The return value is an integer which
   --  is generally a combination of KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A
   --  (Ctrl + A). If no accelerator is defined for the specified Index, Get_Item_Accelerator returns 0
   --  (corresponding to @GlobalScope.KEY_NONE).
   function Get_Item_Accelerator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Global_Scope.Key;

   --  Returns the metadata of the specified item, which might be of any type. You can set it with
   --  Set_Item_Metadata, which provides a simple way of assigning context data to items.
   function Get_Item_Metadata (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.Variant;

   --  Returns true if the item at the given Index is disabled. When it is disabled it can't be selected, or its
   --  action invoked.
   --  See Set_Item_Disabled for more info on how to disable an item.
   function Is_Item_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns the submenu name of the item at the given Index. See Add_Submenu_Item for more info on how to add
   --  a submenu.
   function Get_Item_Submenu (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   --  Returns the submenu of the item at the given Index, or null if no submenu was added. See
   --  Add_Submenu_Node_Item for more info on how to add a submenu.
   function Get_Item_Submenu_Node
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.PopupMenu.PopupMenu'Class;

   --  Returns true if the item is a separator. If it is, it will be displayed as a line. See Add_Separator for
   --  more info on how to add a separator.
   function Is_Item_Separator (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns true if the item at the given Index is checkable in some way, i.e. if it has a checkbox or radio
   --  button.
   --  Note: Checkable items just display a checkmark or radio button, but don't have any built-in checking
   --  behavior and must be checked/unchecked manually.
   function Is_Item_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns true if the item at the given Index has radio button-style checkability.
   --  Note: This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
   function Is_Item_Radio_Checkable (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns true if the specified item's shortcut is disabled.
   function Is_Item_Shortcut_Disabled (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Boolean;

   --  Returns the tooltip associated with the item at the given Index.
   function Get_Item_Tooltip (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Godot.GString;

   --  Returns the Shortcut associated with the item at the given Index.
   function Get_Item_Shortcut
     (Self  : Godot.PopupMenu.PopupMenu;
      Index : Integer) return Godot.Shortcut.Shortcut'Class;

   --  Returns the horizontal offset of the item at the given Index.
   function Get_Item_Indent (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   --  Returns the max states of the item at the given Index.
   function Get_Item_Multistate_Max (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   --  Returns the state of the item at the given Index.
   function Get_Item_Multistate (Self : Godot.PopupMenu.PopupMenu; Index : Integer) return Integer;

   --  Sets the currently focused item as the given Index.
   --  Passing -1 as the index makes so that no item is focused.
   procedure Set_Focused_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   --  Returns the index of the currently focused item. Returns -1 if no item is focused.
   function Get_Focused_Item (Self : Godot.PopupMenu.PopupMenu) return Integer;

   --  The number of items currently in the list.
   procedure Set_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer);

   --  The number of items currently in the list.
   function Get_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer;

   --  Moves the scroll view to make the item at the given Index visible.
   procedure Scroll_To_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   --  Removes the item at the given Index from the menu.
   --  Note: The indices of items after the removed item will be shifted by one.
   procedure Remove_Item (Self : Godot.PopupMenu.PopupMenu; Index : Integer);

   --  Adds a separator between items. Separators also occupy an index, which you can set by using the Id
   --  parameter.
   --  A Label can optionally be provided, which will appear at the center of the separator.
   procedure Add_Separator
     (Self  : Godot.PopupMenu.PopupMenu;
      Label : Godot.GString := "";
      Id    : Integer := -1);

   --  Removes all items from the PopupMenu. If Free_Submenus is true, the submenu nodes are automatically freed.
   procedure Clear (Self : Godot.PopupMenu.PopupMenu; Free_Submenus : Boolean := False);

   --  If true, hides the PopupMenu when an item is selected.
   procedure Set_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   --  If true, hides the PopupMenu when an item is selected.
   function Is_Hide_On_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  If true, hides the PopupMenu when a checkbox or radio button is selected.
   procedure Set_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   --  If true, hides the PopupMenu when a checkbox or radio button is selected.
   function Is_Hide_On_Checkable_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  If true, hides the PopupMenu when a state item is selected.
   procedure Set_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu; Enable : Boolean);

   --  If true, hides the PopupMenu when a state item is selected.
   function Is_Hide_On_State_Item_Selection (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Sets the delay time in seconds for the submenu item to popup on mouse hovering. If the popup menu is added
   --  as a child of another (acting as a submenu), it will inherit the delay time of the parent menu item.
   --  Note: If the mouse is exiting a submenu item with an open submenu and enters a different submenu item, the
   --  submenu popup delay time is affected by the direction of the mouse movement toward the open submenu. If
   --  the mouse is moving toward the submenu, the open submenu will wait approximately 0.5 seconds before
   --  closing, which then allows the hovered submenu item to open. This additional delay allows the mouse time
   --  to move to the open submenu across other menu items without prematurely closing. If the mouse is not
   --  moving toward the open submenu, for example in a downward direction, the open submenu will close
   --  immediately.
   procedure Set_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu; Seconds : Float);

   --  Sets the delay time in seconds for the submenu item to popup on mouse hovering. If the popup menu is added
   --  as a child of another (acting as a submenu), it will inherit the delay time of the parent menu item.
   --  Note: If the mouse is exiting a submenu item with an open submenu and enters a different submenu item, the
   --  submenu popup delay time is affected by the direction of the mouse movement toward the open submenu. If
   --  the mouse is moving toward the submenu, the open submenu will wait approximately 0.5 seconds before
   --  closing, which then allows the hovered submenu item to open. This additional delay allows the mouse time
   --  to move to the open submenu across other menu items without prematurely closing. If the mouse is not
   --  moving toward the open submenu, for example in a downward direction, the open submenu will close
   --  immediately.
   function Get_Submenu_Popup_Delay (Self : Godot.PopupMenu.PopupMenu) return Float;

   --  If true, allows navigating PopupMenu with letter keys.
   procedure Set_Allow_Search (Self : Godot.PopupMenu.PopupMenu; Allow : Boolean);

   --  If true, allows navigating PopupMenu with letter keys.
   function Get_Allow_Search (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Returns true if the menu is bound to the special system menu.
   function Is_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  If set to one of the values of NativeMenu.SystemMenus, this PopupMenu is bound to the special system menu.
   --  Only one PopupMenu can be bound to each special menu at a time.
   procedure Set_System_Menu (Self : Godot.PopupMenu.PopupMenu; System_Menu_Id : Godot.NativeMenu.SystemMenus);

   --  If set to one of the values of NativeMenu.SystemMenus, this PopupMenu is bound to the special system menu.
   --  Only one PopupMenu can be bound to each special menu at a time.
   function Get_System_Menu (Self : Godot.PopupMenu.PopupMenu) return Godot.NativeMenu.SystemMenus;

   --  If true, shows a search bar at the top of the PopupMenu for filtering items. See search_bar_min_item_count
   --  for dynamically controlling its visibility based on the number of items.
   --  Note: When enabled, allow_search is ignored.
   procedure Set_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   --  If true, shows a search bar at the top of the PopupMenu for filtering items. See search_bar_min_item_count
   --  for dynamically controlling its visibility based on the number of items.
   --  Note: When enabled, allow_search is ignored.
   function Is_Search_Bar_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Sets the minimum number of items required for the search bar to be visible. search_bar_enabled must be
   --  true for this to have any effect. Separator items are not counted.
   procedure Set_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu; Count : Integer);

   --  Sets the minimum number of items required for the search bar to be visible. search_bar_enabled must be
   --  true for this to have any effect. Separator items are not counted.
   function Get_Search_Bar_Min_Item_Count (Self : Godot.PopupMenu.PopupMenu) return Integer;

   --  If true, enables fuzzy searching in the PopupMenu search bar. This allows the search results to include
   --  items that almost match the search query, as well items that match the individual characters of the search
   --  query, but not in sequence.
   --  Use search_bar_fuzzy_search_max_misses to set the maximum number of mismatches allowed in the search
   --  results.
   procedure Set_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu; Enabled : Boolean);

   --  If true, enables fuzzy searching in the PopupMenu search bar. This allows the search results to include
   --  items that almost match the search query, as well items that match the individual characters of the search
   --  query, but not in sequence.
   --  Use search_bar_fuzzy_search_max_misses to set the maximum number of mismatches allowed in the search
   --  results.
   function Is_Search_Bar_Fuzzy_Search_Enabled (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Sets the maximum number of mismatches allowed in each search result when fuzzy searching is enabled for
   --  the PopupMenu search bar. Any item with more mismatches will be hidden from the search results.
   procedure Set_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu; Max_Misses : Integer);

   --  Sets the maximum number of mismatches allowed in each search result when fuzzy searching is enabled for
   --  the PopupMenu search bar. Any item with more mismatches will be hidden from the search results.
   function Get_Search_Bar_Fuzzy_Search_Max_Misses (Self : Godot.PopupMenu.PopupMenu) return Integer;

   --  If true, shrinks PopupMenu to minimum height when it's shown.
   procedure Set_Shrink_Height (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean);

   --  If true, shrinks PopupMenu to minimum height when it's shown.
   function Get_Shrink_Height (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  If true, shrinks PopupMenu to minimum width when it's shown.
   procedure Set_Shrink_Width (Self : Godot.PopupMenu.PopupMenu; Shrink : Boolean);

   --  If true, shrinks PopupMenu to minimum width when it's shown.
   function Get_Shrink_Width (Self : Godot.PopupMenu.PopupMenu) return Boolean;

   --  Make Extended, an Ada type derived from PopupMenu, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PopupMenu.PopupMenu with private;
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
      --  Virtual method to be implemented by the user. Overrides the value returned by
      --  Get_Contents_Minimum_Size. (Godot's _get_contents_minimum_size; in full: Godot.Window.Extension)
      Get_Contents_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "PopupMenu", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.PopupMenu;
