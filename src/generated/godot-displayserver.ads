--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.Image;
limited with Godot.Resource;
limited with Godot.Texture2D;

package Godot.DisplayServer is

   --  A server interface for low-level window management.
   --
   --  DisplayServer handles everything related to window management. It is separated from OS as a single
   --  operating system may support multiple display servers.
   --  Headless mode: Starting the engine with the --headless command line argument
   --  ($DOCS_URL/tutorials/editor/command_line_tutorial.html) disables all rendering and window management
   --  functions. Most functions from DisplayServer will return dummy values in this case.
   type DisplayServer is new Godot.Object.Object with null record;

   --  The ID that refers to a screen that does not exist. This is returned by some DisplayServer methods if no
   --  screen matches the requested result.
   INVALID_SCREEN : constant := -1;
   --  Represents the screen containing the mouse pointer.
   --  Note: On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index 0.
   SCREEN_WITH_MOUSE_FOCUS : constant := -4;
   --  Represents the screen containing the window with the keyboard focus.
   --  Note: On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index 0.
   SCREEN_WITH_KEYBOARD_FOCUS : constant := -3;
   --  Represents the primary screen.
   --  Note: On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index 0.
   SCREEN_PRIMARY : constant := -2;
   --  Represents the screen where the main window is located. This is usually the default value in functions
   --  that allow specifying one of several screens.
   --  Note: On Android, iOS, Web, and Linux (Wayland), this constant always represents the screen at index 0.
   SCREEN_OF_MAIN_WINDOW : constant := -1;
   --  The ID of the main window spawned by the engine, which can be passed to methods expecting a window_id.
   MAIN_WINDOW_ID : constant := 0;
   --  The ID that refers to a nonexistent window. This is returned by some DisplayServer methods if no window
   --  matches the requested result.
   INVALID_WINDOW_ID : constant := -1;
   --  The ID that refers to a nonexistent application status indicator.
   INVALID_INDICATOR_ID : constant := -1;
   --  The ID that refers to a nonexistent toast notification.
   INVALID_NOTIFICATION_ID : constant := -1;

   type Feature is
      --  Display server supports global menu. This allows the application to display its menu items in the
      --  operating system's top bar. macOS
     (FEATURE_GLOBAL_MENU,
      --  Display server supports multiple windows that can be moved outside of the main window. Windows,
      --  macOS, Linux (X11)
      FEATURE_SUBWINDOWS,
      --  Display server supports touchscreen input. Windows, Linux (X11/Wayland), Android, iOS, Web
      FEATURE_TOUCHSCREEN,
      --  Display server supports mouse input. Windows, macOS, Linux (X11/Wayland), Android, Web
      FEATURE_MOUSE,
      --  Display server supports warping mouse coordinates to keep the mouse cursor constrained within an
      --  area, but looping when one of the edges is reached. Windows, macOS, Linux (X11/Wayland)
      FEATURE_MOUSE_WARP,
      --  Display server supports setting and getting clipboard data. See also FEATURE_CLIPBOARD_PRIMARY.
      --  Windows, macOS, Linux (X11/Wayland), Android, iOS, Web
      FEATURE_CLIPBOARD,
      --  Display server supports popping up a virtual keyboard when requested to input text without a
      --  physical keyboard. Android, iOS, Web
      FEATURE_VIRTUAL_KEYBOARD,
      --  Display server supports setting the mouse cursor shape to be different from the default. Windows,
      --  macOS, Linux (X11/Wayland), Android, Web
      FEATURE_CURSOR_SHAPE,
      --  Display server supports setting the mouse cursor shape to a custom image. Windows, macOS, Linux
      --  (X11/Wayland), Web
      FEATURE_CUSTOM_CURSOR_SHAPE,
      --  Display server supports spawning text dialogs using the operating system's native look-and-feel. See
      --  Dialog_Show. Windows, macOS
      FEATURE_NATIVE_DIALOG,
      --  Display server supports Input Method Editor (https://en.wikipedia.org/wiki/Input_method), which is
      --  commonly used for inputting Chinese/Japanese/Korean text. This is handled by the operating system,
      --  rather than by Godot. Windows, macOS, Linux (X11)
      FEATURE_IME,
      --  Display server supports windows can use per-pixel transparency to make windows behind them partially
      --  or fully visible. Windows, macOS, Linux (X11/Wayland), Android
      FEATURE_WINDOW_TRANSPARENCY,
      --  Display server supports querying the operating system's display scale factor. This allows
      --  automatically detecting the hiDPI display reliably, instead of guessing based on the screen
      --  resolution and the display's reported DPI (which might be unreliable due to broken monitor EDID).
      --  Windows, Linux (Wayland), macOS
      FEATURE_HIDPI,
      --  Display server supports changing the window icon (usually displayed in the top-left corner).
      --  Windows, macOS, Linux (X11/Wayland)
      --  Note: Use on Wayland requires the compositor to implement the xdg_toplevel_icon_v1
      --  (https://wayland.app/protocols/xdg-toplevel-icon-v1#xdg_toplevel_icon_v1) protocol, which not all
      --  compositors do. See xdg_toplevel_icon_v1#compositor-support
      --  (https://wayland.app/protocols/xdg-toplevel-icon-v1#compositor-support) for more information on
      --  individual compositor support.
      FEATURE_ICON,
      --  Display server supports changing the window icon (usually displayed in the top-left corner).
      --  Windows, macOS
      FEATURE_NATIVE_ICON,
      --  Display server supports changing the screen orientation. Android, iOS
      FEATURE_ORIENTATION,
      --  Display server supports V-Sync status can be changed from the default (which is forced to be enabled
      --  platforms not supporting this feature). Windows, macOS, Linux (X11/Wayland)
      FEATURE_SWAP_BUFFERS,
      --  Display server supports Primary clipboard can be used. This is a different clipboard from
      --  FEATURE_CLIPBOARD. Linux (X11/Wayland)
      FEATURE_CLIPBOARD_PRIMARY,
      --  Display server supports text-to-speech. See tts_* methods. Windows, macOS, Linux (X11/Wayland),
      --  Android, iOS, Web
      FEATURE_TEXT_TO_SPEECH,
      --  Display server supports expanding window content to the title. See WINDOW_FLAG_EXTEND_TO_TITLE.
      --  macOS
      FEATURE_EXTEND_TO_TITLE,
      --  Display server supports reading screen pixels. See Screen_Get_Pixel.
      FEATURE_SCREEN_CAPTURE,
      --  Display server supports application status indicators.
      FEATURE_STATUS_INDICATOR,
      --  Display server supports native help system search callbacks. See Help_Set_Search_Callbacks.
      FEATURE_NATIVE_HELP,
      --  Display server supports spawning text input dialogs using the operating system's native
      --  look-and-feel. See Dialog_Input_Text. Windows, macOS
      FEATURE_NATIVE_DIALOG_INPUT,
      --  Display server supports spawning dialogs for selecting files or directories using the operating
      --  system's native look-and-feel. See File_Dialog_Show. Windows, macOS, Linux (X11/Wayland), Android
      FEATURE_NATIVE_DIALOG_FILE,
      --  The display server supports all features of FEATURE_NATIVE_DIALOG_FILE, with the added functionality
      --  of Options and native dialog file access to res:// and user:// paths. See File_Dialog_Show and
      --  File_Dialog_With_Options_Show. Windows, macOS, Linux (X11/Wayland)
      FEATURE_NATIVE_DIALOG_FILE_EXTRA,
      --  The display server supports initiating window drag and resize operations on demand. See
      --  Window_Start_Drag and Window_Start_Resize.
      FEATURE_WINDOW_DRAG,
      --  Display server supports WINDOW_FLAG_EXCLUDE_FROM_CAPTURE window flag. Windows, macOS
      FEATURE_SCREEN_EXCLUDE_FROM_CAPTURE,
      --  Display server supports embedding a window from another process. Windows, Linux (X11), macOS
      FEATURE_WINDOW_EMBEDDING,
      --  Native file selection dialog supports MIME types as filters.
      FEATURE_NATIVE_DIALOG_FILE_MIME,
      --  Display server supports system emoji and symbol picker. Windows, macOS
      FEATURE_EMOJI_AND_SYMBOL_PICKER,
      --  Display server supports native color picker. Linux (X11/Wayland)
      FEATURE_NATIVE_COLOR_PICKER,
      --  Display server automatically fits popups according to the screen boundaries. Window nodes should not
      --  attempt to do that themselves.
      FEATURE_SELF_FITTING_WINDOWS,
      --  Display server supports interaction with screen reader or Braille display. Linux (X11/Wayland),
      --  macOS, Windows
      FEATURE_ACCESSIBILITY_SCREEN_READER,
      --  Display server supports HDR output. Linux (Wayland), macOS, iOS, visionOS, Windows
      FEATURE_HDR_OUTPUT,
      --  Display server supports putting the application in picture-in-picture mode. Android
      FEATURE_PIP_MODE,
      --  Display server is embedding windows to another process. macOS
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

   type MouseMode is
      --  Makes the mouse cursor visible if it is hidden.
     (MOUSE_MODE_VISIBLE,
      --  Makes the mouse cursor hidden if it is visible.
      MOUSE_MODE_HIDDEN,
      --  Captures the mouse. The mouse will be hidden and its position locked at the center of the window
      --  manager's window.
      --  Note: If you want to process the mouse's movement in this mode, you need to use
      --  InputEventMouseMotion.relative or InputEventMouseMotion.screen_relative.
      --  Note: Even when captured, the mouse cursor is still able to press buttons if they overlap with the
      --  center of the window.
      MOUSE_MODE_CAPTURED,
      --  Confines the mouse cursor to the game window, and make it visible.
      MOUSE_MODE_CONFINED,
      --  Confines the mouse cursor to the game window, and make it hidden.
      MOUSE_MODE_CONFINED_HIDDEN,
      --  Max value of the MouseMode.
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
      --  Default landscape orientation.
     (SCREEN_LANDSCAPE,
      --  Default portrait orientation.
      SCREEN_PORTRAIT,
      --  Reverse landscape orientation (upside down).
      SCREEN_REVERSE_LANDSCAPE,
      --  Reverse portrait orientation (upside down).
      SCREEN_REVERSE_PORTRAIT,
      --  Automatic landscape orientation (default or reverse depending on sensor).
      SCREEN_SENSOR_LANDSCAPE,
      --  Automatic portrait orientation (default or reverse depending on sensor).
      SCREEN_SENSOR_PORTRAIT,
      --  Automatic landscape or portrait orientation (default or reverse depending on sensor).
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
      --  Unspecified screen sensor orientation.
     (SENSOR_ORIENTATION_UNDEFINED,
      --  Portrait orientation (either standard portrait or reverse portrait).
      SENSOR_ORIENTATION_PORTRAIT,
      --  Landscape orientation (either standard landscape or reverse landscape).
      SENSOR_ORIENTATION_LANDSCAPE);
   for SensorOrientation use
     (SENSOR_ORIENTATION_UNDEFINED => 0,
      SENSOR_ORIENTATION_PORTRAIT => 1,
      SENSOR_ORIENTATION_LANDSCAPE => 2);
   for SensorOrientation'Size use 64;

   type VirtualKeyboardType is
      --  Default text virtual keyboard.
     (KEYBOARD_TYPE_DEFAULT,
      --  Multiline virtual keyboard.
      KEYBOARD_TYPE_MULTILINE,
      --  Virtual number keypad, useful for PIN entry.
      KEYBOARD_TYPE_NUMBER,
      --  Virtual number keypad, useful for entering fractional numbers.
      KEYBOARD_TYPE_NUMBER_DECIMAL,
      --  Virtual phone number keypad.
      KEYBOARD_TYPE_PHONE,
      --  Virtual keyboard with additional keys to assist with typing email addresses.
      KEYBOARD_TYPE_EMAIL_ADDRESS,
      --  Virtual keyboard for entering a password. On most platforms, this should disable autocomplete and
      --  autocapitalization.
      --  Note: This is not supported on Web. Instead, this behaves identically to KEYBOARD_TYPE_DEFAULT.
      KEYBOARD_TYPE_PASSWORD,
      --  Virtual keyboard with additional keys to assist with typing URLs.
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
      --  Arrow cursor shape. This is the default when not pointing anything that overrides the mouse cursor,
      --  such as a LineEdit or TextEdit.
     (CURSOR_ARROW,
      --  I-beam cursor shape. This is used by default when hovering a control that accepts text input, such
      --  as LineEdit or TextEdit.
      CURSOR_IBEAM,
      --  Pointing hand cursor shape. This is used by default when hovering a LinkButton or a URL tag in a
      --  RichTextLabel.
      CURSOR_POINTING_HAND,
      --  Crosshair cursor. This is intended to be displayed when the user needs precise aim over an element,
      --  such as a rectangle selection tool or a color picker.
      CURSOR_CROSS,
      --  Wait cursor. On most cursor themes, this displays a spinning icon besides the arrow. Intended to be
      --  used for non-blocking operations (when the user can do something else at the moment). See also
      --  CURSOR_BUSY.
      CURSOR_WAIT,
      --  Wait cursor. On most cursor themes, this replaces the arrow with a spinning icon. Intended to be
      --  used for blocking operations (when the user can't do anything else at the moment). See also
      --  CURSOR_WAIT.
      CURSOR_BUSY,
      --  Dragging hand cursor. This is displayed during drag-and-drop operations. See also CURSOR_CAN_DROP.
      CURSOR_DRAG,
      --  "Can drop" cursor. This is displayed during drag-and-drop operations if hovering over a Control that
      --  can accept the drag-and-drop event. On most cursor themes, this displays a dragging hand with an
      --  arrow symbol besides it. See also CURSOR_DRAG.
      CURSOR_CAN_DROP,
      --  Forbidden cursor. This is displayed during drag-and-drop operations if the hovered Control can't
      --  accept the drag-and-drop event.
      CURSOR_FORBIDDEN,
      --  Vertical resize cursor. Intended to be displayed when the hovered Control can be vertically resized
      --  using the mouse. See also CURSOR_VSPLIT.
      CURSOR_VSIZE,
      --  Horizontal resize cursor. Intended to be displayed when the hovered Control can be horizontally
      --  resized using the mouse. See also CURSOR_HSPLIT.
      CURSOR_HSIZE,
      --  Secondary diagonal resize cursor (top-right/bottom-left). Intended to be displayed when the hovered
      --  Control can be resized on both axes at once using the mouse.
      CURSOR_BDIAGSIZE,
      --  Main diagonal resize cursor (top-left/bottom-right). Intended to be displayed when the hovered
      --  Control can be resized on both axes at once using the mouse.
      CURSOR_FDIAGSIZE,
      --  Move cursor. Intended to be displayed when the hovered Control can be moved using the mouse.
      CURSOR_MOVE,
      --  Vertical split cursor. This is displayed when hovering a Control with splits that can be vertically
      --  resized using the mouse, such as VSplitContainer. On some cursor themes, this cursor may have the
      --  same appearance as CURSOR_VSIZE.
      CURSOR_VSPLIT,
      --  Horizontal split cursor. This is displayed when hovering a Control with splits that can be
      --  horizontally resized using the mouse, such as HSplitContainer. On some cursor themes, this cursor
      --  may have the same appearance as CURSOR_HSIZE.
      CURSOR_HSPLIT,
      --  Help cursor. On most cursor themes, this displays a question mark icon instead of the mouse cursor.
      --  Intended to be used when the user has requested help on the next element that will be clicked.
      CURSOR_HELP,
      --  Represents the size of the CursorShape enum.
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
      --  The native file dialog allows selecting one, and only one file.
     (FILE_DIALOG_MODE_OPEN_FILE,
      --  The native file dialog allows selecting multiple files.
      FILE_DIALOG_MODE_OPEN_FILES,
      --  The native file dialog only allows selecting a directory, disallowing the selection of any file.
      FILE_DIALOG_MODE_OPEN_DIR,
      --  The native file dialog allows selecting one file or directory.
      FILE_DIALOG_MODE_OPEN_ANY,
      --  The native file dialog will warn when a file exists.
      FILE_DIALOG_MODE_SAVE_FILE);
   for FileDialogMode use
     (FILE_DIALOG_MODE_OPEN_FILE => 0,
      FILE_DIALOG_MODE_OPEN_FILES => 1,
      FILE_DIALOG_MODE_OPEN_DIR => 2,
      FILE_DIALOG_MODE_OPEN_ANY => 3,
      FILE_DIALOG_MODE_SAVE_FILE => 4);
   for FileDialogMode'Size use 64;

   type WindowMode is
      --  Windowed mode, i.e. Window doesn't occupy the whole screen (unless set to the size of the screen).
     (WINDOW_MODE_WINDOWED,
      --  Minimized window mode, i.e. Window is not visible and available on window manager's window list.
      --  Normally happens when the minimize button is pressed.
      WINDOW_MODE_MINIMIZED,
      --  Maximized window mode, i.e. Window will occupy whole screen area except task bar and still display
      --  its borders. Normally happens when the maximize button is pressed.
      WINDOW_MODE_MAXIMIZED,
      --  Full screen mode with full multi-window support.
      --  Full screen window covers the entire display area of a screen and has no decorations. The display's
      --  video mode is not changed.
      --  On Android: This enables immersive mode.
      --  On macOS: A new desktop is used to display the running project.
      --  Note: Regardless of the platform, enabling full screen will change the window size to match the
      --  monitor's size. Therefore, make sure your project supports multiple resolutions
      --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) when enabling full screen mode.
      WINDOW_MODE_FULLSCREEN,
      --  A single window full screen mode. This mode has less overhead, but only one window can be open on a
      --  given screen at a time (opening a child window or application switching will trigger a full screen
      --  transition).
      --  Full screen window covers the entire display area of a screen and has no border or decorations. The
      --  display's video mode is not changed.
      --  Note: This mode might not work with screen recording software.
      --  On Android: This enables immersive mode.
      --  On Windows: Depending on video driver, full screen transition might cause screens to go black for a
      --  moment.
      --  On macOS: A new desktop is used to display the running project. Exclusive full screen mode prevents
      --  Dock and Menu from showing up when the mouse pointer is hovering the edge of the screen.
      --  On Linux (X11): Exclusive full screen mode bypasses compositor.
      --  On Linux (Wayland): Equivalent to WINDOW_MODE_FULLSCREEN.
      --  Note: Regardless of the platform, enabling full screen will change the window size to match the
      --  monitor's size. Therefore, make sure your project supports multiple resolutions
      --  ($DOCS_URL/tutorials/rendering/multiple_resolutions.html) when enabling full screen mode.
      WINDOW_MODE_EXCLUSIVE_FULLSCREEN);
   for WindowMode use
     (WINDOW_MODE_WINDOWED => 0,
      WINDOW_MODE_MINIMIZED => 1,
      WINDOW_MODE_MAXIMIZED => 2,
      WINDOW_MODE_FULLSCREEN => 3,
      WINDOW_MODE_EXCLUSIVE_FULLSCREEN => 4);
   for WindowMode'Size use 64;

   type ProgressState is
      --  Stops displaying progress and returns the button to its normal state.
     (PROGRESS_STATE_NOPROGRESS,
      --  The progress indicator shows an indeterminate progress.
      --  On Windows, the progress indicator does not grow in size, but cycles repeatedly along the length of
      --  the taskbar button by default.
      PROGRESS_STATE_INDETERMINATE,
      --  The progress indicator shows progress normally.
      PROGRESS_STATE_NORMAL,
      --  The progress indicator shows that an error has occurred.
      --  On Windows, the progress indicator turns red by default to show that an error has occurred in one of
      --  the windows that is broadcasting progress.
      PROGRESS_STATE_ERROR,
      --  The progress indicator shows it was paused.
      --  On Windows, the progress indicator turns yellow by default to show that progress is currently
      --  stopped in one of the windows but can be resumed by the user.
      PROGRESS_STATE_PAUSED);
   for ProgressState use
     (PROGRESS_STATE_NOPROGRESS => 0,
      PROGRESS_STATE_INDETERMINATE => 1,
      PROGRESS_STATE_NORMAL => 2,
      PROGRESS_STATE_ERROR => 3,
      PROGRESS_STATE_PAUSED => 4);
   for ProgressState'Size use 64;

   type WindowFlags is
      --  The window can't be resized by dragging its resize grip. It's still possible to resize the window
      --  using Window_Set_Size. This flag is ignored for full screen windows.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
     (WINDOW_FLAG_RESIZE_DISABLED,
      --  The window do not have native title bar and other decorations. This flag is ignored for full-screen
      --  windows.
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, and Windows.
      WINDOW_FLAG_BORDERLESS,
      --  The window is floating on top of all other windows. This flag is ignored for full-screen windows.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      WINDOW_FLAG_ALWAYS_ON_TOP,
      --  The window background can be transparent.
      --  Note: This flag has no effect if Is_Window_Transparency_Available returns false.
      --  Note: Transparency support is implemented on Linux (X11/Wayland), macOS, and Windows, but
      --  availability might vary depending on GPU driver, display manager, and compositor capabilities.
      --  Note: Transparency support is implemented on Android, but can only be enabled via
      --  ProjectSettings.display/window/per_pixel_transparency/allowed. This flag has no effect on Android.
      WINDOW_FLAG_TRANSPARENT,
      --  The window can't be focused. No-focus window will ignore all input, except mouse clicks.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      WINDOW_FLAG_NO_FOCUS,
      --  Window is part of menu or OptionButton dropdown. This flag can't be changed when the window is
      --  visible. An active popup window will exclusively receive all input, without stealing focus from its
      --  parent. Popup windows are automatically closed when uses click outside it, or when an application is
      --  switched. Popup window must have transient parent set (see Window_Set_Transient).
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, and Windows.
      WINDOW_FLAG_POPUP,
      --  Window content is expanded to the full size of the window. Unlike borderless window, the frame is
      --  left intact and can be used to resize the window, title bar is transparent, but have
      --  minimize/maximize/close buttons.
      --  Use Window_Set_Window_Buttons_Offset to adjust minimize/maximize/close buttons offset.
      --  Use Window_Get_Safe_Title_Margins to determine area under the title bar that is not covered by
      --  decorations.
      --  Note: This flag is implemented only on macOS.
      WINDOW_FLAG_EXTEND_TO_TITLE,
      --  All mouse events are passed to the underlying window of the same application.
      --  Note: This flag is implemented on Linux (X11/Wayland), macOS, and Windows.
      WINDOW_FLAG_MOUSE_PASSTHROUGH,
      --  Window style is overridden, forcing sharp corners.
      --  Note: This flag is implemented only on Windows (11).
      WINDOW_FLAG_SHARP_CORNERS,
      --  Window is excluded from screenshots taken by Screen_Get_Image, Screen_Get_Image_Rect, and
      --  Screen_Get_Pixel.
      --  Note: This flag is implemented on macOS and Windows (10, 20H1).
      --  Note: Setting this flag will prevent standard screenshot methods from capturing a window image, but
      --  does NOT guarantee that other apps won't be able to capture an image. It should not be used as a DRM
      --  or security measure.
      WINDOW_FLAG_EXCLUDE_FROM_CAPTURE,
      --  Signals the window manager that this window is supposed to be an implementation-defined "popup"
      --  (usually a floating, borderless, untileable and immovable child window).
      --  Note: This flag is implemented on Linux (Wayland).
      WINDOW_FLAG_POPUP_WM_HINT,
      --  Window minimize button is disabled.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      WINDOW_FLAG_MINIMIZE_DISABLED,
      --  Window maximize button is disabled.
      --  Note: This flag is implemented on Linux (X11), macOS, and Windows.
      WINDOW_FLAG_MAXIMIZE_DISABLED,
      --  Represents the size of the WindowFlags enum.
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
      --  Sent when the mouse pointer enters the window.
     (WINDOW_EVENT_MOUSE_ENTER,
      --  Sent when the mouse pointer exits the window.
      WINDOW_EVENT_MOUSE_EXIT,
      --  Sent when the window grabs focus.
      WINDOW_EVENT_FOCUS_IN,
      --  Sent when the window loses focus.
      WINDOW_EVENT_FOCUS_OUT,
      --  Sent when the user has attempted to close the window (e.g. close button is pressed).
      WINDOW_EVENT_CLOSE_REQUEST,
      --  Sent when the device "Back" button is pressed.
      --  Note: This event is implemented only on Android.
      WINDOW_EVENT_GO_BACK_REQUEST,
      --  Sent when the window is moved to the display with different DPI, or display DPI is changed.
      --  Note: This flag is implemented only on macOS and Linux (Wayland).
      WINDOW_EVENT_DPI_CHANGE,
      --  Sent when the window title bar decoration is changed (e.g. WINDOW_FLAG_EXTEND_TO_TITLE is set or
      --  window entered/exited full screen mode).
      --  Note: This flag is implemented only on macOS.
      WINDOW_EVENT_TITLEBAR_CHANGE,
      --  Sent when the window has been forcibly closed by the display server. The window will immediately
      --  hide and clean any internal rendering references.
      --  Note: This flag is implemented only on Linux (Wayland).
      WINDOW_EVENT_FORCE_CLOSE,
      --  Sent when the output max linear value returned by Window.Get_Output_Max_Linear_Value has changed.
      --  This occurs when HDR output is enabled or disabled and when any HDR output luminance values of the
      --  window have changed, such as when the player adjusts their screen brightness setting or moves the
      --  window to a different screen.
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
      --  Top-left edge of a window.
     (WINDOW_EDGE_TOP_LEFT,
      --  Top edge of a window.
      WINDOW_EDGE_TOP,
      --  Top-right edge of a window.
      WINDOW_EDGE_TOP_RIGHT,
      --  Left edge of a window.
      WINDOW_EDGE_LEFT,
      --  Right edge of a window.
      WINDOW_EDGE_RIGHT,
      --  Bottom-left edge of a window.
      WINDOW_EDGE_BOTTOM_LEFT,
      --  Bottom edge of a window.
      WINDOW_EDGE_BOTTOM,
      --  Bottom-right edge of a window.
      WINDOW_EDGE_BOTTOM_RIGHT,
      --  Represents the size of the WindowResizeEdge enum.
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
      --  User activates a toast notification through a click or touch.
     (NOTIFICATION_ACTIVATED,
      --  A toast notification expires or is explicitly dismissed by the user.
      NOTIFICATION_DISMISSED,
      --  Attempts to raise a toast notification failed.
      NOTIFICATION_FAILED);
   for NotificationStatus use
     (NOTIFICATION_ACTIVATED => 0,
      NOTIFICATION_DISMISSED => 1,
      NOTIFICATION_FAILED => 2);
   for NotificationStatus'Size use 64;

   type VSyncMode is
      --  No vertical synchronization, which means the engine will display frames as fast as possible (tearing
      --  may be visible). Framerate is unlimited (regardless of Engine.max_fps).
      --  [note]Since the framerate may reach very high values, this can lead to audible coil whine depending
      --  on the hardware. To avoid this, cap the framerate with Engine.max_fps (lower values result in less
      --  coil whine).[/note]
     (VSYNC_DISABLED,
      --  Default vertical synchronization mode, the image is displayed only on vertical blanking intervals
      --  (no tearing is visible). Framerate is limited by the monitor refresh rate (regardless of
      --  Engine.max_fps).
      VSYNC_ENABLED,
      --  Behaves like VSYNC_DISABLED when the framerate drops below the screen's refresh rate to reduce
      --  stuttering (tearing may be visible). Otherwise, vertical synchronization is enabled to avoid
      --  tearing. Framerate is limited by the monitor refresh rate (regardless of Engine.max_fps). Behaves
      --  like VSYNC_ENABLED when using the Compatibility rendering method.
      VSYNC_ADAPTIVE,
      --  Displays the most recent image in the queue on vertical blanking intervals, while rendering to the
      --  other images (no tearing is visible). Framerate is unlimited (regardless of Engine.max_fps).
      --  Although not guaranteed, the images can be rendered as fast as possible, which may reduce input lag
      --  (also called "Fast" V-Sync mode). VSYNC_MAILBOX works best when at least twice as many frames as the
      --  display refresh rate are rendered. Behaves like VSYNC_ENABLED when using the Compatibility rendering
      --  method.
      --  [note]Since the framerate may reach very high values, this can lead to audible coil whine depending
      --  on the hardware. To avoid this, cap the framerate with Engine.max_fps (lower values result in less
      --  coil whine).[/note]
      VSYNC_MAILBOX);
   for VSyncMode use
     (VSYNC_DISABLED => 0,
      VSYNC_ENABLED => 1,
      VSYNC_ADAPTIVE => 2,
      VSYNC_MAILBOX => 3);
   for VSyncMode'Size use 64;

   type HandleType is
      --  Display handle:
      --  - Linux (X11): X11::Display* for the display.
      --  - Linux (Wayland): wl_display for the display.
      --  - Android: EGLDisplay for the display.
     (DISPLAY_HANDLE,
      --  Window handle:
      --  - Windows: HWND for the window.
      --  - Linux (X11): X11::Window* for the window.
      --  - Linux (Wayland): wl_surface for the window.
      --  - macOS: NSWindow* for the window.
      --  - iOS: UIViewController* for the view controller.
      --  - Android: jObject for the activity.
      WINDOW_HANDLE,
      --  Window view:
      --  - Windows: HDC for the window (only with the Compatibility renderer).
      --  - macOS: NSView* for the window main view.
      --  - iOS: UIView* for the window main view.
      WINDOW_VIEW,
      --  OpenGL context (only with the Compatibility renderer):
      --  - Windows: HGLRC for the window (native GL), or EGLContext for the window (ANGLE).
      --  - Linux (X11): GLXContext* for the window.
      --  - Linux (Wayland): EGLContext for the window.
      --  - macOS: NSOpenGLContext* for the window (native GL), or EGLContext for the window (ANGLE).
      --  - Android: EGLContext for the window.
      OPENGL_CONTEXT,
      --  - Windows: EGLDisplay for the window (ANGLE).
      --  - macOS: EGLDisplay for the window (ANGLE).
      --  - Linux (Wayland): EGLDisplay for the window.
      EGL_DISPLAY,
      --  - Windows: EGLConfig for the window (ANGLE).
      --  - macOS: EGLConfig for the window (ANGLE).
      --  - Linux (Wayland): EGLConfig for the window.
      EGL_CONFIG,
      --  The GLX VisualID for the window.
      --  Note: Only available on Linux when using X11.
      GLX_VISUALID,
      --  The GLXFBConfig for the window.
      --  Note: Only available on Linux when using X11.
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
      --  Utterance has begun to be spoken.
     (TTS_UTTERANCE_STARTED,
      --  Utterance was successfully finished.
      TTS_UTTERANCE_ENDED,
      --  Utterance was canceled, or TTS service was unable to process it.
      TTS_UTTERANCE_CANCELED,
      --  Utterance reached a word or sentence boundary.
      TTS_UTTERANCE_BOUNDARY);
   for TTSUtteranceEvent use
     (TTS_UTTERANCE_STARTED => 0,
      TTS_UTTERANCE_ENDED => 1,
      TTS_UTTERANCE_CANCELED => 2,
      TTS_UTTERANCE_BOUNDARY => 3);
   for TTSUtteranceEvent'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return DisplayServer;

   --  Returns true if the specified Feature is supported by the current DisplayServer, false otherwise.
   function Has_Feature
     (Self          : Godot.DisplayServer.DisplayServer;
      Feature_Value : Godot.DisplayServer.Feature) return Boolean;

   --  Returns the name of the DisplayServer currently in use. Most operating systems only have a single
   --  DisplayServer, but Linux has access to more than one DisplayServer (currently X11 and Wayland).
   --  The names of built-in display servers are Windows, macOS, X11 (Linux), Wayland (Linux), Android, iOS, web
   --  (HTML5), and headless (when started with the --headless command line argument
   --  ($DOCS_URL/tutorials/editor/command_line_tutorial.html)).
   function Get_Name (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Sets native help system search callbacks.
   --  Search_Callback has the following arguments: String search_string, int result_limit and return a
   --  Dictionary with "key, display name" pairs for the search results. Called when the user enters search terms
   --  in the Help menu.
   --  Action_Callback has the following arguments: String key. Called when the user selects a search result in
   --  the Help menu.
   --  Note: This method is implemented only on macOS.
   procedure Help_Set_Search_Callbacks
     (Self            : Godot.DisplayServer.DisplayServer;
      Search_Callback : Godot.Callable;
      Action_Callback : Godot.Callable);

   --  Registers callables to emit when the menu is respectively about to show or closed. Callback methods should
   --  have zero arguments.
   procedure Global_Menu_Set_Popup_Callbacks
     (Self           : Godot.DisplayServer.DisplayServer;
      Menu_Root      : Godot.GString;
      Open_Callback  : Godot.Callable;
      Close_Callback : Godot.Callable);

   --  Adds an item that will act as a submenu of the global menu Menu_Root. The Submenu argument is the ID of
   --  the global menu root that will be shown when the item is clicked.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   function Global_Menu_Add_Submenu_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Label     : Godot.GString;
      Submenu   : Godot.GString;
      Index     : Integer := -1) return Integer;

   --  Adds a new item with text Label to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   function Global_Menu_Add_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new checkable item with text Label to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   function Global_Menu_Add_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new item with text Label and icon Icon to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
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

   --  Adds a new checkable item with text Label and icon Icon to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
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

   --  Adds a new radio-checkable item with text Label to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and
   --  must be checked/unchecked manually. See Global_Menu_Set_Item_Checked for more info on how to control it.
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   function Global_Menu_Add_Radio_Check_Item
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Label        : Godot.GString;
      Callback     : Godot.Callable := Godot.Empty;
      Key_Callback : Godot.Callable := Godot.Empty;
      Tag          : Godot.Variant := Godot.NIL;
      Accelerator  : Godot.Global_Scope.Key := Godot.Global_Scope.KEY_NONE;
      Index        : Integer := -1) return Integer;

   --  Adds a new radio-checkable item with text Label and icon Icon to the global menu with ID Menu_Root.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  An Accelerator can optionally be defined, which is a keyboard shortcut that can be pressed to trigger the
   --  menu button even if it's not currently open. The Accelerator is generally a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: Radio-checkable items just display a checkmark, but don't have any built-in checking behavior and
   --  must be checked/unchecked manually. See Global_Menu_Set_Item_Checked for more info on how to control it.
   --  Note: The Callback and Key_Callback Callables need to accept exactly one Variant parameter, the parameter
   --  passed to the Callables will be the value passed to Tag.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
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

   --  Adds a new item with text Label to the global menu with ID Menu_Root.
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
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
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

   --  Adds a separator between items to the global menu with ID Menu_Root. Separators also occupy an index.
   --  Returns index of the inserted item, it's not guaranteed to be the same as Index value.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   function Global_Menu_Add_Separator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Index     : Integer := -1) return Integer;

   --  Returns the index of the item with the specified Text. Indices are automatically assigned to each item by
   --  the engine, and cannot be set manually.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Index_From_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Text      : Godot.GString) return Integer;

   --  Returns the index of the item with the specified Tag. Indices are automatically assigned to each item by
   --  the engine, and cannot be set manually.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Index_From_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Tag       : Godot.Variant) return Integer;

   --  Returns true if the item at index Idx is checked.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Is_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx is checkable in some way, i.e. if it has a checkbox or radio button.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Is_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx has radio button-style checkability.
   --  Note: This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Is_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   --  Returns the callback of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable;

   --  Returns the callback of the item accelerator at index Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Key_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Callable;

   --  Returns the metadata of the specified item, which might be of any type. You can set it with
   --  Global_Menu_Set_Item_Tag, which provides a simple way of assigning context data to items.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Variant;

   --  Returns the text of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   --  Returns the submenu ID of the item at index Idx. See Global_Menu_Add_Submenu_Item for more info on how to
   --  add a submenu.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   --  Returns the accelerator of the item at index Idx. Accelerators are special combinations of keys that
   --  activate the item, no matter which control is focused.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Global_Scope.Key;

   --  Returns true if the item at index Idx is disabled. When it is disabled it can't be selected, or its action
   --  invoked.
   --  See Global_Menu_Set_Item_Disabled for more info on how to disable an item.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Is_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   --  Returns true if the item at index Idx is hidden.
   --  See Global_Menu_Set_Item_Hidden for more info on how to hide an item.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Is_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Boolean;

   --  Returns the tooltip associated with the specified index Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.GString;

   --  Returns the state of a multistate item. See Global_Menu_Add_Multistate_Item for details.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   --  Returns number of states of a multistate item. See Global_Menu_Add_Multistate_Item for details.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Max_States
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   --  Returns the icon of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Godot.Texture2D.Texture2D'Class;

   --  Returns the horizontal offset of the item at the given Idx.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer) return Integer;

   --  Sets the checkstate status of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Checked
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checked   : Boolean);

   --  Sets whether the item at index Idx has a checkbox. If false, sets the type of the item to plain text.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);

   --  Sets the type of the item at the specified index Idx to radio button. If false, sets the type of the item
   --  to plain text.
   --  Note: This is purely cosmetic; you must add the logic for checking/unchecking items in radio groups.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Radio_Checkable
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Checkable : Boolean);

   --  Sets the callback of the item at index Idx. Callback is emitted when an item is pressed.
   --  Note: The Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);

   --  Sets the callback of the item at index Idx. The callback is emitted when an item is hovered.
   --  Note: The Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Hover_Callbacks
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Callback  : Godot.Callable);

   --  Sets the callback of the item at index Idx. Callback is emitted when its accelerator is activated.
   --  Note: The Key_Callback Callable needs to accept exactly one Variant parameter, the parameter passed to the
   --  Callable will be the value passed to the tag parameter when the menu item was created.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Key_Callback
     (Self         : Godot.DisplayServer.DisplayServer;
      Menu_Root    : Godot.GString;
      Idx          : Integer;
      Key_Callback : Godot.Callable);

   --  Sets the metadata of an item, which may be of any type. You can later get it with
   --  Global_Menu_Get_Item_Tag, which provides a simple way of assigning context data to items.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Tag
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tag       : Godot.Variant);

   --  Sets the text of the item at index Idx.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Text
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Text      : Godot.GString);

   --  Sets the submenu of the item at index Idx. The submenu is the ID of a global menu root that would be shown
   --  when the item is clicked.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Submenu
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Submenu   : Godot.GString);

   --  Sets the accelerator of the item at index Idx. Keycode can be a single Key, or a combination of
   --  KeyModifierMasks and Keys using bitwise OR such as KEY_MASK_CTRL | KEY_A (Ctrl + A).
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Accelerator
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Keycode   : Godot.Global_Scope.Key);

   --  Enables/disables the item at index Idx. When it is disabled, it can't be selected and its action can't be
   --  invoked.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Disabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Disabled  : Boolean);

   --  Hides/shows the item at index Idx. When it is hidden, an item does not appear in a menu and its action
   --  cannot be invoked.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Hidden
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Hidden    : Boolean);

   --  Sets the String tooltip of the item at the specified index Idx.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Tooltip
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Tooltip   : Godot.GString);

   --  Sets the state of a multistate item. See Global_Menu_Add_Multistate_Item for details.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_State
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      State     : Integer);

   --  Sets number of state of a multistate item. See Global_Menu_Add_Multistate_Item for details.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Max_States
     (Self       : Godot.DisplayServer.DisplayServer;
      Menu_Root  : Godot.GString;
      Idx        : Integer;
      Max_States : Integer);

   --  Replaces the Texture2D icon of the specified Idx.
   --  Note: This method is implemented only on macOS.
   --  Note: This method is not supported by macOS "_dock" menu items.
   procedure Global_Menu_Set_Item_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Icon      : Godot.Texture2D.Texture2D'Class);

   --  Sets the horizontal offset of the item at the given Idx.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Set_Item_Indentation_Level
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer;
      Level     : Integer);

   --  Returns number of items in the global menu with ID Menu_Root.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_Item_Count
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString) return Integer;

   --  Removes the item at index Idx from the global menu Menu_Root.
   --  Note: The indices of items after the removed item will be shifted by one.
   --  Note: This method is implemented only on macOS.
   procedure Global_Menu_Remove_Item
     (Self      : Godot.DisplayServer.DisplayServer;
      Menu_Root : Godot.GString;
      Idx       : Integer);

   --  Removes all items from the global menu with ID Menu_Root.
   --  Note: This method is implemented only on macOS.
   --  Supported system menu IDs:
   --
   --    "_main" - Main menu (macOS).
   --    "_dock" - Dock popup menu (macOS).
   --    "_apple" - Apple menu (macOS, custom items added before "Services").
   --    "_window" - Window menu (macOS, custom items added after "Bring All to Front").
   --    "_help" - Help menu (macOS).
   procedure Global_Menu_Clear (Self : Godot.DisplayServer.DisplayServer; Menu_Root : Godot.GString);

   --  Returns Dictionary of supported system menu IDs and names.
   --  Note: This method is implemented only on macOS.
   function Global_Menu_Get_System_Menu_Roots (Self : Godot.DisplayServer.DisplayServer) return Godot.Dictionary;

   --  Returns true if the synthesizer is generating speech, or have utterance waiting in the queue.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   function Tts_Is_Speaking (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns true if the synthesizer is in a paused state.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   function Tts_Is_Paused (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns an Array of voice information dictionaries.
   --  Each Dictionary contains two String entries:
   --  - name is voice name.
   --  - id is voice identifier.
   --  - language is language code in lang_Variant format. The lang part is a 2 or 3-letter code based on the
   --  ISO-639 standard, in lowercase. The [code skip-lint]Variant[/code] part is an engine-dependent string
   --  describing country, region or/and dialect.
   --  Note that Godot depends on system libraries for text-to-speech functionality. These libraries are
   --  installed by default on Windows and macOS, but not on all Linux distributions. If they are not present,
   --  this method will return an empty list. This applies to both Godot users on Linux, as well as end-users on
   --  Linux running Godot games that use text-to-speech.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   --  Godot types: the result is Array[Dictionary].
   function Tts_Get_Voices (Self : Godot.DisplayServer.DisplayServer) return Godot.GArray;

   --  Returns a PackedStringArray of voice identifiers for the Language.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   function Tts_Get_Voices_For_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Language : Godot.GString) return Godot.PackedStringArray;

   --  Adds an utterance to the queue. If Interrupt is true, the queue is cleared first.
   --  - Voice identifier is one of the "id" values returned by Tts_Get_Voices or one of the values returned by
   --  Tts_Get_Voices_For_Language.
   --  - Volume ranges from 0 (lowest) to 100 (highest).
   --  - Pitch ranges from 0.0 (lowest) to 2.0 (highest), 1.0 is default pitch for the current voice.
   --  - Rate ranges from 0.1 (lowest) to 10.0 (highest), 1.0 is a normal speaking rate. Other values act as a
   --  percentage relative.
   --  - Utterance_Id is passed as a parameter to the callback functions.
   --  Note: On Windows and Linux (X11/Wayland), utterance Text can use SSML markup. SSML support is engine and
   --  voice dependent. If the engine does not support SSML, you should strip out all XML markup before calling
   --  Tts_Speak.
   --  Note: The granularity of pitch, rate, and volume is engine and voice dependent. Values may be truncated.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   procedure Tts_Speak
     (Self         : Godot.DisplayServer.DisplayServer;
      Text         : Godot.GString;
      Voice        : Godot.GString;
      Volume       : Integer := 50;
      Pitch        : Float := 1.0;
      Rate         : Float := 1.0;
      Utterance_Id : Long_Long_Integer := 0;
      Interrupt    : Boolean := False);

   --  Puts the synthesizer into a paused state.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   procedure Tts_Pause (Self : Godot.DisplayServer.DisplayServer);

   --  Resumes the synthesizer if it was paused.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   procedure Tts_Resume (Self : Godot.DisplayServer.DisplayServer);

   --  Stops synthesis in progress and removes all utterances from the queue.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   procedure Tts_Stop (Self : Godot.DisplayServer.DisplayServer);

   --  Adds a callback, which is called when the utterance has started, finished, canceled or reached a text
   --  boundary.
   --  - TTS_UTTERANCE_STARTED, TTS_UTTERANCE_ENDED, and TTS_UTTERANCE_CANCELED callable's method should take one
   --  int parameter, the utterance ID.
   --  - TTS_UTTERANCE_BOUNDARY callable's method should take two int parameters, the index of the character and
   --  the utterance ID.
   --  Note: The granularity of the boundary callbacks is engine dependent.
   --  Note: This method is implemented on Android, iOS, Web, Linux (X11/Wayland), macOS, and Windows.
   procedure Tts_Set_Utterance_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Event          : Godot.DisplayServer.TTSUtteranceEvent;
      Callable_Value : Godot.Callable);

   --  Returns true if OS supports dark mode.
   --  Note: This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
   function Is_Dark_Mode_Supported (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns true if OS is using dark mode.
   --  Note: This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
   function Is_Dark_Mode (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns OS theme accent color. Returns Color(0, 0, 0, 0), if accent color is unknown.
   --  Note: This method is implemented on macOS, Windows, Android, and Linux (X11/Wayland).
   function Get_Accent_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color;

   --  Returns the OS theme base color (default control background). Returns Color(0, 0, 0, 0) if the base color
   --  is unknown.
   --  Note: This method is implemented on macOS, Windows, and Android.
   function Get_Base_Color (Self : Godot.DisplayServer.DisplayServer) return Godot.Color;

   --  Sets the callback that should be called when the system's theme settings are changed. Callable should
   --  accept zero arguments.
   --  Note: This method is implemented on Android, iOS, macOS, Windows, and Linux (X11/Wayland).
   procedure Set_System_Theme_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable);

   --  Sets the current mouse mode. See also Mouse_Get_Mode.
   procedure Mouse_Set_Mode (Self : Godot.DisplayServer.DisplayServer; Mouse_Mode : Godot.DisplayServer.MouseMode);

   --  Returns the current mouse mode. See also Mouse_Set_Mode.
   function Mouse_Get_Mode (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.MouseMode;

   --  Sets the mouse cursor position to the given Position relative to an origin at the upper left corner of the
   --  currently focused game Window Manager window.
   --  Note: Warp_Mouse is only supported on Windows, macOS, and Linux (X11/Wayland). It has no effect on
   --  Android, iOS, and Web.
   procedure Warp_Mouse (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i);

   --  Returns the mouse cursor's current position in screen coordinates.
   function Mouse_Get_Position (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i;

   --  Returns the current state of mouse buttons (whether each button is pressed) as a bitmask. If multiple
   --  mouse buttons are pressed at the same time, the bits are added together. Equivalent to
   --  Input.Get_Mouse_Button_Mask.
   function Mouse_Get_Button_State
     (Self : Godot.DisplayServer.DisplayServer) return Godot.Global_Scope.MouseButtonMask;

   --  Sets the user's clipboard content to the given string.
   procedure Clipboard_Set (Self : Godot.DisplayServer.DisplayServer; Clipboard : Godot.GString);

   --  Returns the user's clipboard as a string if possible.
   function Clipboard_Get (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Returns the user's clipboard as an image if possible.
   --  Note: This method uses the copied pixel data, e.g. from an image editing software or a web browser, not an
   --  image file copied from file explorer.
   function Clipboard_Get_Image (Self : Godot.DisplayServer.DisplayServer) return Godot.Image.Image'Class;

   --  Returns true if there is a text content on the user's clipboard.
   function Clipboard_Has (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns true if there is an image content on the user's clipboard.
   function Clipboard_Has_Image (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Sets the user's primary (https://unix.stackexchange.com/questions/139191/whats-the-difference-between-prim
   --  ary-selection-and-clipboard-buffer) clipboard content to the given string. This is the clipboard that is
   --  set when the user selects text in any application, rather than when pressing Ctrl + C. The clipboard data
   --  can then be pasted by clicking the middle mouse button in any application that supports the primary
   --  clipboard mechanism.
   --  Note: This method is only implemented on Linux (X11/Wayland).
   procedure Clipboard_Set_Primary (Self : Godot.DisplayServer.DisplayServer; Clipboard_Primary : Godot.GString);

   --  Returns the user's primary (https://unix.stackexchange.com/questions/139191/whats-the-difference-between-p
   --  rimary-selection-and-clipboard-buffer) clipboard as a string if possible. This is the clipboard that is
   --  set when the user selects text in any application, rather than when pressing Ctrl + C. The clipboard data
   --  can then be pasted by clicking the middle mouse button in any application that supports the primary
   --  clipboard mechanism.
   --  Note: This method is only implemented on Linux (X11/Wayland).
   function Clipboard_Get_Primary (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Returns an Array of Rect2, each of which is the bounding rectangle for a display cutout or notch. These
   --  are non-functional areas on edge-to-edge screens used by cameras and sensors. Returns an empty array if
   --  the device does not have cutouts. See also Get_Display_Safe_Area.
   --  Note: The returned rectangles are relative to the physical screen and not the virtual desktop.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: Currently only implemented on Android and macOS. Other platforms will return an empty array even if
   --  they do have display cutouts or notches.
   --  Godot types: the result is Array[Rect2].
   function Get_Display_Cutouts
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.GArray;

   --  Returns the unobscured area of the display where interactive controls should be rendered. See also
   --  Get_Display_Cutouts.
   --  Note: The returned rectangle is relative to the physical screen and not the virtual desktop.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: Currently only implemented on Android, iOS, and macOS. On other platforms,
   --  screen_get_usable_rect(SCREEN_OF_MAIN_WINDOW) will be returned as a fallback. See also
   --  Screen_Get_Usable_Rect.
   function Get_Display_Safe_Area
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i;

   --  Returns the number of displays available.
   --  Note: This method is implemented on Linux (X11 and Wayland), macOS, and Windows. On other platforms, this
   --  method always returns 1.
   function Get_Screen_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns the index of the primary screen.
   --  Note: This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always
   --  returns 0.
   function Get_Primary_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns the index of the screen containing the window with the keyboard focus, or the primary screen if
   --  there's no focused window.
   --  Note: This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always
   --  returns the primary screen.
   function Get_Keyboard_Focus_Screen (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns the index of the screen that overlaps the most with the given rectangle. Returns INVALID_SCREEN if
   --  the rectangle doesn't overlap with any screen or has no area.
   function Get_Screen_From_Rect (Self : Godot.DisplayServer.DisplayServer; Rect : Godot.Rect2) return Integer;

   --  Returns the screen's top-left corner position in pixels. Returns Vector2i.ZERO if Screen is invalid. On
   --  multi-monitor setups, the screen position is relative to the virtual desktop area. On multi-monitor setups
   --  with different screen resolutions or orientations, the origin might be located outside any display like
   --  this:
   --
   --    * (0, 0)        +-------+
   --                    |       |
   --    +-------------+ |       |
   --    |             | |       |
   --    |             | |       |
   --    +-------------+ +-------+
   --
   --  See also Screen_Get_Size.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   function Screen_Get_Position
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Vector2i;

   --  Returns the screen's size in pixels. See also Screen_Get_Position and Screen_Get_Usable_Rect. Returns
   --  Vector2i.ZERO if Screen is invalid.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   function Screen_Get_Size (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Godot.Vector2i;

   --  Returns the portion of the screen that is not obstructed by a status bar in pixels. See also
   --  Screen_Get_Size.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always
   --  returns Rect2i(screen_get_position(screen), screen_get_size(screen)).
   function Screen_Get_Usable_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Rect2i;

   --  Returns the dots per inch density of the specified screen. Returns platform specific default value if
   --  Screen is invalid.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: On macOS, returned value is inaccurate if fractional display scaling mode is used.
   --  Note: On Android devices, the actual screen densities are grouped into six generalized densities:
   --
   --       ldpi - 120 dpi
   --       mdpi - 160 dpi
   --       hdpi - 240 dpi
   --      xhdpi - 320 dpi
   --     xxhdpi - 480 dpi
   --    xxxhdpi - 640 dpi
   --
   --  Note: This method is implemented on Android, iOS, Linux (X11/Wayland), macOS, Web, and Windows. On other
   --  platforms, this method always returns 72.
   function Screen_Get_Dpi (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Integer;

   --  Returns the scale factor of the specified screen by index. Returns 1.0 if Screen is invalid. See also
   --  Screen_Get_Max_Scale.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: On macOS, the returned value is 2.0 for hiDPI (Retina) screens, and 1.0 for all other cases.
   --  Note: On Linux (Wayland), the returned value is accurate only when Screen is SCREEN_OF_MAIN_WINDOW. Due to
   --  API limitations, passing a direct index will return a rounded-up integer, if the screen has a fractional
   --  scale (e.g. 1.25 would get rounded up to 2.0).
   --  Note: This method is implemented on Android, iOS, Web, macOS, Linux, and Windows. On other platforms, this
   --  method always returns 1.0.
   function Screen_Get_Scale (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float;

   --  Returns true if touch events are available (Android or iOS), the capability is detected on the Web
   --  platform or if ProjectSettings.input_devices/pointing/emulate_touch_from_mouse is true.
   function Is_Touchscreen_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns the greatest scale factor of all screens. See also Screen_Get_Scale.
   --  Note: On macOS, the returned value is 2.0 if there is at least one hiDPI (Retina) screen in the system,
   --  and 1.0 in all other cases.
   function Screen_Get_Max_Scale (Self : Godot.DisplayServer.DisplayServer) return Float;

   --  Returns the current refresh rate of the specified screen. When V-Sync is enabled, this returns the maximum
   --  framerate the project can effectively reach. Returns -1.0 if Screen is invalid or the DisplayServer fails
   --  to find the refresh rate for the specified screen.
   --  To fallback to a default refresh rate if the method fails, try:
   --
   --    var refresh_rate = DisplayServer.screen_get_refresh_rate()
   --    if refresh_rate < 0:
   --        refresh_rate = 60.0
   --
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Android, iOS, macOS, Linux (X11 and Wayland), and Windows. On other
   --  platforms, this method always returns -1.0.
   function Screen_Get_Refresh_Rate (Self : Godot.DisplayServer.DisplayServer; Screen : Integer := -1) return Float;

   --  Returns the color of the pixel at the given screen Position. On multi-monitor setups, the screen position
   --  is relative to the virtual desktop area.
   --  Note: This method is implemented on Linux (X11, excluding XWayland), macOS, and Windows. On other
   --  platforms, this method always returns Color(0, 0, 0, 1).
   --  Note: On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this
   --  method returns a color from a screenshot that will not include other application windows or OS elements
   --  not related to the application.
   function Screen_Get_Pixel (Self : Godot.DisplayServer.DisplayServer; Position : Godot.Vector2i) return Godot.Color;

   --  Returns a screenshot of the Screen. Returns null if Screen is invalid or the DisplayServer fails to
   --  capture screenshot.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Linux (X11, excluding XWayland), macOS, and Windows. On other
   --  platforms, this method always returns null.
   --  Note: On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this
   --  method returns a screenshot that will not include other application windows or OS elements not related to
   --  the application.
   function Screen_Get_Image
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.Image.Image'Class;

   --  Returns a screenshot of the screen region defined by Rect. Returns null if Rect is outside screen bounds
   --  or the DisplayServer fails to capture screenshot.
   --  Note: This method is implemented on macOS and Windows. On other platforms, this method always returns
   --  null.
   --  Note: On macOS, this method requires the "Screen Recording" permission. If permission is not granted, this
   --  method returns a screenshot that will not include other application windows or OS elements not related to
   --  the application.
   function Screen_Get_Image_Rect
     (Self : Godot.DisplayServer.DisplayServer;
      Rect : Godot.Rect2i) return Godot.Image.Image'Class;

   --  Sets the Screen's Orientation. See also Screen_Get_Orientation.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Android and iOS.
   --  Note: On iOS, this method has no effect if ProjectSettings.display/window/handheld/orientation is not set
   --  to SCREEN_SENSOR.
   procedure Screen_Set_Orientation
     (Self        : Godot.DisplayServer.DisplayServer;
      Orientation : Godot.DisplayServer.ScreenOrientation;
      Screen      : Integer := -1);

   --  Returns the Screen's current orientation. See also Screen_Set_Orientation. Returns SCREEN_LANDSCAPE if
   --  Screen is invalid.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Android and iOS. On other platforms, this method always returns
   --  SCREEN_LANDSCAPE.
   function Screen_Get_Orientation
     (Self   : Godot.DisplayServer.DisplayServer;
      Screen : Integer := -1) return Godot.DisplayServer.ScreenOrientation;

   --  Sets whether the screen should never be turned off by the operating system's power-saving measures. See
   --  also Screen_Is_Kept_On.
   procedure Screen_Set_Keep_On (Self : Godot.DisplayServer.DisplayServer; Enable : Boolean);

   --  Returns true if the screen should never be turned off by the operating system's power-saving measures. See
   --  also Screen_Set_Keep_On.
   function Screen_Is_Kept_On (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns the list of Godot window IDs belonging to this process.
   --  Note: Native dialogs are not included in this list.
   function Get_Window_List (Self : Godot.DisplayServer.DisplayServer) return Godot.PackedInt32Array;

   --  Returns the ID of the window at the specified screen Position (in pixels). On multi-monitor setups, the
   --  screen position is relative to the virtual desktop area. On multi-monitor setups with different screen
   --  resolutions or orientations, the origin may be located outside any display like this:
   --
   --    * (0, 0)        +-------+
   --                    |       |
   --    +-------------+ |       |
   --    |             | |       |
   --    |             | |       |
   --    +-------------+ +-------+
   function Get_Window_At_Screen_Position
     (Self     : Godot.DisplayServer.DisplayServer;
      Position : Godot.Vector2i) return Integer;

   --  Returns internal structure pointers for use in plugins.
   --  Note: This method is implemented on Android, Linux (X11/Wayland), macOS, and Windows.
   function Window_Get_Native_Handle
     (Self        : Godot.DisplayServer.DisplayServer;
      Handle_Type : Godot.DisplayServer.HandleType;
      Window_Id   : Integer := 0) return Long_Long_Integer;

   --  Returns ID of the active popup window, or INVALID_WINDOW_ID if there is none.
   function Window_Get_Active_Popup (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Sets the bounding box of control, or menu item that was used to open the popup window, in the screen
   --  coordinate system. Clicking this area will not auto-close this popup.
   procedure Window_Set_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer;
      Rect   : Godot.Rect2i);

   --  Returns the bounding box of control, or menu item that was used to open the popup window, in the screen
   --  coordinate system.
   function Window_Get_Popup_Safe_Rect
     (Self   : Godot.DisplayServer.DisplayServer;
      Window : Integer) return Godot.Rect2i;

   --  Sets the title of the given window to Title.
   --  Note: It's recommended to change this value using Window.title instead.
   --  Note: Avoid changing the window title every frame, as this can cause performance issues on certain window
   --  managers. Try to change the window title only a few times per second at most.
   procedure Window_Set_Title
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0);

   --  Returns the estimated window title bar size (including text and window buttons) for the window specified
   --  by Window_Id (in pixels). This method does not change the window title.
   --  Note: This method is implemented on macOS and Windows.
   function Window_Get_Title_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Title     : Godot.GString;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Sets a polygonal region of the window which accepts mouse events. Mouse events outside the region will be
   --  passed through.
   --  Passing an empty array will disable passthrough support (all mouse events will be intercepted by the
   --  window, which is the default behavior).
   --
   --    # Set region, using Path2D node.
   --    DisplayServer.window_set_mouse_passthrough($Path2D.curve.get_baked_points())
   --
   --    # Set region, using Polygon2D node.
   --    DisplayServer.window_set_mouse_passthrough($Polygon2D.polygon)
   --
   --    # Reset region to default.
   --    DisplayServer.window_set_mouse_passthrough([])
   --
   --  Note: On Windows, the portion of a window that lies outside the region is not drawn, while on Linux (X11)
   --  and macOS it is.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   procedure Window_Set_Mouse_Passthrough
     (Self      : Godot.DisplayServer.DisplayServer;
      Region    : Godot.PackedVector2Array;
      Window_Id : Integer := 0);

   --  Returns the screen the window specified by Window_Id is currently positioned on. If the screen overlaps
   --  multiple displays, the screen where the window's center is located is returned. See also
   --  Window_Set_Current_Screen. Returns INVALID_SCREEN if Window_Id is invalid.
   --  Note: This method is implemented on Linux/X11, macOS, and Windows. On other platforms, this method always
   --  returns 0.
   function Window_Get_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Integer;

   --  Moves the window specified by Window_Id to the specified Screen. See also Window_Get_Current_Screen.
   --  Note: One of the following constants can be used as Screen: SCREEN_OF_MAIN_WINDOW, SCREEN_PRIMARY,
   --  SCREEN_WITH_MOUSE_FOCUS, or SCREEN_WITH_KEYBOARD_FOCUS.
   --  Note: This method is implemented on Linux/X11, macOS, and Windows.
   procedure Window_Set_Current_Screen
     (Self      : Godot.DisplayServer.DisplayServer;
      Screen    : Integer;
      Window_Id : Integer := 0);

   --  Returns the position of the client area of the given window on the screen.
   function Window_Get_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Returns the position of the given window on the screen including the borders drawn by the operating
   --  system. See also Window_Get_Position.
   function Window_Get_Position_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Sets the position of the given window to Position. On multi-monitor setups, the screen position is
   --  relative to the virtual desktop area. On multi-monitor setups with different screen resolutions or
   --  orientations, the origin may be located outside any display like this:
   --
   --    * (0, 0)        +-------+
   --                    |       |
   --    +-------------+ |       |
   --    |             | |       |
   --    |             | |       |
   --    +-------------+ +-------+
   --
   --  See also Window_Get_Position and Window_Set_Size.
   --  Note: It's recommended to change this value using Window.position instead.
   --  Note: On Linux (Wayland): this method is a no-op.
   procedure Window_Set_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Returns the size of the window specified by Window_Id (in pixels), excluding the borders drawn by the
   --  operating system. This is also called the "client area". See also Window_Get_Size_With_Decorations,
   --  Window_Set_Size and Window_Get_Position.
   function Window_Get_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Sets the size of the given window to Size (in pixels). See also Window_Get_Size and Window_Get_Position.
   --  Note: It's recommended to change this value using Window.size instead.
   procedure Window_Set_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Size      : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Sets the Callback that will be called when the window specified by Window_Id is moved or resized.
   --  Warning: Advanced users only! Adding such a callback to a Window node will override its default
   --  implementation, which can introduce bugs.
   procedure Window_Set_Rect_Changed_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   --  Sets the Callback that will be called when an event occurs in the window specified by Window_Id.
   --  Warning: Advanced users only! Adding such a callback to a Window node will override its default
   --  implementation, which can introduce bugs.
   procedure Window_Set_Window_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   --  Sets the Callback that should be called when any InputEvent is sent to the window specified by Window_Id.
   --  Warning: Advanced users only! Adding such a callback to a Window node will override its default
   --  implementation, which can introduce bugs.
   procedure Window_Set_Input_Event_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   --  Sets the Callback that should be called when text is entered using the virtual keyboard to the window
   --  specified by Window_Id.
   --  Warning: Advanced users only! Adding such a callback to a Window node will override its default
   --  implementation, which can introduce bugs.
   procedure Window_Set_Input_Text_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   --  Sets the Callback that should be called when files are dropped from the operating system's file manager to
   --  the window specified by Window_Id. Callback should take one PackedStringArray argument, which is the list
   --  of dropped files.
   --  Warning: Advanced users only! Adding such a callback to a Window node will override its default
   --  implementation, which can introduce bugs.
   --  Note: This method is implemented on Windows, macOS, Linux (X11/Wayland), and Web.
   --  Note: On the web platform, the files are dropped to a temporary folder and will be removed automatically
   --  after the callback.
   procedure Window_Set_Drop_Files_Callback
     (Self      : Godot.DisplayServer.DisplayServer;
      Callback  : Godot.Callable;
      Window_Id : Integer := 0);

   --  Returns the Object.Get_Instance_Id of the Window the Window_Id is attached to.
   function Window_Get_Attached_Instance_Id
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Interfaces.Unsigned_64;

   --  Returns the window's maximum size (in pixels). See also Window_Set_Max_Size.
   function Window_Get_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Sets the maximum size of the window specified by Window_Id in pixels. Normally, the user will not be able
   --  to drag the window to make it larger than the specified size. See also Window_Get_Max_Size.
   --  Note: It's recommended to change this value using Window.max_size instead.
   --  Note: Using third-party tools, it is possible for users to disable window geometry restrictions and
   --  therefore bypass this limit.
   procedure Window_Set_Max_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Max_Size  : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Returns the window's minimum size (in pixels). See also Window_Set_Min_Size.
   function Window_Get_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Sets the minimum size for the given window to Min_Size in pixels. Normally, the user will not be able to
   --  drag the window to make it smaller than the specified size. See also Window_Get_Min_Size.
   --  Note: It's recommended to change this value using Window.min_size instead.
   --  Note: By default, the main window has a minimum size of Vector2i(64, 64). This prevents issues that can
   --  arise when the window is resized to a near-zero size.
   --  Note: Using third-party tools, it is possible for users to disable window geometry restrictions and
   --  therefore bypass this limit.
   procedure Window_Set_Min_Size
     (Self      : Godot.DisplayServer.DisplayServer;
      Min_Size  : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Returns the size of the window specified by Window_Id (in pixels), including the borders drawn by the
   --  operating system. See also Window_Get_Size.
   function Window_Get_Size_With_Decorations
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector2i;

   --  Returns the mode of the given window.
   function Window_Get_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.WindowMode;

   --  Sets window mode for the given window to Mode.
   --  Note: On Android, setting it to WINDOW_MODE_FULLSCREEN or WINDOW_MODE_EXCLUSIVE_FULLSCREEN will enable
   --  immersive mode.
   --  Note: Setting the window to full screen forcibly sets the borderless flag to true, so make sure to set it
   --  back to false when not wanted.
   procedure Window_Set_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Mode      : Godot.DisplayServer.WindowMode;
      Window_Id : Integer := 0);

   --  Enables or disables the given window's given Flag.
   procedure Window_Set_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Enabled   : Boolean;
      Window_Id : Integer := 0);

   --  Returns the current value of the given window's Flag.
   function Window_Get_Flag
     (Self      : Godot.DisplayServer.DisplayServer;
      Flag      : Godot.DisplayServer.WindowFlags;
      Window_Id : Integer := 0) return Boolean;

   --  Sets the window icon (usually displayed in the top-left corner) for the window specified by Window_Id.
   --  Note: This method is implemented on Linux and Windows.
   procedure Window_Set_Icon
     (Self      : Godot.DisplayServer.DisplayServer;
      Icon      : Godot.Image.Image'Class;
      Window_Id : Integer := 0);

   --  When WINDOW_FLAG_EXTEND_TO_TITLE flag is set, set offset to the center of the first titlebar button.
   --  Note: This flag is implemented only on macOS.
   procedure Window_Set_Window_Buttons_Offset
     (Self      : Godot.DisplayServer.DisplayServer;
      Offset    : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Returns left margins (x), right margins (y) and height (z) of the title that are safe to use (contains no
   --  buttons or other elements) when WINDOW_FLAG_EXTEND_TO_TITLE flag is set.
   function Window_Get_Safe_Title_Margins
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.Vector3i;

   --  Makes the window specified by Window_Id request attention, which is materialized by the window title and
   --  taskbar entry blinking until the window is focused. This usually has no visible effect if the window is
   --  currently focused. The exact behavior varies depending on the operating system.
   procedure Window_Request_Attention (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   --  Creates a progress bar on the taskbar/dock icon of the window specified by Window_Id if it does not exist,
   --  sets the progress of the icon.
   --  Value acts as a relative percentage value, ranges from 0.0 (lowest) to 1.0 (highest).
   --  Note: This method is implemented only on Windows and macOS.
   --  Note: On macOS, the progress bar is displayed only for the main window.
   procedure Window_Set_Taskbar_Progress_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Value     : Float;
      Window_Id : Integer := 0);

   --  Sets the type and state of the progress bar on the taskbar/dock icon of the window specified by Window_Id.
   --  See ProgressState for possible values and how each mode behaves.
   --  Note: This method is implemented only on Windows and macOS.
   --  Note: On macOS, the progress bar is displayed only for the main window.
   procedure Window_Set_Taskbar_Progress_State
     (Self      : Godot.DisplayServer.DisplayServer;
      State     : Godot.DisplayServer.ProgressState;
      Window_Id : Integer := 0);

   --  Moves the window specified by Window_Id to the foreground, so that it is visible over other windows.
   procedure Window_Move_To_Foreground (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   --  Returns true if the window specified by Window_Id is focused.
   function Window_Is_Focused (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   --  Returns true if anything can be drawn in the window specified by Window_Id, false otherwise. Using the
   --  --disable-render-loop command line argument or a headless build will return false.
   function Window_Can_Draw (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   --  Sets window transient parent. Transient window will be destroyed with its transient parent and will return
   --  focus to their parent when closed. The transient window is displayed on top of a non-exclusive full-screen
   --  parent window. Transient windows can't enter full-screen mode.
   --  Note: It's recommended to change this value using Window.transient instead.
   --  Note: The behavior might be different depending on the platform.
   procedure Window_Set_Transient
     (Self             : Godot.DisplayServer.DisplayServer;
      Window_Id        : Integer;
      Parent_Window_Id : Integer);

   --  If set to true, this window will always stay on top of its parent window, parent window will ignore input
   --  while this window is opened.
   --  Note: On macOS, exclusive windows are confined to the same space (virtual desktop or screen) as the parent
   --  window.
   --  Note: This method is implemented on macOS and Windows.
   procedure Window_Set_Exclusive
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Exclusive : Boolean);

   --  Sets whether Input Method Editor (https://en.wikipedia.org/wiki/Input_method) should be enabled for the
   --  window specified by Window_Id. See also Window_Set_Ime_Position.
   procedure Window_Set_Ime_Active
     (Self      : Godot.DisplayServer.DisplayServer;
      Active    : Boolean;
      Window_Id : Integer := 0);

   --  Sets the position of the Input Method Editor (https://en.wikipedia.org/wiki/Input_method) popup for the
   --  specified Window_Id. Only effective if Window_Set_Ime_Active was set to true for the specified Window_Id.
   procedure Window_Set_Ime_Position
     (Self      : Godot.DisplayServer.DisplayServer;
      Position  : Godot.Vector2i;
      Window_Id : Integer := 0);

   --  Sets a rectangle which should not be obstructed by the Input Method Editor
   --  (https://en.wikipedia.org/wiki/Input_method) popup for the specified Window_Id. Only effective if
   --  Window_Set_Ime_Active was set to true for the specified Window_Id.
   --  Note: This method is implemented only on Windows.
   procedure Window_Set_Ime_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Rect      : Godot.Rect2i;
      Window_Id : Integer := 0);

   --  Sets the V-Sync mode of the given window. See also ProjectSettings.display/window/vsync/vsync_mode.
   --  Depending on the platform and used renderer, the engine will fall back to VSYNC_ENABLED if the desired
   --  mode is not supported.
   --  Note: V-Sync modes other than VSYNC_ENABLED are only supported in the Forward+ and Mobile rendering
   --  methods, not Compatibility.
   procedure Window_Set_Vsync_Mode
     (Self       : Godot.DisplayServer.DisplayServer;
      Vsync_Mode : Godot.DisplayServer.VSyncMode;
      Window_Id  : Integer := 0);

   --  Returns the V-Sync mode of the given window.
   function Window_Get_Vsync_Mode
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Godot.DisplayServer.VSyncMode;

   --  Returns true if the window specified by Window_Id supports HDR output. This depends on the platform,
   --  screen capabilities, system settings, and the screen the window is currently on.
   function Window_Is_Hdr_Output_Supported
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   --  If Enable is true, HDR output is requested for the window specified by Window_Id. The window will
   --  automatically switch between HDR and SDR if it is moved between screens, screen capabilities change, or
   --  system settings are modified. This will internally force Viewport.use_hdr_2d to be enabled on the main
   --  Viewport. All other SubViewport of the Window must have their Viewport.use_hdr_2d property enabled to
   --  produce HDR output. Corresponds to Window.hdr_output_requested.
   procedure Window_Request_Hdr_Output
     (Self      : Godot.DisplayServer.DisplayServer;
      Enable    : Boolean;
      Window_Id : Integer := 0);

   --  Returns true if HDR output is requested for the window specified by Window_Id. Corresponds to
   --  Window.hdr_output_requested.
   function Window_Is_Hdr_Output_Requested
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   --  Returns true if HDR output is currently enabled for the window specified by Window_Id. The returned value
   --  may change dynamically based on system settings, screen capabilities, and which screen the window is
   --  currently on.
   function Window_Is_Hdr_Output_Enabled
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   --  Sets the reference white luminance in nits (cd/m2) for HDR output by the window specified by Window_Id. If
   --  Reference_Luminance is negative, the window automatically adjusts to the brightness set by the operating
   --  system. By default, this luminance is set to -1.0 for every window. Typically this property should be left
   --  at this default value, but may optionally be exposed as an "HDR Brightness" in-game setting to allow the
   --  player to adjust the brightness of their game, independently of their device settings. See also
   --  Window_Get_Hdr_Output_Current_Reference_Luminance and Window_Get_Hdr_Output_Reference_Luminance.
   --  Note: This method is only implemented on Windows. Other platforms will always use the reference luminance
   --  that is reported by the operating system.
   procedure Window_Set_Hdr_Output_Reference_Luminance
     (Self                : Godot.DisplayServer.DisplayServer;
      Reference_Luminance : Float;
      Window_Id           : Integer := 0);

   --  Returns the reference white luminance in nits (cd/m2) set for HDR output by the window specified by
   --  Window_Id. Negative values indicate that the value is being automatically adjusted to match the operating
   --  system brightness. See also Window_Get_Hdr_Output_Current_Reference_Luminance.
   function Window_Get_Hdr_Output_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   --  When Window_Is_Hdr_Output_Enabled returns true, this returns the current reference white luminance in nits
   --  (cd/m2) for HDR output by the window specified by Window_Id. If the reference luminance is being
   --  automatically adjusted to match the operating system brightness, this will return that value. Otherwise,
   --  it will return the value set by Window_Set_Hdr_Output_Reference_Luminance. This reference luminance value
   --  is used when calculating Window_Get_Output_Max_Linear_Value.
   --  Note: This reference white luminance may not match the physical behavior of the screen, but will always be
   --  proportionally correct relative to Window_Get_Hdr_Output_Current_Max_Luminance.
   function Window_Get_Hdr_Output_Current_Reference_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   --  Sets the maximum luminance in nits (cd/m2) for HDR output by the window specified by Window_Id. If
   --  Max_Luminance is negative, the window uses the screen's maximum luminance that is reported by the
   --  operating system. By default, this luminance is set to -1.0 for every window. Typically this property
   --  should be left at this default value, but may optionally be exposed through in-game settings to allow the
   --  player to correct an inaccurate maximum luminance reported by the operating system. See also
   --  Window_Get_Hdr_Output_Current_Max_Luminance and Window_Get_Hdr_Output_Max_Luminance.
   --  Note: This method is only implemented on macOS and Windows. Other platforms will always use the screen's
   --  maximum luminance that is reported by the operating system.
   procedure Window_Set_Hdr_Output_Max_Luminance
     (Self          : Godot.DisplayServer.DisplayServer;
      Max_Luminance : Float;
      Window_Id     : Integer := 0);

   --  Returns the maximum luminance in nits (cd/m2) set for HDR output by the window specified by Window_Id.
   --  Negative values indicate that the value is being automatically adjusted based on the screen's
   --  capabilities. See also Window_Get_Hdr_Output_Current_Max_Luminance.
   function Window_Get_Hdr_Output_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   --  When Window_Is_Hdr_Output_Enabled returns true, this returns the current maximum luminance in nits (cd/m2)
   --  for HDR output by the window specified by Window_Id. If the maximum luminance is being automatically
   --  adjusted based on the screen's capabilities, this method will return that value. Otherwise, it will return
   --  the value set by Window_Set_Hdr_Output_Max_Luminance. This maximum luminance value is used when
   --  calculating Window_Get_Output_Max_Linear_Value.
   --  Note: This maximum luminance may not match the physical behavior of the screen, but will always be
   --  proportionally correct relative to Window_Get_Hdr_Output_Current_Reference_Luminance.
   function Window_Get_Hdr_Output_Current_Max_Luminance
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   --  Returns the maximum value for linear color components that can be displayed for the window specified by
   --  Window_Id, regardless of SDR or HDR output. Returns 1.0 if HDR is not enabled or not supported. When HDR
   --  output is enabled, this is calculated based on Window_Get_Hdr_Output_Current_Reference_Luminance and
   --  Window_Get_Hdr_Output_Current_Max_Luminance. The Window.output_max_linear_value_changed signal will be
   --  emitted whenever this value changes. This value is used by tonemapping and other Environment effects to
   --  ensure that bright colors are presented in the range that can be displayed by this window. Corresponds to
   --  Window.Get_Output_Max_Linear_Value.
   function Window_Get_Output_Max_Linear_Value
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Float;

   --  Returns true if the given window can be maximized (the maximize button is enabled).
   function Window_Is_Maximize_Allowed
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer := 0) return Boolean;

   --  Returns true if double-clicking on a window's title should maximize it.
   --  Note: This method is implemented only on macOS.
   function Window_Maximize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns true if double-clicking on a window's title should minimize it.
   --  Note: This method is implemented only on macOS.
   function Window_Minimize_On_Title_Dbl_Click (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Starts an interactive drag operation on the window with the given Window_Id, using the current mouse
   --  position. Call this method when handling a mouse button being pressed to simulate a pressed event on the
   --  window's title bar. Using this method allows the window to participate in space switching, tiling, and
   --  other system features.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   procedure Window_Start_Drag (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   --  Starts an interactive resize operation on the window with the given Window_Id, using the current mouse
   --  position. Call this method when handling a mouse button being pressed to simulate a pressed event on the
   --  window's edge.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   procedure Window_Start_Resize
     (Self      : Godot.DisplayServer.DisplayServer;
      Edge      : Godot.DisplayServer.WindowResizeEdge;
      Window_Id : Integer := 0);

   --  Sets the background color of the root window.
   --  Note: This method is implemented only on Android.
   procedure Window_Set_Color (Self : Godot.DisplayServer.DisplayServer; Color_Value : Godot.Color);

   --  Returns 1 if a high-contrast user interface theme should be used, 0 otherwise. Returns -1 if status is
   --  unknown.
   --  Note: This method is implemented on Android, Linux (X11/Wayland, GNOME), macOS, and Windows.
   function Accessibility_Should_Increase_Contrast (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns 1 if flashing, blinking, and other moving content that can cause seizures in users with
   --  photosensitive epilepsy should be disabled, 0 otherwise. Returns -1 if status is unknown.
   --  Note: This method is implemented on Android, macOS, and Windows.
   function Accessibility_Should_Reduce_Animation (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns 1 if background images, transparency, and other features that can reduce the contrast between the
   --  foreground and background should be disabled, 0 otherwise. Returns -1 if status is unknown.
   --  Note: This method is implemented on macOS and Windows.
   function Accessibility_Should_Reduce_Transparency (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns 1 if a screen reader, Braille display or other assistive app is active, 0 otherwise. Returns -1 if
   --  status is unknown.
   --  Note: This method is implemented on Android, Linux, macOS, and Windows.
   --  Note: Accessibility debugging tools, such as Accessibility Insights for Windows, Accessibility Inspector
   --  (macOS), or AT-SPI Browser (Linux/BSD), do not count as assistive apps and will not affect this value. To
   --  test your project with these tools, set ProjectSettings.accessibility/general/accessibility_support to 1.
   function Accessibility_Screen_Reader_Active (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Creates a new, empty accessibility element resource.
   --  Note: An accessibility element is created and freed automatically for each Node. In general, this function
   --  should not be called manually.
   function Accessibility_Create_Element
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Role      : Godot.DisplayServer.AccessibilityRole) return Godot.RID;

   --  Creates a new, empty accessibility sub-element resource. Sub-elements can be used to provide accessibility
   --  information for objects which are not Nodes, such as list items, table cells, or menu items. Sub-elements
   --  are freed automatically when the parent element is freed, or can be freed early using the
   --  Accessibility_Free_Element method.
   function Accessibility_Create_Sub_Element
     (Self       : Godot.DisplayServer.DisplayServer;
      Parent_Rid : Godot.RID;
      Role       : Godot.DisplayServer.AccessibilityRole;
      Insert_Pos : Integer := -1) return Godot.RID;

   --  Creates a new, empty accessibility sub-element from the shaped text buffer. Sub-elements are freed
   --  automatically when the parent element is freed, or can be freed early using the Accessibility_Free_Element
   --  method.
   --  If Is_Last_Line is true, no trailing newline is appended to the text content. Set to true for the last
   --  line in multi-line text fields and for single-line text fields.
   function Accessibility_Create_Sub_Text_Edit_Elements
     (Self         : Godot.DisplayServer.DisplayServer;
      Parent_Rid   : Godot.RID;
      Shaped_Text  : Godot.RID;
      Min_Height   : Float;
      Insert_Pos   : Integer := -1;
      Is_Last_Line : Boolean := False) return Godot.RID;

   --  Returns true if Id is a valid accessibility element.
   function Accessibility_Has_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID) return Boolean;

   --  Frees the accessibility element Id created by Accessibility_Create_Element,
   --  Accessibility_Create_Sub_Element, or Accessibility_Create_Sub_Text_Edit_Elements.
   procedure Accessibility_Free_Element (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID);

   --  Sets the metadata of the accessibility element Id to Meta.
   procedure Accessibility_Element_Set_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Meta : Godot.Variant);

   --  Returns the metadata of the accessibility element Id.
   function Accessibility_Element_Get_Meta
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID) return Godot.Variant;

   --  Sets window outer (with decorations) and inner (without decorations) bounds for assistive apps.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Advanced users only! Window objects call this method automatically.
   procedure Accessibility_Set_Window_Rect
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Rect_Out  : Godot.Rect2;
      Rect_In   : Godot.Rect2);

   --  Sets the window focused state for assistive apps.
   --  Note: This method is implemented on Linux, macOS, and Windows.
   --  Note: Advanced users only! Window objects call this method automatically.
   procedure Accessibility_Set_Window_Focused
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer;
      Focused   : Boolean);

   --  Sets currently focused element.
   procedure Accessibility_Update_Set_Focus (Self : Godot.DisplayServer.DisplayServer; Id : Godot.RID);

   --  Returns the main accessibility element of the OS native window.
   function Accessibility_Get_Window_Root
     (Self      : Godot.DisplayServer.DisplayServer;
      Window_Id : Integer) return Godot.RID;

   --  Sets element accessibility role.
   procedure Accessibility_Update_Set_Role
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Role : Godot.DisplayServer.AccessibilityRole);

   --  Sets element accessibility name.
   procedure Accessibility_Update_Set_Name
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Sets element accessibility extra information added to the element name.
   procedure Accessibility_Update_Set_Extra_Info
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Name : Godot.GString);

   --  Sets element accessibility description.
   procedure Accessibility_Update_Set_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets element text value.
   procedure Accessibility_Update_Set_Value
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Value : Godot.GString);

   --  Sets tooltip text.
   procedure Accessibility_Update_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Tooltip : Godot.GString);

   --  Sets element bounding box, relative to the node position.
   procedure Accessibility_Update_Set_Bounds
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Rect : Godot.Rect2);

   --  Sets element 2D transform.
   procedure Accessibility_Update_Set_Transform
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Transform : Godot.Transform2D);

   --  Adds a child accessibility element.
   --  Note: Node children and sub-elements are added to the child list automatically.
   procedure Accessibility_Update_Add_Child
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Child_Id : Godot.RID);

   --  Adds an element that is controlled by this element.
   procedure Accessibility_Update_Add_Related_Controls
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that details this element.
   procedure Accessibility_Update_Add_Related_Details
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that describes this element.
   procedure Accessibility_Update_Add_Related_Described_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that this element flow into.
   procedure Accessibility_Update_Add_Related_Flow_To
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that labels this element.
   procedure Accessibility_Update_Add_Related_Labeled_By
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that is part of the same radio group.
   --  Note: This method should be called on each element of the group, using all other elements as Related_Id.
   procedure Accessibility_Update_Add_Related_Radio_Group
     (Self       : Godot.DisplayServer.DisplayServer;
      Id         : Godot.RID;
      Related_Id : Godot.RID);

   --  Adds an element that is an active descendant of this element.
   procedure Accessibility_Update_Set_Active_Descendant
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets next element on the line.
   procedure Accessibility_Update_Set_Next_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets previous element on the line.
   procedure Accessibility_Update_Set_Previous_On_Line
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets the element to be a member of the group.
   procedure Accessibility_Update_Set_Member_Of
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Group_Id : Godot.RID);

   --  Sets target element for the link.
   procedure Accessibility_Update_Set_In_Page_Link_Target
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets an element which contains an error message for this element.
   procedure Accessibility_Update_Set_Error_Message
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Other_Id : Godot.RID);

   --  Sets the priority of the live region updates.
   procedure Accessibility_Update_Set_Live
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Live : Godot.DisplayServer.AccessibilityLiveMode);

   --  Adds a callback for the accessibility action (action which can be performed by using a special screen
   --  reader command or buttons on the Braille display), and marks this action as supported. The action callback
   --  receives one Variant argument, which value depends on action type.
   procedure Accessibility_Update_Add_Action
     (Self           : Godot.DisplayServer.DisplayServer;
      Id             : Godot.RID;
      Action         : Godot.DisplayServer.AccessibilityAction;
      Callable_Value : Godot.Callable);

   --  Adds support for a custom accessibility action. Action_Id is passed as an argument to the callback of
   --  ACTION_CUSTOM action.
   procedure Accessibility_Update_Add_Custom_Action
     (Self               : Godot.DisplayServer.DisplayServer;
      Id                 : Godot.RID;
      Action_Id          : Integer;
      Action_Description : Godot.GString);

   --  Sets number of rows in the table.
   procedure Accessibility_Update_Set_Table_Row_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer);

   --  Sets number of columns in the table.
   procedure Accessibility_Update_Set_Table_Column_Count
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Count : Integer);

   --  Sets position of the row in the table.
   procedure Accessibility_Update_Set_Table_Row_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets position of the column.
   procedure Accessibility_Update_Set_Table_Column_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets cell position in the table.
   procedure Accessibility_Update_Set_Table_Cell_Position
     (Self         : Godot.DisplayServer.DisplayServer;
      Id           : Godot.RID;
      Row_Index    : Integer;
      Column_Index : Integer);

   --  Sets cell row/column span.
   procedure Accessibility_Update_Set_Table_Cell_Span
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Row_Span    : Integer;
      Column_Span : Integer);

   --  Sets number of items in the list.
   procedure Accessibility_Update_Set_List_Item_Count
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Size : Integer);

   --  Sets the position of the element in the list.
   procedure Accessibility_Update_Set_List_Item_Index
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Index : Integer);

   --  Sets the hierarchical level of the element in the list.
   procedure Accessibility_Update_Set_List_Item_Level
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Level : Integer);

   --  Sets list/tree item selected status.
   procedure Accessibility_Update_Set_List_Item_Selected
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Selected : Boolean);

   --  Sets list/tree item expanded status.
   procedure Accessibility_Update_Set_List_Item_Expanded
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Expanded : Boolean);

   --  Sets popup type for popup buttons.
   procedure Accessibility_Update_Set_Popup_Type
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Popup : Godot.DisplayServer.AccessibilityPopupType);

   --  Sets element checked state.
   procedure Accessibility_Update_Set_Checked
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Godot.RID;
      Checekd : Boolean);

   --  Sets numeric value.
   procedure Accessibility_Update_Set_Num_Value
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets numeric value range.
   procedure Accessibility_Update_Set_Num_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets numeric value step.
   procedure Accessibility_Update_Set_Num_Step
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Step : Long_Float);

   --  Sets numeric value jump.
   procedure Accessibility_Update_Set_Num_Jump
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Jump : Long_Float);

   --  Sets scroll bar x position.
   procedure Accessibility_Update_Set_Scroll_X
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets scroll bar x range.
   procedure Accessibility_Update_Set_Scroll_X_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets scroll bar y position.
   procedure Accessibility_Update_Set_Scroll_Y
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Position : Long_Float);

   --  Sets scroll bar y range.
   procedure Accessibility_Update_Set_Scroll_Y_Range
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Min  : Long_Float;
      Max  : Long_Float);

   --  Sets text underline/overline/strikethrough.
   procedure Accessibility_Update_Set_Text_Decorations
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Underline     : Boolean;
      Strikethrough : Boolean;
      Overline      : Boolean);

   --  Sets element text alignment.
   procedure Accessibility_Update_Set_Text_Align
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Align : Godot.Global_Scope.HorizontalAlignment);

   --  Sets text selection to the text field. Text_Start_Id and Text_End_Id should be elements created by
   --  Accessibility_Create_Sub_Text_Edit_Elements. Character offsets are relative to the corresponding element.
   procedure Accessibility_Update_Set_Text_Selection
     (Self          : Godot.DisplayServer.DisplayServer;
      Id            : Godot.RID;
      Text_Start_Id : Godot.RID;
      Start_Char    : Integer;
      Text_End_Id   : Godot.RID;
      End_Char      : Integer);

   --  Sets element flag.
   procedure Accessibility_Update_Set_Flag
     (Self  : Godot.DisplayServer.DisplayServer;
      Id    : Godot.RID;
      Flag  : Godot.DisplayServer.AccessibilityFlags;
      Value : Boolean);

   --  Sets element class name.
   procedure Accessibility_Update_Set_Classname
     (Self      : Godot.DisplayServer.DisplayServer;
      Id        : Godot.RID;
      Classname : Godot.GString);

   --  Sets placeholder text.
   procedure Accessibility_Update_Set_Placeholder
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Placeholder : Godot.GString);

   --  Sets element text language.
   procedure Accessibility_Update_Set_Language
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Language : Godot.GString);

   --  Sets text orientation.
   procedure Accessibility_Update_Set_Text_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   --  Sets the orientation of the list elements.
   procedure Accessibility_Update_Set_List_Orientation
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Vertical : Boolean);

   --  Sets the list of keyboard shortcuts used by element.
   procedure Accessibility_Update_Set_Shortcut
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Godot.RID;
      Shortcut : Godot.GString);

   --  Sets link URL.
   procedure Accessibility_Update_Set_Url
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Godot.RID;
      Url  : Godot.GString);

   --  Sets element accessibility role description text.
   procedure Accessibility_Update_Set_Role_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets human-readable description of the current checked state.
   procedure Accessibility_Update_Set_State_Description
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Description : Godot.GString);

   --  Sets element color value.
   procedure Accessibility_Update_Set_Color_Value
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets element background color.
   procedure Accessibility_Update_Set_Background_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  Sets element foreground color.
   procedure Accessibility_Update_Set_Foreground_Color
     (Self        : Godot.DisplayServer.DisplayServer;
      Id          : Godot.RID;
      Color_Value : Godot.Color);

   --  Returns the text selection in the Input Method Editor (https://en.wikipedia.org/wiki/Input_method)
   --  composition string, with the Vector2i's x component being the caret position and y being the length of the
   --  selection.
   --  Note: This method is implemented only on macOS.
   function Ime_Get_Selection (Self : Godot.DisplayServer.DisplayServer) return Godot.Vector2i;

   --  Returns the composition string contained within the Input Method Editor
   --  (https://en.wikipedia.org/wiki/Input_method) window.
   --  Note: This method is implemented only on macOS.
   function Ime_Get_Text (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Shows the virtual keyboard if the platform has one.
   --  Existing_Text parameter is useful for implementing your own LineEdit or TextEdit, as it tells the virtual
   --  keyboard what text has already been typed (the virtual keyboard uses it for auto-correct and predictions).
   --  Position parameter is the screen space Rect2 of the edited text.
   --  Type_Value parameter allows configuring which type of virtual keyboard to show.
   --  Max_Length limits the number of characters that can be entered if different from -1.
   --  Cursor_Start can optionally define the current text cursor position if Cursor_End is not set.
   --  Cursor_Start and Cursor_End can optionally define the current text selection.
   --  Note: This method is implemented on Android, iOS and Web.
   procedure Virtual_Keyboard_Show
     (Self          : Godot.DisplayServer.DisplayServer;
      Existing_Text : Godot.GString;
      Position      : Godot.Rect2 := Godot.Rect2'((0.0, 0.0), (0.0, 0.0));
      Type_Value    : Godot.DisplayServer.VirtualKeyboardType := Godot.DisplayServer.KEYBOARD_TYPE_DEFAULT;
      Max_Length    : Integer := -1;
      Cursor_Start  : Integer := -1;
      Cursor_End    : Integer := -1);

   --  Hides the virtual keyboard if it is shown, does nothing otherwise.
   procedure Virtual_Keyboard_Hide (Self : Godot.DisplayServer.DisplayServer);

   --  Returns the on-screen keyboard's height in pixels. Returns 0 if there is no keyboard or if it is currently
   --  hidden.
   --  Note: On Android 7 and 8, the keyboard height may return 0 the first time the keyboard is opened in
   --  non-immersive mode. This behavior does not occur in immersive mode.
   function Virtual_Keyboard_Get_Height (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns true if a hardware keyboard is connected.
   --  Note: This method is implemented on Android and iOS. On other platforms, this method always returns true.
   function Has_Hardware_Keyboard (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Sets the callback that should be called when a hardware keyboard is connected or disconnected. Callable
   --  should accept a single bool argument indicating whether the keyboard has been connected (true) or
   --  disconnected (false).
   --  Note: This method is only implemented on Android.
   procedure Set_Hardware_Keyboard_Connection_Change_Callback
     (Self           : Godot.DisplayServer.DisplayServer;
      Callable_Value : Godot.Callable);

   --  Sets the default mouse cursor shape. The cursor's appearance will vary depending on the user's operating
   --  system and mouse cursor theme. See also Cursor_Get_Shape and Cursor_Set_Custom_Image.
   procedure Cursor_Set_Shape (Self : Godot.DisplayServer.DisplayServer; Shape : Godot.DisplayServer.CursorShape);

   --  Returns the default mouse cursor shape set by Cursor_Set_Shape.
   function Cursor_Get_Shape (Self : Godot.DisplayServer.DisplayServer) return Godot.DisplayServer.CursorShape;

   --  Sets a custom mouse cursor image for the given Shape. This means the user's operating system and mouse
   --  cursor theme will no longer influence the mouse cursor's appearance.
   --  Cursor can be either a Texture2D or an Image, and it should not be larger than 256x256 to display
   --  correctly. Optionally, Hotspot can be set to offset the image's position relative to the click point. By
   --  default, Hotspot is set to the top-left corner of the image. See also Cursor_Set_Shape.
   --  Note: On Web, calling this method every frame can cause the cursor to flicker.
   procedure Cursor_Set_Custom_Image
     (Self    : Godot.DisplayServer.DisplayServer;
      Cursor  : Godot.Resource.Resource'Class;
      Shape   : Godot.DisplayServer.CursorShape := Godot.DisplayServer.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Displays a toast notification with Title, Text, and optionally Image. Image should be square, have a
   --  maximum edge length of 512 pixels, and should not exceed 4 MB when encoded as PNG. Callback should accept
   --  two arguments: int (notification ID) and NotificationStatus. Returns the notification ID or
   --  INVALID_NOTIFICATION_ID if it failed.
   --  Note: This method is only implemented on Windows.
   function Send_Toast_Notification
     (Self     : Godot.DisplayServer.DisplayServer;
      Title    : Godot.GString;
      Text     : Godot.GString;
      Image    : Godot.Texture2D.Texture2D'Class;
      Callback : Godot.Callable) return Integer;

   --  Hides the toast notification with Id returned by Send_Toast_Notification.
   --  Note: This method is only implemented on Windows.
   procedure Hide_Toast_Notification (Self : Godot.DisplayServer.DisplayServer; Id : Integer);

   --  Returns true if positions of OK and Cancel buttons are swapped in dialogs. This is enabled by default on
   --  Windows to follow interface conventions, and be toggled by changing
   --  ProjectSettings.gui/common/swap_cancel_ok.
   --  Note: This doesn't affect native dialogs such as the ones spawned by DisplayServer.Dialog_Show.
   function Get_Swap_Cancel_Ok (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Allows the Process_Id PID to steal focus from this window. In other words, this disables the operating
   --  system's focus stealing protection for the specified PID.
   --  Note: This method is implemented only on Windows.
   procedure Enable_For_Stealing_Focus (Self : Godot.DisplayServer.DisplayServer; Process_Id : Long_Long_Integer);

   --  Shows a text dialog which uses the operating system's native look-and-feel. Callback should accept a
   --  single int parameter which corresponds to the index of the pressed button.
   --  Note: This method is implemented if the display server has the FEATURE_NATIVE_DIALOG feature. Supported
   --  platforms include macOS, Windows, and Android.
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

   --  Shows a text input dialog which uses the operating system's native look-and-feel. Callback should accept a
   --  single String parameter which contains the text field's contents.
   --  Note: This method is implemented if the display server has the FEATURE_NATIVE_DIALOG_INPUT feature.
   --  Supported platforms include macOS, Windows, and Android.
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

   --  Displays OS native dialog for selecting files or directories in the file system.
   --  Each filter string in the Filters array should be formatted like this: *.png,*.jpg,*.jpeg;Image
   --  Files;image/png,image/jpeg. The description text of the filter is optional and can be omitted. It is
   --  recommended to set both file extension and MIME type. See also FileDialog.filters.
   --  Callbacks have the following arguments: status: bool, selected_paths: PackedStringArray,
   --  selected_filter_index: int. On Android, the third callback argument (selected_filter_index) is always 0.
   --  Note: This method is implemented if the display server has the FEATURE_NATIVE_DIALOG_FILE feature.
   --  Supported platforms include Linux (X11/Wayland), Windows, macOS, and Android.
   --  Note: Current_Directory might be ignored.
   --  Note: Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux,
   --  and macOS file dialogs also support MIME types.
   --  Note: On Android and Linux, Show_Hidden is ignored.
   --  Note: On Android and macOS, native file dialogs have no title.
   --  Note: On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders
   --  across multiple sessions. Use OS.Get_Granted_Permissions to get a list of saved bookmarks.
   --  Note: On Android, this method uses the Android Storage Access Framework (SAF).
   --  The file picker returns a URI instead of a filesystem path. This URI can be passed directly to FileAccess
   --  to perform read/write operations.
   --  When using FILE_DIALOG_MODE_OPEN_DIR, it returns a tree URI that grants full access to the selected
   --  directory. File operations inside this directory can be performed by passing a path on the form
   --  treeUri#relative/path/to/file to FileAccess.
   --  To avoid opening the file picker again after each app restart, you can take persistable URI permission as
   --  follows:
   --
   --    val uri = "content://com.android..." # URI of the selected file or folder.
   --    val persist = true # Set to false to release the persistable permission.
   --    var android_runtime = Engine.get_singleton("AndroidRuntime")
   --    android_runtime.updatePersistableUriPermission(uri, persist)
   --
   --  The persistable URI permission remains valid across app restarts as long as the directory is not moved,
   --  renamed, or deleted.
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

   --  Displays OS native dialog for selecting files or directories in the file system with additional user
   --  selectable options.
   --  Each filter string in the Filters array should be formatted like this: *.png,*.jpg,*.jpeg;Image
   --  Files;image/png,image/jpeg. The description text of the filter is optional and can be omitted. It is
   --  recommended to set both file extension and MIME type. See also FileDialog.filters.
   --  Options is array of Dictionarys with the following keys:
   --  - "name" - option's name String.
   --  - "values" - PackedStringArray of values. If empty, boolean option (check box) is used.
   --  - "default" - default selected option index (int) or default boolean value (bool).
   --  Callbacks have the following arguments: status: bool, selected_paths: PackedStringArray,
   --  selected_filter_index: int, selected_option: Dictionary.
   --  Note: This method is implemented if the display server has the FEATURE_NATIVE_DIALOG_FILE_EXTRA feature.
   --  Supported platforms include Linux (X11/Wayland), Windows, and macOS.
   --  Note: Current_Directory might be ignored.
   --  Note: Embedded file dialogs and Windows file dialogs support only file extensions, while Android, Linux,
   --  and macOS file dialogs also support MIME types.
   --  Note: On Linux (X11), Show_Hidden is ignored.
   --  Note: On macOS, native file dialogs have no title.
   --  Note: On macOS, sandboxed apps will save security-scoped bookmarks to retain access to the opened folders
   --  across multiple sessions. Use OS.Get_Granted_Permissions to get a list of saved bookmarks.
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

   --  Plays the beep sound from the operative system, if possible. Because it comes from the OS, the beep sound
   --  will be audible even if the application is muted. It may also be disabled for the entire OS by the user.
   --  Note: This method is implemented on macOS, Linux (X11/Wayland), and Windows.
   procedure Beep (Self : Godot.DisplayServer.DisplayServer);

   --  Returns the number of keyboard layouts.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Layout_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns active keyboard layout index.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Current_Layout (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Sets the active keyboard layout.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   procedure Keyboard_Set_Current_Layout (Self : Godot.DisplayServer.DisplayServer; Index : Integer);

   --  Returns the ISO-639/BCP-47 language code of the keyboard layout at position Index.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Layout_Language
     (Self  : Godot.DisplayServer.DisplayServer;
      Index : Integer) return Godot.GString;

   --  Returns the localized name of the keyboard layout at position Index.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Layout_Name (Self : Godot.DisplayServer.DisplayServer; Index : Integer) return Godot.GString;

   --  Converts a physical (US QWERTY) Keycode to one in the active keyboard layout.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Keycode_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;

   --  Converts a physical (US QWERTY) Keycode to localized label printed on the key in the active keyboard
   --  layout.
   --  Note: This method is implemented on Linux (X11/Wayland), macOS, and Windows.
   function Keyboard_Get_Label_From_Physical
     (Self    : Godot.DisplayServer.DisplayServer;
      Keycode : Godot.Global_Scope.Key) return Godot.Global_Scope.Key;

   --  Opens system emoji and symbol picker.
   --  Note: This method is implemented on macOS and Windows.
   procedure Show_Emoji_And_Symbol_Picker (Self : Godot.DisplayServer.DisplayServer);

   --  Displays OS native color picker.
   --  Callbacks have the following arguments: status: bool, color: Color.
   --  Note: This method is implemented if the display server has the FEATURE_NATIVE_COLOR_PICKER feature.
   --  Note: This method is only implemented on Linux (X11/Wayland).
   function Color_Picker (Self : Godot.DisplayServer.DisplayServer; Callback : Godot.Callable) return Boolean;

   --  Perform window manager processing, including input flushing. See also Force_Process_And_Drop_Events,
   --  Input.Flush_Buffered_Events and Input.use_accumulated_input.
   procedure Process_Events (Self : Godot.DisplayServer.DisplayServer);

   --  Forces window manager processing while ignoring all InputEvents. See also Process_Events.
   --  Note: This method is implemented on Windows and macOS.
   procedure Force_Process_And_Drop_Events (Self : Godot.DisplayServer.DisplayServer);

   --  Sets the window icon (usually displayed in the top-left corner) in the operating system's native format.
   --  The file at Filename must be in .ico format on Windows or .icns on macOS. By using specially crafted .ico
   --  or .icns icons, Set_Native_Icon allows specifying different icons depending on the size the icon is
   --  displayed at. This size is determined by the operating system and user preferences (including the display
   --  scale factor). To use icons in other formats, use Set_Icon instead.
   --  Note: Requires support for FEATURE_NATIVE_ICON.
   procedure Set_Native_Icon (Self : Godot.DisplayServer.DisplayServer; Filename : Godot.GString);

   --  Sets the application icon and icons of all windows with an Image. To use icons in the operating system's
   --  native format, use Set_Native_Icon instead.
   --  Note: Requires support for FEATURE_ICON.
   procedure Set_Icon (Self : Godot.DisplayServer.DisplayServer; Image_Value : Godot.Image.Image'Class);

   --  Creates a new application status indicator with the specified icon, tooltip, and activation callback.
   --  Callback should take two arguments: the pressed mouse button (one of the MouseButton constants) and the
   --  click position in screen coordinates (a Vector2i).
   function Create_Status_Indicator
     (Self     : Godot.DisplayServer.DisplayServer;
      Icon     : Godot.Texture2D.Texture2D'Class;
      Tooltip  : Godot.GString;
      Callback : Godot.Callable) return Integer;

   --  Sets the application status indicator icon.
   --  Note: This method is implemented on macOS and Windows.
   procedure Status_Indicator_Set_Icon
     (Self : Godot.DisplayServer.DisplayServer;
      Id   : Integer;
      Icon : Godot.Texture2D.Texture2D'Class);

   --  Sets the application status indicator tooltip.
   --  Note: This method is implemented on macOS and Windows.
   procedure Status_Indicator_Set_Tooltip
     (Self    : Godot.DisplayServer.DisplayServer;
      Id      : Integer;
      Tooltip : Godot.GString);

   --  Sets the application status indicator native popup menu.
   --  Note: On macOS, the menu is activated by any mouse button. Its activation callback is not triggered.
   --  Note: On Windows, the menu is activated by the right mouse button, selecting the status icon and pressing
   --  Shift + F10, or the applications key. The menu's activation callback for the other mouse buttons is still
   --  triggered.
   --  Note: Native popup is only supported if NativeMenu supports the NativeMenu.FEATURE_POPUP_MENU feature.
   procedure Status_Indicator_Set_Menu
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Menu_Rid : Godot.RID);

   --  Sets the application status indicator activation callback. Callback should take two arguments: int mouse
   --  button index (one of MouseButton values) and Vector2i click position in screen coordinates.
   --  Note: This method is implemented on macOS and Windows.
   procedure Status_Indicator_Set_Callback
     (Self     : Godot.DisplayServer.DisplayServer;
      Id       : Integer;
      Callback : Godot.Callable);

   --  Returns the rectangle for the given status indicator Id in screen coordinates. If the status indicator is
   --  not visible, returns an empty Rect2.
   --  Note: This method is implemented on macOS and Windows.
   function Status_Indicator_Get_Rect (Self : Godot.DisplayServer.DisplayServer; Id : Integer) return Godot.Rect2;

   --  Removes the application status indicator.
   procedure Delete_Status_Indicator (Self : Godot.DisplayServer.DisplayServer; Id : Integer);

   --  Returns the total number of available tablet drivers.
   --  Note: This method is implemented only on Windows.
   function Tablet_Get_Driver_Count (Self : Godot.DisplayServer.DisplayServer) return Integer;

   --  Returns the tablet driver name for the given index.
   --  Note: This method is implemented only on Windows.
   function Tablet_Get_Driver_Name (Self : Godot.DisplayServer.DisplayServer; Idx : Integer) return Godot.GString;

   --  Returns current active tablet driver name.
   --  Note: This method is implemented only on Windows.
   function Tablet_Get_Current_Driver (Self : Godot.DisplayServer.DisplayServer) return Godot.GString;

   --  Set active tablet driver name.
   --  Supported drivers:
   --  - winink: Windows Ink API, default.
   --  - wintab: Wacom Wintab API (compatible device driver required).
   --  - dummy: Dummy driver, tablet input is disabled.
   --  Note: This method is implemented only on Windows.
   procedure Tablet_Set_Current_Driver (Self : Godot.DisplayServer.DisplayServer; Name : Godot.GString);

   --  Returns true if the window background can be made transparent. This method returns false if
   --  ProjectSettings.display/window/per_pixel_transparency/allowed is set to false, or if transparency is not
   --  supported by the renderer or OS compositor.
   function Is_Window_Transparency_Available (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Registers an Object which represents an additional output that will be rendered too, beyond normal
   --  windows. The Object is only used as an identifier, which can be later passed to
   --  Unregister_Additional_Output.
   --  This can be used to prevent Godot from skipping rendering when no normal windows are visible.
   procedure Register_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class);

   --  Unregisters an Object representing an additional output, that was registered via
   --  Register_Additional_Output.
   procedure Unregister_Additional_Output
     (Self         : Godot.DisplayServer.DisplayServer;
      Object_Value : Godot.Object.Object'Class);

   --  Returns true if any additional outputs have been registered via Register_Additional_Output.
   function Has_Additional_Outputs (Self : Godot.DisplayServer.DisplayServer) return Boolean;

   --  Returns true if the application is in picture-in-picture mode.
   --  Note: This method is implemented on Android.
   function Is_In_Pip_Mode (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0) return Boolean;

   --  Enters picture-in-picture mode.
   --  Note: This method is implemented on Android.
   procedure Pip_Mode_Enter (Self : Godot.DisplayServer.DisplayServer; Window_Id : Integer := 0);

   --  Specifies the aspect ratio for picture-in-picture mode.
   --  Note: This method is implemented on Android.
   procedure Pip_Mode_Set_Aspect_Ratio
     (Self        : Godot.DisplayServer.DisplayServer;
      Numerator   : Integer;
      Denominator : Integer;
      Window_Id   : Integer := 0);

   --  Specifies whether picture-in-picture mode should be entered automatically when the application goes in the
   --  background.
   --  Note: This method is implemented on Android.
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
        (Extended, Name, "DisplayServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.DisplayServer;
