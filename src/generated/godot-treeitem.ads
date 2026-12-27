--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.Control;
limited with Godot.Font;
limited with Godot.Node;
limited with Godot.StyleBox;
limited with Godot.TextServer;
limited with Godot.Texture2D;
limited with Godot.Tree;

package Godot.TreeItem is

   --  An internal control for a single item inside Tree.
   --
   --  A single item of a Tree control. It can contain other TreeItems as children, which allows it to create a
   --  hierarchy. It can also contain text and buttons. TreeItem is not a Node, it is internal to the Tree.
   --  To create a TreeItem, use Tree.Create_Item or TreeItem.Create_Child. To remove a TreeItem, use
   --  Object.Free.
   --  Note: The ID values used for buttons are 32-bit, unlike int which is always 64-bit. They go from
   --  -2147483648 to 2147483647.
   type TreeItem is new Godot.Object.Object with null record;

   type TreeCellMode is
      --  Cell shows a string label, optionally with an icon. When editable, the text can be edited using a
      --  LineEdit, or a TextEdit popup if Set_Edit_Multiline is used.
     (CELL_MODE_STRING,
      --  Cell shows a checkbox, optionally with text and an icon. The checkbox can be pressed, released, or
      --  indeterminate (via Set_Indeterminate). The checkbox can't be clicked unless the cell is editable.
      CELL_MODE_CHECK,
      --  Cell shows a numeric range. When editable, it can be edited using a range slider. Use Set_Range to
      --  set the value and Set_Range_Config to configure the range.
      --  This cell can also be used in a text dropdown mode when you assign a text with Set_Text. Separate
      --  options with a comma, e.g. "Option1,Option2,Option3".
      CELL_MODE_RANGE,
      --  Cell shows an icon. It can't be edited nor display text. The icon is always centered within the
      --  cell.
      CELL_MODE_ICON,
      --  Cell shows as a clickable button. It will display an arrow similar to OptionButton, but doesn't
      --  feature a dropdown (for that you can use CELL_MODE_RANGE). Clicking the button emits the
      --  Tree.item_edited signal. The button is flat by default, you can use Set_Custom_As_Button to display
      --  it with a StyleBox.
      --  This mode also supports custom drawing using Set_Custom_Draw_Callback.
      CELL_MODE_CUSTOM);
   for TreeCellMode use
     (CELL_MODE_STRING => 0,
      CELL_MODE_CHECK => 1,
      CELL_MODE_RANGE => 2,
      CELL_MODE_ICON => 3,
      CELL_MODE_CUSTOM => 4);
   for TreeCellMode'Size use 64;

   --  Sets the given column's cell mode to Mode. This determines how the cell is displayed and edited.
   procedure Set_Cell_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.TreeItem.TreeCellMode);

   --  Returns the column's cell mode.
   function Get_Cell_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TreeItem.TreeCellMode;

   --  Sets the given column's auto translate mode to Mode.
   --  All columns use Node.AUTO_TRANSLATE_MODE_INHERIT by default, which uses the same auto translate mode as
   --  the Tree itself.
   procedure Set_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Mode   : Godot.Node.AutoTranslateMode);

   --  Returns the column's auto translate mode.
   function Get_Auto_Translate_Mode
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Node.AutoTranslateMode;

   --  If Multiline is true, the given Column is multiline editable.
   --  Note: This option only affects the type of control (LineEdit or TextEdit) that appears when editing the
   --  column. You can set multiline values with Set_Text even if the column is not multiline editable.
   procedure Set_Edit_Multiline
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Multiline : Boolean);

   --  Returns true if the given Column is multiline editable.
   function Is_Edit_Multiline (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  If Checked is true, the given Column is checked. Clears column's indeterminate status.
   procedure Set_Checked
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Checked : Boolean);

   --  If Indeterminate is true, the given Column is marked indeterminate.
   --  Note: If set true from false, then column is cleared of checked status.
   procedure Set_Indeterminate
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Indeterminate : Boolean);

   --  Returns true if the given Column is checked.
   function Is_Checked (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Returns true if the given Column is indeterminate.
   function Is_Indeterminate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Propagates this item's checked status to its children and parents for the given Column. It is possible to
   --  process the items affected by this method call by connecting to Tree.check_propagated_to_item. The order
   --  that the items affected will be processed is as follows: the item invoking this method, children of that
   --  item, and finally parents of that item. If Emit_Signal is false, then Tree.check_propagated_to_item will
   --  not be emitted.
   procedure Propagate_Check
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Emit_Signal : Boolean := True);

   --  Sets the given column's text value.
   procedure Set_Text
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString);

   --  Returns the given column's text.
   function Get_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   --  Sets the given column's description for assistive apps.
   procedure Set_Description
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Description : Godot.GString);

   --  Returns the given column's description for assistive apps.
   function Get_Description (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   --  Sets item's text base writing direction.
   procedure Set_Text_Direction
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Direction : Godot.Control.TextDirection);

   --  Returns item's text base writing direction.
   function Get_Text_Direction (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Control.TextDirection;

   --  Sets the autowrap mode in the given Column. If set to something other than TextServer.AUTOWRAP_OFF, the
   --  text gets wrapped inside the cell's bounding rectangle.
   procedure Set_Autowrap_Mode
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Autowrap_Mode : Godot.TextServer.AutowrapMode);

   --  Returns the text autowrap mode in the given Column. By default it is TextServer.AUTOWRAP_OFF.
   function Get_Autowrap_Mode (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.TextServer.AutowrapMode;

   --  Sets the autowrap trim flags for the given Column. These flags control whether leading and trailing spaces
   --  are trimmed on wrapped lines. Set to 0 to disable all trimming.
   procedure Set_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Flags  : Godot.TextServer.LineBreakFlag);

   --  Returns the autowrap trim flags for the given Column. By default, both
   --  TextServer.BREAK_TRIM_START_EDGE_SPACES and TextServer.BREAK_TRIM_END_EDGE_SPACES are enabled.
   function Get_Autowrap_Trim_Flags
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.LineBreakFlag;

   --  Sets the clipping behavior when the text exceeds the item's bounding rectangle in the given Column.
   procedure Set_Text_Overrun_Behavior
     (Self             : Godot.TreeItem.TreeItem;
      Column           : Integer;
      Overrun_Behavior : Godot.TextServer.OverrunBehavior);

   --  Returns the clipping behavior when the text exceeds the item's bounding rectangle in the given Column. By
   --  default it is TextServer.OVERRUN_TRIM_ELLIPSIS.
   function Get_Text_Overrun_Behavior
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.OverrunBehavior;

   --  Set BiDi algorithm override for the structured text. Has effect for cells that display text.
   procedure Set_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Parser : Godot.TextServer.StructuredTextParser);

   --  Returns the BiDi algorithm override set for this cell.
   function Get_Structured_Text_Bidi_Override
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.TextServer.StructuredTextParser;

   --  Set additional options for BiDi override. Has effect for cells that display text.
   procedure Set_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Args   : Godot.GArray);

   --  Returns the additional BiDi options set for this cell.
   function Get_Structured_Text_Bidi_Override_Options
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.GArray;

   --  Sets the language code of the given Column's text to Language. This is used for line-breaking and text
   --  shaping algorithms. If Language is empty, the current locale is used.
   procedure Set_Language
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Language : Godot.GString);

   --  Returns item's text language code.
   function Get_Language (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   --  Sets a string to be shown after a column's value (for example, a unit abbreviation).
   procedure Set_Suffix
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Text   : Godot.GString);

   --  Gets the suffix string shown after the column value.
   function Get_Suffix (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   --  Sets the given cell's icon Texture2D. If the cell is in CELL_MODE_ICON mode, the icon is displayed in the
   --  center of the cell. Otherwise, the icon is displayed before the cell's text. CELL_MODE_RANGE does not
   --  display an icon.
   procedure Set_Icon
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the given column's icon Texture2D. Error if no icon is set.
   function Get_Icon (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the given cell's icon overlay Texture2D. The cell has to be in CELL_MODE_ICON mode, and icon has to
   --  be set. Overlay is drawn on top of icon, in the bottom left corner.
   procedure Set_Icon_Overlay
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Texture : Godot.Texture2D.Texture2D'Class);

   --  Returns the given column's icon overlay Texture2D.
   function Get_Icon_Overlay
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the given column's icon's texture region.
   procedure Set_Icon_Region
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Region : Godot.Rect2);

   --  Returns the icon Texture2D region as Rect2.
   function Get_Icon_Region (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Rect2;

   --  Sets the maximum allowed width of the icon in the given Column. This limit is applied on top of the
   --  default size of the icon and on top of Tree.icon_max_width. The height is adjusted according to the icon's
   --  ratio.
   procedure Set_Icon_Max_Width
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Width  : Integer);

   --  Returns the maximum allowed width of the icon in the given Column.
   function Get_Icon_Max_Width (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   --  Modulates the given column's icon with Modulate.
   procedure Set_Icon_Modulate
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Modulate : Godot.Color);

   --  Returns the Color modulating the column's icon.
   function Get_Icon_Modulate (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   --  Sets the value of a CELL_MODE_RANGE column.
   procedure Set_Range
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Value  : Long_Float);

   --  Returns the value of a CELL_MODE_RANGE column.
   function Get_Range (Self : Godot.TreeItem.TreeItem; Column : Integer) return Long_Float;

   --  Sets the range of accepted values for a column. The column must be in the CELL_MODE_RANGE mode.
   --  If Expr is true, the edit mode slider will use an exponential scale as with Range.exp_edit.
   procedure Set_Range_Config
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Min    : Long_Float;
      Max    : Long_Float;
      Step   : Long_Float;
      Expr   : Boolean := False);

   --  Returns a dictionary containing the range parameters for a given column. The keys are "min", "max",
   --  "step", and "expr".
   function Get_Range_Config (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Dictionary;

   --  Sets the metadata value for the given column, which can be retrieved later using Get_Metadata. This can be
   --  used, for example, to store a reference to the original data.
   procedure Set_Metadata
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Meta   : Godot.Variant);

   --  Returns the metadata value that was set for the given column using Set_Metadata.
   function Get_Metadata (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Variant;

   --  Sets the given column's custom draw callback to the Callback method on Object.
   --  The method named Callback should accept two arguments: the TreeItem that is drawn and its position and
   --  size as a Rect2.
   procedure Set_Custom_Draw
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Object_Value : Godot.Object.Object'Class;
      Callback     : Godot.StringName);

   --  Sets the given column's custom draw callback. Use an empty Callable ([code skip-lint]Callable()[/code]) to
   --  clear the custom callback. The cell has to be in CELL_MODE_CUSTOM to use this feature.
   --  The Callback should accept two arguments: the TreeItem that is drawn and its position and size as a Rect2.
   --  To draw custom content over the native style, please use Tree.Get_Custom_Drawing_Canvas_Item.
   procedure Set_Custom_Draw_Callback
     (Self     : Godot.TreeItem.TreeItem;
      Column   : Integer;
      Callback : Godot.Callable);

   --  Returns the custom callback of column Column.
   function Get_Custom_Draw_Callback (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Callable;

   --  Sets the given column's custom StyleBox used to draw the background.
   --  Note: If a custom background color is set, the StyleBox will be drawn in front of it.
   procedure Set_Custom_Stylebox
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Stylebox_Value : Godot.StyleBox.StyleBox'Class);

   --  Returns the given column's custom StyleBox used to draw the background.
   function Get_Custom_Stylebox
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.StyleBox.StyleBox'Class;

   --  If true, the TreeItem is collapsed.
   procedure Set_Collapsed (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   --  If true, the TreeItem is collapsed.
   function Is_Collapsed (Self : Godot.TreeItem.TreeItem) return Boolean;

   --  Collapses or uncollapses this TreeItem and all the descendants of this item.
   procedure Set_Collapsed_Recursive (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   --  Returns true if this TreeItem, or any of its descendants, is collapsed.
   --  If Only_Visible is true it ignores non-visible TreeItems.
   function Is_Any_Collapsed (Self : Godot.TreeItem.TreeItem; Only_Visible : Boolean := False) return Boolean;

   --  If true, the TreeItem is visible (default).
   --  Note that if a TreeItem is set to not be visible, none of its children will be visible either.
   procedure Set_Visible (Self : Godot.TreeItem.TreeItem; Enable : Boolean);

   --  If true, the TreeItem is visible (default).
   --  Note that if a TreeItem is set to not be visible, none of its children will be visible either.
   function Is_Visible (Self : Godot.TreeItem.TreeItem) return Boolean;

   --  Returns true if visible is true and all its ancestors are also visible.
   function Is_Visible_In_Tree (Self : Godot.TreeItem.TreeItem) return Boolean;

   --  Uncollapses all TreeItems necessary to reveal this TreeItem, i.e. all ancestor TreeItems.
   procedure Uncollapse_Tree (Self : Godot.TreeItem.TreeItem);

   --  The custom minimum height.
   procedure Set_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem; Height : Integer);

   --  The custom minimum height.
   function Get_Custom_Minimum_Height (Self : Godot.TreeItem.TreeItem) return Integer;

   --  If Selectable is true, the given Column is selectable.
   procedure Set_Selectable
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Selectable : Boolean);

   --  Returns true if the given Column is selectable.
   function Is_Selectable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Returns true if the given Column is selected.
   function Is_Selected (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Selects the given Column. If Set_As_Cursor is true, the Tree's cursor will be moved to this item (only
   --  matters if Tree.select_mode is set to Tree.SELECT_MULTI).
   procedure Select_Value
     (Self          : Godot.TreeItem.TreeItem;
      Column        : Integer;
      Set_As_Cursor : Boolean := True);

   --  Deselects the given column.
   procedure Deselect (Self : Godot.TreeItem.TreeItem; Column : Integer);

   --  If Enabled is true, the given Column is editable.
   procedure Set_Editable
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Enabled : Boolean);

   --  Returns true if the given Column is editable.
   function Is_Editable (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Sets the given column's custom color.
   procedure Set_Custom_Color
     (Self        : Godot.TreeItem.TreeItem;
      Column      : Integer;
      Color_Value : Godot.Color);

   --  Returns the custom color of column Column.
   function Get_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   --  Resets the color for the given column to default.
   procedure Clear_Custom_Color (Self : Godot.TreeItem.TreeItem; Column : Integer);

   --  Sets custom font used to draw text in the given Column.
   procedure Set_Custom_Font
     (Self       : Godot.TreeItem.TreeItem;
      Column     : Integer;
      Font_Value : Godot.Font.Font'Class);

   --  Returns custom font used to draw text in the column Column.
   function Get_Custom_Font (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Font.Font'Class;

   --  Sets custom font size used to draw text in the given Column.
   procedure Set_Custom_Font_Size
     (Self      : Godot.TreeItem.TreeItem;
      Column    : Integer;
      Font_Size : Integer);

   --  Returns custom font size used to draw text in the column Column.
   function Get_Custom_Font_Size (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   --  Sets the given column's custom background color and whether to just use it as an outline.
   --  Note: If a custom StyleBox is set, the background color will be drawn behind it.
   procedure Set_Custom_Bg_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Color_Value  : Godot.Color;
      Just_Outline : Boolean := False);

   --  Resets the background color for the given column to default.
   procedure Clear_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer);

   --  Returns the custom background color of column Column.
   function Get_Custom_Bg_Color (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.Color;

   --  Makes a cell with CELL_MODE_CUSTOM display as a non-flat button with a StyleBox.
   procedure Set_Custom_As_Button
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean);

   --  Returns true if the cell was made into a button with Set_Custom_As_Button.
   function Is_Custom_Set_As_Button (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  Removes all buttons from all columns of this item.
   procedure Clear_Buttons (Self : Godot.TreeItem.TreeItem);

   --  Adds a button with Texture2D Button to the end of the cell at column Column. The Id is used to identify
   --  the button in the according Tree.button_clicked signal and can be different from the buttons index. If not
   --  specified, the next available index is used, which may be retrieved by calling Get_Button_Count
   --  immediately before this method. Optionally, the button can be Disabled and have a Tooltip_Text.
   --  Description is used as the button description for assistive apps.
   procedure Add_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button       : Godot.Texture2D.Texture2D'Class;
      Id           : Integer := -1;
      Disabled     : Boolean := False;
      Tooltip_Text : Godot.GString := "";
      Description  : Godot.GString := "");

   --  Returns the number of buttons in column Column.
   function Get_Button_Count (Self : Godot.TreeItem.TreeItem; Column : Integer) return Integer;

   --  Returns the tooltip text for the button at index Button_Index in column Column.
   function Get_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.GString;

   --  Returns the ID for the button at index Button_Index in column Column.
   function Get_Button_Id
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Integer;

   --  Returns the button index if there is a button with ID Id in column Column, otherwise returns -1.
   function Get_Button_By_Id
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Integer;

   --  Returns the color of the button with ID Id in column Column. If the specified button does not exist,
   --  returns Color.BLACK.
   function Get_Button_Color
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Id     : Integer) return Godot.Color;

   --  Returns the Texture2D of the button at index Button_Index in column Column.
   function Get_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Sets the tooltip text for the button at index Button_Index in the given Column.
   procedure Set_Button_Tooltip_Text
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Tooltip      : Godot.GString);

   --  Sets the given column's button Texture2D at index Button_Index to Button.
   procedure Set_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Button       : Godot.Texture2D.Texture2D'Class);

   --  Removes the button at index Button_Index in column Column.
   procedure Erase_Button
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer);

   --  Sets the given column's button description at index Button_Index for assistive apps.
   procedure Set_Button_Description
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Description  : Godot.GString);

   --  If true, disables the button at index Button_Index in the given Column.
   procedure Set_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Disabled     : Boolean);

   --  Sets the given column's button color at index Button_Index to Color.
   procedure Set_Button_Color
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer;
      Color_Value  : Godot.Color);

   --  Returns true if the button at index Button_Index for the given Column is disabled.
   function Is_Button_Disabled
     (Self         : Godot.TreeItem.TreeItem;
      Column       : Integer;
      Button_Index : Integer) return Boolean;

   --  Sets the given column's tooltip text.
   procedure Set_Tooltip_Text
     (Self    : Godot.TreeItem.TreeItem;
      Column  : Integer;
      Tooltip : Godot.GString);

   --  Returns the given column's tooltip text.
   function Get_Tooltip_Text (Self : Godot.TreeItem.TreeItem; Column : Integer) return Godot.GString;

   --  Sets the given column's text alignment to Text_Alignment.
   procedure Set_Text_Alignment
     (Self           : Godot.TreeItem.TreeItem;
      Column         : Integer;
      Text_Alignment : Godot.Global_Scope.HorizontalAlignment);

   --  Returns the given column's text alignment.
   function Get_Text_Alignment
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer) return Godot.Global_Scope.HorizontalAlignment;

   --  If Enable is true, the given Column is expanded to the right.
   procedure Set_Expand_Right
     (Self   : Godot.TreeItem.TreeItem;
      Column : Integer;
      Enable : Boolean);

   --  Returns true if expand_right is set.
   function Get_Expand_Right (Self : Godot.TreeItem.TreeItem; Column : Integer) return Boolean;

   --  If true, folding is disabled for this TreeItem.
   procedure Set_Disable_Folding (Self : Godot.TreeItem.TreeItem; Disable : Boolean);

   --  If true, folding is disabled for this TreeItem.
   function Is_Folding_Disabled (Self : Godot.TreeItem.TreeItem) return Boolean;

   --  Sets TreeItem's ability to accept children.
   procedure Set_Accept_Children (Self : Godot.TreeItem.TreeItem; Allowed : Boolean);

   --  Returns true if this TreeItem is allowed to accept children.
   function Is_Accepting_Children (Self : Godot.TreeItem.TreeItem) return Boolean;

   --  Creates an item and adds it as a child.
   --  The new item will be inserted as position Index (the default value -1 means the last position), or it will
   --  be the last child if Index is higher than the child count.
   function Create_Child (Self : Godot.TreeItem.TreeItem; Index : Integer := -1) return Godot.TreeItem.TreeItem'Class;

   --  Adds a previously unparented TreeItem as a direct child of this one. The Child item must not be a part of
   --  any Tree or parented to any TreeItem. See also Remove_Child.
   procedure Add_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class);

   --  Removes the given child TreeItem and all its children from the Tree. Note that it doesn't free the item
   --  from memory, so it can be reused later (see Add_Child). To completely remove a TreeItem use Object.Free.
   --  Note: If you want to move a child from one Tree to another, then instead of removing and adding it
   --  manually you can use Move_Before or Move_After.
   procedure Remove_Child (Self : Godot.TreeItem.TreeItem; Child : Godot.TreeItem.TreeItem'Class);

   --  Returns the Tree that owns this TreeItem.
   function Get_Tree (Self : Godot.TreeItem.TreeItem) return Godot.Tree.Tree'Class;

   --  Returns the next sibling TreeItem in the tree or a null object if there is none.
   function Get_Next (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   --  Returns the previous sibling TreeItem in the tree or a null object if there is none.
   function Get_Prev (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   --  Returns the parent TreeItem or a null object if there is none.
   function Get_Parent (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   --  Returns the TreeItem's first child.
   function Get_First_Child (Self : Godot.TreeItem.TreeItem) return Godot.TreeItem.TreeItem'Class;

   --  Returns the next TreeItem in the tree (in the context of a depth-first search) or a null object if there
   --  is none.
   --  If Wrap is enabled, the method will wrap around to the first element in the tree when called on the last
   --  element, otherwise it returns null.
   function Get_Next_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   --  Returns the previous TreeItem in the tree (in the context of a depth-first search) or a null object if
   --  there is none.
   --  If Wrap is enabled, the method will wrap around to the last element in the tree when called on the first
   --  visible element, otherwise it returns null.
   function Get_Prev_In_Tree
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   --  Returns the next visible TreeItem in the tree (in the context of a depth-first search) or a null object if
   --  there is none.
   --  If Wrap is enabled, the method will wrap around to the first visible element in the tree when called on
   --  the last visible element, otherwise it returns null.
   function Get_Next_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   --  Returns the previous visible sibling TreeItem in the tree (in the context of a depth-first search) or a
   --  null object if there is none.
   --  If Wrap is enabled, the method will wrap around to the last visible element in the tree when called on the
   --  first visible element, otherwise it returns null.
   function Get_Prev_Visible
     (Self : Godot.TreeItem.TreeItem;
      Wrap : Boolean := False) return Godot.TreeItem.TreeItem'Class;

   --  Returns a child item by its Index (see Get_Child_Count). This method is often used for iterating all
   --  children of an item.
   --  Negative indices access the children from the last one.
   function Get_Child (Self : Godot.TreeItem.TreeItem; Index : Integer) return Godot.TreeItem.TreeItem'Class;

   --  Returns the number of child items.
   function Get_Child_Count (Self : Godot.TreeItem.TreeItem) return Integer;

   --  Returns an array of references to the item's children.
   --  Godot types: the result is Array[TreeItem].
   function Get_Children (Self : Godot.TreeItem.TreeItem) return Godot.GArray;

   --  Returns the node's order in the tree. For example, if called on the first child item the position is 0.
   function Get_Index (Self : Godot.TreeItem.TreeItem) return Integer;

   --  Moves this TreeItem right before the given Item.
   --  Note: You can't move to the root or move the root.
   procedure Move_Before (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class);

   --  Moves this TreeItem right after the given Item.
   --  Note: You can't move to the root or move the root.
   procedure Move_After (Self : Godot.TreeItem.TreeItem; Item : Godot.TreeItem.TreeItem'Class);

   --  Calls the Method on the actual TreeItem and its children recursively. Pass parameters as a comma separated
   --  list.
   procedure Call_Recursive
     (Self      : Godot.TreeItem.TreeItem;
      Method    : Godot.StringName;
      Arguments : Godot.Variant_Array := Godot.NO_VARIANTS);

   --  Make Extended, an Ada type derived from TreeItem, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TreeItem.TreeItem with private;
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
        (Extended, Name, "TreeItem", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.TreeItem;
