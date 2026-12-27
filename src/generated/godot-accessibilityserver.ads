--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;

package Godot.AccessibilityServer is

   --  A server interface for screen reader support.
   --
   --  AccessibilityServer handles screen reader support.
   --  Note: AccessibilityServer is implemented on Android, Linux, macOS, and Windows.
   type AccessibilityServer is new Godot.Object.Object with null record;

   type AccessibilityRole is
      --  Unknown or custom role.
     (ROLE_UNKNOWN,
      --  Default dialog button element.
      ROLE_DEFAULT_BUTTON,
      --  Audio player element.
      ROLE_AUDIO,
      --  Video player element.
      ROLE_VIDEO,
      --  Non-editable text label.
      ROLE_STATIC_TEXT,
      --  Container element. Elements with this role are used for internal structure and ignored by screen
      --  readers.
      ROLE_CONTAINER,
      --  Panel container element.
      ROLE_PANEL,
      --  Button element.
      ROLE_BUTTON,
      --  Link element.
      ROLE_LINK,
      --  Check box element.
      ROLE_CHECK_BOX,
      --  Radio button element.
      ROLE_RADIO_BUTTON,
      --  Check button element.
      ROLE_CHECK_BUTTON,
      --  Scroll bar element.
      ROLE_SCROLL_BAR,
      --  Scroll container element.
      ROLE_SCROLL_VIEW,
      --  Container splitter handle element.
      ROLE_SPLITTER,
      --  Slider element.
      ROLE_SLIDER,
      --  Spin box element.
      ROLE_SPIN_BUTTON,
      --  Progress indicator element.
      ROLE_PROGRESS_INDICATOR,
      --  Editable text field element.
      ROLE_TEXT_FIELD,
      --  Multiline editable text field element.
      ROLE_MULTILINE_TEXT_FIELD,
      --  Color picker element.
      ROLE_COLOR_PICKER,
      --  Table element.
      ROLE_TABLE,
      --  Table/tree cell element.
      ROLE_CELL,
      --  Table/tree row element.
      ROLE_ROW,
      --  Table/tree row group element.
      ROLE_ROW_GROUP,
      --  Table/tree row header element.
      ROLE_ROW_HEADER,
      --  Table/tree column header element.
      ROLE_COLUMN_HEADER,
      --  Tree view element.
      ROLE_TREE,
      --  Tree view item element.
      ROLE_TREE_ITEM,
      --  List element.
      ROLE_LIST,
      --  List item element.
      ROLE_LIST_ITEM,
      --  List view element.
      ROLE_LIST_BOX,
      --  List view item element.
      ROLE_LIST_BOX_OPTION,
      --  Tab bar element.
      ROLE_TAB_BAR,
      --  Tab bar item element.
      ROLE_TAB,
      --  Tab panel element.
      ROLE_TAB_PANEL,
      --  Menu bar element.
      ROLE_MENU_BAR,
      --  Popup menu element.
      ROLE_MENU,
      --  Popup menu item element.
      ROLE_MENU_ITEM,
      --  Popup menu check button item element.
      ROLE_MENU_ITEM_CHECK_BOX,
      --  Popup menu radio button item element.
      ROLE_MENU_ITEM_RADIO,
      --  Image element.
      ROLE_IMAGE,
      --  Window element.
      ROLE_WINDOW,
      --  Embedded window title bar element.
      ROLE_TITLE_BAR,
      --  Dialog window element.
      ROLE_DIALOG,
      --  Tooltip element.
      ROLE_TOOLTIP,
      --  Region/landmark element. Screen readers can navigate between regions using landmark navigation.
      ROLE_REGION,
      --  Unifor text run.
      --  Note: This role is used for internal text elements, and should not be assigned to nodes.
      ROLE_TEXT_RUN);
   for AccessibilityRole use
     (ROLE_UNKNOWN => 0,
      ROLE_DEFAULT_BUTTON => 1,
      ROLE_AUDIO => 2,
      ROLE_VIDEO => 3,
      ROLE_STATIC_TEXT => 4,
      ROLE_CONTAINER => 5,
      ROLE_PANEL => 6,
      ROLE_BUTTON => 7,
      ROLE_LINK => 8,
      ROLE_CHECK_BOX => 9,
      ROLE_RADIO_BUTTON => 10,
      ROLE_CHECK_BUTTON => 11,
      ROLE_SCROLL_BAR => 12,
      ROLE_SCROLL_VIEW => 13,
      ROLE_SPLITTER => 14,
      ROLE_SLIDER => 15,
      ROLE_SPIN_BUTTON => 16,
      ROLE_PROGRESS_INDICATOR => 17,
      ROLE_TEXT_FIELD => 18,
      ROLE_MULTILINE_TEXT_FIELD => 19,
      ROLE_COLOR_PICKER => 20,
      ROLE_TABLE => 21,
      ROLE_CELL => 22,
      ROLE_ROW => 23,
      ROLE_ROW_GROUP => 24,
      ROLE_ROW_HEADER => 25,
      ROLE_COLUMN_HEADER => 26,
      ROLE_TREE => 27,
      ROLE_TREE_ITEM => 28,
      ROLE_LIST => 29,
      ROLE_LIST_ITEM => 30,
      ROLE_LIST_BOX => 31,
      ROLE_LIST_BOX_OPTION => 32,
      ROLE_TAB_BAR => 33,
      ROLE_TAB => 34,
      ROLE_TAB_PANEL => 35,
      ROLE_MENU_BAR => 36,
      ROLE_MENU => 37,
      ROLE_MENU_ITEM => 38,
      ROLE_MENU_ITEM_CHECK_BOX => 39,
      ROLE_MENU_ITEM_RADIO => 40,
      ROLE_IMAGE => 41,
      ROLE_WINDOW => 42,
      ROLE_TITLE_BAR => 43,
      ROLE_DIALOG => 44,
      ROLE_TOOLTIP => 45,
      ROLE_REGION => 46,
      ROLE_TEXT_RUN => 47);
   for AccessibilityRole'Size use 64;

   type AccessibilityPopupType is
      --  Popup menu.
     (POPUP_MENU,
      --  Popup list.
      POPUP_LIST,
      --  Popup tree view.
      POPUP_TREE,
      --  Popup dialog.
      POPUP_DIALOG);
   for AccessibilityPopupType use
     (POPUP_MENU => 0,
      POPUP_LIST => 1,
      POPUP_TREE => 2,
      POPUP_DIALOG => 3);
   for AccessibilityPopupType'Size use 64;

   type AccessibilityFlags is
      --  Element is hidden for accessibility tools.
     (FLAG_HIDDEN,
      --  Element supports multiple item selection.
      FLAG_MULTISELECTABLE,
      --  Element require user input.
      FLAG_REQUIRED,
      --  Element is a visited link.
      FLAG_VISITED,
      --  Element content is not ready (e.g. loading).
      FLAG_BUSY,
      --  Element is modal window.
      FLAG_MODAL,
      --  Element allows touches to be passed through when a screen reader is in touch exploration mode.
      FLAG_TOUCH_PASSTHROUGH,
      --  Element is text field with selectable but read-only text.
      FLAG_READONLY,
      --  Element is disabled.
      FLAG_DISABLED,
      --  Element clips children.
      FLAG_CLIPS_CHILDREN);
   for AccessibilityFlags use
     (FLAG_HIDDEN => 0,
      FLAG_MULTISELECTABLE => 1,
      FLAG_REQUIRED => 2,
      FLAG_VISITED => 3,
      FLAG_BUSY => 4,
      FLAG_MODAL => 5,
      FLAG_TOUCH_PASSTHROUGH => 6,
      FLAG_READONLY => 7,
      FLAG_DISABLED => 8,
      FLAG_CLIPS_CHILDREN => 9);
   for AccessibilityFlags'Size use 64;

   type AccessibilityAction is
      --  Single click action, callback argument is not set.
     (ACTION_CLICK,
      --  Focus action, callback argument is not set.
      ACTION_FOCUS,
      --  Blur action, callback argument is not set.
      ACTION_BLUR,
      --  Collapse action, callback argument is not set.
      ACTION_COLLAPSE,
      --  Expand action, callback argument is not set.
      ACTION_EXPAND,
      --  Decrement action, callback argument is not set.
      ACTION_DECREMENT,
      --  Increment action, callback argument is not set.
      ACTION_INCREMENT,
      --  Hide tooltip action, callback argument is not set.
      ACTION_HIDE_TOOLTIP,
      --  Show tooltip action, callback argument is not set.
      ACTION_SHOW_TOOLTIP,
      --  Set text selection action, callback argument is set to Dictionary with the following keys:
      --  - "start_element" accessibility element of the selection start.
      --  - "start_char" character offset relative to the accessibility element of the selection start.
      --  - "end_element" accessibility element of the selection end.
      --  - "end_char" character offset relative to the accessibility element of the selection end.
      ACTION_SET_TEXT_SELECTION,
      --  Replace text action, callback argument is set to String with the replacement text.
      ACTION_REPLACE_SELECTED_TEXT,
      --  Scroll backward action, callback argument is not set.
      ACTION_SCROLL_BACKWARD,
      --  Scroll down action, callback argument is set to AccessibilityScrollUnit.
      ACTION_SCROLL_DOWN,
      --  Scroll forward action, callback argument is not set.
      ACTION_SCROLL_FORWARD,
      --  Scroll left action, callback argument is set to AccessibilityScrollUnit.
      ACTION_SCROLL_LEFT,
      --  Scroll right action, callback argument is set to AccessibilityScrollUnit.
      ACTION_SCROLL_RIGHT,
      --  Scroll up action, callback argument is set to AccessibilityScrollUnit.
      ACTION_SCROLL_UP,
      --  Scroll into view action, callback argument is set to AccessibilityScrollHint.
      ACTION_SCROLL_INTO_VIEW,
      --  Scroll to point action, callback argument is set to Vector2 with the relative point coordinates.
      ACTION_SCROLL_TO_POINT,
      --  Set scroll offset action, callback argument is set to Vector2 with the scroll offset.
      ACTION_SET_SCROLL_OFFSET,
      --  Set value action, callback argument is set to String or number with the new value.
      ACTION_SET_VALUE,
      --  Show context menu action, callback argument is not set.
      ACTION_SHOW_CONTEXT_MENU,
      --  Custom action, callback argument is set to the integer action ID.
      ACTION_CUSTOM);
   for AccessibilityAction use
     (ACTION_CLICK => 0,
      ACTION_FOCUS => 1,
      ACTION_BLUR => 2,
      ACTION_COLLAPSE => 3,
      ACTION_EXPAND => 4,
      ACTION_DECREMENT => 5,
      ACTION_INCREMENT => 6,
      ACTION_HIDE_TOOLTIP => 7,
      ACTION_SHOW_TOOLTIP => 8,
      ACTION_SET_TEXT_SELECTION => 9,
      ACTION_REPLACE_SELECTED_TEXT => 10,
      ACTION_SCROLL_BACKWARD => 11,
      ACTION_SCROLL_DOWN => 12,
      ACTION_SCROLL_FORWARD => 13,
      ACTION_SCROLL_LEFT => 14,
      ACTION_SCROLL_RIGHT => 15,
      ACTION_SCROLL_UP => 16,
      ACTION_SCROLL_INTO_VIEW => 17,
      ACTION_SCROLL_TO_POINT => 18,
      ACTION_SET_SCROLL_OFFSET => 19,
      ACTION_SET_VALUE => 20,
      ACTION_SHOW_CONTEXT_MENU => 21,
      ACTION_CUSTOM => 22);
   for AccessibilityAction'Size use 64;

   type AccessibilityLiveMode is
      --  Indicates that updates to the live region should not be presented.
     (LIVE_OFF,
      --  Indicates that updates to the live region should be presented at the next opportunity (for example
      --  at the end of speaking the current sentence).
      LIVE_POLITE,
      --  Indicates that updates to the live region have the highest priority and should be presented
      --  immediately.
      LIVE_ASSERTIVE);
   for AccessibilityLiveMode use
     (LIVE_OFF => 0,
      LIVE_POLITE => 1,
      LIVE_ASSERTIVE => 2);
   for AccessibilityLiveMode'Size use 64;

   type AccessibilityScrollUnit is
      --  The amount by which to scroll. A single item of a list, line of text.
     (SCROLL_UNIT_ITEM,
      --  The amount by which to scroll. A single page.
      SCROLL_UNIT_PAGE);
   for AccessibilityScrollUnit use
     (SCROLL_UNIT_ITEM => 0,
      SCROLL_UNIT_PAGE => 1);
   for AccessibilityScrollUnit'Size use 64;

   type AccessibilityScrollHint is
      --  A preferred position for the node scrolled into view. Top-left edge of the scroll container.
     (SCROLL_HINT_TOP_LEFT,
      --  A preferred position for the node scrolled into view. Bottom-right edge of the scroll container.
      SCROLL_HINT_BOTTOM_RIGHT,
      --  A preferred position for the node scrolled into view. Top edge of the scroll container.
      SCROLL_HINT_TOP_EDGE,
      --  A preferred position for the node scrolled into view. Bottom edge of the scroll container.
      SCROLL_HINT_BOTTOM_EDGE,
      --  A preferred position for the node scrolled into view. Left edge of the scroll container.
      SCROLL_HINT_LEFT_EDGE,
      --  A preferred position for the node scrolled into view. Right edge of the scroll container.
      SCROLL_HINT_RIGHT_EDGE);
   for AccessibilityScrollHint use
     (SCROLL_HINT_TOP_LEFT => 0,
      SCROLL_HINT_BOTTOM_RIGHT => 1,
      SCROLL_HINT_TOP_EDGE => 2,
      SCROLL_HINT_BOTTOM_EDGE => 3,
      SCROLL_HINT_LEFT_EDGE => 4,
      SCROLL_HINT_RIGHT_EDGE => 5);
   for AccessibilityScrollHint'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return AccessibilityServer;

   --  Returns true if screen reader is support by this implementation.
   function Is_Supported (Self : Godot.AccessibilityServer.AccessibilityServer) return Boolean;

   --  Creates a new, empty accessibility element resource.
   --  Note: An accessibility element is created and freed automatically for each Node. In general, this function
   --  should not be called manually.
   function Create_Element
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Role      : Godot.AccessibilityServer.AccessibilityRole) return Godot.RID;

   --  Creates a new, empty accessibility sub-element resource. Sub-elements can be used to provide accessibility
   --  information for objects which are not Nodes, such as list items, table cells, or menu items. Sub-elements
   --  are freed automatically when the parent element is freed, or can be freed early using the Free_Element
   --  method.
   function Create_Sub_Element
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.AccessibilityServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;

   --  Creates a new, empty accessibility sub-element from the shaped text buffer. Sub-elements are freed
   --  automatically when the parent element is freed, or can be freed early using the Free_Element method.
   --  If Is_Last_Line is true, no trailing newline is appended to the text content. Set to true for the last
   --  line in multi-line text fields and for single-line text fields.
   function Create_Sub_Text_Edit_Elements
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;

   --  Returns true if Id is a valid accessibility element.
   function Has_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) return Boolean;

   --  Frees the accessibility element Id created by Create_Element, Create_Sub_Element, or
   --  Create_Sub_Text_Edit_Elements.
   procedure Free_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID);

   --  Sets the metadata of the accessibility element Id to Meta.
   procedure Element_Set_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Meta : Godot.Variant);

   --  Returns the metadata of the accessibility element Id.
   function Element_Get_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID) return Godot.Variant;

   --  Sets window outer (with decorations) and inner (without decorations) bounds for assistive apps.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Advanced users only! Window objects call this method automatically.
   procedure Set_Window_Rect
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);

   --  Sets the window focused state for assistive apps.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Advanced users only! Window objects call this method automatically.
   procedure Set_Window_Focused
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Focused   : Boolean);

   --  Sets currently focused element.
   procedure Update_Set_Focus (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID);

   --  Returns the main accessibility element of the OS native window.
   function Get_Window_Root
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer) return Godot.RID;

   --  Sets element accessibility role.
   procedure Update_Set_Role
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Role : Godot.AccessibilityServer.AccessibilityRole);

   --  Sets element accessibility name.
   procedure Update_Set_Name
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Sets element accessibility label for Braille display.
   procedure Update_Set_Braille_Label
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Sets element accessibility role description for Braille display.
   procedure Update_Set_Braille_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets element accessibility extra information added to the element name.
   procedure Update_Set_Extra_Info
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Sets element accessibility description.
   procedure Update_Set_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets element text value.
   procedure Update_Set_Value
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Value : Godot.GString);

   --  Sets tooltip text.
   procedure Update_Set_Tooltip
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString);

   --  Sets element bounding box, relative to the node position.
   procedure Update_Set_Bounds
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2);

   --  Sets element 2D transform.
   procedure Update_Set_Transform
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D);

   --  Adds a child accessibility element.
   --  Note: Node children and sub-elements are added to the child list automatically.
   procedure Update_Add_Child
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID);

   --  Adds an element that is controlled by this element.
   procedure Update_Add_Related_Controls
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that details this element.
   procedure Update_Add_Related_Details
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that describes this element.
   procedure Update_Add_Related_Described_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that this element flow into.
   procedure Update_Add_Related_Flow_To
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that labels this element.
   procedure Update_Add_Related_Labeled_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that is part of the same radio group.
   --  Note: This method should be called on each element of the group, using all other elements as Related_Id.
   procedure Update_Add_Related_Radio_Group
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that is an active descendant of this element.
   procedure Update_Set_Active_Descendant
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets next element on the line.
   procedure Update_Set_Next_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets previous element on the line.
   procedure Update_Set_Previous_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets the element to be a member of the group.
   procedure Update_Set_Member_Of
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID);

   --  Sets target element for the link.
   procedure Update_Set_In_Page_Link_Target
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets an element which contains an error message for this element.
   procedure Update_Set_Error_Message
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets the priority of the live region updates.
   procedure Update_Set_Live
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Live : Godot.AccessibilityServer.AccessibilityLiveMode);

   --  Adds a callback for the accessibility action (action which can be performed by using a special screen
   --  reader command or buttons on the Braille display), and marks this action as supported. The action callback
   --  receives one Variant argument, which value depends on action type.
   procedure Update_Add_Action
     (Self           : Godot.AccessibilityServer.AccessibilityServer;
      Id             : Godot.RID;
      Action         : Godot.AccessibilityServer.AccessibilityAction;
      Callable_Value : Godot.Callable);

   --  Adds support for a custom accessibility action. Action_Id is passed as an argument to the callback of
   --  ACTION_CUSTOM action.
   procedure Update_Add_Custom_Action
     (Self               : Godot.AccessibilityServer.AccessibilityServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);

   --  Sets number of rows in the table.
   procedure Update_Set_Table_Row_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer);

   --  Sets number of columns in the table.
   procedure Update_Set_Table_Column_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer);

   --  Sets position of the row in the table.
   procedure Update_Set_Table_Row_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets position of the column.
   procedure Update_Set_Table_Column_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets cell position in the table.
   procedure Update_Set_Table_Cell_Position
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);

   --  Sets cell row/column span.
   procedure Update_Set_Table_Cell_Span
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);

   --  Sets number of items in the list.
   procedure Update_Set_List_Item_Count
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Size : Integer);

   --  Sets the position of the element in the list.
   procedure Update_Set_List_Item_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets the hierarchical level of the element in the list.
   procedure Update_Set_List_Item_Level
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Level : Integer);

   --  Sets list/tree item selected status.
   procedure Update_Set_List_Item_Selected
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Selected : Boolean);

   --  Sets list/tree item expanded status.
   procedure Update_Set_List_Item_Expanded
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Expanded : Boolean);

   --  Sets popup type for popup buttons.
   procedure Update_Set_Popup_Type
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Popup : Godot.AccessibilityServer.AccessibilityPopupType);

   --  Sets element checked state.
   procedure Update_Set_Checked
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Checekd : Boolean);

   --  Sets numeric value.
   procedure Update_Set_Num_Value
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets numeric value range.
   procedure Update_Set_Num_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets numeric value step.
   procedure Update_Set_Num_Step
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Step : Long_Float);

   --  Sets numeric value jump.
   procedure Update_Set_Num_Jump
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Jump : Long_Float);

   --  Sets scroll bar x position.
   procedure Update_Set_Scroll_X
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets scroll bar x range.
   procedure Update_Set_Scroll_X_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets scroll bar y position.
   procedure Update_Set_Scroll_Y
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets scroll bar y range.
   procedure Update_Set_Scroll_Y_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets text underline/overline/strikethrough.
   procedure Update_Set_Text_Decorations
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean;
      Color_Value   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0));

   --  Sets element text alignment.
   procedure Update_Set_Text_Align
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment);

   --  Sets text selection to the text field. Text_Start_Id and Text_End_Id should be elements created by
   --  Create_Sub_Text_Edit_Elements. Character offsets are relative to the corresponding element.
   procedure Update_Set_Text_Selection
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);

   --  Sets element flag.
   procedure Update_Set_Flag
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Flag  : Godot.AccessibilityServer.AccessibilityFlags;
      Value : Boolean);

   --  Sets element class name.
   procedure Update_Set_Classname
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Classname : Godot.GString);

   --  Sets placeholder text.
   procedure Update_Set_Placeholder
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString);

   --  Sets element text language.
   procedure Update_Set_Language
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Language : Godot.GString);

   --  Sets text orientation.
   procedure Update_Set_Text_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   --  Sets the orientation of the list elements.
   procedure Update_Set_List_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   --  Sets the list of keyboard shortcuts used by element.
   procedure Update_Set_Shortcut
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString);

   --  Sets link URL.
   procedure Update_Set_Url
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Url  : Godot.GString);

   --  Sets element accessibility role description text.
   procedure Update_Set_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets human-readable description of the current checked state.
   procedure Update_Set_State_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets element color value.
   procedure Update_Set_Color_Value
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets element background color.
   procedure Update_Set_Background_Color
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets element foreground color.
   procedure Update_Set_Foreground_Color
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  The methods above, called on the Singleton.
   function Is_Supported return Boolean;
   function Create_Element (Window_Id : Integer; Role : Godot.AccessibilityServer.AccessibilityRole) return Godot.RID;
   function Create_Sub_Element
     (Parent_Rid : Godot.RID;
      Role       : Godot.AccessibilityServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;
   function Create_Sub_Text_Edit_Elements
     (Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;
   function Has_Element (Id : Godot.RID) return Boolean;
   procedure Free_Element (Id : Godot.RID);
   procedure Element_Set_Meta (Id : Godot.RID; Meta : Godot.Variant);
   function Element_Get_Meta (Id : Godot.RID) return Godot.Variant;
   procedure Set_Window_Rect
     (Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);
   procedure Set_Window_Focused (Window_Id : Integer; Focused : Boolean);
   procedure Update_Set_Focus (Id : Godot.RID);
   function Get_Window_Root (Window_Id : Integer) return Godot.RID;
   procedure Update_Set_Role (Id : Godot.RID; Role : Godot.AccessibilityServer.AccessibilityRole);
   procedure Update_Set_Name (Id : Godot.RID; Name : Godot.GString);
   procedure Update_Set_Braille_Label (Id : Godot.RID; Name : Godot.GString);
   procedure Update_Set_Braille_Role_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Update_Set_Extra_Info (Id : Godot.RID; Name : Godot.GString);
   procedure Update_Set_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Update_Set_Value (Id : Godot.RID; Value : Godot.GString);
   procedure Update_Set_Tooltip (Id : Godot.RID; Tooltip : Godot.GString);
   procedure Update_Set_Bounds (Id : Godot.RID; Rect : Godot.Rect2);
   procedure Update_Set_Transform (Id : Godot.RID; Transform : Godot.Transform2D);
   procedure Update_Add_Child (Id : Godot.RID; Child_Id : Godot.RID);
   procedure Update_Add_Related_Controls (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Add_Related_Details (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Add_Related_Described_By (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Add_Related_Flow_To (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Add_Related_Labeled_By (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Add_Related_Radio_Group (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Update_Set_Active_Descendant (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Update_Set_Next_On_Line (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Update_Set_Previous_On_Line (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Update_Set_Member_Of (Id : Godot.RID; Group_Id : Godot.RID);
   procedure Update_Set_In_Page_Link_Target (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Update_Set_Error_Message (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Update_Set_Live (Id : Godot.RID; Live : Godot.AccessibilityServer.AccessibilityLiveMode);
   procedure Update_Add_Action
     (Id             : Godot.RID;
      Action         : Godot.AccessibilityServer.AccessibilityAction;
      Callable_Value : Godot.Callable);
   procedure Update_Add_Custom_Action
     (Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);
   procedure Update_Set_Table_Row_Count (Id : Godot.RID; Count : Integer);
   procedure Update_Set_Table_Column_Count (Id : Godot.RID; Count : Integer);
   procedure Update_Set_Table_Row_Index (Id : Godot.RID; Index : Integer);
   procedure Update_Set_Table_Column_Index (Id : Godot.RID; Index : Integer);
   procedure Update_Set_Table_Cell_Position
     (Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);
   procedure Update_Set_Table_Cell_Span
     (Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);
   procedure Update_Set_List_Item_Count (Id : Godot.RID; Size : Integer);
   procedure Update_Set_List_Item_Index (Id : Godot.RID; Index : Integer);
   procedure Update_Set_List_Item_Level (Id : Godot.RID; Level : Integer);
   procedure Update_Set_List_Item_Selected (Id : Godot.RID; Selected : Boolean);
   procedure Update_Set_List_Item_Expanded (Id : Godot.RID; Expanded : Boolean);
   procedure Update_Set_Popup_Type (Id : Godot.RID; Popup : Godot.AccessibilityServer.AccessibilityPopupType);
   procedure Update_Set_Checked (Id : Godot.RID; Checekd : Boolean);
   procedure Update_Set_Num_Value (Id : Godot.RID; Position : Long_Float);
   procedure Update_Set_Num_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Update_Set_Num_Step (Id : Godot.RID; Step : Long_Float);
   procedure Update_Set_Num_Jump (Id : Godot.RID; Jump : Long_Float);
   procedure Update_Set_Scroll_X (Id : Godot.RID; Position : Long_Float);
   procedure Update_Set_Scroll_X_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Update_Set_Scroll_Y (Id : Godot.RID; Position : Long_Float);
   procedure Update_Set_Scroll_Y_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Update_Set_Text_Decorations
     (Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean;
      Color_Value   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0));
   procedure Update_Set_Text_Align (Id : Godot.RID; Align : Godot.Global_Scope.HorizontalAlignment);
   procedure Update_Set_Text_Selection
     (Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);
   procedure Update_Set_Flag
     (Id    : Godot.RID;
      Flag  : Godot.AccessibilityServer.AccessibilityFlags;
      Value : Boolean);
   procedure Update_Set_Classname (Id : Godot.RID; Classname : Godot.GString);
   procedure Update_Set_Placeholder (Id : Godot.RID; Placeholder : Godot.GString);
   procedure Update_Set_Language (Id : Godot.RID; Language : Godot.GString);
   procedure Update_Set_Text_Orientation (Id : Godot.RID; Vertical : Boolean);
   procedure Update_Set_List_Orientation (Id : Godot.RID; Vertical : Boolean);
   procedure Update_Set_Shortcut (Id : Godot.RID; Shortcut : Godot.GString);
   procedure Update_Set_Url (Id : Godot.RID; Url : Godot.GString);
   procedure Update_Set_Role_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Update_Set_State_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Update_Set_Color_Value (Id : Godot.RID; Color_Value : Godot.Color);
   procedure Update_Set_Background_Color (Id : Godot.RID; Color_Value : Godot.Color);
   procedure Update_Set_Foreground_Color (Id : Godot.RID; Color_Value : Godot.Color);

   --  Make Extended, an Ada type derived from AccessibilityServer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AccessibilityServer.AccessibilityServer with private;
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
        (Extended, Name, "AccessibilityServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AccessibilityServer;
