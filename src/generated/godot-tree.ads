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
limited with Godot.InputEvent;
limited with Godot.TreeItem;

package Godot.Tree is

   --  A control used to show a set of internal TreeItems in a hierarchical structure.
   --
   --  A control used to show a set of internal TreeItems in a hierarchical structure. The tree items can be
   --  selected, expanded and collapsed. The tree can have multiple columns with custom controls like LineEdits,
   --  buttons and popups. It can be useful for structured displays and interactions.
   --  Trees are built via code, using TreeItem objects to create the structure. They have a single root, but
   --  multiple roots can be simulated with hide_root:
   --
   --    func _ready():
   --        var tree = Tree.new()
   --        var root = tree.create_item()
   --        tree.hide_root = true
   --        var child1 = tree.create_item(root)
   --        var child2 = tree.create_item(root)
   --        var subchild1 = tree.create_item(child1)
   --        subchild1.set_text(0, "Subchild1")
   --
   --  To iterate over all the TreeItem objects in a Tree object, use TreeItem.Get_Next and
   --  TreeItem.Get_First_Child after getting the root through Get_Root. You can use Object.Free on a TreeItem to
   --  remove it from the Tree.
   --  Incremental search: Like ItemList and PopupMenu, Tree supports searching within the list while the control
   --  is focused. Press a key that matches the first letter of an item's name to select the first item starting
   --  with the given letter. After that point, there are two ways to perform incremental search: 1) Press the
   --  same key again before the timeout duration to select the next item starting with the same letter. 2) Press
   --  letter keys that match the rest of the word before the timeout duration to match to select the item in
   --  question directly. Both of these actions will be reset to the beginning of the list if the timeout
   --  duration has passed since the last keystroke was registered. You can adjust the timeout duration by
   --  changing ProjectSettings.gui/timers/incremental_search_max_interval_msec.
   type Tree is new Godot.Control.Control with null record;

   type SelectMode is
      --  Allows selection of a single cell at a time. From the perspective of items, only a single item is
      --  allowed to be selected. And there is only one column selected in the selected item.
      --  The focus cursor is always hidden in this mode, but it is positioned at the current selection,
      --  making the currently selected item the currently focused item.
     (SELECT_SINGLE,
      --  Allows selection of a single row at a time. From the perspective of items, only a single items is
      --  allowed to be selected. And all the columns are selected in the selected item.
      --  The focus cursor is always hidden in this mode, but it is positioned at the first column of the
      --  current selection, making the currently selected item the currently focused item.
      SELECT_ROW,
      --  Allows selection of multiple cells at the same time. From the perspective of items, multiple items
      --  are allowed to be selected. And there can be multiple columns selected in each selected item.
      --  The focus cursor is visible in this mode, the item or column under the cursor is not necessarily
      --  selected.
      SELECT_MULTI);
   for SelectMode use
     (SELECT_SINGLE => 0,
      SELECT_ROW => 1,
      SELECT_MULTI => 2);
   for SelectMode'Size use 64;

   type DropModeFlags is
      --  Disables all drop sections.
      --  Note: This is the default flag, it has no effect when combined with other flags.
     (DROP_MODE_DISABLED,
      --  Enables the "on item" drop section. This drop section covers the entire item.
      --  When combined with DROP_MODE_INBETWEEN, this drop section halves in height and stays centered
      --  vertically.
      DROP_MODE_ON_ITEM,
      --  Enables "above item" and "below item" drop sections. The "above item" drop section covers the top
      --  half of the item, while the "below item" drop section covers the bottom half, and extends downward
      --  to the left of any children.
      --  When combined with DROP_MODE_ON_ITEM, these drop sections halve in height and stay at the top and
      --  bottom respectively.
      DROP_MODE_INBETWEEN);
   for DropModeFlags use
     (DROP_MODE_DISABLED => 0,
      DROP_MODE_ON_ITEM => 1,
      DROP_MODE_INBETWEEN => 2);
   for DropModeFlags'Size use 64;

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

   --  A new Tree, like Tree.new () in GDScript.
   function Create return Tree'Class;

   --  Clears the tree. This removes all items.
   --  Prints an error and does not allow clearing the tree if called during mouse selection.
   procedure Clear (Self : Godot.Tree.Tree);

   --  Creates an item in the tree and adds it as a child of Parent, which can be either a valid TreeItem or
   --  null.
   --  If Parent is null, the root item will be the parent, or the new item will be the root itself if the tree
   --  is empty.
   --  The new item will be the Index-th child of parent, or it will be the last child if there are not enough
   --  siblings.
   --  Prints an error and returns null if called during mouse selection, or if the Parent does not belong to
   --  this tree.
   function Create_Item
     (Self   : Godot.Tree.Tree;
      Parent : Godot.TreeItem.TreeItem'Class;
      Index  : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   --  Create_Item with Parent at its default.
   function Create_Item (Self : Godot.Tree.Tree; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   --  Returns the tree's root item, or null if the tree is empty.
   function Get_Root (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   --  Overrides the calculated minimum width of a column. It can be set to 0 to restore the default behavior.
   --  Columns that have the "Expand" flag will use their "min_width" in a similar fashion to
   --  Control.size_flags_stretch_ratio.
   procedure Set_Column_Custom_Minimum_Width
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Min_Width : Integer);

   --  If true, the column will have the "Expand" flag of Control. Columns that have the "Expand" flag will use
   --  their expand ratio in a similar fashion to Control.size_flags_stretch_ratio (see Set_Column_Expand_Ratio).
   procedure Set_Column_Expand
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Expand : Boolean);

   --  Sets the relative expand ratio for a column. See Set_Column_Expand.
   procedure Set_Column_Expand_Ratio
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Ratio  : Integer);

   --  Allows to enable clipping for column's content, making the content size ignored.
   procedure Set_Column_Clip_Content
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Enable : Boolean);

   --  Returns true if the column has enabled expanding (see Set_Column_Expand).
   function Is_Column_Expanding (Self : Godot.Tree.Tree; Column : Integer) return Boolean;

   --  Returns true if the column has enabled clipping (see Set_Column_Clip_Content).
   function Is_Column_Clipping_Content (Self : Godot.Tree.Tree; Column : Integer) return Boolean;

   --  Returns the expand ratio assigned to the column.
   function Get_Column_Expand_Ratio (Self : Godot.Tree.Tree; Column : Integer) return Integer;

   --  Returns the column's width in pixels.
   function Get_Column_Width (Self : Godot.Tree.Tree; Column : Integer) return Integer;

   --  Returns the internal canvas item designated for custom drawing. See TreeItem.Set_Custom_Draw_Callback.
   --  Note: This canvas item clears automatically on each Tree draw call.
   function Get_Custom_Drawing_Canvas_Item (Self : Godot.Tree.Tree) return Godot.RID;

   --  If true, the tree's root is hidden.
   procedure Set_Hide_Root (Self : Godot.Tree.Tree; Enable : Boolean);

   --  If true, the tree's root is hidden.
   function Is_Root_Hidden (Self : Godot.Tree.Tree) return Boolean;

   --  Returns the next selected TreeItem after the given one, or null if the end is reached.
   --  If From is null, this returns the first selected item.
   function Get_Next_Selected
     (Self : Godot.Tree.Tree;
      From : Godot.TreeItem.TreeItem'Class) return Godot.TreeItem.TreeItem'Class;

   --  Returns the currently focused item, or null if no item is focused.
   --  In SELECT_ROW and SELECT_SINGLE modes, the focused item is same as the selected item. In SELECT_MULTI
   --  mode, the focused item is the item under the focus cursor, not necessarily selected.
   --  To get the currently selected item(s), use Get_Next_Selected.
   function Get_Selected (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   --  Selects the specified TreeItem and column.
   procedure Set_Selected
     (Self   : Godot.Tree.Tree;
      Item   : Godot.TreeItem.TreeItem'Class;
      Column : Integer);

   --  Returns the currently focused column, or -1 if no column is focused.
   --  In SELECT_SINGLE mode, the focused column is the selected column. In SELECT_ROW mode, the focused column
   --  is always 0 if any item is selected. In SELECT_MULTI mode, the focused column is the column under the
   --  focus cursor, and there are not necessarily any column selected.
   --  To tell whether a column of an item is selected, use TreeItem.Is_Selected.
   function Get_Selected_Column (Self : Godot.Tree.Tree) return Integer;

   --  Returns the last pressed button's index.
   function Get_Pressed_Button (Self : Godot.Tree.Tree) return Integer;

   --  Allows single or multiple selection. See the SelectMode constants.
   procedure Set_Select_Mode (Self : Godot.Tree.Tree; Mode : Godot.Tree.SelectMode);

   --  Allows single or multiple selection. See the SelectMode constants.
   function Get_Select_Mode (Self : Godot.Tree.Tree) return Godot.Tree.SelectMode;

   --  Deselects all tree items (rows and columns). In SELECT_MULTI mode also removes selection cursor.
   procedure Deselect_All (Self : Godot.Tree.Tree);

   --  The number of columns.
   --  Prints an error and does not allow setting the columns during mouse selection.
   procedure Set_Columns (Self : Godot.Tree.Tree; Amount : Integer);

   --  The number of columns.
   --  Prints an error and does not allow setting the columns during mouse selection.
   function Get_Columns (Self : Godot.Tree.Tree) return Integer;

   --  Returns the currently edited item. Can be used with item_edited to get the item that was modified.
   --
   --    func _ready():
   --        $Tree.item_edited.connect(on_Tree_item_edited)
   --
   --    func on_Tree_item_edited():
   --        print($Tree.get_edited()) # This item just got edited (e.g. checked).
   function Get_Edited (Self : Godot.Tree.Tree) return Godot.TreeItem.TreeItem'Class;

   --  Returns the column for the currently edited item.
   function Get_Edited_Column (Self : Godot.Tree.Tree) return Integer;

   --  Edits the selected tree item as if it was clicked.
   --  Either the item must be set editable with TreeItem.Set_Editable or Force_Edit must be true.
   --  Returns true if the item could be edited. Fails if no item is selected.
   function Edit_Selected (Self : Godot.Tree.Tree; Force_Edit : Boolean := False) return Boolean;

   --  Returns the rectangle for custom popups. Helper to create custom cell controls that display a popup. See
   --  TreeItem.Set_Cell_Mode.
   function Get_Custom_Popup_Rect (Self : Godot.Tree.Tree) return Godot.Rect2;

   --  Returns the rectangle area for the specified TreeItem. If Column is specified, only get the position and
   --  size of that column, otherwise get the rectangle containing all columns. If a button index is specified,
   --  the rectangle of that button will be returned.
   function Get_Item_Area_Rect
     (Self         : Godot.Tree.Tree;
      Item         : Godot.TreeItem.TreeItem'Class;
      Column       : Integer := -1;
      Button_Index : Integer := -1) return Godot.Rect2;

   --  Returns the tree item at the specified position (relative to the tree origin position).
   function Get_Item_At_Position
     (Self     : Godot.Tree.Tree;
      Position : Godot.Vector2) return Godot.TreeItem.TreeItem'Class;

   --  Returns the column index at Position, or -1 if no item is there.
   function Get_Column_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   --  Returns the drop section at Position, as permitted by enabled DropModeFlags.
   --  - -1 if the position is above the item. Typically used to insert as the item's previous sibling.
   --  - 0 if the position is on the item. Typically used to insert as the item's last child.
   --  - 1 if the position is below the item, when the item has no children. Typically used to insert as the
   --  item's next sibling. If the item does have children, this section is still reachable by hovering to the
   --  left of the item's collapse arrow, and below.
   --  - 2 if the position is below the item, when the item has children. Typically used to insert as the item's
   --  first child.
   --  - -100 if the position is not over any item, or no DropModeFlags are set.
   --  See DropModeFlags for a description of each drop region. To get the item which the returned drop section
   --  refers to, use Get_Item_At_Position.
   function Get_Drop_Section_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   --  Returns the button ID at Position, or -1 if no button is there.
   function Get_Button_Id_At_Position (Self : Godot.Tree.Tree; Position : Godot.Vector2) return Integer;

   --  Makes the currently focused cell visible.
   --  This will scroll the tree if necessary. In SELECT_ROW mode, this will not do horizontal scrolling, as all
   --  the cells in the selected row is focused logically.
   --  Note: Despite the name of this method, the focus cursor itself is only visible in SELECT_MULTI mode.
   procedure Ensure_Cursor_Is_Visible (Self : Godot.Tree.Tree);

   --  If true, column titles are visible.
   procedure Set_Column_Titles_Visible (Self : Godot.Tree.Tree; Visible : Boolean);

   --  If true, column titles are visible.
   function Are_Column_Titles_Visible (Self : Godot.Tree.Tree) return Boolean;

   --  Sets the title of a column.
   procedure Set_Column_Title
     (Self   : Godot.Tree.Tree;
      Column : Integer;
      Title  : Godot.GString);

   --  Returns the column's title.
   function Get_Column_Title (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   --  Sets the column title's tooltip text.
   procedure Set_Column_Title_Tooltip_Text
     (Self         : Godot.Tree.Tree;
      Column       : Integer;
      Tooltip_Text : Godot.GString);

   --  Returns the column title's tooltip text.
   function Get_Column_Title_Tooltip_Text (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   --  Sets the column title alignment. Note that @GlobalScope.HORIZONTAL_ALIGNMENT_FILL is not supported for
   --  column titles.
   procedure Set_Column_Title_Alignment
     (Self            : Godot.Tree.Tree;
      Column          : Integer;
      Title_Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Returns the column title alignment.
   function Get_Column_Title_Alignment
     (Self   : Godot.Tree.Tree;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment;

   --  Sets column title base writing direction.
   procedure Set_Column_Title_Direction
     (Self      : Godot.Tree.Tree;
      Column    : Integer;
      Direction : Godot.Control.TextDirection);

   --  Returns column title base writing direction.
   function Get_Column_Title_Direction (Self : Godot.Tree.Tree; Column : Integer) return Godot.Control.TextDirection;

   --  Sets the language code of the given Column's title to Language. This is used for line-breaking and text
   --  shaping algorithms. If Language is empty, the current locale is used.
   procedure Set_Column_Title_Language
     (Self     : Godot.Tree.Tree;
      Column   : Integer;
      Language : Godot.GString);

   --  Returns column title language code.
   function Get_Column_Title_Language (Self : Godot.Tree.Tree; Column : Integer) return Godot.GString;

   --  Returns the current scrolling position.
   function Get_Scroll (Self : Godot.Tree.Tree) return Godot.Vector2;

   --  Causes the Tree to jump to the specified TreeItem.
   procedure Scroll_To_Item
     (Self           : Godot.Tree.Tree;
      Item           : Godot.TreeItem.TreeItem'Class;
      Center_On_Item : Boolean := False);

   --  If true, enables horizontal scrolling.
   procedure Set_H_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean);

   --  If true, enables horizontal scrolling.
   function Is_H_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  If true, enables vertical scrolling.
   procedure Set_V_Scroll_Enabled (Self : Godot.Tree.Tree; H_Scroll : Boolean);

   --  If true, enables vertical scrolling.
   function Is_V_Scroll_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   procedure Set_Scroll_Hint_Mode (Self : Godot.Tree.Tree; Scroll_Hint_Mode : Godot.Tree.ScrollHintMode);

   --  The way which scroll hints (indicators that show that the content can still be scrolled in a certain
   --  direction) will be shown.
   function Get_Scroll_Hint_Mode (Self : Godot.Tree.Tree) return Godot.Tree.ScrollHintMode;

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   procedure Set_Tile_Scroll_Hint (Self : Godot.Tree.Tree; Tile_Scroll_Hint : Boolean);

   --  If true, the scroll hint texture will be tiled instead of stretched. See scroll_hint_mode.
   function Is_Scroll_Hint_Tiled (Self : Godot.Tree.Tree) return Boolean;

   --  If true, the folding arrow is hidden.
   procedure Set_Hide_Folding (Self : Godot.Tree.Tree; Hide : Boolean);

   --  If true, the folding arrow is hidden.
   function Is_Folding_Hidden (Self : Godot.Tree.Tree) return Boolean;

   --  If true, recursive folding is enabled for this Tree. Holding down Shift while clicking the fold arrow or
   --  using ui_right/ui_left shortcuts collapses or uncollapses the TreeItem and all its descendants.
   procedure Set_Enable_Recursive_Folding (Self : Godot.Tree.Tree; Enable : Boolean);

   --  If true, recursive folding is enabled for this Tree. Holding down Shift while clicking the fold arrow or
   --  using ui_right/ui_left shortcuts collapses or uncollapses the TreeItem and all its descendants.
   function Is_Recursive_Folding_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  If true, tree items will unfold when hovered over during a drag-and-drop. The delay for when this happens
   --  is dictated by dragging_unfold_wait_msec.
   procedure Set_Enable_Drag_Unfolding (Self : Godot.Tree.Tree; Enable : Boolean);

   --  If true, tree items will unfold when hovered over during a drag-and-drop. The delay for when this happens
   --  is dictated by dragging_unfold_wait_msec.
   function Is_Drag_Unfolding_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  The drop mode as an OR combination of flags. See DropModeFlags constants. Once dropping is done, reverts
   --  to DROP_MODE_DISABLED. Setting this during Control.Can_Drop_Data is recommended.
   --  This controls the drop sections, i.e. the decision and drawing of possible drop locations based on the
   --  mouse position.
   procedure Set_Drop_Mode_Flags (Self : Godot.Tree.Tree; Flags : Integer);

   --  The drop mode as an OR combination of flags. See DropModeFlags constants. Once dropping is done, reverts
   --  to DROP_MODE_DISABLED. Setting this during Control.Can_Drop_Data is recommended.
   --  This controls the drop sections, i.e. the decision and drawing of possible drop locations based on the
   --  mouse position.
   function Get_Drop_Mode_Flags (Self : Godot.Tree.Tree) return Integer;

   --  If true, a right mouse button click can select items.
   procedure Set_Allow_Rmb_Select (Self : Godot.Tree.Tree; Allow : Boolean);

   --  If true, a right mouse button click can select items.
   function Get_Allow_Rmb_Select (Self : Godot.Tree.Tree) return Boolean;

   --  If true, the currently selected cell may be selected again.
   procedure Set_Allow_Reselect (Self : Godot.Tree.Tree; Allow : Boolean);

   --  If true, the currently selected cell may be selected again.
   function Get_Allow_Reselect (Self : Godot.Tree.Tree) return Boolean;

   --  If true, allows navigating the Tree with letter keys through incremental search.
   procedure Set_Allow_Search (Self : Godot.Tree.Tree; Allow : Boolean);

   --  If true, allows navigating the Tree with letter keys through incremental search.
   function Get_Allow_Search (Self : Godot.Tree.Tree) return Boolean;

   --  If true, tree items with no tooltip assigned display their text as their tooltip. See also
   --  TreeItem.Get_Tooltip_Text and TreeItem.Get_Button_Tooltip_Text.
   procedure Set_Auto_Tooltip (Self : Godot.Tree.Tree; Enable : Boolean);

   --  If true, tree items with no tooltip assigned display their text as their tooltip. See also
   --  TreeItem.Get_Tooltip_Text and TreeItem.Get_Button_Tooltip_Text.
   function Is_Auto_Tooltip_Enabled (Self : Godot.Tree.Tree) return Boolean;

   --  Make Extended, an Ada type derived from Tree, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Tree.Tree with private;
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
        (Extended, Name, "Tree", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Tree;
