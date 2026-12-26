--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;

package Godot.AccessibilityServer is

   type AccessibilityServer is new Godot.Object.Object with null record;

   type AccessibilityRole is
     (ROLE_UNKNOWN,
      ROLE_DEFAULT_BUTTON,
      ROLE_AUDIO,
      ROLE_VIDEO,
      ROLE_STATIC_TEXT,
      ROLE_CONTAINER,
      ROLE_PANEL,
      ROLE_BUTTON,
      ROLE_LINK,
      ROLE_CHECK_BOX,
      ROLE_RADIO_BUTTON,
      ROLE_CHECK_BUTTON,
      ROLE_SCROLL_BAR,
      ROLE_SCROLL_VIEW,
      ROLE_SPLITTER,
      ROLE_SLIDER,
      ROLE_SPIN_BUTTON,
      ROLE_PROGRESS_INDICATOR,
      ROLE_TEXT_FIELD,
      ROLE_MULTILINE_TEXT_FIELD,
      ROLE_COLOR_PICKER,
      ROLE_TABLE,
      ROLE_CELL,
      ROLE_ROW,
      ROLE_ROW_GROUP,
      ROLE_ROW_HEADER,
      ROLE_COLUMN_HEADER,
      ROLE_TREE,
      ROLE_TREE_ITEM,
      ROLE_LIST,
      ROLE_LIST_ITEM,
      ROLE_LIST_BOX,
      ROLE_LIST_BOX_OPTION,
      ROLE_TAB_BAR,
      ROLE_TAB,
      ROLE_TAB_PANEL,
      ROLE_MENU_BAR,
      ROLE_MENU,
      ROLE_MENU_ITEM,
      ROLE_MENU_ITEM_CHECK_BOX,
      ROLE_MENU_ITEM_RADIO,
      ROLE_IMAGE,
      ROLE_WINDOW,
      ROLE_TITLE_BAR,
      ROLE_DIALOG,
      ROLE_TOOLTIP,
      ROLE_REGION,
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
     (POPUP_MENU,
      POPUP_LIST,
      POPUP_TREE,
      POPUP_DIALOG);
   for AccessibilityPopupType use
     (POPUP_MENU => 0,
      POPUP_LIST => 1,
      POPUP_TREE => 2,
      POPUP_DIALOG => 3);
   for AccessibilityPopupType'Size use 64;

   type AccessibilityFlags is
     (FLAG_HIDDEN,
      FLAG_MULTISELECTABLE,
      FLAG_REQUIRED,
      FLAG_VISITED,
      FLAG_BUSY,
      FLAG_MODAL,
      FLAG_TOUCH_PASSTHROUGH,
      FLAG_READONLY,
      FLAG_DISABLED,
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
     (ACTION_CLICK,
      ACTION_FOCUS,
      ACTION_BLUR,
      ACTION_COLLAPSE,
      ACTION_EXPAND,
      ACTION_DECREMENT,
      ACTION_INCREMENT,
      ACTION_HIDE_TOOLTIP,
      ACTION_SHOW_TOOLTIP,
      ACTION_SET_TEXT_SELECTION,
      ACTION_REPLACE_SELECTED_TEXT,
      ACTION_SCROLL_BACKWARD,
      ACTION_SCROLL_DOWN,
      ACTION_SCROLL_FORWARD,
      ACTION_SCROLL_LEFT,
      ACTION_SCROLL_RIGHT,
      ACTION_SCROLL_UP,
      ACTION_SCROLL_INTO_VIEW,
      ACTION_SCROLL_TO_POINT,
      ACTION_SET_SCROLL_OFFSET,
      ACTION_SET_VALUE,
      ACTION_SHOW_CONTEXT_MENU,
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
     (LIVE_OFF,
      LIVE_POLITE,
      LIVE_ASSERTIVE);
   for AccessibilityLiveMode use
     (LIVE_OFF => 0,
      LIVE_POLITE => 1,
      LIVE_ASSERTIVE => 2);
   for AccessibilityLiveMode'Size use 64;

   type AccessibilityScrollUnit is
     (SCROLL_UNIT_ITEM,
      SCROLL_UNIT_PAGE);
   for AccessibilityScrollUnit use
     (SCROLL_UNIT_ITEM => 0,
      SCROLL_UNIT_PAGE => 1);
   for AccessibilityScrollUnit'Size use 64;

   type AccessibilityScrollHint is
     (SCROLL_HINT_TOP_LEFT,
      SCROLL_HINT_BOTTOM_RIGHT,
      SCROLL_HINT_TOP_EDGE,
      SCROLL_HINT_BOTTOM_EDGE,
      SCROLL_HINT_LEFT_EDGE,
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

   function Is_Supported (Self : Godot.AccessibilityServer.AccessibilityServer) return Boolean;

   function Create_Element
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Role      : Godot.AccessibilityServer.AccessibilityRole) return Godot.RID;

   function Create_Sub_Element
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.AccessibilityServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;

   function Create_Sub_Text_Edit_Elements
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;

   function Has_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID) return Boolean;

   procedure Free_Element (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID);

   procedure Element_Set_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Meta : Godot.Variant);

   function Element_Get_Meta
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID) return Godot.Variant;

   procedure Set_Window_Rect
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);

   procedure Set_Window_Focused
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer;
      Focused   : Boolean);

   procedure Update_Set_Focus (Self : Godot.AccessibilityServer.AccessibilityServer; Id : Godot.RID);

   function Get_Window_Root
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Window_Id : Integer) return Godot.RID;

   procedure Update_Set_Role
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Role : Godot.AccessibilityServer.AccessibilityRole);

   procedure Update_Set_Name
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   procedure Update_Set_Braille_Label
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   procedure Update_Set_Braille_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Update_Set_Extra_Info
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   procedure Update_Set_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Update_Set_Value
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Value : Godot.GString);

   procedure Update_Set_Tooltip
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString);

   procedure Update_Set_Bounds
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2);

   procedure Update_Set_Transform
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D);

   procedure Update_Add_Child
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID);

   procedure Update_Add_Related_Controls
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Add_Related_Details
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Add_Related_Described_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Add_Related_Flow_To
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Add_Related_Labeled_By
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Add_Related_Radio_Group
     (Self       : Godot.AccessibilityServer.AccessibilityServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Update_Set_Active_Descendant
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Update_Set_Next_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Update_Set_Previous_On_Line
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Update_Set_Member_Of
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID);

   procedure Update_Set_In_Page_Link_Target
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Update_Set_Error_Message
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Update_Set_Live
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Live : Godot.AccessibilityServer.AccessibilityLiveMode);

   procedure Update_Add_Action
     (Self           : Godot.AccessibilityServer.AccessibilityServer;
      Id             : Godot.RID;
      Action         : Godot.AccessibilityServer.AccessibilityAction;
      Callable_Value : Godot.Callable);

   procedure Update_Add_Custom_Action
     (Self               : Godot.AccessibilityServer.AccessibilityServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);

   procedure Update_Set_Table_Row_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer);

   procedure Update_Set_Table_Column_Count
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Count : Integer);

   procedure Update_Set_Table_Row_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Update_Set_Table_Column_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Update_Set_Table_Cell_Position
     (Self         : Godot.AccessibilityServer.AccessibilityServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);

   procedure Update_Set_Table_Cell_Span
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);

   procedure Update_Set_List_Item_Count
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Size : Integer);

   procedure Update_Set_List_Item_Index
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Update_Set_List_Item_Level
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Level : Integer);

   procedure Update_Set_List_Item_Selected
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Selected : Boolean);

   procedure Update_Set_List_Item_Expanded
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Expanded : Boolean);

   procedure Update_Set_Popup_Type
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Popup : Godot.AccessibilityServer.AccessibilityPopupType);

   procedure Update_Set_Checked
     (Self    : Godot.AccessibilityServer.AccessibilityServer;
      Id      : Godot.RID;
      Checekd : Boolean);

   procedure Update_Set_Num_Value
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Update_Set_Num_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Update_Set_Num_Step
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Step : Long_Float);

   procedure Update_Set_Num_Jump
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Jump : Long_Float);

   procedure Update_Set_Scroll_X
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Update_Set_Scroll_X_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Update_Set_Scroll_Y
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Update_Set_Scroll_Y_Range
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Update_Set_Text_Decorations
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean;
      Color_Value   : Godot.Color := Godot.Color'(0.0, 0.0, 0.0, 1.0));

   procedure Update_Set_Text_Align
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment);

   procedure Update_Set_Text_Selection
     (Self          : Godot.AccessibilityServer.AccessibilityServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);

   procedure Update_Set_Flag
     (Self  : Godot.AccessibilityServer.AccessibilityServer;
      Id    : Godot.RID;
      Flag  : Godot.AccessibilityServer.AccessibilityFlags;
      Value : Boolean);

   procedure Update_Set_Classname
     (Self      : Godot.AccessibilityServer.AccessibilityServer;
      Id        : Godot.RID;
      Classname : Godot.GString);

   procedure Update_Set_Placeholder
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString);

   procedure Update_Set_Language
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Language : Godot.GString);

   procedure Update_Set_Text_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   procedure Update_Set_List_Orientation
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   procedure Update_Set_Shortcut
     (Self     : Godot.AccessibilityServer.AccessibilityServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString);

   procedure Update_Set_Url
     (Self : Godot.AccessibilityServer.AccessibilityServer;
      Id   : Godot.RID;
      Url  : Godot.GString);

   procedure Update_Set_Role_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Update_Set_State_Description
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Update_Set_Color_Value
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   procedure Update_Set_Background_Color
     (Self        : Godot.AccessibilityServer.AccessibilityServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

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

end Godot.AccessibilityServer;
