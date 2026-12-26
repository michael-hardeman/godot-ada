--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;
limited with Godot.Resource;
limited with Godot.Texture2D;

package Godot.DisplayServer is

   type DisplayServer is new Godot.Object.Object with null record;

   INVALID_SCREEN : constant := -1;
   SCREEN_WITH_MOUSE_FOCUS : constant := -4;
   SCREEN_WITH_KEYBOARD_FOCUS : constant := -3;
   SCREEN_PRIMARY : constant := -2;
   SCREEN_OF_MAIN_WINDOW : constant := -1;
   MAIN_WINDOW_ID : constant := 0;
   INVALID_WINDOW_ID : constant := -1;
   INVALID_INDICATOR_ID : constant := -1;
   INVALID_NOTIFICATION_ID : constant := -1;

   type Feature is
     (FEATURE_GLOBAL_MENU,
      FEATURE_SUBWINDOWS,
      FEATURE_TOUCHSCREEN,
      FEATURE_MOUSE,
      FEATURE_MOUSE_WARP,
      FEATURE_CLIPBOARD,
      FEATURE_VIRTUAL_KEYBOARD,
      FEATURE_CURSOR_SHAPE,
      FEATURE_CUSTOM_CURSOR_SHAPE,
      FEATURE_NATIVE_DIALOG,
      FEATURE_IME,
      FEATURE_WINDOW_TRANSPARENCY,
      FEATURE_HIDPI,
      FEATURE_ICON,
      FEATURE_NATIVE_ICON,
      FEATURE_ORIENTATION,
      FEATURE_SWAP_BUFFERS,
      FEATURE_CLIPBOARD_PRIMARY,
      FEATURE_TEXT_TO_SPEECH,
      FEATURE_EXTEND_TO_TITLE,
      FEATURE_SCREEN_CAPTURE,
      FEATURE_STATUS_INDICATOR,
      FEATURE_NATIVE_HELP,
      FEATURE_NATIVE_DIALOG_INPUT,
      FEATURE_NATIVE_DIALOG_FILE,
      FEATURE_NATIVE_DIALOG_FILE_EXTRA,
      FEATURE_WINDOW_DRAG,
      FEATURE_SCREEN_EXCLUDE_FROM_CAPTURE,
      FEATURE_WINDOW_EMBEDDING,
      FEATURE_NATIVE_DIALOG_FILE_MIME,
      FEATURE_EMOJI_AND_SYMBOL_PICKER,
      FEATURE_NATIVE_COLOR_PICKER,
      FEATURE_SELF_FITTING_WINDOWS,
      FEATURE_ACCESSIBILITY_SCREEN_READER,
      FEATURE_HDR_OUTPUT,
      FEATURE_PIP_MODE,
      FEATURE_EMBEDDED);
   for Feature use
     (FEATURE_GLOBAL_MENU => 0,
      FEATURE_SUBWINDOWS => 1,
      FEATURE_TOUCHSCREEN => 2,
      FEATURE_MOUSE => 3,
      FEATURE_MOUSE_WARP => 4,
      FEATURE_CLIPBOARD => 5,
      FEATURE_VIRTUAL_KEYBOARD => 6,
      FEATURE_CURSOR_SHAPE => 7,
      FEATURE_CUSTOM_CURSOR_SHAPE => 8,
      FEATURE_NATIVE_DIALOG => 9,
      FEATURE_IME => 10,
      FEATURE_WINDOW_TRANSPARENCY => 11,
      FEATURE_HIDPI => 12,
      FEATURE_ICON => 13,
      FEATURE_NATIVE_ICON => 14,
      FEATURE_ORIENTATION => 15,
      FEATURE_SWAP_BUFFERS => 16,
      FEATURE_CLIPBOARD_PRIMARY => 18,
      FEATURE_TEXT_TO_SPEECH => 19,
      FEATURE_EXTEND_TO_TITLE => 20,
      FEATURE_SCREEN_CAPTURE => 21,
      FEATURE_STATUS_INDICATOR => 22,
      FEATURE_NATIVE_HELP => 23,
      FEATURE_NATIVE_DIALOG_INPUT => 24,
      FEATURE_NATIVE_DIALOG_FILE => 25,
      FEATURE_NATIVE_DIALOG_FILE_EXTRA => 26,
      FEATURE_WINDOW_DRAG => 27,
      FEATURE_SCREEN_EXCLUDE_FROM_CAPTURE => 28,
      FEATURE_WINDOW_EMBEDDING => 29,
      FEATURE_NATIVE_DIALOG_FILE_MIME => 30,
      FEATURE_EMOJI_AND_SYMBOL_PICKER => 31,
      FEATURE_NATIVE_COLOR_PICKER => 32,
      FEATURE_SELF_FITTING_WINDOWS => 33,
      FEATURE_ACCESSIBILITY_SCREEN_READER => 34,
      FEATURE_HDR_OUTPUT => 35,
      FEATURE_PIP_MODE => 36,
      FEATURE_EMBEDDED => 37);
   for Feature'Size use 64;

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

   type MouseMode is
     (MOUSE_MODE_VISIBLE,
      MOUSE_MODE_HIDDEN,
      MOUSE_MODE_CAPTURED,
      MOUSE_MODE_CONFINED,
      MOUSE_MODE_CONFINED_HIDDEN,
      MOUSE_MODE_MAX);
   for MouseMode use
     (MOUSE_MODE_VISIBLE => 0,
      MOUSE_MODE_HIDDEN => 1,
      MOUSE_MODE_CAPTURED => 2,
      MOUSE_MODE_CONFINED => 3,
      MOUSE_MODE_CONFINED_HIDDEN => 4,
      MOUSE_MODE_MAX => 5);
   for MouseMode'Size use 64;

   type ScreenOrientation is
     (SCREEN_LANDSCAPE,
      SCREEN_PORTRAIT,
      SCREEN_REVERSE_LANDSCAPE,
      SCREEN_REVERSE_PORTRAIT,
      SCREEN_SENSOR_LANDSCAPE,
      SCREEN_SENSOR_PORTRAIT,
      SCREEN_SENSOR);
   for ScreenOrientation use
     (SCREEN_LANDSCAPE => 0,
      SCREEN_PORTRAIT => 1,
      SCREEN_REVERSE_LANDSCAPE => 2,
      SCREEN_REVERSE_PORTRAIT => 3,
      SCREEN_SENSOR_LANDSCAPE => 4,
      SCREEN_SENSOR_PORTRAIT => 5,
      SCREEN_SENSOR => 6);
   for ScreenOrientation'Size use 64;

   type SensorOrientation is
     (SENSOR_ORIENTATION_UNDEFINED,
      SENSOR_ORIENTATION_PORTRAIT,
      SENSOR_ORIENTATION_LANDSCAPE);
   for SensorOrientation use
     (SENSOR_ORIENTATION_UNDEFINED => 0,
      SENSOR_ORIENTATION_PORTRAIT => 1,
      SENSOR_ORIENTATION_LANDSCAPE => 2);
   for SensorOrientation'Size use 64;

   type VirtualKeyboardType is
     (KEYBOARD_TYPE_DEFAULT,
      KEYBOARD_TYPE_MULTILINE,
      KEYBOARD_TYPE_NUMBER,
      KEYBOARD_TYPE_NUMBER_DECIMAL,
      KEYBOARD_TYPE_PHONE,
      KEYBOARD_TYPE_EMAIL_ADDRESS,
      KEYBOARD_TYPE_PASSWORD,
      KEYBOARD_TYPE_URL);
   for VirtualKeyboardType use
     (KEYBOARD_TYPE_DEFAULT => 0,
      KEYBOARD_TYPE_MULTILINE => 1,
      KEYBOARD_TYPE_NUMBER => 2,
      KEYBOARD_TYPE_NUMBER_DECIMAL => 3,
      KEYBOARD_TYPE_PHONE => 4,
      KEYBOARD_TYPE_EMAIL_ADDRESS => 5,
      KEYBOARD_TYPE_PASSWORD => 6,
      KEYBOARD_TYPE_URL => 7);
   for VirtualKeyboardType'Size use 64;

   type CursorShape is
     (CURSOR_ARROW,
      CURSOR_IBEAM,
      CURSOR_POINTING_HAND,
      CURSOR_CROSS,
      CURSOR_WAIT,
      CURSOR_BUSY,
      CURSOR_DRAG,
      CURSOR_CAN_DROP,
      CURSOR_FORBIDDEN,
      CURSOR_VSIZE,
      CURSOR_HSIZE,
      CURSOR_BDIAGSIZE,
      CURSOR_FDIAGSIZE,
      CURSOR_MOVE,
      CURSOR_VSPLIT,
      CURSOR_HSPLIT,
      CURSOR_HELP,
      CURSOR_MAX);
   for CursorShape use
     (CURSOR_ARROW => 0,
      CURSOR_IBEAM => 1,
      CURSOR_POINTING_HAND => 2,
      CURSOR_CROSS => 3,
      CURSOR_WAIT => 4,
      CURSOR_BUSY => 5,
      CURSOR_DRAG => 6,
      CURSOR_CAN_DROP => 7,
      CURSOR_FORBIDDEN => 8,
      CURSOR_VSIZE => 9,
      CURSOR_HSIZE => 10,
      CURSOR_BDIAGSIZE => 11,
      CURSOR_FDIAGSIZE => 12,
      CURSOR_MOVE => 13,
      CURSOR_VSPLIT => 14,
      CURSOR_HSPLIT => 15,
      CURSOR_HELP => 16,
      CURSOR_MAX => 17);
   for CursorShape'Size use 64;

   type FileDialogMode is
     (FILE_DIALOG_MODE_OPEN_FILE,
      FILE_DIALOG_MODE_OPEN_FILES,
      FILE_DIALOG_MODE_OPEN_DIR,
      FILE_DIALOG_MODE_OPEN_ANY,
      FILE_DIALOG_MODE_SAVE_FILE);
   for FileDialogMode use
     (FILE_DIALOG_MODE_OPEN_FILE => 0,
      FILE_DIALOG_MODE_OPEN_FILES => 1,
      FILE_DIALOG_MODE_OPEN_DIR => 2,
      FILE_DIALOG_MODE_OPEN_ANY => 3,
      FILE_DIALOG_MODE_SAVE_FILE => 4);
   for FileDialogMode'Size use 64;

   type WindowMode is
     (WINDOW_MODE_WINDOWED,
      WINDOW_MODE_MINIMIZED,
      WINDOW_MODE_MAXIMIZED,
      WINDOW_MODE_FULLSCREEN,
      WINDOW_MODE_EXCLUSIVE_FULLSCREEN);
   for WindowMode use
     (WINDOW_MODE_WINDOWED => 0,
      WINDOW_MODE_MINIMIZED => 1,
      WINDOW_MODE_MAXIMIZED => 2,
      WINDOW_MODE_FULLSCREEN => 3,
      WINDOW_MODE_EXCLUSIVE_FULLSCREEN => 4);
   for WindowMode'Size use 64;

   type ProgressState is
     (PROGRESS_STATE_NOPROGRESS,
      PROGRESS_STATE_INDETERMINATE,
      PROGRESS_STATE_NORMAL,
      PROGRESS_STATE_ERROR,
      PROGRESS_STATE_PAUSED);
   for ProgressState use
     (PROGRESS_STATE_NOPROGRESS => 0,
      PROGRESS_STATE_INDETERMINATE => 1,
      PROGRESS_STATE_NORMAL => 2,
      PROGRESS_STATE_ERROR => 3,
      PROGRESS_STATE_PAUSED => 4);
   for ProgressState'Size use 64;

   type WindowFlags is
     (WINDOW_FLAG_RESIZE_DISABLED,
      WINDOW_FLAG_BORDERLESS,
      WINDOW_FLAG_ALWAYS_ON_TOP,
      WINDOW_FLAG_TRANSPARENT,
      WINDOW_FLAG_NO_FOCUS,
      WINDOW_FLAG_POPUP,
      WINDOW_FLAG_EXTEND_TO_TITLE,
      WINDOW_FLAG_MOUSE_PASSTHROUGH,
      WINDOW_FLAG_SHARP_CORNERS,
      WINDOW_FLAG_EXCLUDE_FROM_CAPTURE,
      WINDOW_FLAG_POPUP_WM_HINT,
      WINDOW_FLAG_MINIMIZE_DISABLED,
      WINDOW_FLAG_MAXIMIZE_DISABLED,
      WINDOW_FLAG_MAX);
   for WindowFlags use
     (WINDOW_FLAG_RESIZE_DISABLED => 0,
      WINDOW_FLAG_BORDERLESS => 1,
      WINDOW_FLAG_ALWAYS_ON_TOP => 2,
      WINDOW_FLAG_TRANSPARENT => 3,
      WINDOW_FLAG_NO_FOCUS => 4,
      WINDOW_FLAG_POPUP => 5,
      WINDOW_FLAG_EXTEND_TO_TITLE => 6,
      WINDOW_FLAG_MOUSE_PASSTHROUGH => 7,
      WINDOW_FLAG_SHARP_CORNERS => 8,
      WINDOW_FLAG_EXCLUDE_FROM_CAPTURE => 9,
      WINDOW_FLAG_POPUP_WM_HINT => 10,
      WINDOW_FLAG_MINIMIZE_DISABLED => 11,
      WINDOW_FLAG_MAXIMIZE_DISABLED => 12,
      WINDOW_FLAG_MAX => 13);
   for WindowFlags'Size use 64;

   type WindowEvent is
     (WINDOW_EVENT_MOUSE_ENTER,
      WINDOW_EVENT_MOUSE_EXIT,
      WINDOW_EVENT_FOCUS_IN,
      WINDOW_EVENT_FOCUS_OUT,
      WINDOW_EVENT_CLOSE_REQUEST,
      WINDOW_EVENT_GO_BACK_REQUEST,
      WINDOW_EVENT_DPI_CHANGE,
      WINDOW_EVENT_TITLEBAR_CHANGE,
      WINDOW_EVENT_FORCE_CLOSE,
      WINDOW_EVENT_OUTPUT_MAX_LINEAR_VALUE_CHANGED);
   for WindowEvent use
     (WINDOW_EVENT_MOUSE_ENTER => 0,
      WINDOW_EVENT_MOUSE_EXIT => 1,
      WINDOW_EVENT_FOCUS_IN => 2,
      WINDOW_EVENT_FOCUS_OUT => 3,
      WINDOW_EVENT_CLOSE_REQUEST => 4,
      WINDOW_EVENT_GO_BACK_REQUEST => 5,
      WINDOW_EVENT_DPI_CHANGE => 6,
      WINDOW_EVENT_TITLEBAR_CHANGE => 7,
      WINDOW_EVENT_FORCE_CLOSE => 8,
      WINDOW_EVENT_OUTPUT_MAX_LINEAR_VALUE_CHANGED => 9);
   for WindowEvent'Size use 64;

   type WindowResizeEdge is
     (WINDOW_EDGE_TOP_LEFT,
      WINDOW_EDGE_TOP,
      WINDOW_EDGE_TOP_RIGHT,
      WINDOW_EDGE_LEFT,
      WINDOW_EDGE_RIGHT,
      WINDOW_EDGE_BOTTOM_LEFT,
      WINDOW_EDGE_BOTTOM,
      WINDOW_EDGE_BOTTOM_RIGHT,
      WINDOW_EDGE_MAX);
   for WindowResizeEdge use
     (WINDOW_EDGE_TOP_LEFT => 0,
      WINDOW_EDGE_TOP => 1,
      WINDOW_EDGE_TOP_RIGHT => 2,
      WINDOW_EDGE_LEFT => 3,
      WINDOW_EDGE_RIGHT => 4,
      WINDOW_EDGE_BOTTOM_LEFT => 5,
      WINDOW_EDGE_BOTTOM => 6,
      WINDOW_EDGE_BOTTOM_RIGHT => 7,
      WINDOW_EDGE_MAX => 8);
   for WindowResizeEdge'Size use 64;

   type NotificationStatus is
     (NOTIFICATION_ACTIVATED,
      NOTIFICATION_DISMISSED,
      NOTIFICATION_FAILED);
   for NotificationStatus use
     (NOTIFICATION_ACTIVATED => 0,
      NOTIFICATION_DISMISSED => 1,
      NOTIFICATION_FAILED => 2);
   for NotificationStatus'Size use 64;

   type VSyncMode is
     (VSYNC_DISABLED,
      VSYNC_ENABLED,
      VSYNC_ADAPTIVE,
      VSYNC_MAILBOX);
   for VSyncMode use
     (VSYNC_DISABLED => 0,
      VSYNC_ENABLED => 1,
      VSYNC_ADAPTIVE => 2,
      VSYNC_MAILBOX => 3);
   for VSyncMode'Size use 64;

   type HandleType is
     (DISPLAY_HANDLE,
      WINDOW_HANDLE,
      WINDOW_VIEW,
      OPENGL_CONTEXT,
      EGL_DISPLAY,
      EGL_CONFIG,
      GLX_VISUALID,
      GLX_FBCONFIG);
   for HandleType use
     (DISPLAY_HANDLE => 0,
      WINDOW_HANDLE => 1,
      WINDOW_VIEW => 2,
      OPENGL_CONTEXT => 3,
      EGL_DISPLAY => 4,
      EGL_CONFIG => 5,
      GLX_VISUALID => 6,
      GLX_FBCONFIG => 7);
   for HandleType'Size use 64;

   type TTSUtteranceEvent is
     (TTS_UTTERANCE_STARTED,
      TTS_UTTERANCE_ENDED,
      TTS_UTTERANCE_CANCELED,
      TTS_UTTERANCE_BOUNDARY);
   for TTSUtteranceEvent use
     (TTS_UTTERANCE_STARTED => 0,
      TTS_UTTERANCE_ENDED => 1,
      TTS_UTTERANCE_CANCELED => 2,
      TTS_UTTERANCE_BOUNDARY => 3);
   for TTSUtteranceEvent'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return DisplayServer;

   function Has_Feature
     (Self          : Godot.DisplayServer.DisplayServer;
      Feature_Value : Godot.DisplayServer.Feature) return Boolean;

   function Get_Name (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   procedure Help_Set_Search_Callbacks
     (Self            : Godot.DisplayServer.DisplayServer;
      Search_Callback : Godot.Callable;
      Action_Callback : Godot.Callable);

   procedure Global_Menu_Set_Popup_Callbacks
     (Self           : Godot.DisplayServer.DisplayServer;
      Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable);

   function Global_Menu_Add_Submenu_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Label     : Godot.GString;
      Submenu   : Godot.GString;
      Index     : Integer := -1) return Integer;

   function Global_Menu_Add_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Icon_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Icon_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Radio_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Icon_Radio_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   function Global_Menu_Add_Multistate_Item
     (Self          : Godot.DisplayServer.DisplayServer;
      Menu_Root     : Godot.GString;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer;

   function Global_Menu_Add_Separator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Index     : Integer := -1) return Integer;

   function Global_Menu_Get_Item_Index_From_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Text      : Godot.GString) return Integer;

   function Global_Menu_Get_Item_Index_From_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Tag       : Godot.Variant) return Integer;

   function Global_Menu_Is_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   function Global_Menu_Is_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   function Global_Menu_Is_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   function Global_Menu_Get_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable;

   function Global_Menu_Get_Item_Key_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable;

   function Global_Menu_Get_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Variant;

   function Global_Menu_Get_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   function Global_Menu_Get_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   function Global_Menu_Get_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Global_Scope.Key;

   function Global_Menu_Is_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   function Global_Menu_Is_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   function Global_Menu_Get_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   function Global_Menu_Get_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   function Global_Menu_Get_Item_Max_States
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   function Global_Menu_Get_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class;

   function Global_Menu_Get_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   procedure Global_Menu_Set_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checked   : Boolean);

   procedure Global_Menu_Set_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);

   procedure Global_Menu_Set_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);

   procedure Global_Menu_Set_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);

   procedure Global_Menu_Set_Item_Hover_Callbacks
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);

   procedure Global_Menu_Set_Item_Key_Callback
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Idx          : Integer;
      Key_Callback : Godot.Callable);

   procedure Global_Menu_Set_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tag       : Godot.Variant);

   procedure Global_Menu_Set_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Text      : Godot.GString);

   procedure Global_Menu_Set_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Submenu   : Godot.GString);

   procedure Global_Menu_Set_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);

   procedure Global_Menu_Set_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Disabled  : Boolean);

   procedure Global_Menu_Set_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Hidden    : Boolean);

   procedure Global_Menu_Set_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tooltip   : Godot.GString);

   procedure Global_Menu_Set_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      State     : Integer);

   procedure Global_Menu_Set_Item_Max_States
     (Self       : Godot.DisplayServer.DisplayServer;
      Menu_Root  : Godot.GString;
      Idx        : Integer;
      Max_States : Integer);

   procedure Global_Menu_Set_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);

   procedure Global_Menu_Set_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Level     : Integer);

   function Global_Menu_Get_Item_Count
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString) return Integer;

   procedure Global_Menu_Remove_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer);

   procedure Global_Menu_Clear (Self : Godot.DisplayServer.DisplayServer; Menu_Root : Godot.GString);

   function Global_Menu_Get_System_Menu_Roots (Self : Godot.DisplayServer.DisplayServer) return Godot.Dictionary;

   function Tts_Is_Speaking (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Tts_Is_Paused (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Godot types: the result is Array[Dictionary].
   function Tts_Get_Voices (Self : Godot.DisplayServer.DisplayServer) return Godot.GArray;

   function Tts_Get_Voices_For_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Language : Godot.GString) return Godot.PackedStringArray;

   procedure Tts_Speak
     (Self         : Godot.DisplayServer.DisplayServer;
      Text         : Godot.GString;
      Voice        : Godot.GString;
      Volume       : Integer := 50;
      Pitch        : Float := 1.0;
      Rate         : Float := 1.0;
      Utterance_Id : Long_Long_Integer := 0;
      Interrupt    : Boolean := False);

   procedure Tts_Pause (Self : Godot.DisplayServer.DisplayServer);

   procedure Tts_Resume (Self : Godot.DisplayServer.DisplayServer);

   procedure Tts_Stop (Self : Godot.DisplayServer.DisplayServer);

   procedure Tts_Set_Utterance_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable);

   function Is_Dark_Mode_Supported (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Is_Dark_Mode (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Get_Accent_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color;

   function Get_Base_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color;

   procedure Set_System_Theme_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable);

   procedure Mouse_Set_Mode (Self : Godot.DisplayServer.DisplayServer; Mouse_Mode : Godot.DisplayServer.MouseMode);

   function Mouse_Get_Mode (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.MouseMode;

   procedure Warp_Mouse (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i);

   function Mouse_Get_Position (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i;

   function Mouse_Get_Button_State
     (Self : Godot.DisplayServer.DisplayServer) return Godot.Global_Scope.MouseButtonMask;

   procedure Clipboard_Set (Self : Godot.DisplayServer.DisplayServer; Clipboard : Godot.GString);

   function Clipboard_Get (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   function Clipboard_Get_Image (Self : Godot.DisplayServer.DisplayServer) return Godot.Image.Image'Class;

   function Clipboard_Has (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Clipboard_Has_Image (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   procedure Clipboard_Set_Primary (Self : Godot.DisplayServer.DisplayServer; Clipboard_Primary : Godot.GString);

   function Clipboard_Get_Primary (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Godot types: the result is Array[Rect2].
   function Get_Display_Cutouts
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.GArray;

   function Get_Display_Safe_Area
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i;

   function Get_Screen_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Get_Primary_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Get_Keyboard_Focus_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Get_Screen_From_Rect (Self : Godot.DisplayServer.DisplayServer; Rect : Godot.Rect2) return Integer;

   function Screen_Get_Position
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Vector2i;

   function Screen_Get_Size (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Godot.Vector2i;

   function Screen_Get_Usable_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i;

   function Screen_Get_Dpi (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Integer;

   function Screen_Get_Scale (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float;

   function Is_Touchscreen_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Screen_Get_Max_Scale (Self : Godot.DisplayServer.DisplayServer) return Float;

   function Screen_Get_Refresh_Rate (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float;

   function Screen_Get_Pixel (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) return Godot.Color;

   function Screen_Get_Image
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Image.Image'Class;

   function Screen_Get_Image_Rect
     (Self : Godot.DisplayServer.DisplayServer;
      Rect : Godot.Rect2i) return Godot.Image.Image'Class;

   procedure Screen_Set_Orientation
     (Self        : Godot.DisplayServer.DisplayServer;
      Orientation : Godot.DisplayServer.ScreenOrientation;
      Screen      : Integer := -1);

   function Screen_Get_Orientation
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation;

   procedure Screen_Set_Keep_On (Self : Godot.DisplayServer.DisplayServer; Enable : Boolean);

   function Screen_Is_Kept_On (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Get_Window_List (Self : Godot.DisplayServer.DisplayServer) return Godot.PackedInt32Array;

   function Get_Window_At_Screen_Position
     (Self     : Godot.DisplayServer.DisplayServer;
      Position : Godot.Vector2i) return Integer;

   function Window_Get_Native_Handle
     (Self        : Godot.DisplayServer.DisplayServer;
      Handle_Type : Godot.DisplayServer.HandleType;
      Window_Id   : Integer := 0) return Long_Long_Integer;

   function Window_Get_Active_Popup (Self : Godot.DisplayServer.DisplayServer) return Integer;

   procedure Window_Set_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer;
      Rect   : Godot.Rect2i);

   function Window_Get_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer) return Godot.Rect2i;

   procedure Window_Set_Title
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0);

   function Window_Get_Title_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0) return Godot.Vector2i;

   procedure Window_Set_Mouse_Passthrough
     (Self      : Godot.DisplayServer.DisplayServer;
      Region    : Godot.PackedVector2Array;
      Window_Id : Integer := 0);

   function Window_Get_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Integer;

   procedure Window_Set_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Screen    : Integer;
      Window_Id : Integer := 0);

   function Window_Get_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   function Window_Get_Position_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   procedure Window_Set_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0);

   function Window_Get_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   procedure Window_Set_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Size      : Godot.Vector2i;
      Window_Id : Integer := 0);

   procedure Window_Set_Rect_Changed_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   procedure Window_Set_Window_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   procedure Window_Set_Input_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   procedure Window_Set_Input_Text_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   procedure Window_Set_Drop_Files_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   function Window_Get_Attached_Instance_Id
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Interfaces.Unsigned_64;

   function Window_Get_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   procedure Window_Set_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Max_Size  : Godot.Vector2i;
      Window_Id : Integer := 0);

   function Window_Get_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   procedure Window_Set_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Min_Size  : Godot.Vector2i;
      Window_Id : Integer := 0);

   function Window_Get_Size_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   function Window_Get_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode;

   procedure Window_Set_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Mode      : Godot.DisplayServer.WindowMode;
      Window_Id : Integer := 0);

   procedure Window_Set_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Enabled   : Boolean;
      Window_Id : Integer := 0);

   function Window_Get_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Window_Id : Integer := 0) return Boolean;

   procedure Window_Set_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Icon      : Godot.Image.Image'Class;
      Window_Id : Integer := 0);

   procedure Window_Set_Window_Buttons_Offset
     (Self      : Godot.DisplayServer.DisplayServer;
      Offset    : Godot.Vector2i;
      Window_Id : Integer := 0);

   function Window_Get_Safe_Title_Margins
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector3i;

   procedure Window_Request_Attention (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   procedure Window_Set_Taskbar_Progress_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Value     : Float;
      Window_Id : Integer := 0);

   procedure Window_Set_Taskbar_Progress_State
     (Self      : Godot.DisplayServer.DisplayServer;
      State     : Godot.DisplayServer.ProgressState;
      Window_Id : Integer := 0);

   procedure Window_Move_To_Foreground (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   function Window_Is_Focused (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   function Window_Can_Draw (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   procedure Window_Set_Transient
     (Self             : Godot.DisplayServer.DisplayServer;
      Window_Id        : Integer;
      Parent_Window_Id : Integer);

   procedure Window_Set_Exclusive
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Exclusive : Boolean);

   procedure Window_Set_Ime_Active
     (Self      : Godot.DisplayServer.DisplayServer;
      Active    : Boolean;
      Window_Id : Integer := 0);

   procedure Window_Set_Ime_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0);

   procedure Window_Set_Ime_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Rect      : Godot.Rect2i;
      Window_Id : Integer := 0);

   procedure Window_Set_Vsync_Mode
     (Self       : Godot.DisplayServer.DisplayServer;
      Vsync_Mode : Godot.DisplayServer.VSyncMode;
      Window_Id  : Integer := 0);

   function Window_Get_Vsync_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode;

   function Window_Is_Hdr_Output_Supported
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   procedure Window_Request_Hdr_Output
     (Self      : Godot.DisplayServer.DisplayServer;
      Enable    : Boolean;
      Window_Id : Integer := 0);

   function Window_Is_Hdr_Output_Requested
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   function Window_Is_Hdr_Output_Enabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   procedure Window_Set_Hdr_Output_Reference_Luminance
     (Self                : Godot.DisplayServer.DisplayServer;
      Reference_Luminance : Float;
      Window_Id           : Integer := 0);

   function Window_Get_Hdr_Output_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   function Window_Get_Hdr_Output_Current_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   procedure Window_Set_Hdr_Output_Max_Luminance
     (Self          : Godot.DisplayServer.DisplayServer;
      Max_Luminance : Float;
      Window_Id     : Integer := 0);

   function Window_Get_Hdr_Output_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   function Window_Get_Hdr_Output_Current_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   function Window_Get_Output_Max_Linear_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   function Window_Is_Maximize_Allowed
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   function Window_Maximize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Window_Minimize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   procedure Window_Start_Drag (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   procedure Window_Start_Resize
     (Self      : Godot.DisplayServer.DisplayServer;
      Edge      : Godot.DisplayServer.WindowResizeEdge;
      Window_Id : Integer := 0);

   procedure Window_Set_Color (Self : Godot.DisplayServer.DisplayServer; Color_Value : Godot.Color);

   function Accessibility_Should_Increase_Contrast (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Accessibility_Should_Reduce_Animation (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Accessibility_Should_Reduce_Transparency (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Accessibility_Screen_Reader_Active (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Accessibility_Create_Element
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Role      : Godot.DisplayServer.AccessibilityRole) return Godot.RID;

   function Accessibility_Create_Sub_Element
     (Self       : Godot.DisplayServer.DisplayServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.DisplayServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;

   function Accessibility_Create_Sub_Text_Edit_Elements
     (Self         : Godot.DisplayServer.DisplayServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;

   function Accessibility_Has_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) return Boolean;

   procedure Accessibility_Free_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID);

   procedure Accessibility_Element_Set_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Meta : Godot.Variant);

   function Accessibility_Element_Get_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID) return Godot.Variant;

   procedure Accessibility_Set_Window_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);

   procedure Accessibility_Set_Window_Focused
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Focused   : Boolean);

   procedure Accessibility_Update_Set_Focus (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID);

   function Accessibility_Get_Window_Root
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer) return Godot.RID;

   procedure Accessibility_Update_Set_Role
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Role : Godot.DisplayServer.AccessibilityRole);

   procedure Accessibility_Update_Set_Name
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   procedure Accessibility_Update_Set_Extra_Info
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   procedure Accessibility_Update_Set_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Accessibility_Update_Set_Value
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Value : Godot.GString);

   procedure Accessibility_Update_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString);

   procedure Accessibility_Update_Set_Bounds
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2);

   procedure Accessibility_Update_Set_Transform
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D);

   procedure Accessibility_Update_Add_Child
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Controls
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Details
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Described_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Flow_To
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Labeled_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Add_Related_Radio_Group
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   procedure Accessibility_Update_Set_Active_Descendant
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Accessibility_Update_Set_Next_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Accessibility_Update_Set_Previous_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Accessibility_Update_Set_Member_Of
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID);

   procedure Accessibility_Update_Set_In_Page_Link_Target
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Accessibility_Update_Set_Error_Message
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   procedure Accessibility_Update_Set_Live
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Live : Godot.DisplayServer.AccessibilityLiveMode);

   procedure Accessibility_Update_Add_Action
     (Self           : Godot.DisplayServer.DisplayServer;
      Id             : Godot.RID;
      Action         : Godot.DisplayServer.AccessibilityAction;
      Callable_Value : Godot.Callable);

   procedure Accessibility_Update_Add_Custom_Action
     (Self               : Godot.DisplayServer.DisplayServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);

   procedure Accessibility_Update_Set_Table_Row_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer);

   procedure Accessibility_Update_Set_Table_Column_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer);

   procedure Accessibility_Update_Set_Table_Row_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Accessibility_Update_Set_Table_Column_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Accessibility_Update_Set_Table_Cell_Position
     (Self         : Godot.DisplayServer.DisplayServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);

   procedure Accessibility_Update_Set_Table_Cell_Span
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);

   procedure Accessibility_Update_Set_List_Item_Count
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Size : Integer);

   procedure Accessibility_Update_Set_List_Item_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   procedure Accessibility_Update_Set_List_Item_Level
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Level : Integer);

   procedure Accessibility_Update_Set_List_Item_Selected
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Selected : Boolean);

   procedure Accessibility_Update_Set_List_Item_Expanded
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Expanded : Boolean);

   procedure Accessibility_Update_Set_Popup_Type
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Popup : Godot.DisplayServer.AccessibilityPopupType);

   procedure Accessibility_Update_Set_Checked
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Checekd : Boolean);

   procedure Accessibility_Update_Set_Num_Value
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Accessibility_Update_Set_Num_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Accessibility_Update_Set_Num_Step
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Step : Long_Float);

   procedure Accessibility_Update_Set_Num_Jump
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Jump : Long_Float);

   procedure Accessibility_Update_Set_Scroll_X
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Accessibility_Update_Set_Scroll_X_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Accessibility_Update_Set_Scroll_Y
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   procedure Accessibility_Update_Set_Scroll_Y_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   procedure Accessibility_Update_Set_Text_Decorations
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean);

   procedure Accessibility_Update_Set_Text_Align
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment);

   procedure Accessibility_Update_Set_Text_Selection
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);

   procedure Accessibility_Update_Set_Flag
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Flag  : Godot.DisplayServer.AccessibilityFlags;
      Value : Boolean);

   procedure Accessibility_Update_Set_Classname
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Classname : Godot.GString);

   procedure Accessibility_Update_Set_Placeholder
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString);

   procedure Accessibility_Update_Set_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Language : Godot.GString);

   procedure Accessibility_Update_Set_Text_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   procedure Accessibility_Update_Set_List_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   procedure Accessibility_Update_Set_Shortcut
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString);

   procedure Accessibility_Update_Set_Url
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Url  : Godot.GString);

   procedure Accessibility_Update_Set_Role_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Accessibility_Update_Set_State_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   procedure Accessibility_Update_Set_Color_Value
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   procedure Accessibility_Update_Set_Background_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   procedure Accessibility_Update_Set_Foreground_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   function Ime_Get_Selection (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i;

   function Ime_Get_Text (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   procedure Virtual_Keyboard_Show
     (Self          : Godot.DisplayServer.DisplayServer;
      Existing_Text : Godot.GString;
      Position      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Type_Value    : Godot.DisplayServer.VirtualKeyboardType := Godot.DisplayServer.KEYBOARD_TYPE_DEFAULT;
      Max_Length    : Integer := -1;
      Cursor_Start  : Integer := -1;
      Cursor_End    : Integer := -1);

   procedure Virtual_Keyboard_Hide (Self : Godot.DisplayServer.DisplayServer);

   function Virtual_Keyboard_Get_Height (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Has_Hardware_Keyboard (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   procedure Set_Hardware_Keyboard_Connection_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable);

   procedure Cursor_Set_Shape (Self : Godot.DisplayServer.DisplayServer; Shape : Godot.DisplayServer.CursorShape);

   function Cursor_Get_Shape (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.CursorShape;

   procedure Cursor_Set_Custom_Image
     (Self    : Godot.DisplayServer.DisplayServer;
      Cursor  : Godot.Resource.Resource'Class;
      Shape   : Godot.DisplayServer.CursorShape := Godot.DisplayServer.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   function Send_Toast_Notification
     (Self     : Godot.DisplayServer.DisplayServer;
      Title    : Godot.GString;
      Text     : Godot.GString;
      Image    : Godot.Texture2D.Texture2D'Class;
      Callback : Godot.Callable) return Integer;

   procedure Hide_Toast_Notification (Self : Godot.DisplayServer.DisplayServer; Id : Integer);

   function Get_Swap_Cancel_Ok (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   procedure Enable_For_Stealing_Focus (Self : Godot.DisplayServer.DisplayServer; Process_Id : Long_Long_Integer);

   function Dialog_Show
     (Self        : Godot.DisplayServer.DisplayServer;
      Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) return Godot.Global_Scope.Error;

   --  Dialog_Show, raising Godot_Error unless the result is OK.
   procedure Dialog_Show
     (Self        : Godot.DisplayServer.DisplayServer;
      Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable);

   function Dialog_Input_Text
     (Self          : Godot.DisplayServer.DisplayServer;
      Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) return Godot.Global_Scope.Error;

   --  Dialog_Input_Text, raising Godot_Error unless the result is OK.
   procedure Dialog_Input_Text
     (Self          : Godot.DisplayServer.DisplayServer;
      Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable);

   function File_Dialog_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error;

   --  File_Dialog_Show, raising Godot_Error unless the result is OK.
   procedure File_Dialog_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0);

   --  Godot types: Options is Array[Dictionary].
   function File_Dialog_With_Options_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error;

   --  File_Dialog_With_Options_Show, raising Godot_Error unless the result is OK.
   procedure File_Dialog_With_Options_Show
     (Self              : Godot.DisplayServer.DisplayServer;
      Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0);

   procedure Beep (Self : Godot.DisplayServer.DisplayServer);

   function Keyboard_Get_Layout_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Keyboard_Get_Current_Layout (Self : Godot.DisplayServer.DisplayServer) return Integer;

   procedure Keyboard_Set_Current_Layout (Self : Godot.DisplayServer.DisplayServer; Index : Integer);

   function Keyboard_Get_Layout_Language
     (Self  : Godot.DisplayServer.DisplayServer;
      Index : Integer) return Godot.GString;

   function Keyboard_Get_Layout_Name (Self : Godot.DisplayServer.DisplayServer; Index : Integer) return Godot.GString;

   function Keyboard_Get_Keycode_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;

   function Keyboard_Get_Label_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;

   procedure Show_Emoji_And_Symbol_Picker (Self : Godot.DisplayServer.DisplayServer);

   function Color_Picker (Self : Godot.DisplayServer.DisplayServer; Callback : Godot.Callable) return Boolean;

   procedure Process_Events (Self : Godot.DisplayServer.DisplayServer);

   procedure Force_Process_And_Drop_Events (Self : Godot.DisplayServer.DisplayServer);

   procedure Set_Native_Icon (Self : Godot.DisplayServer.DisplayServer; Filename : Godot.GString);

   procedure Set_Icon (Self : Godot.DisplayServer.DisplayServer; Image_Value : Godot.Image.Image'Class);

   function Create_Status_Indicator
     (Self     : Godot.DisplayServer.DisplayServer;
      Icon     : Godot.Texture2D.Texture2D'Class;
      Tooltip  : Godot.GString;
      Callback : Godot.Callable) return Integer;

   procedure Status_Indicator_Set_Icon
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Integer;
      Icon : Godot.Texture2D.Texture2D'Class);

   procedure Status_Indicator_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Integer;
      Tooltip : Godot.GString);

   procedure Status_Indicator_Set_Menu
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Menu_Rid : Godot.RID);

   procedure Status_Indicator_Set_Callback
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Callback : Godot.Callable);

   function Status_Indicator_Get_Rect (Self : Godot.DisplayServer.DisplayServer; Id : Integer) return Godot.Rect2;

   procedure Delete_Status_Indicator (Self : Godot.DisplayServer.DisplayServer; Id : Integer);

   function Tablet_Get_Driver_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   function Tablet_Get_Driver_Name (Self : Godot.DisplayServer.DisplayServer; Idx : Integer) return Godot.GString;

   function Tablet_Get_Current_Driver (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   procedure Tablet_Set_Current_Driver (Self : Godot.DisplayServer.DisplayServer; Name : Godot.GString);

   function Is_Window_Transparency_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   procedure Register_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class);

   procedure Unregister_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class);

   function Has_Additional_Outputs (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   function Is_In_Pip_Mode (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   procedure Pip_Mode_Enter (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   procedure Pip_Mode_Set_Aspect_Ratio
     (Self        : Godot.DisplayServer.DisplayServer;
      Numerator   : Integer;
      Denominator : Integer;
      Window_Id   : Integer := 0);

   procedure Pip_Mode_Set_Auto_Enter_On_Background
     (Self                     : Godot.DisplayServer.DisplayServer;
      Auto_Enter_On_Background : Boolean;
      Window_Id                : Integer := 0);

   --  The methods above, called on the Singleton.
   function Has_Feature (Feature_Value : Godot.DisplayServer.Feature) return Boolean;
   function Get_Name return Godot.GString;
   procedure Help_Set_Search_Callbacks (Search_Callback : Godot.Callable; Action_Callback : Godot.Callable);
   procedure Global_Menu_Set_Popup_Callbacks
     (Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable);
   function Global_Menu_Add_Submenu_Item
     (Menu_Root : Godot.GString;
      Label     : Godot.GString;
      Submenu   : Godot.GString;
      Index     : Integer := -1) return Integer;
   function Global_Menu_Add_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Check_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Icon_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Icon_Check_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Radio_Check_Item
     (Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Icon_Radio_Check_Item
     (Menu_Root    : Godot.GString;
      Icon         : Godot.Texture2D.Texture2D'Class;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;
   function Global_Menu_Add_Multistate_Item
     (Menu_Root     : Godot.GString;
      Label         : Godot.GString;
      Max_States    : Integer;
      Default_State : Integer;
      Callback      : Godot.Callable := Godot.Empty;
      Key_Callback  : Godot.Callable := Godot.Empty;
      Tag           : Godot.Variant := Godot.NIL;
      Accelerator   : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index         : Integer := -1) return Integer;
   function Global_Menu_Add_Separator (Menu_Root : Godot.GString; Index : Integer := -1) return Integer;
   function Global_Menu_Get_Item_Index_From_Text (Menu_Root : Godot.GString; Text : Godot.GString) return Integer;
   function Global_Menu_Get_Item_Index_From_Tag (Menu_Root : Godot.GString; Tag : Godot.Variant) return Integer;
   function Global_Menu_Is_Item_Checked (Menu_Root : Godot.GString; Idx : Integer) return Boolean;
   function Global_Menu_Is_Item_Checkable (Menu_Root : Godot.GString; Idx : Integer) return Boolean;
   function Global_Menu_Is_Item_Radio_Checkable (Menu_Root : Godot.GString; Idx : Integer) return Boolean;
   function Global_Menu_Get_Item_Callback (Menu_Root : Godot.GString; Idx : Integer) return Godot.Callable;
   function Global_Menu_Get_Item_Key_Callback (Menu_Root : Godot.GString; Idx : Integer) return Godot.Callable;
   function Global_Menu_Get_Item_Tag (Menu_Root : Godot.GString; Idx : Integer) return Godot.Variant;
   function Global_Menu_Get_Item_Text (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString;
   function Global_Menu_Get_Item_Submenu (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString;
   function Global_Menu_Get_Item_Accelerator (Menu_Root : Godot.GString; Idx : Integer) return Godot.Global_Scope.Key;
   function Global_Menu_Is_Item_Disabled (Menu_Root : Godot.GString; Idx : Integer) return Boolean;
   function Global_Menu_Is_Item_Hidden (Menu_Root : Godot.GString; Idx : Integer) return Boolean;
   function Global_Menu_Get_Item_Tooltip (Menu_Root : Godot.GString; Idx : Integer) return Godot.GString;
   function Global_Menu_Get_Item_State (Menu_Root : Godot.GString; Idx : Integer) return Integer;
   function Global_Menu_Get_Item_Max_States (Menu_Root : Godot.GString; Idx : Integer) return Integer;
   function Global_Menu_Get_Item_Icon
     (Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class;
   function Global_Menu_Get_Item_Indentation_Level (Menu_Root : Godot.GString; Idx : Integer) return Integer;
   procedure Global_Menu_Set_Item_Checked
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checked   : Boolean);
   procedure Global_Menu_Set_Item_Checkable
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);
   procedure Global_Menu_Set_Item_Radio_Checkable
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);
   procedure Global_Menu_Set_Item_Callback
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);
   procedure Global_Menu_Set_Item_Hover_Callbacks
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);
   procedure Global_Menu_Set_Item_Key_Callback
     (Menu_Root    : Godot.GString;
      Idx          : Integer;
      Key_Callback : Godot.Callable);
   procedure Global_Menu_Set_Item_Tag
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Tag       : Godot.Variant);
   procedure Global_Menu_Set_Item_Text
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Text      : Godot.GString);
   procedure Global_Menu_Set_Item_Submenu
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Submenu   : Godot.GString);
   procedure Global_Menu_Set_Item_Accelerator
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);
   procedure Global_Menu_Set_Item_Disabled
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Disabled  : Boolean);
   procedure Global_Menu_Set_Item_Hidden
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Hidden    : Boolean);
   procedure Global_Menu_Set_Item_Tooltip
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Tooltip   : Godot.GString);
   procedure Global_Menu_Set_Item_State
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      State     : Integer);
   procedure Global_Menu_Set_Item_Max_States
     (Menu_Root  : Godot.GString;
      Idx        : Integer;
      Max_States : Integer);
   procedure Global_Menu_Set_Item_Icon
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);
   procedure Global_Menu_Set_Item_Indentation_Level
     (Menu_Root : Godot.GString;
      Idx       : Integer;
      Level     : Integer);
   function Global_Menu_Get_Item_Count (Menu_Root : Godot.GString) return Integer;
   procedure Global_Menu_Remove_Item (Menu_Root : Godot.GString; Idx : Integer);
   procedure Global_Menu_Clear (Menu_Root : Godot.GString);
   function Global_Menu_Get_System_Menu_Roots return Godot.Dictionary;
   function Tts_Is_Speaking return Boolean;
   function Tts_Is_Paused return Boolean;
   function Tts_Get_Voices return Godot.GArray;
   function Tts_Get_Voices_For_Language (Language : Godot.GString) return Godot.PackedStringArray;
   procedure Tts_Speak
     (Text         : Godot.GString;
      Voice        : Godot.GString;
      Volume       : Integer := 50;
      Pitch        : Float := 1.0;
      Rate         : Float := 1.0;
      Utterance_Id : Long_Long_Integer := 0;
      Interrupt    : Boolean := False);
   procedure Tts_Pause;
   procedure Tts_Resume;
   procedure Tts_Stop;
   procedure Tts_Set_Utterance_Callback
     (Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable);
   function Is_Dark_Mode_Supported return Boolean;
   function Is_Dark_Mode return Boolean;
   function Get_Accent_Color return Godot.Color;
   function Get_Base_Color return Godot.Color;
   procedure Set_System_Theme_Change_Callback (Callable_Value : Godot.Callable);
   procedure Mouse_Set_Mode (Mouse_Mode : Godot.DisplayServer.MouseMode);
   function Mouse_Get_Mode return Godot.DisplayServer.MouseMode;
   procedure Warp_Mouse (Position : Godot.Vector2i);
   function Mouse_Get_Position return Godot.Vector2i;
   function Mouse_Get_Button_State return Godot.Global_Scope.MouseButtonMask;
   procedure Clipboard_Set (Clipboard : Godot.GString);
   function Clipboard_Get return Godot.GString;
   function Clipboard_Get_Image return Godot.Image.Image'Class;
   function Clipboard_Has return Boolean;
   function Clipboard_Has_Image return Boolean;
   procedure Clipboard_Set_Primary (Clipboard_Primary : Godot.GString);
   function Clipboard_Get_Primary return Godot.GString;
   function Get_Display_Cutouts (Screen : Integer := -1) return Godot.GArray;
   function Get_Display_Safe_Area (Screen : Integer := -1) return Godot.Rect2i;
   function Get_Screen_Count return Integer;
   function Get_Primary_Screen return Integer;
   function Get_Keyboard_Focus_Screen return Integer;
   function Get_Screen_From_Rect (Rect : Godot.Rect2) return Integer;
   function Screen_Get_Position (Screen : Integer := -1) return Godot.Vector2i;
   function Screen_Get_Size (Screen : Integer := -1) return Godot.Vector2i;
   function Screen_Get_Usable_Rect (Screen : Integer := -1) return Godot.Rect2i;
   function Screen_Get_Dpi (Screen : Integer := -1) return Integer;
   function Screen_Get_Scale (Screen : Integer := -1) return Float;
   function Is_Touchscreen_Available return Boolean;
   function Screen_Get_Max_Scale return Float;
   function Screen_Get_Refresh_Rate (Screen : Integer := -1) return Float;
   function Screen_Get_Pixel (Position : Godot.Vector2i) return Godot.Color;
   function Screen_Get_Image (Screen : Integer := -1) return Godot.Image.Image'Class;
   function Screen_Get_Image_Rect (Rect : Godot.Rect2i) return Godot.Image.Image'Class;
   procedure Screen_Set_Orientation (Orientation : Godot.DisplayServer.ScreenOrientation; Screen : Integer := -1);
   function Screen_Get_Orientation (Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation;
   procedure Screen_Set_Keep_On (Enable : Boolean);
   function Screen_Is_Kept_On return Boolean;
   function Get_Window_List return Godot.PackedInt32Array;
   function Get_Window_At_Screen_Position (Position : Godot.Vector2i) return Integer;
   function Window_Get_Native_Handle
     (Handle_Type : Godot.DisplayServer.HandleType;
      Window_Id   : Integer := 0) return Long_Long_Integer;
   function Window_Get_Active_Popup return Integer;
   procedure Window_Set_Popup_Safe_Rect (Window : Integer; Rect : Godot.Rect2i);
   function Window_Get_Popup_Safe_Rect (Window : Integer) return Godot.Rect2i;
   procedure Window_Set_Title (Title : Godot.GString; Window_Id : Integer := 0);
   function Window_Get_Title_Size (Title : Godot.GString; Window_Id : Integer := 0) return Godot.Vector2i;
   procedure Window_Set_Mouse_Passthrough (Region : Godot.PackedVector2Array; Window_Id : Integer := 0);
   function Window_Get_Current_Screen (Window_Id : Integer := 0) return Integer;
   procedure Window_Set_Current_Screen (Screen : Integer; Window_Id : Integer := 0);
   function Window_Get_Position (Window_Id : Integer := 0) return Godot.Vector2i;
   function Window_Get_Position_With_Decorations (Window_Id : Integer := 0) return Godot.Vector2i;
   procedure Window_Set_Position (Position : Godot.Vector2i; Window_Id : Integer := 0);
   function Window_Get_Size (Window_Id : Integer := 0) return Godot.Vector2i;
   procedure Window_Set_Size (Size : Godot.Vector2i; Window_Id : Integer := 0);
   procedure Window_Set_Rect_Changed_Callback (Callback : Godot.Callable; Window_Id : Integer := 0);
   procedure Window_Set_Window_Event_Callback (Callback : Godot.Callable; Window_Id : Integer := 0);
   procedure Window_Set_Input_Event_Callback (Callback : Godot.Callable; Window_Id : Integer := 0);
   procedure Window_Set_Input_Text_Callback (Callback : Godot.Callable; Window_Id : Integer := 0);
   procedure Window_Set_Drop_Files_Callback (Callback : Godot.Callable; Window_Id : Integer := 0);
   function Window_Get_Attached_Instance_Id (Window_Id : Integer := 0) return Interfaces.Unsigned_64;
   function Window_Get_Max_Size (Window_Id : Integer := 0) return Godot.Vector2i;
   procedure Window_Set_Max_Size (Max_Size : Godot.Vector2i; Window_Id : Integer := 0);
   function Window_Get_Min_Size (Window_Id : Integer := 0) return Godot.Vector2i;
   procedure Window_Set_Min_Size (Min_Size : Godot.Vector2i; Window_Id : Integer := 0);
   function Window_Get_Size_With_Decorations (Window_Id : Integer := 0) return Godot.Vector2i;
   function Window_Get_Mode (Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode;
   procedure Window_Set_Mode (Mode : Godot.DisplayServer.WindowMode; Window_Id : Integer := 0);
   procedure Window_Set_Flag
     (Flag      : Godot.DisplayServer.WindowFlags;
      Enabled   : Boolean;
      Window_Id : Integer := 0);
   function Window_Get_Flag (Flag : Godot.DisplayServer.WindowFlags; Window_Id : Integer := 0) return Boolean;
   procedure Window_Set_Icon (Icon : Godot.Image.Image'Class; Window_Id : Integer := 0);
   procedure Window_Set_Window_Buttons_Offset (Offset : Godot.Vector2i; Window_Id : Integer := 0);
   function Window_Get_Safe_Title_Margins (Window_Id : Integer := 0) return Godot.Vector3i;
   procedure Window_Request_Attention (Window_Id : Integer := 0);
   procedure Window_Set_Taskbar_Progress_Value (Value : Float; Window_Id : Integer := 0);
   procedure Window_Set_Taskbar_Progress_State (State : Godot.DisplayServer.ProgressState; Window_Id : Integer := 0);
   procedure Window_Move_To_Foreground (Window_Id : Integer := 0);
   function Window_Is_Focused (Window_Id : Integer := 0) return Boolean;
   function Window_Can_Draw (Window_Id : Integer := 0) return Boolean;
   procedure Window_Set_Transient (Window_Id : Integer; Parent_Window_Id : Integer);
   procedure Window_Set_Exclusive (Window_Id : Integer; Exclusive : Boolean);
   procedure Window_Set_Ime_Active (Active : Boolean; Window_Id : Integer := 0);
   procedure Window_Set_Ime_Position (Position : Godot.Vector2i; Window_Id : Integer := 0);
   procedure Window_Set_Ime_Rect (Rect : Godot.Rect2i; Window_Id : Integer := 0);
   procedure Window_Set_Vsync_Mode (Vsync_Mode : Godot.DisplayServer.VSyncMode; Window_Id : Integer := 0);
   function Window_Get_Vsync_Mode (Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode;
   function Window_Is_Hdr_Output_Supported (Window_Id : Integer := 0) return Boolean;
   procedure Window_Request_Hdr_Output (Enable : Boolean; Window_Id : Integer := 0);
   function Window_Is_Hdr_Output_Requested (Window_Id : Integer := 0) return Boolean;
   function Window_Is_Hdr_Output_Enabled (Window_Id : Integer := 0) return Boolean;
   procedure Window_Set_Hdr_Output_Reference_Luminance (Reference_Luminance : Float; Window_Id : Integer := 0);
   function Window_Get_Hdr_Output_Reference_Luminance (Window_Id : Integer := 0) return Float;
   function Window_Get_Hdr_Output_Current_Reference_Luminance (Window_Id : Integer := 0) return Float;
   procedure Window_Set_Hdr_Output_Max_Luminance (Max_Luminance : Float; Window_Id : Integer := 0);
   function Window_Get_Hdr_Output_Max_Luminance (Window_Id : Integer := 0) return Float;
   function Window_Get_Hdr_Output_Current_Max_Luminance (Window_Id : Integer := 0) return Float;
   function Window_Get_Output_Max_Linear_Value (Window_Id : Integer := 0) return Float;
   function Window_Is_Maximize_Allowed (Window_Id : Integer := 0) return Boolean;
   function Window_Maximize_On_Title_Dbl_Click return Boolean;
   function Window_Minimize_On_Title_Dbl_Click return Boolean;
   procedure Window_Start_Drag (Window_Id : Integer := 0);
   procedure Window_Start_Resize (Edge : Godot.DisplayServer.WindowResizeEdge; Window_Id : Integer := 0);
   procedure Window_Set_Color (Color_Value : Godot.Color);
   function Accessibility_Should_Increase_Contrast return Integer;
   function Accessibility_Should_Reduce_Animation return Integer;
   function Accessibility_Should_Reduce_Transparency return Integer;
   function Accessibility_Screen_Reader_Active return Integer;
   function Accessibility_Create_Element
     (Window_Id : Integer;
      Role      : Godot.DisplayServer.AccessibilityRole) return Godot.RID;
   function Accessibility_Create_Sub_Element
     (Parent_Rid : Godot.RID;
      Role       : Godot.DisplayServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;
   function Accessibility_Create_Sub_Text_Edit_Elements
     (Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;
   function Accessibility_Has_Element (Id : Godot.RID) return Boolean;
   procedure Accessibility_Free_Element (Id : Godot.RID);
   procedure Accessibility_Element_Set_Meta (Id : Godot.RID; Meta : Godot.Variant);
   function Accessibility_Element_Get_Meta (Id : Godot.RID) return Godot.Variant;
   procedure Accessibility_Set_Window_Rect
     (Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);
   procedure Accessibility_Set_Window_Focused (Window_Id : Integer; Focused : Boolean);
   procedure Accessibility_Update_Set_Focus (Id : Godot.RID);
   function Accessibility_Get_Window_Root (Window_Id : Integer) return Godot.RID;
   procedure Accessibility_Update_Set_Role (Id : Godot.RID; Role : Godot.DisplayServer.AccessibilityRole);
   procedure Accessibility_Update_Set_Name (Id : Godot.RID; Name : Godot.GString);
   procedure Accessibility_Update_Set_Extra_Info (Id : Godot.RID; Name : Godot.GString);
   procedure Accessibility_Update_Set_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Accessibility_Update_Set_Value (Id : Godot.RID; Value : Godot.GString);
   procedure Accessibility_Update_Set_Tooltip (Id : Godot.RID; Tooltip : Godot.GString);
   procedure Accessibility_Update_Set_Bounds (Id : Godot.RID; Rect : Godot.Rect2);
   procedure Accessibility_Update_Set_Transform (Id : Godot.RID; Transform : Godot.Transform2D);
   procedure Accessibility_Update_Add_Child (Id : Godot.RID; Child_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Controls (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Details (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Described_By (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Flow_To (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Labeled_By (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Add_Related_Radio_Group (Id : Godot.RID; Related_Id : Godot.RID);
   procedure Accessibility_Update_Set_Active_Descendant (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Accessibility_Update_Set_Next_On_Line (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Accessibility_Update_Set_Previous_On_Line (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Accessibility_Update_Set_Member_Of (Id : Godot.RID; Group_Id : Godot.RID);
   procedure Accessibility_Update_Set_In_Page_Link_Target (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Accessibility_Update_Set_Error_Message (Id : Godot.RID; Other_Id : Godot.RID);
   procedure Accessibility_Update_Set_Live (Id : Godot.RID; Live : Godot.DisplayServer.AccessibilityLiveMode);
   procedure Accessibility_Update_Add_Action
     (Id             : Godot.RID;
      Action         : Godot.DisplayServer.AccessibilityAction;
      Callable_Value : Godot.Callable);
   procedure Accessibility_Update_Add_Custom_Action
     (Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);
   procedure Accessibility_Update_Set_Table_Row_Count (Id : Godot.RID; Count : Integer);
   procedure Accessibility_Update_Set_Table_Column_Count (Id : Godot.RID; Count : Integer);
   procedure Accessibility_Update_Set_Table_Row_Index (Id : Godot.RID; Index : Integer);
   procedure Accessibility_Update_Set_Table_Column_Index (Id : Godot.RID; Index : Integer);
   procedure Accessibility_Update_Set_Table_Cell_Position
     (Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);
   procedure Accessibility_Update_Set_Table_Cell_Span
     (Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);
   procedure Accessibility_Update_Set_List_Item_Count (Id : Godot.RID; Size : Integer);
   procedure Accessibility_Update_Set_List_Item_Index (Id : Godot.RID; Index : Integer);
   procedure Accessibility_Update_Set_List_Item_Level (Id : Godot.RID; Level : Integer);
   procedure Accessibility_Update_Set_List_Item_Selected (Id : Godot.RID; Selected : Boolean);
   procedure Accessibility_Update_Set_List_Item_Expanded (Id : Godot.RID; Expanded : Boolean);
   procedure Accessibility_Update_Set_Popup_Type (Id : Godot.RID; Popup : Godot.DisplayServer.AccessibilityPopupType);
   procedure Accessibility_Update_Set_Checked (Id : Godot.RID; Checekd : Boolean);
   procedure Accessibility_Update_Set_Num_Value (Id : Godot.RID; Position : Long_Float);
   procedure Accessibility_Update_Set_Num_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Accessibility_Update_Set_Num_Step (Id : Godot.RID; Step : Long_Float);
   procedure Accessibility_Update_Set_Num_Jump (Id : Godot.RID; Jump : Long_Float);
   procedure Accessibility_Update_Set_Scroll_X (Id : Godot.RID; Position : Long_Float);
   procedure Accessibility_Update_Set_Scroll_X_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Accessibility_Update_Set_Scroll_Y (Id : Godot.RID; Position : Long_Float);
   procedure Accessibility_Update_Set_Scroll_Y_Range
     (Id  : Godot.RID;
      Min : Long_Float;
      Max : Long_Float);
   procedure Accessibility_Update_Set_Text_Decorations
     (Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean);
   procedure Accessibility_Update_Set_Text_Align (Id : Godot.RID; Align : Godot.Global_Scope.HorizontalAlignment);
   procedure Accessibility_Update_Set_Text_Selection
     (Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);
   procedure Accessibility_Update_Set_Flag
     (Id    : Godot.RID;
      Flag  : Godot.DisplayServer.AccessibilityFlags;
      Value : Boolean);
   procedure Accessibility_Update_Set_Classname (Id : Godot.RID; Classname : Godot.GString);
   procedure Accessibility_Update_Set_Placeholder (Id : Godot.RID; Placeholder : Godot.GString);
   procedure Accessibility_Update_Set_Language (Id : Godot.RID; Language : Godot.GString);
   procedure Accessibility_Update_Set_Text_Orientation (Id : Godot.RID; Vertical : Boolean);
   procedure Accessibility_Update_Set_List_Orientation (Id : Godot.RID; Vertical : Boolean);
   procedure Accessibility_Update_Set_Shortcut (Id : Godot.RID; Shortcut : Godot.GString);
   procedure Accessibility_Update_Set_Url (Id : Godot.RID; Url : Godot.GString);
   procedure Accessibility_Update_Set_Role_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Accessibility_Update_Set_State_Description (Id : Godot.RID; Description : Godot.GString);
   procedure Accessibility_Update_Set_Color_Value (Id : Godot.RID; Color_Value : Godot.Color);
   procedure Accessibility_Update_Set_Background_Color (Id : Godot.RID; Color_Value : Godot.Color);
   procedure Accessibility_Update_Set_Foreground_Color (Id : Godot.RID; Color_Value : Godot.Color);
   function Ime_Get_Selection return Godot.Vector2i;
   function Ime_Get_Text return Godot.GString;
   procedure Virtual_Keyboard_Show
     (Existing_Text : Godot.GString;
      Position      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Type_Value    : Godot.DisplayServer.VirtualKeyboardType := Godot.DisplayServer.KEYBOARD_TYPE_DEFAULT;
      Max_Length    : Integer := -1;
      Cursor_Start  : Integer := -1;
      Cursor_End    : Integer := -1);
   procedure Virtual_Keyboard_Hide;
   function Virtual_Keyboard_Get_Height return Integer;
   function Has_Hardware_Keyboard return Boolean;
   procedure Set_Hardware_Keyboard_Connection_Change_Callback (Callable_Value : Godot.Callable);
   procedure Cursor_Set_Shape (Shape : Godot.DisplayServer.CursorShape);
   function Cursor_Get_Shape return Godot.DisplayServer.CursorShape;
   procedure Cursor_Set_Custom_Image
     (Cursor  : Godot.Resource.Resource'Class;
      Shape   : Godot.DisplayServer.CursorShape := Godot.DisplayServer.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));
   function Send_Toast_Notification
     (Title    : Godot.GString;
      Text     : Godot.GString;
      Image    : Godot.Texture2D.Texture2D'Class;
      Callback : Godot.Callable) return Integer;
   procedure Hide_Toast_Notification (Id : Integer);
   function Get_Swap_Cancel_Ok return Boolean;
   procedure Enable_For_Stealing_Focus (Process_Id : Long_Long_Integer);
   function Dialog_Show
     (Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable) return Godot.Global_Scope.Error;
   procedure Dialog_Show
     (Title       : Godot.GString;
      Description : Godot.GString;
      Buttons     : Godot.PackedStringArray;
      Callback    : Godot.Callable);
   function Dialog_Input_Text
     (Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable) return Godot.Global_Scope.Error;
   procedure Dialog_Input_Text
     (Title         : Godot.GString;
      Description   : Godot.GString;
      Existing_Text : Godot.GString;
      Callback      : Godot.Callable);
   function File_Dialog_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error;
   procedure File_Dialog_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0);
   function File_Dialog_With_Options_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0) return Godot.Global_Scope.Error;
   procedure File_Dialog_With_Options_Show
     (Title             : Godot.GString;
      Current_Directory : Godot.GString;
      Root              : Godot.GString;
      Filename          : Godot.GString;
      Show_Hidden       : Boolean;
      Mode              : Godot.DisplayServer.FileDialogMode;
      Filters           : Godot.PackedStringArray;
      Options           : Godot.GArray;
      Callback          : Godot.Callable;
      Parent_Window_Id  : Integer := 0);
   procedure Beep;
   function Keyboard_Get_Layout_Count return Integer;
   function Keyboard_Get_Current_Layout return Integer;
   procedure Keyboard_Set_Current_Layout (Index : Integer);
   function Keyboard_Get_Layout_Language (Index : Integer) return Godot.GString;
   function Keyboard_Get_Layout_Name (Index : Integer) return Godot.GString;
   function Keyboard_Get_Keycode_From_Physical (Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;
   function Keyboard_Get_Label_From_Physical (Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;
   procedure Show_Emoji_And_Symbol_Picker;
   function Color_Picker (Callback : Godot.Callable) return Boolean;
   procedure Process_Events;
   procedure Force_Process_And_Drop_Events;
   procedure Set_Native_Icon (Filename : Godot.GString);
   procedure Set_Icon (Image_Value : Godot.Image.Image'Class);
   function Create_Status_Indicator
     (Icon     : Godot.Texture2D.Texture2D'Class;
      Tooltip  : Godot.GString;
      Callback : Godot.Callable) return Integer;
   procedure Status_Indicator_Set_Icon (Id : Integer; Icon : Godot.Texture2D.Texture2D'Class);
   procedure Status_Indicator_Set_Tooltip (Id : Integer; Tooltip : Godot.GString);
   procedure Status_Indicator_Set_Menu (Id : Integer; Menu_Rid : Godot.RID);
   procedure Status_Indicator_Set_Callback (Id : Integer; Callback : Godot.Callable);
   function Status_Indicator_Get_Rect (Id : Integer) return Godot.Rect2;
   procedure Delete_Status_Indicator (Id : Integer);
   function Tablet_Get_Driver_Count return Integer;
   function Tablet_Get_Driver_Name (Idx : Integer) return Godot.GString;
   function Tablet_Get_Current_Driver return Godot.GString;
   procedure Tablet_Set_Current_Driver (Name : Godot.GString);
   function Is_Window_Transparency_Available return Boolean;
   procedure Register_Additional_Output (Object_Value : Godot.Object.Object'Class);
   procedure Unregister_Additional_Output (Object_Value : Godot.Object.Object'Class);
   function Has_Additional_Outputs return Boolean;
   function Is_In_Pip_Mode (Window_Id : Integer := 0) return Boolean;
   procedure Pip_Mode_Enter (Window_Id : Integer := 0);
   procedure Pip_Mode_Set_Aspect_Ratio
     (Numerator   : Integer;
      Denominator : Integer;
      Window_Id   : Integer := 0);
   procedure Pip_Mode_Set_Auto_Enter_On_Background (Auto_Enter_On_Background : Boolean; Window_Id : Integer := 0);

   --  Make Extended, an Ada type derived from DisplayServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DisplayServer.DisplayServer with private;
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

end Godot.DisplayServer;
