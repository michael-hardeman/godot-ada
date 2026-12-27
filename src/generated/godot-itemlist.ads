--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Control;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.HScrollBar;
limited with Godot.InputEvent;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.VScrollBar;

package Godot.ItemList is

   --  A vertical list of selectable items with one or multiple columns.
   --
   --  This control provides a vertical list of selectable items that may be in a single or in multiple columns,
   --  with each item having options for text and an icon. Tooltips are supported and may be different for every
   --  item in the list.
   --  Selectable items in the list may be selected or deselected and multiple selection may be enabled.
   --  Selection with right mouse button may also be enabled to allow use of popup context menus. Items may also
   --  be "activated" by double-clicking them or by pressing Enter.
   --  Item text only supports single-line strings. Newline characters (e.g. \n) in the string won't produce a
   --  newline. Text wrapping is enabled in ICON_MODE_TOP mode, but the column's width is adjusted to fully fit
   --  its content by default. You need to set fixed_column_width greater than zero to wrap the text.
   --  All set_* methods allow negative item indices, i.e. -1 to access the last item, -2 to select the
   --  second-to-last item, and so on.
   --  Incremental search: Like PopupMenu and Tree, ItemList supports searching within the list while the control
   --  is focused. Press a key that matches the first letter of an item's name to select the first item starting
   --  with the given letter. After that point, there are two ways to perform incremental search: 1) Press the
   --  same key again before the timeout duration to select the next item starting with the same letter. 2) Press
   --  letter keys that match the rest of the word before the timeout duration to match to select the item in
   --  question directly. Both of these actions will be reset to the beginning of the list if the timeout
   --  duration has passed since the last keystroke was registered. You can adjust the timeout duration by
   --  changing ProjectSettings.gui/timers/incremental_search_max_interval_msec.
   type ItemList is new Godot.Control.Control with null record;

   type IconMode is
      --  Icon is drawn above the text.
     (ICON_MODE_TOP,
      --  Icon is drawn to the left of the text.
      ICON_MODE_LEFT);
   for IconMode use
     (ICON_MODE_TOP => 0,
      ICON_MODE_LEFT => 1);
   for IconMode'Size use 64;

   type SelectMode is
      --  Only allow selecting a single item.
     (SELECT_SINGLE,
      --  Allows selecting multiple items by holding Ctrl or Shift.
      SELECT_MULTI,
      --  Allows selecting multiple items by toggling them on and off.
      SELECT_TOGGLE);
   for SelectMode use
     (SELECT_SINGLE => 0,
      SELECT_MULTI => 1,
      SELECT_TOGGLE => 2);
   for SelectMode'Size use 64;

   type ScrollHintMode is
      --  Scroll hints will never be shown.
     (SCROLL_HINT_MODE_DISABLED,
      --  Scroll hints will be shown at the top and bottom.
      SCROLL_HINT_MODE_BOTH,
      --  Only the top scroll hint will be shown.
      SCROLL_HINT_MODE_TOP,
      --  Only the bottom scroll hint will be shown.
      SCROLL_HINT_MODE_BOTTOM);
   for ScrollHintMode use
     (SCROLL_HINT_MODE_DISABLED => 0,
      SCROLL_HINT_MODE_BOTH => 1,
      SCROLL_HINT_MODE_TOP => 2,
      SCROLL_HINT_MODE_BOTTOM => 3);
   for ScrollHintMode'Size use 64;

   --  A new ItemList, like ItemList.new () in GDScript.
   function Create return ItemList'Class;

   --  Adds an item to the item list with specified text. Returns the index of an added item.
   --  Specify an Icon, or use null as the Icon for a list item with no icon.
   --  If Selectable is true, the list item will be selectable.
   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer;

   --  Add_Item with Icon at its default.
   function Add_Item
     (Self       : Godot.ItemList.ItemList;
      Text       : Godot.GString;
      Selectable : Boolean := True) return Integer;

   --  Adds an item to the item list with no text, only an icon. Returns the index of an added item.
   function Add_Icon_Item
     (Self       : Godot.ItemList.ItemList;
      Icon       : Godot.Texture2D.Texture2D'Class;
      Selectable : Boolean := True) return Integer;

   --  Sets text of the item associated with the specified index.
   procedure Set_Item_Text
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Text : Godot.GString);

   --  Returns the text associated with the specified index.
   function Get_Item_Text (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   --  Sets (or replaces) the icon's Texture2D associated with the specified index.
   procedure Set_Item_Icon
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Icon : Godot.Texture2D.Texture2D'Class);

   --  Returns the icon associated with the specified index.
   function Get_Item_Icon (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets item's text base writing direction.
   procedure Set_Item_Text_Direction
     (Self      : Godot.ItemList.ItemList;
      Idx       : Integer;
      Direction : Godot.Control.TextDirection);

   --  Returns item's text base writing direction.
   function Get_Item_Text_Direction
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Control.TextDirection;

   --  Sets the language code of the text for the item at the given index to Language. This is used for
   --  line-breaking and text shaping algorithms. If Language is empty, the current locale is used.
   procedure Set_Item_Language
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Language : Godot.GString);

   --  Returns item's text language code.
   function Get_Item_Language (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   --  Sets the auto translate mode of the item associated with the specified index.
   --  Items use Node.AUTO_TRANSLATE_MODE_INHERIT by default, which uses the same auto translate mode as the
   --  ItemList itself.
   procedure Set_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Mode : Godot.Node.AutoTranslateMode);

   --  Returns item's auto translate mode.
   function Get_Item_Auto_Translate_Mode
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer) return Godot.Node.AutoTranslateMode;

   --  Sets whether the item icon will be drawn transposed.
   procedure Set_Item_Icon_Transposed
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Transposed : Boolean);

   --  Returns true if the item icon will be drawn transposed, i.e. the X and Y axes are swapped.
   function Is_Item_Icon_Transposed (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   --  Sets the region of item's icon used. The whole icon will be used if the region has no area.
   procedure Set_Item_Icon_Region
     (Self : Godot.ItemList.ItemList;
      Idx  : Integer;
      Rect : Godot.Rect2);

   --  Returns the region of item's icon used. The whole icon will be used if the region has no area.
   function Get_Item_Icon_Region (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Rect2;

   --  Sets a modulating Color of the item associated with the specified index.
   procedure Set_Item_Icon_Modulate
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Modulate : Godot.Color);

   --  Returns a Color modulating item's icon at the specified index.
   function Get_Item_Icon_Modulate (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   --  Allows or disallows selection of the item associated with the specified index.
   procedure Set_Item_Selectable
     (Self       : Godot.ItemList.ItemList;
      Idx        : Integer;
      Selectable : Boolean);

   --  Returns true if the item at the specified index is selectable.
   function Is_Item_Selectable (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   --  Disables (or enables) the item at the specified index.
   --  Disabled items cannot be selected and do not trigger activation signals (when double-clicking or pressing
   --  Enter).
   procedure Set_Item_Disabled
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Disabled : Boolean);

   --  Returns true if the item at the specified index is disabled.
   function Is_Item_Disabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   --  Sets a value (of any type) to be stored with the item associated with the specified index.
   procedure Set_Item_Metadata
     (Self     : Godot.ItemList.ItemList;
      Idx      : Integer;
      Metadata : Godot.Variant);

   --  Returns the metadata value of the specified index.
   function Get_Item_Metadata (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Variant;

   --  Sets the background color of the item specified by Idx index to the specified Color.
   procedure Set_Item_Custom_Bg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Bg_Color : Godot.Color);

   --  Returns the custom background color of the item specified by Idx index.
   function Get_Item_Custom_Bg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   --  Sets the foreground color of the item specified by Idx index to the specified Color.
   procedure Set_Item_Custom_Fg_Color
     (Self            : Godot.ItemList.ItemList;
      Idx             : Integer;
      Custom_Fg_Color : Godot.Color);

   --  Returns the custom foreground color of the item specified by Idx index.
   function Get_Item_Custom_Fg_Color (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.Color;

   --  Returns the position and size of the item with the specified index, in the coordinate system of the
   --  ItemList node. If Expand is true the last column expands to fill the rest of the row.
   --  Note: The returned value is unreliable if called right after modifying the ItemList, before it redraws in
   --  the next frame.
   function Get_Item_Rect
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Expand : Boolean := True) return Godot.Rect2;

   --  Sets whether the tooltip hint is enabled for specified item index.
   procedure Set_Item_Tooltip_Enabled
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Enable : Boolean);

   --  Returns true if the tooltip is enabled for specified item index.
   function Is_Item_Tooltip_Enabled (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   --  Sets the tooltip hint for the item associated with the specified index.
   procedure Set_Item_Tooltip
     (Self    : Godot.ItemList.ItemList;
      Idx     : Integer;
      Tooltip : Godot.GString);

   --  Returns the tooltip hint associated with the specified index.
   function Get_Item_Tooltip (Self : Godot.ItemList.ItemList; Idx : Integer) return Godot.GString;

   --  Selects the item at the specified index.
   --  Note: This method does not trigger the item selection signal.
   procedure Select_Value
     (Self   : Godot.ItemList.ItemList;
      Idx    : Integer;
      Single : Boolean := True);

   --  Ensures the item associated with the specified index is not selected.
   procedure Deselect (Self : Godot.ItemList.ItemList; Idx : Integer);

   --  Ensures there are no items selected.
   procedure Deselect_All (Self : Godot.ItemList.ItemList);

   --  Returns true if the item at the specified index is currently selected.
   function Is_Selected (Self : Godot.ItemList.ItemList; Idx : Integer) return Boolean;

   --  Returns an array with the indexes of the selected items.
   function Get_Selected_Items (Self : Godot.ItemList.ItemList) return Godot.PackedInt32Array;

   --  Moves item from index From_Idx to To_Idx.
   procedure Move_Item
     (Self     : Godot.ItemList.ItemList;
      From_Idx : Integer;
      To_Idx   : Integer);

   --  The number of items currently in the list.
   procedure Set_Item_Count (Self : Godot.ItemList.ItemList; Count : Integer);

   --  The number of items currently in the list.
   function Get_Item_Count (Self : Godot.ItemList.ItemList) return Integer;

   --  Removes the item specified by Idx index from the list.
   procedure Remove_Item (Self : Godot.ItemList.ItemList; Idx : Integer);

   --  Removes all items from the list.
   procedure Clear (Self : Godot.ItemList.ItemList);

   --  Sorts items in the list by their text.
   procedure Sort_Items_By_Text (Self : Godot.ItemList.ItemList);

   --  The width all columns will be adjusted to.
   --  A value of zero disables the adjustment, each item will have a width equal to the width of its content and
   --  the columns will have an uneven width.
   procedure Set_Fixed_Column_Width (Self : Godot.ItemList.ItemList; Width : Integer);

   --  The width all columns will be adjusted to.
   --  A value of zero disables the adjustment, each item will have a width equal to the width of its content and
   --  the columns will have an uneven width.
   function Get_Fixed_Column_Width (Self : Godot.ItemList.ItemList) return Integer;

   --  Whether all columns will have the same width.
   --  If true, the width is equal to the largest column width of all columns.
   procedure Set_Same_Column_Width (Self : Godot.ItemList.ItemList; Enable : Boolean);

   --  Whether all columns will have the same width.
   --  If true, the width is equal to the largest column width of all columns.
   function Is_Same_Column_Width (Self : Godot.ItemList.ItemList) return Boolean;

   --  Maximum lines of text allowed in each item. Space will be reserved even when there is not enough lines of
   --  text to display.
   --  Note: This property takes effect only when icon_mode is ICON_MODE_TOP. To make the text wrap,
   --  fixed_column_width should be greater than zero.
   procedure Set_Max_Text_Lines (Self : Godot.ItemList.ItemList; Lines : Integer);

   --  Maximum lines of text allowed in each item. Space will be reserved even when there is not enough lines of
   --  text to display.
   --  Note: This property takes effect only when icon_mode is ICON_MODE_TOP. To make the text wrap,
   --  fixed_column_width should be greater than zero.
   function Get_Max_Text_Lines (Self : Godot.ItemList.ItemList) return Integer;

   --  Maximum columns the list will have.
   --  If greater than zero, the content will be split among the specified columns.
   --  A value of zero means unlimited columns, i.e. all items will be put in the same row.
   procedure Set_Max_Columns (Self : Godot.ItemList.ItemList; Amount : Integer);

   --  Maximum columns the list will have.
   --  If greater than zero, the content will be split among the specified columns.
   --  A value of zero means unlimited columns, i.e. all items will be put in the same row.
   function Get_Max_Columns (Self : Godot.ItemList.ItemList) return Integer;

   --  Allows single or multiple item selection. See the SelectMode constants.
   procedure Set_Select_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.SelectMode);

   --  Allows single or multiple item selection. See the SelectMode constants.
   function Get_Select_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.SelectMode;

   --  The icon position, whether above or to the left of the text. See the IconMode constants.
   procedure Set_Icon_Mode (Self : Godot.ItemList.ItemList; Mode : Godot.ItemList.IconMode);

   --  The icon position, whether above or to the left of the text. See the IconMode constants.
   function Get_Icon_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.IconMode;

   --  The size all icons will be adjusted to.
   --  If either X or Y component is not greater than zero, icon size won't be affected.
   procedure Set_Fixed_Icon_Size (Self : Godot.ItemList.ItemList; Size : Godot.Vector2i);

   --  The size all icons will be adjusted to.
   --  If either X or Y component is not greater than zero, icon size won't be affected.
   function Get_Fixed_Icon_Size (Self : Godot.ItemList.ItemList) return Godot.Vector2i;

   --  The scale of icon applied after fixed_icon_size and transposing takes effect.
   procedure Set_Icon_Scale (Self : Godot.ItemList.ItemList; Scale : Float);

   --  The scale of icon applied after fixed_icon_size and transposing takes effect.
   function Get_Icon_Scale (Self : Godot.ItemList.ItemList) return Float;

   --  If true, right mouse button click can select items.
   procedure Set_Allow_Rmb_Select (Self : Godot.ItemList.ItemList; Allow : Boolean);

   --  If true, right mouse button click can select items.
   function Get_Allow_Rmb_Select (Self : Godot.ItemList.ItemList) return Boolean;

   --  If true, the currently selected item can be selected again.
   procedure Set_Allow_Reselect (Self : Godot.ItemList.ItemList; Allow : Boolean);

   --  If true, the currently selected item can be selected again.
   function Get_Allow_Reselect (Self : Godot.ItemList.ItemList) return Boolean;

   --  If true, allows navigating the ItemList with letter keys through incremental search.
   procedure Set_Allow_Search (Self : Godot.ItemList.ItemList; Allow : Boolean);

   --  If true, allows navigating the ItemList with letter keys through incremental search.
   function Get_Allow_Search (Self : Godot.ItemList.ItemList) return Boolean;

   --  If true, the control will automatically resize the width to fit its content.
   procedure Set_Auto_Width (Self : Godot.ItemList.ItemList; Enable : Boolean);

   --  If true, the control will automatically resize the width to fit its content.
   function Has_Auto_Width (Self : Godot.ItemList.ItemList) return Boolean;

   --  If true, the control will automatically resize the height to fit its content.
   procedure Set_Auto_Height (Self : Godot.ItemList.ItemList; Enable : Boolean);

   --  If true, the control will automatically resize the height to fit its content.
   function Has_Auto_Height (Self : Godot.ItemList.ItemList) return Boolean;

   --  Returns true if one or more items are selected.
   function Is_Anything_Selected (Self : Godot.ItemList.ItemList) return Boolean;

   --  Returns the item index at the given Position.
   --  When there is no item at that point, -1 will be returned if Exact is true, and the closest item index will
   --  be returned otherwise.
   --  Note: The returned value is unreliable if called right after modifying the ItemList, before it redraws in
   --  the next frame.
   function Get_Item_At_Position
     (Self     : Godot.ItemList.ItemList;
      Position : Godot.Vector2;
      Exact    : Boolean := False) return Integer;

   --  Ensures the currently selected item (the first selected item if multiple selection is enabled) is visible,
   --  adjusting the scroll position as necessary. See also Center_On_Current.
   procedure Ensure_Current_Is_Visible (Self : Godot.ItemList.ItemList);

   --  Ensures the currently selected item (the first selected item if multiple selection is enabled) is visible,
   --  adjusting the scroll position as necessary to place the item at the center of the list if possible. See
   --  also Ensure_Current_Is_Visible.
   --  Fails and prints an error if both arguments are false.
   procedure Center_On_Current
     (Self                : Godot.ItemList.ItemList;
      Center_Verically    : Boolean := True;
      Center_Horizontally : Boolean := True);

   --  Returns the vertical scrollbar.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_V_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.VScrollBar.VScrollBar'Class;

   --  Returns the horizontal scrollbar.
   --  Warning: This is a required internal node, removing and freeing it may cause a crash. If you wish to hide
   --  it or any of its children, use their CanvasItem.visible property.
   function Get_H_Scroll_Bar (Self : Godot.ItemList.ItemList) return Godot.HScrollBar.HScrollBar'Class;

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   procedure Set_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList; Scroll_Hint_Mode : Godot.ItemList.ScrollHintMode);

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   function Get_Scroll_Hint_Mode (Self : Godot.ItemList.ItemList) return Godot.ItemList.ScrollHintMode;

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   procedure Set_Tile_Scroll_Hint (Self : Godot.ItemList.ItemList; Tile_Scroll_Hint : Boolean);

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   function Is_Scroll_Hint_Tiled (Self : Godot.ItemList.ItemList) return Boolean;

   --  The clipping behavior when the text exceeds an item's bounding rectangle.
   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.ItemList.ItemList;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   --  The clipping behavior when the text exceeds an item's bounding rectangle.
   function Get_Text_Overrun_Behavior (Self : Godot.ItemList.ItemList) return Godot.TextServer.OverrunBehavior;

   --  If true, the control will automatically move items into a new row to fit its content. See also
   --  HFlowContainer for this behavior.
   --  If false, the control will add a horizontal scrollbar to make all items visible.
   procedure Set_Wraparound_Items (Self : Godot.ItemList.ItemList; Enable : Boolean);

   --  If true, the control will automatically move items into a new row to fit its content. See also
   --  HFlowContainer for this behavior.
   --  If false, the control will add a horizontal scrollbar to make all items visible.
   function Has_Wraparound_Items (Self : Godot.ItemList.ItemList) return Boolean;

   --  Forces an update to the list size based on its items. This happens automatically whenever size of the
   --  items, or other relevant settings like auto_height, change. The method can be used to trigger the update
   --  ahead of next drawing pass.
   procedure Force_Update_List_Size (Self : Godot.ItemList.ItemList);

   --  Make Extended, an Ada type derived from ItemList, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ItemList.ItemList with private;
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
      --  Virtual method to be implemented by the user. Returns whether the given Point is inside this
      --  control. (Godot's _has_point; in full: Godot.Control.Extension)
      Has_Point :
        access function
          (Self  : in out Extended;
           Point : Godot.Vector2)
          return Boolean := null;
      --  User defined BiDi algorithm override function. (Godot's _structured_text_parser; in full:
      --  Godot.Control.Extension)
      Structured_Text_Parser :
        access function
          (Self : in out Extended;
           Args : Godot.GArray;
           Text : Godot.GString)
          return Godot.GArray := null;
      --  Virtual method to be implemented by the user. Returns the maximum size for this control. Alternative
      --  to custom_maximum_size for controlling maximum size via code. The actual maximum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_maximum_size; in full:
      --  Godot.Control.Extension)
      Get_Maximum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the minimum size for this control. Alternative
      --  to custom_minimum_size for controlling minimum size via code. The actual minimum size will be the
      --  max value of these two (in each axis separately). (Godot's _get_minimum_size; in full:
      --  Godot.Control.Extension)
      Get_Minimum_Size :
        access function
          (Self : in out Extended)
          return Godot.Vector2 := null;
      --  Virtual method to be implemented by the user. Returns the tooltip text for the position At_Position
      --  in the control's local coordinates, which will typically appear when the cursor is resting over this
      --  control. See Get_Tooltip. (Godot's _get_tooltip; in full: Godot.Control.Extension)
      Get_Tooltip :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.GString := null;
      --  Return the auto-translation mode at the given At_Position. If not implemented, the
      --  tooltip_auto_translate_mode property will be used instead. (Godot's
      --  _get_tooltip_auto_translate_mode_at; in full: Godot.Control.Extension)
      Get_Tooltip_Auto_Translate_Mode_At :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Node.AutoTranslateMode := null;
      --  Godot calls this method to get data that can be dragged and dropped onto controls that expect drop
      --  data. Returns null if there is no data to drag. Controls that want to receive drop data should
      --  implement Can_Drop_Data and Drop_Data. At_Position is local to this control. Drag may be forced with
      --  Force_Drag. (Godot's _get_drag_data; in full: Godot.Control.Extension)
      Get_Drag_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Godot.Variant := null;
      --  Godot calls this method to test if Data from a control's Get_Drag_Data can be dropped at
      --  At_Position. At_Position is local to this control. (Godot's _can_drop_data; in full:
      --  Godot.Control.Extension)
      Can_Drop_Data :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant)
          return Boolean := null;
      --  Godot calls this method to pass you the Data from a control's Get_Drag_Data result. Godot first
      --  calls Can_Drop_Data to test if Data is allowed to drop at At_Position where At_Position is local to
      --  this control. (Godot's _drop_data; in full: Godot.Control.Extension)
      Drop_Data :
        access procedure
          (Self        : in out Extended;
           At_Position : Godot.Vector2;
           Data        : Godot.Variant) := null;
      --  Virtual method to be implemented by the user. Returns a Control node that should be used as a
      --  tooltip instead of the default one. For_Text is the return value of Get_Tooltip. (Godot's
      --  _make_custom_tooltip; in full: Godot.Control.Extension)
      Make_Custom_Tooltip :
        access function
          (Self     : in out Extended;
           For_Text : Godot.GString)
          return Godot.Object.Object'Class := null;
      --  Virtual method to be implemented by the user. Returns the cursor shape for the position At_Position
      --  in the control's local coordinates, which will typically be used while hovering over this control.
      --  See Get_Cursor_Shape. (Godot's _get_cursor_shape; in full: Godot.Control.Extension)
      Get_Cursor_Shape :
        access function
          (Self        : in out Extended;
           At_Position : Godot.Vector2)
          return Integer := null;
      --  Return the description of the keyboard shortcuts and other contextual help for this control.
      --  (Godot's _accessibility_get_contextual_info; in full: Godot.Control.Extension)
      Accessibility_Get_Contextual_Info :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to return a human-readable description of the position of the child Node in the
      --  custom container, added to the accessibility_name. (Godot's _get_accessibility_container_name; in
      --  full: Godot.Control.Extension)
      Get_Accessibility_Container_Name :
        access function
          (Self       : in out Extended;
           Node_Value : Godot.Node.Node'Class)
          return Godot.GString := null;
      --  Virtual method to be implemented by the user. Override this method to handle and accept inputs on UI
      --  elements. See also Accept_Event. (Godot's _gui_input; in full: Godot.Control.Extension)
      Gui_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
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
        (Extended, Name, "ItemList", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ItemList;
