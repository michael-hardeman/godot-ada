--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;

--  GDScript's global scope: global enums (Error, Key, MouseButton...), constants and utility functions
--  (Print, Lerp, Randf...).
package Godot.Global_Scope is

   --  Maximum value of an 8-bit unsigned integer.
   UINT8_MAX : constant := 255;
   --  Maximum value of a 16-bit unsigned integer.
   UINT16_MAX : constant := 65535;
   --  Maximum value of a 32-bit unsigned integer.
   UINT32_MAX : constant := 4294967295;
   --  Minimum value of an 8-bit signed integer.
   INT8_MIN : constant := -128;
   --  Maximum value of an 8-bit signed integer.
   INT8_MAX : constant := 127;
   --  Minimum value of a 16-bit signed integer.
   INT16_MIN : constant := -32768;
   --  Maximum value of a 16-bit signed integer.
   INT16_MAX : constant := 32767;
   --  Minimum value of a 32-bit signed integer.
   INT32_MIN : constant := -2147483648;
   --  Maximum value of a 32-bit signed integer.
   INT32_MAX : constant := 2147483647;
   --  Minimum value of a 64-bit signed integer.
   INT64_MIN : constant := -9223372036854775808;
   --  Maximum value of a 64-bit signed integer.
   INT64_MAX : constant := 9223372036854775807;

   type Side is
      --  Left side, usually used for Control or StyleBox-derived classes.
     (SIDE_LEFT,
      --  Top side, usually used for Control or StyleBox-derived classes.
      SIDE_TOP,
      --  Right side, usually used for Control or StyleBox-derived classes.
      SIDE_RIGHT,
      --  Bottom side, usually used for Control or StyleBox-derived classes.
      SIDE_BOTTOM);
   for Side use
     (SIDE_LEFT => 0,
      SIDE_TOP => 1,
      SIDE_RIGHT => 2,
      SIDE_BOTTOM => 3);
   for Side'Size use 64;

   type Corner is
      --  Top-left corner.
     (CORNER_TOP_LEFT,
      --  Top-right corner.
      CORNER_TOP_RIGHT,
      --  Bottom-right corner.
      CORNER_BOTTOM_RIGHT,
      --  Bottom-left corner.
      CORNER_BOTTOM_LEFT);
   for Corner use
     (CORNER_TOP_LEFT => 0,
      CORNER_TOP_RIGHT => 1,
      CORNER_BOTTOM_RIGHT => 2,
      CORNER_BOTTOM_LEFT => 3);
   for Corner'Size use 64;

   type Orientation is
      --  General horizontal alignment, usually used for Separator, ScrollBar, Slider, etc.
     (HORIZONTAL,
      --  General vertical alignment, usually used for Separator, ScrollBar, Slider, etc.
      VERTICAL);
   for Orientation use
     (HORIZONTAL => 0,
      VERTICAL => 1);
   for Orientation'Size use 64;

   type ClockDirection is
      --  Clockwise rotation. Used by some methods (e.g. Image.Rotate_90).
     (CLOCKWISE,
      --  Counter-clockwise rotation. Used by some methods (e.g. Image.Rotate_90).
      COUNTERCLOCKWISE);
   for ClockDirection use
     (CLOCKWISE => 0,
      COUNTERCLOCKWISE => 1);
   for ClockDirection'Size use 64;

   type HorizontalAlignment is
      --  Horizontal left alignment, usually for text-derived classes.
     (HORIZONTAL_ALIGNMENT_LEFT,
      --  Horizontal center alignment, usually for text-derived classes.
      HORIZONTAL_ALIGNMENT_CENTER,
      --  Horizontal right alignment, usually for text-derived classes.
      HORIZONTAL_ALIGNMENT_RIGHT,
      --  Expand row to fit width, usually for text-derived classes.
      HORIZONTAL_ALIGNMENT_FILL);
   for HorizontalAlignment use
     (HORIZONTAL_ALIGNMENT_LEFT => 0,
      HORIZONTAL_ALIGNMENT_CENTER => 1,
      HORIZONTAL_ALIGNMENT_RIGHT => 2,
      HORIZONTAL_ALIGNMENT_FILL => 3);
   for HorizontalAlignment'Size use 64;

   type VerticalAlignment is
      --  Vertical top alignment, usually for text-derived classes.
     (VERTICAL_ALIGNMENT_TOP,
      --  Vertical center alignment, usually for text-derived classes.
      VERTICAL_ALIGNMENT_CENTER,
      --  Vertical bottom alignment, usually for text-derived classes.
      VERTICAL_ALIGNMENT_BOTTOM,
      --  Expand rows to fit height, usually for text-derived classes.
      VERTICAL_ALIGNMENT_FILL);
   for VerticalAlignment use
     (VERTICAL_ALIGNMENT_TOP => 0,
      VERTICAL_ALIGNMENT_CENTER => 1,
      VERTICAL_ALIGNMENT_BOTTOM => 2,
      VERTICAL_ALIGNMENT_FILL => 3);
   for VerticalAlignment'Size use 64;

   type InlineAlignment is
      --  Aligns the top of the inline object (e.g. image, table) to the position of the text specified by
      --  INLINE_ALIGNMENT_TO_* constant.
     (INLINE_ALIGNMENT_TOP_TO,
      --  Aligns the center of the inline object (e.g. image, table) to the position of the text specified by
      --  INLINE_ALIGNMENT_TO_* constant.
      INLINE_ALIGNMENT_CENTER_TO,
      --  Aligns the bottom of the inline object (e.g. image, table) to the position of the text specified by
      --  INLINE_ALIGNMENT_TO_* constant.
      INLINE_ALIGNMENT_BOTTOM_TO,
      --  Aligns the baseline (user defined) of the inline object (e.g. image, table) to the position of the
      --  text specified by INLINE_ALIGNMENT_TO_* constant.
      INLINE_ALIGNMENT_BASELINE_TO,
      --  Aligns the position of the inline object (e.g. image, table) specified by INLINE_ALIGNMENT_*_TO
      --  constant to the center of the text.
      INLINE_ALIGNMENT_TO_CENTER,
      --  Aligns center of the inline object (e.g. image, table) to the center of the text. Equivalent to
      --  INLINE_ALIGNMENT_CENTER_TO | INLINE_ALIGNMENT_TO_CENTER.
      INLINE_ALIGNMENT_CENTER,
      --  Aligns the position of the inline object (e.g. image, table) specified by INLINE_ALIGNMENT_*_TO
      --  constant to the baseline of the text.
      INLINE_ALIGNMENT_TO_BASELINE,
      --  Aligns inline object (e.g. image, table) to the bottom of the text.
      INLINE_ALIGNMENT_TO_BOTTOM,
      --  Aligns bottom of the inline object (e.g. image, table) to the bottom of the text. Equivalent to
      --  INLINE_ALIGNMENT_BOTTOM_TO | INLINE_ALIGNMENT_TO_BOTTOM.
      INLINE_ALIGNMENT_BOTTOM);
   for InlineAlignment use
     (INLINE_ALIGNMENT_TOP_TO => 0,
      INLINE_ALIGNMENT_CENTER_TO => 1,
      INLINE_ALIGNMENT_BOTTOM_TO => 2,
      INLINE_ALIGNMENT_BASELINE_TO => 3,
      INLINE_ALIGNMENT_TO_CENTER => 4,
      INLINE_ALIGNMENT_CENTER => 5,
      INLINE_ALIGNMENT_TO_BASELINE => 8,
      INLINE_ALIGNMENT_TO_BOTTOM => 12,
      INLINE_ALIGNMENT_BOTTOM => 14);
   for InlineAlignment'Size use 64;
   --  Aligns the position of the inline object (e.g. image, table) specified by INLINE_ALIGNMENT_*_TO constant
   --  to the top of the text.
   INLINE_ALIGNMENT_TO_TOP : constant InlineAlignment := INLINE_ALIGNMENT_TOP_TO;
   --  Aligns top of the inline object (e.g. image, table) to the top of the text. Equivalent to
   --  INLINE_ALIGNMENT_TOP_TO | INLINE_ALIGNMENT_TO_TOP.
   INLINE_ALIGNMENT_TOP : constant InlineAlignment := INLINE_ALIGNMENT_TOP_TO;
   --  A bit mask for INLINE_ALIGNMENT_*_TO alignment constants.
   INLINE_ALIGNMENT_IMAGE_MASK : constant InlineAlignment := INLINE_ALIGNMENT_BASELINE_TO;
   --  A bit mask for INLINE_ALIGNMENT_TO_* alignment constants.
   INLINE_ALIGNMENT_TEXT_MASK : constant InlineAlignment := INLINE_ALIGNMENT_TO_BOTTOM;

   type EulerOrder is
      --  Specifies that Euler angles should be in intrinsic XYZ order. When composing, the rotations happen
      --  around the local X, Y, and Z axes, in that order. When decomposing, the order is reversed, first Z,
      --  then Y, and X last.
     (EULER_ORDER_XYZ,
      --  Specifies that Euler angles should be in intrinsic XZY order. When composing, the rotations happen
      --  around the local X, Z, and Y axes, in that order. When decomposing, the order is reversed, first Y,
      --  then Z, and X last.
      EULER_ORDER_XZY,
      --  Specifies that Euler angles should be in intrinsic YXZ order. When composing, the rotations happen
      --  around the local Y, X, and Z axes, in that order. When decomposing, the order is reversed, first Z,
      --  then X, and Y last.
      EULER_ORDER_YXZ,
      --  Specifies that Euler angles should be in intrinsic YZX order. When composing, the rotations happen
      --  around the local Y, Z, and X axes, in that order. When decomposing, the order is reversed, first X,
      --  then Z, and Y last.
      EULER_ORDER_YZX,
      --  Specifies that Euler angles should be in intrinsic ZXY order. When composing, the rotations happen
      --  around the local Z, X, and Y axes, in that order. When decomposing, the order is reversed, first Y,
      --  then X, and Z last.
      EULER_ORDER_ZXY,
      --  Specifies that Euler angles should be in intrinsic ZYX order. When composing, the rotations happen
      --  around the local Z, Y, and X axes, in that order. When decomposing, the order is reversed, first X,
      --  then Y, and Z last.
      EULER_ORDER_ZYX);
   for EulerOrder use
     (EULER_ORDER_XYZ => 0,
      EULER_ORDER_XZY => 1,
      EULER_ORDER_YXZ => 2,
      EULER_ORDER_YZX => 3,
      EULER_ORDER_ZXY => 4,
      EULER_ORDER_ZYX => 5);
   for EulerOrder'Size use 64;

   type Key is
      --  Enum value which doesn't correspond to any key. This is used to initialize Key properties with a
      --  generic state.
     (KEY_NONE,
      --  Space key.
      KEY_SPACE,
      --  Exclamation mark (!) key.
      KEY_EXCLAM,
      --  Double quotation mark (") key.
      KEY_QUOTEDBL,
      --  Number sign or hash (#) key.
      KEY_NUMBERSIGN,
      --  Dollar sign ($) key.
      KEY_DOLLAR,
      --  Percent sign (%) key.
      KEY_PERCENT,
      --  Ampersand (&) key.
      KEY_AMPERSAND,
      --  Apostrophe (') key.
      KEY_APOSTROPHE,
      --  Left parenthesis (() key.
      KEY_PARENLEFT,
      --  Right parenthesis ()) key.
      KEY_PARENRIGHT,
      --  Asterisk (*) key.
      KEY_ASTERISK,
      --  Plus (+) key.
      KEY_PLUS,
      --  Comma (,) key.
      KEY_COMMA,
      --  Minus (-) key.
      KEY_MINUS,
      --  Period (.) key.
      KEY_PERIOD,
      --  Slash (/) key.
      KEY_SLASH,
      --  Number 0 key.
      KEY_0,
      --  Number 1 key.
      KEY_1,
      --  Number 2 key.
      KEY_2,
      --  Number 3 key.
      KEY_3,
      --  Number 4 key.
      KEY_4,
      --  Number 5 key.
      KEY_5,
      --  Number 6 key.
      KEY_6,
      --  Number 7 key.
      KEY_7,
      --  Number 8 key.
      KEY_8,
      --  Number 9 key.
      KEY_9,
      --  Colon (:) key.
      KEY_COLON,
      --  Semicolon (;) key.
      KEY_SEMICOLON,
      --  Less-than sign (<) key.
      KEY_LESS,
      --  Equal sign (=) key.
      KEY_EQUAL,
      --  Greater-than sign (>) key.
      KEY_GREATER,
      --  Question mark (?) key.
      KEY_QUESTION,
      --  At sign (@) key.
      KEY_AT,
      --  A key.
      KEY_A,
      --  B key.
      KEY_B,
      --  C key.
      KEY_C,
      --  D key.
      KEY_D,
      --  E key.
      KEY_E,
      --  F key.
      KEY_F,
      --  G key.
      KEY_G,
      --  H key.
      KEY_H,
      --  I key.
      KEY_I,
      --  J key.
      KEY_J,
      --  K key.
      KEY_K,
      --  L key.
      KEY_L,
      --  M key.
      KEY_M,
      --  N key.
      KEY_N,
      --  O key.
      KEY_O,
      --  P key.
      KEY_P,
      --  Q key.
      KEY_Q,
      --  R key.
      KEY_R,
      --  S key.
      KEY_S,
      --  T key.
      KEY_T,
      --  U key.
      KEY_U,
      --  V key.
      KEY_V,
      --  W key.
      KEY_W,
      --  X key.
      KEY_X,
      --  Y key.
      KEY_Y,
      --  Z key.
      KEY_Z,
      --  Left bracket ([code skip-lint][[/code]) key.
      KEY_BRACKETLEFT,
      --  Backslash (\) key.
      KEY_BACKSLASH,
      --  Right bracket (]) key.
      KEY_BRACKETRIGHT,
      --  Caret (^) key.
      KEY_ASCIICIRCUM,
      --  Underscore (_) key.
      KEY_UNDERSCORE,
      --  Backtick (`) key.
      KEY_QUOTELEFT,
      --  Left brace ({) key.
      KEY_BRACELEFT,
      --  Vertical bar or pipe (|) key.
      KEY_BAR,
      --  Right brace (}) key.
      KEY_BRACERIGHT,
      --  Tilde (~) key.
      KEY_ASCIITILDE,
      --  Yen symbol (?) key.
      KEY_YEN,
      --  Section sign (?) key.
      KEY_SECTION,
      --  Keycodes with this bit applied are non-printable.
      KEY_SPECIAL,
      --  Escape key.
      KEY_ESCAPE,
      --  Tab key.
      KEY_TAB,
      --  Shift + Tab key.
      KEY_BACKTAB,
      --  Backspace key.
      KEY_BACKSPACE,
      --  Return key (on the main keyboard).
      KEY_ENTER,
      --  Enter key on the numeric keypad.
      KEY_KP_ENTER,
      --  Insert key.
      KEY_INSERT,
      --  Delete key.
      KEY_DELETE,
      --  Pause key.
      KEY_PAUSE,
      --  Print Screen key.
      KEY_PRINT,
      --  System Request key.
      KEY_SYSREQ,
      --  Clear key.
      KEY_CLEAR,
      --  Home key.
      KEY_HOME,
      --  End key.
      KEY_END,
      --  Left arrow key.
      KEY_LEFT,
      --  Up arrow key.
      KEY_UP,
      --  Right arrow key.
      KEY_RIGHT,
      --  Down arrow key.
      KEY_DOWN,
      --  Page Up key.
      KEY_PAGEUP,
      --  Page Down key.
      KEY_PAGEDOWN,
      --  Shift key.
      KEY_SHIFT,
      --  Control key.
      KEY_CTRL,
      --  Meta key.
      KEY_META,
      --  Alt key.
      KEY_ALT,
      --  Caps Lock key.
      KEY_CAPSLOCK,
      --  Num Lock key.
      KEY_NUMLOCK,
      --  Scroll Lock key.
      KEY_SCROLLLOCK,
      --  F1 key.
      KEY_F1,
      --  F2 key.
      KEY_F2,
      --  F3 key.
      KEY_F3,
      --  F4 key.
      KEY_F4,
      --  F5 key.
      KEY_F5,
      --  F6 key.
      KEY_F6,
      --  F7 key.
      KEY_F7,
      --  F8 key.
      KEY_F8,
      --  F9 key.
      KEY_F9,
      --  F10 key.
      KEY_F10,
      --  F11 key.
      KEY_F11,
      --  F12 key.
      KEY_F12,
      --  F13 key.
      KEY_F13,
      --  F14 key.
      KEY_F14,
      --  F15 key.
      KEY_F15,
      --  F16 key.
      KEY_F16,
      --  F17 key.
      KEY_F17,
      --  F18 key.
      KEY_F18,
      --  F19 key.
      KEY_F19,
      --  F20 key.
      KEY_F20,
      --  F21 key.
      KEY_F21,
      --  F22 key.
      KEY_F22,
      --  F23 key.
      KEY_F23,
      --  F24 key.
      KEY_F24,
      --  F25 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F25,
      --  F26 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F26,
      --  F27 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F27,
      --  F28 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F28,
      --  F29 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F29,
      --  F30 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F30,
      --  F31 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F31,
      --  F32 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F32,
      --  F33 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F33,
      --  F34 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F34,
      --  F35 key. Only supported on macOS and Linux due to a Windows limitation.
      KEY_F35,
      --  Context menu key.
      KEY_MENU,
      --  Hyper key. (On Linux/X11 only).
      KEY_HYPER,
      --  Help key.
      KEY_HELP,
      --  Back key.
      KEY_BACK,
      --  Forward key.
      KEY_FORWARD,
      --  Media stop key.
      KEY_STOP,
      --  Refresh key.
      KEY_REFRESH,
      --  Volume down key.
      KEY_VOLUMEDOWN,
      --  Mute volume key.
      KEY_VOLUMEMUTE,
      --  Volume up key.
      KEY_VOLUMEUP,
      --  Media play key.
      KEY_MEDIAPLAY,
      --  Media stop key.
      KEY_MEDIASTOP,
      --  Previous song key.
      KEY_MEDIAPREVIOUS,
      --  Next song key.
      KEY_MEDIANEXT,
      --  Media record key.
      KEY_MEDIARECORD,
      --  Home page key.
      KEY_HOMEPAGE,
      --  Favorites key.
      KEY_FAVORITES,
      --  Search key.
      KEY_SEARCH,
      --  Standby key.
      KEY_STANDBY,
      --  Open URL / Launch Browser key.
      KEY_OPENURL,
      --  Launch Mail key.
      KEY_LAUNCHMAIL,
      --  Launch Media key.
      KEY_LAUNCHMEDIA,
      --  Launch Shortcut 0 key.
      KEY_LAUNCH0,
      --  Launch Shortcut 1 key.
      KEY_LAUNCH1,
      --  Launch Shortcut 2 key.
      KEY_LAUNCH2,
      --  Launch Shortcut 3 key.
      KEY_LAUNCH3,
      --  Launch Shortcut 4 key.
      KEY_LAUNCH4,
      --  Launch Shortcut 5 key.
      KEY_LAUNCH5,
      --  Launch Shortcut 6 key.
      KEY_LAUNCH6,
      --  Launch Shortcut 7 key.
      KEY_LAUNCH7,
      --  Launch Shortcut 8 key.
      KEY_LAUNCH8,
      --  Launch Shortcut 9 key.
      KEY_LAUNCH9,
      --  Launch Shortcut A key.
      KEY_LAUNCHA,
      --  Launch Shortcut B key.
      KEY_LAUNCHB,
      --  Launch Shortcut C key.
      KEY_LAUNCHC,
      --  Launch Shortcut D key.
      KEY_LAUNCHD,
      --  Launch Shortcut E key.
      KEY_LAUNCHE,
      --  Launch Shortcut F key.
      KEY_LAUNCHF,
      --  "Globe" key on Mac / iPad keyboard.
      KEY_GLOBE,
      --  "On-screen keyboard" key on iPad keyboard.
      KEY_KEYBOARD,
      --  ?? key on Mac keyboard.
      KEY_JIS_EISU,
      --  ?? key on Mac keyboard.
      KEY_JIS_KANA,
      --  Multiply (*) key on the numeric keypad.
      KEY_KP_MULTIPLY,
      --  Divide (/) key on the numeric keypad.
      KEY_KP_DIVIDE,
      --  Subtract (-) key on the numeric keypad.
      KEY_KP_SUBTRACT,
      --  Period (.) key on the numeric keypad.
      KEY_KP_PERIOD,
      --  Add (+) key on the numeric keypad.
      KEY_KP_ADD,
      --  Number 0 on the numeric keypad.
      KEY_KP_0,
      --  Number 1 on the numeric keypad.
      KEY_KP_1,
      --  Number 2 on the numeric keypad.
      KEY_KP_2,
      --  Number 3 on the numeric keypad.
      KEY_KP_3,
      --  Number 4 on the numeric keypad.
      KEY_KP_4,
      --  Number 5 on the numeric keypad.
      KEY_KP_5,
      --  Number 6 on the numeric keypad.
      KEY_KP_6,
      --  Number 7 on the numeric keypad.
      KEY_KP_7,
      --  Number 8 on the numeric keypad.
      KEY_KP_8,
      --  Number 9 on the numeric keypad.
      KEY_KP_9,
      --  Unknown key.
      KEY_UNKNOWN);
   for Key use
     (KEY_NONE => 0,
      KEY_SPACE => 32,
      KEY_EXCLAM => 33,
      KEY_QUOTEDBL => 34,
      KEY_NUMBERSIGN => 35,
      KEY_DOLLAR => 36,
      KEY_PERCENT => 37,
      KEY_AMPERSAND => 38,
      KEY_APOSTROPHE => 39,
      KEY_PARENLEFT => 40,
      KEY_PARENRIGHT => 41,
      KEY_ASTERISK => 42,
      KEY_PLUS => 43,
      KEY_COMMA => 44,
      KEY_MINUS => 45,
      KEY_PERIOD => 46,
      KEY_SLASH => 47,
      KEY_0 => 48,
      KEY_1 => 49,
      KEY_2 => 50,
      KEY_3 => 51,
      KEY_4 => 52,
      KEY_5 => 53,
      KEY_6 => 54,
      KEY_7 => 55,
      KEY_8 => 56,
      KEY_9 => 57,
      KEY_COLON => 58,
      KEY_SEMICOLON => 59,
      KEY_LESS => 60,
      KEY_EQUAL => 61,
      KEY_GREATER => 62,
      KEY_QUESTION => 63,
      KEY_AT => 64,
      KEY_A => 65,
      KEY_B => 66,
      KEY_C => 67,
      KEY_D => 68,
      KEY_E => 69,
      KEY_F => 70,
      KEY_G => 71,
      KEY_H => 72,
      KEY_I => 73,
      KEY_J => 74,
      KEY_K => 75,
      KEY_L => 76,
      KEY_M => 77,
      KEY_N => 78,
      KEY_O => 79,
      KEY_P => 80,
      KEY_Q => 81,
      KEY_R => 82,
      KEY_S => 83,
      KEY_T => 84,
      KEY_U => 85,
      KEY_V => 86,
      KEY_W => 87,
      KEY_X => 88,
      KEY_Y => 89,
      KEY_Z => 90,
      KEY_BRACKETLEFT => 91,
      KEY_BACKSLASH => 92,
      KEY_BRACKETRIGHT => 93,
      KEY_ASCIICIRCUM => 94,
      KEY_UNDERSCORE => 95,
      KEY_QUOTELEFT => 96,
      KEY_BRACELEFT => 123,
      KEY_BAR => 124,
      KEY_BRACERIGHT => 125,
      KEY_ASCIITILDE => 126,
      KEY_YEN => 165,
      KEY_SECTION => 167,
      KEY_SPECIAL => 4194304,
      KEY_ESCAPE => 4194305,
      KEY_TAB => 4194306,
      KEY_BACKTAB => 4194307,
      KEY_BACKSPACE => 4194308,
      KEY_ENTER => 4194309,
      KEY_KP_ENTER => 4194310,
      KEY_INSERT => 4194311,
      KEY_DELETE => 4194312,
      KEY_PAUSE => 4194313,
      KEY_PRINT => 4194314,
      KEY_SYSREQ => 4194315,
      KEY_CLEAR => 4194316,
      KEY_HOME => 4194317,
      KEY_END => 4194318,
      KEY_LEFT => 4194319,
      KEY_UP => 4194320,
      KEY_RIGHT => 4194321,
      KEY_DOWN => 4194322,
      KEY_PAGEUP => 4194323,
      KEY_PAGEDOWN => 4194324,
      KEY_SHIFT => 4194325,
      KEY_CTRL => 4194326,
      KEY_META => 4194327,
      KEY_ALT => 4194328,
      KEY_CAPSLOCK => 4194329,
      KEY_NUMLOCK => 4194330,
      KEY_SCROLLLOCK => 4194331,
      KEY_F1 => 4194332,
      KEY_F2 => 4194333,
      KEY_F3 => 4194334,
      KEY_F4 => 4194335,
      KEY_F5 => 4194336,
      KEY_F6 => 4194337,
      KEY_F7 => 4194338,
      KEY_F8 => 4194339,
      KEY_F9 => 4194340,
      KEY_F10 => 4194341,
      KEY_F11 => 4194342,
      KEY_F12 => 4194343,
      KEY_F13 => 4194344,
      KEY_F14 => 4194345,
      KEY_F15 => 4194346,
      KEY_F16 => 4194347,
      KEY_F17 => 4194348,
      KEY_F18 => 4194349,
      KEY_F19 => 4194350,
      KEY_F20 => 4194351,
      KEY_F21 => 4194352,
      KEY_F22 => 4194353,
      KEY_F23 => 4194354,
      KEY_F24 => 4194355,
      KEY_F25 => 4194356,
      KEY_F26 => 4194357,
      KEY_F27 => 4194358,
      KEY_F28 => 4194359,
      KEY_F29 => 4194360,
      KEY_F30 => 4194361,
      KEY_F31 => 4194362,
      KEY_F32 => 4194363,
      KEY_F33 => 4194364,
      KEY_F34 => 4194365,
      KEY_F35 => 4194366,
      KEY_MENU => 4194370,
      KEY_HYPER => 4194371,
      KEY_HELP => 4194373,
      KEY_BACK => 4194376,
      KEY_FORWARD => 4194377,
      KEY_STOP => 4194378,
      KEY_REFRESH => 4194379,
      KEY_VOLUMEDOWN => 4194380,
      KEY_VOLUMEMUTE => 4194381,
      KEY_VOLUMEUP => 4194382,
      KEY_MEDIAPLAY => 4194388,
      KEY_MEDIASTOP => 4194389,
      KEY_MEDIAPREVIOUS => 4194390,
      KEY_MEDIANEXT => 4194391,
      KEY_MEDIARECORD => 4194392,
      KEY_HOMEPAGE => 4194393,
      KEY_FAVORITES => 4194394,
      KEY_SEARCH => 4194395,
      KEY_STANDBY => 4194396,
      KEY_OPENURL => 4194397,
      KEY_LAUNCHMAIL => 4194398,
      KEY_LAUNCHMEDIA => 4194399,
      KEY_LAUNCH0 => 4194400,
      KEY_LAUNCH1 => 4194401,
      KEY_LAUNCH2 => 4194402,
      KEY_LAUNCH3 => 4194403,
      KEY_LAUNCH4 => 4194404,
      KEY_LAUNCH5 => 4194405,
      KEY_LAUNCH6 => 4194406,
      KEY_LAUNCH7 => 4194407,
      KEY_LAUNCH8 => 4194408,
      KEY_LAUNCH9 => 4194409,
      KEY_LAUNCHA => 4194410,
      KEY_LAUNCHB => 4194411,
      KEY_LAUNCHC => 4194412,
      KEY_LAUNCHD => 4194413,
      KEY_LAUNCHE => 4194414,
      KEY_LAUNCHF => 4194415,
      KEY_GLOBE => 4194416,
      KEY_KEYBOARD => 4194417,
      KEY_JIS_EISU => 4194418,
      KEY_JIS_KANA => 4194419,
      KEY_KP_MULTIPLY => 4194433,
      KEY_KP_DIVIDE => 4194434,
      KEY_KP_SUBTRACT => 4194435,
      KEY_KP_PERIOD => 4194436,
      KEY_KP_ADD => 4194437,
      KEY_KP_0 => 4194438,
      KEY_KP_1 => 4194439,
      KEY_KP_2 => 4194440,
      KEY_KP_3 => 4194441,
      KEY_KP_4 => 4194442,
      KEY_KP_5 => 4194443,
      KEY_KP_6 => 4194444,
      KEY_KP_7 => 4194445,
      KEY_KP_8 => 4194446,
      KEY_KP_9 => 4194447,
      KEY_UNKNOWN => 8388607);
   for Key'Size use 64;

   type KeyModifierMask is new Interfaces.Unsigned_64;
   --  Bit mask with all bits enabled except for modifier keys. Apply it to remove modifiers.
   --
   --    var keycode = KEY_A | KEY_MASK_SHIFT
   --    keycode = keycode & KEY_CODE_MASK
   --    print(keycode) # KEY_A
   KEY_CODE_MASK         : constant KeyModifierMask := 8388607;
   --  Automatically remapped to KEY_META on macOS and KEY_CTRL on other platforms, this mask is never set in the
   --  actual events, and should be used for key mapping only.
   KEY_MASK_CMD_OR_CTRL  : constant KeyModifierMask := 16777216;
   --  Shift key mask.
   KEY_MASK_SHIFT        : constant KeyModifierMask := 33554432;
   --  Alt or Option (on macOS) key mask.
   KEY_MASK_ALT          : constant KeyModifierMask := 67108864;
   --  Command (on macOS) or Meta/Windows key mask.
   KEY_MASK_META         : constant KeyModifierMask := 134217728;
   --  Control key mask.
   KEY_MASK_CTRL         : constant KeyModifierMask := 268435456;
   --  Keypad key mask.
   KEY_MASK_KPAD         : constant KeyModifierMask := 536870912;
   --  Group Switch key mask.
   KEY_MASK_GROUP_SWITCH : constant KeyModifierMask := 1073741824;
   --  Bit mask with all modifier bits enabled. Apply it to isolate modifiers.
   --
   --    var keycode = KEY_A | KEY_MASK_SHIFT
   --    keycode = keycode & KEY_MODIFIER_MASK
   --    print(keycode) # KEY_MASK_SHIFT
   KEY_MODIFIER_MASK     : constant KeyModifierMask := 2130706432;

   type KeyLocation is
      --  Used for keys which only appear once, or when a comparison doesn't need to differentiate the LEFT
      --  and RIGHT versions.
      --  For example, when using InputEvent.Is_Match, an event which has KEY_LOCATION_UNSPECIFIED will match
      --  any KeyLocation on the passed event.
     (KEY_LOCATION_UNSPECIFIED,
      --  A key which is to the left of its twin.
      KEY_LOCATION_LEFT,
      --  A key which is to the right of its twin.
      KEY_LOCATION_RIGHT);
   for KeyLocation use
     (KEY_LOCATION_UNSPECIFIED => 0,
      KEY_LOCATION_LEFT => 1,
      KEY_LOCATION_RIGHT => 2);
   for KeyLocation'Size use 64;

   type MouseButton is
      --  Enum value which doesn't correspond to any mouse button. This is used to initialize MouseButton
      --  properties with a generic state.
     (MOUSE_BUTTON_NONE,
      --  Primary mouse button, usually assigned to the left button.
      MOUSE_BUTTON_LEFT,
      --  Secondary mouse button, usually assigned to the right button.
      MOUSE_BUTTON_RIGHT,
      --  Middle mouse button.
      MOUSE_BUTTON_MIDDLE,
      --  Mouse wheel scrolling up.
      MOUSE_BUTTON_WHEEL_UP,
      --  Mouse wheel scrolling down.
      MOUSE_BUTTON_WHEEL_DOWN,
      --  Mouse wheel left button (only present on some mice).
      MOUSE_BUTTON_WHEEL_LEFT,
      --  Mouse wheel right button (only present on some mice).
      MOUSE_BUTTON_WHEEL_RIGHT,
      --  Extra mouse button 1. This is sometimes present, usually to the sides of the mouse.
      MOUSE_BUTTON_XBUTTON1,
      --  Extra mouse button 2. This is sometimes present, usually to the sides of the mouse.
      MOUSE_BUTTON_XBUTTON2);
   for MouseButton use
     (MOUSE_BUTTON_NONE => 0,
      MOUSE_BUTTON_LEFT => 1,
      MOUSE_BUTTON_RIGHT => 2,
      MOUSE_BUTTON_MIDDLE => 3,
      MOUSE_BUTTON_WHEEL_UP => 4,
      MOUSE_BUTTON_WHEEL_DOWN => 5,
      MOUSE_BUTTON_WHEEL_LEFT => 6,
      MOUSE_BUTTON_WHEEL_RIGHT => 7,
      MOUSE_BUTTON_XBUTTON1 => 8,
      MOUSE_BUTTON_XBUTTON2 => 9);
   for MouseButton'Size use 64;

   type MouseButtonMask is new Interfaces.Unsigned_64;
   --  Primary mouse button mask, usually for the left button.
   MOUSE_BUTTON_MASK_LEFT        : constant MouseButtonMask := 1;
   --  Secondary mouse button mask, usually for the right button.
   MOUSE_BUTTON_MASK_RIGHT       : constant MouseButtonMask := 2;
   --  Middle mouse button mask.
   MOUSE_BUTTON_MASK_MIDDLE      : constant MouseButtonMask := 4;
   --  Extra mouse button 1 mask.
   MOUSE_BUTTON_MASK_MB_XBUTTON1 : constant MouseButtonMask := 128;
   --  Extra mouse button 2 mask.
   MOUSE_BUTTON_MASK_MB_XBUTTON2 : constant MouseButtonMask := 256;

   type JoyButton is
      --  An invalid game controller button.
     (JOY_BUTTON_INVALID,
      --  Game controller SDL button A. Corresponds to the bottom action button: Sony Cross, Xbox A, Nintendo
      --  B.
      JOY_BUTTON_A,
      --  Game controller SDL button B. Corresponds to the right action button: Sony Circle, Xbox B, Nintendo
      --  A.
      JOY_BUTTON_B,
      --  Game controller SDL button X. Corresponds to the left action button: Sony Square, Xbox X, Nintendo
      --  Y.
      JOY_BUTTON_X,
      --  Game controller SDL button Y. Corresponds to the top action button: Sony Triangle, Xbox Y, Nintendo
      --  X.
      JOY_BUTTON_Y,
      --  Game controller SDL back button. Corresponds to the Sony Select, Xbox Back, Nintendo - button.
      JOY_BUTTON_BACK,
      --  Game controller SDL guide button. Corresponds to the Sony PS, Xbox Home button.
      JOY_BUTTON_GUIDE,
      --  Game controller SDL start button. Corresponds to the Sony Options, Xbox Menu, Nintendo + button.
      JOY_BUTTON_START,
      --  Game controller SDL left stick button. Corresponds to the Sony L3, Xbox L/LS button.
      JOY_BUTTON_LEFT_STICK,
      --  Game controller SDL right stick button. Corresponds to the Sony R3, Xbox R/RS button.
      JOY_BUTTON_RIGHT_STICK,
      --  Game controller SDL left shoulder button. Corresponds to the Sony L1, Xbox LB button.
      JOY_BUTTON_LEFT_SHOULDER,
      --  Game controller SDL right shoulder button. Corresponds to the Sony R1, Xbox RB button.
      JOY_BUTTON_RIGHT_SHOULDER,
      --  Game controller D-pad up button.
      JOY_BUTTON_DPAD_UP,
      --  Game controller D-pad down button.
      JOY_BUTTON_DPAD_DOWN,
      --  Game controller D-pad left button.
      JOY_BUTTON_DPAD_LEFT,
      --  Game controller D-pad right button.
      JOY_BUTTON_DPAD_RIGHT,
      --  Game controller SDL miscellaneous button. Corresponds to Xbox share button, PS5 microphone button,
      --  Nintendo Switch capture button.
      JOY_BUTTON_MISC1,
      --  Game controller SDL paddle 1 button.
      JOY_BUTTON_PADDLE1,
      --  Game controller SDL paddle 2 button.
      JOY_BUTTON_PADDLE2,
      --  Game controller SDL paddle 3 button.
      JOY_BUTTON_PADDLE3,
      --  Game controller SDL paddle 4 button.
      JOY_BUTTON_PADDLE4,
      --  Game controller SDL touchpad button.
      JOY_BUTTON_TOUCHPAD,
      --  Game controller SDL miscellaneous button. Used by Nintendo Switch 2 Pro Controller and Horipad Steam
      --  controllers.
      JOY_BUTTON_MISC2,
      --  Game controller SDL miscellaneous button.
      JOY_BUTTON_MISC3,
      --  Game controller SDL miscellaneous button.
      JOY_BUTTON_MISC4,
      --  Game controller SDL miscellaneous button.
      JOY_BUTTON_MISC5,
      --  Game controller SDL miscellaneous button.
      JOY_BUTTON_MISC6,
      --  The number of SDL game controller buttons.
      JOY_BUTTON_SDL_MAX,
      --  The maximum number of game controller buttons supported by the engine. The actual limit may be lower
      --  on specific platforms:
      --  - Android: Up to 36 buttons.
      --  - Linux: Up to 80 buttons.
      --  - Windows and macOS: Up to 128 buttons.
      JOY_BUTTON_MAX);
   for JoyButton use
     (JOY_BUTTON_INVALID => -1,
      JOY_BUTTON_A => 0,
      JOY_BUTTON_B => 1,
      JOY_BUTTON_X => 2,
      JOY_BUTTON_Y => 3,
      JOY_BUTTON_BACK => 4,
      JOY_BUTTON_GUIDE => 5,
      JOY_BUTTON_START => 6,
      JOY_BUTTON_LEFT_STICK => 7,
      JOY_BUTTON_RIGHT_STICK => 8,
      JOY_BUTTON_LEFT_SHOULDER => 9,
      JOY_BUTTON_RIGHT_SHOULDER => 10,
      JOY_BUTTON_DPAD_UP => 11,
      JOY_BUTTON_DPAD_DOWN => 12,
      JOY_BUTTON_DPAD_LEFT => 13,
      JOY_BUTTON_DPAD_RIGHT => 14,
      JOY_BUTTON_MISC1 => 15,
      JOY_BUTTON_PADDLE1 => 16,
      JOY_BUTTON_PADDLE2 => 17,
      JOY_BUTTON_PADDLE3 => 18,
      JOY_BUTTON_PADDLE4 => 19,
      JOY_BUTTON_TOUCHPAD => 20,
      JOY_BUTTON_MISC2 => 21,
      JOY_BUTTON_MISC3 => 22,
      JOY_BUTTON_MISC4 => 23,
      JOY_BUTTON_MISC5 => 24,
      JOY_BUTTON_MISC6 => 25,
      JOY_BUTTON_SDL_MAX => 26,
      JOY_BUTTON_MAX => 128);
   for JoyButton'Size use 64;

   type JoyAxis is
      --  An invalid game controller axis.
     (JOY_AXIS_INVALID,
      --  Game controller left joystick x-axis.
      JOY_AXIS_LEFT_X,
      --  Game controller left joystick y-axis.
      JOY_AXIS_LEFT_Y,
      --  Game controller right joystick x-axis.
      JOY_AXIS_RIGHT_X,
      --  Game controller right joystick y-axis.
      JOY_AXIS_RIGHT_Y,
      --  Game controller left trigger axis.
      JOY_AXIS_TRIGGER_LEFT,
      --  Game controller right trigger axis.
      JOY_AXIS_TRIGGER_RIGHT,
      --  The number of SDL game controller axes.
      JOY_AXIS_SDL_MAX,
      --  The maximum number of game controller axes: OpenVR supports up to 5 Joysticks making a total of 10
      --  axes.
      JOY_AXIS_MAX);
   for JoyAxis use
     (JOY_AXIS_INVALID => -1,
      JOY_AXIS_LEFT_X => 0,
      JOY_AXIS_LEFT_Y => 1,
      JOY_AXIS_RIGHT_X => 2,
      JOY_AXIS_RIGHT_Y => 3,
      JOY_AXIS_TRIGGER_LEFT => 4,
      JOY_AXIS_TRIGGER_RIGHT => 5,
      JOY_AXIS_SDL_MAX => 6,
      JOY_AXIS_MAX => 10);
   for JoyAxis'Size use 64;

   type MIDIMessage is
      --  Does not correspond to any MIDI message. This is the default value of InputEventMIDI.message.
     (MIDI_MESSAGE_NONE,
      --  MIDI message sent when a note is released.
      --  Note: Not all MIDI devices send this message; some may send MIDI_MESSAGE_NOTE_ON with
      --  InputEventMIDI.velocity set to 0.
      MIDI_MESSAGE_NOTE_OFF,
      --  MIDI message sent when a note is pressed.
      MIDI_MESSAGE_NOTE_ON,
      --  MIDI message sent to indicate a change in pressure while a note is being pressed down, also called
      --  aftertouch.
      MIDI_MESSAGE_AFTERTOUCH,
      --  MIDI message sent when a controller value changes. In a MIDI device, a controller is any input that
      --  doesn't play notes. These may include sliders for volume, balance, and panning, as well as switches
      --  and pedals. See the General MIDI specification
      --  (https://en.wikipedia.org/wiki/General_MIDI#Controller_events) for a small list.
      MIDI_MESSAGE_CONTROL_CHANGE,
      --  MIDI message sent when the MIDI device changes its current instrument (also called program or
      --  preset).
      MIDI_MESSAGE_PROGRAM_CHANGE,
      --  MIDI message sent to indicate a change in pressure for the whole channel. Some MIDI devices may send
      --  this instead of MIDI_MESSAGE_AFTERTOUCH.
      MIDI_MESSAGE_CHANNEL_PRESSURE,
      --  MIDI message sent when the value of the pitch bender changes, usually a wheel on the MIDI device.
      MIDI_MESSAGE_PITCH_BEND,
      --  MIDI system exclusive (SysEx) message. This type of message is not standardized and it's highly
      --  dependent on the MIDI device sending it.
      --  Note: Getting this message's data from InputEventMIDI is not implemented.
      MIDI_MESSAGE_SYSTEM_EXCLUSIVE,
      --  MIDI message sent every quarter frame to keep connected MIDI devices synchronized. Related to
      --  MIDI_MESSAGE_TIMING_CLOCK.
      --  Note: Getting this message's data from InputEventMIDI is not implemented.
      MIDI_MESSAGE_QUARTER_FRAME,
      --  MIDI message sent to jump onto a new position in the current sequence or song.
      --  Note: Getting this message's data from InputEventMIDI is not implemented.
      MIDI_MESSAGE_SONG_POSITION_POINTER,
      --  MIDI message sent to select a sequence or song to play.
      --  Note: Getting this message's data from InputEventMIDI is not implemented.
      MIDI_MESSAGE_SONG_SELECT,
      --  MIDI message sent to request a tuning calibration. Used on analog synthesizers. Most modern MIDI
      --  devices do not need this message.
      MIDI_MESSAGE_TUNE_REQUEST,
      --  MIDI message sent 24 times after MIDI_MESSAGE_QUARTER_FRAME, to keep connected MIDI devices
      --  synchronized.
      MIDI_MESSAGE_TIMING_CLOCK,
      --  MIDI message sent to start the current sequence or song from the beginning.
      MIDI_MESSAGE_START,
      --  MIDI message sent to resume from the point the current sequence or song was paused.
      MIDI_MESSAGE_CONTINUE,
      --  MIDI message sent to pause the current sequence or song.
      MIDI_MESSAGE_STOP,
      --  MIDI message sent repeatedly while the MIDI device is idle, to tell the receiver that the connection
      --  is alive. Most MIDI devices do not send this message.
      MIDI_MESSAGE_ACTIVE_SENSING,
      --  MIDI message sent to reset a MIDI device to its default state, as if it was just turned on. It
      --  should not be sent when the MIDI device is being turned on.
      MIDI_MESSAGE_SYSTEM_RESET);
   for MIDIMessage use
     (MIDI_MESSAGE_NONE => 0,
      MIDI_MESSAGE_NOTE_OFF => 8,
      MIDI_MESSAGE_NOTE_ON => 9,
      MIDI_MESSAGE_AFTERTOUCH => 10,
      MIDI_MESSAGE_CONTROL_CHANGE => 11,
      MIDI_MESSAGE_PROGRAM_CHANGE => 12,
      MIDI_MESSAGE_CHANNEL_PRESSURE => 13,
      MIDI_MESSAGE_PITCH_BEND => 14,
      MIDI_MESSAGE_SYSTEM_EXCLUSIVE => 240,
      MIDI_MESSAGE_QUARTER_FRAME => 241,
      MIDI_MESSAGE_SONG_POSITION_POINTER => 242,
      MIDI_MESSAGE_SONG_SELECT => 243,
      MIDI_MESSAGE_TUNE_REQUEST => 246,
      MIDI_MESSAGE_TIMING_CLOCK => 248,
      MIDI_MESSAGE_START => 250,
      MIDI_MESSAGE_CONTINUE => 251,
      MIDI_MESSAGE_STOP => 252,
      MIDI_MESSAGE_ACTIVE_SENSING => 254,
      MIDI_MESSAGE_SYSTEM_RESET => 255);
   for MIDIMessage'Size use 64;

   type Error is
      --  Methods that return Error return OK when no error occurred.
      --  Since OK has value 0, and all other error constants are positive integers, it can also be used in
      --  boolean checks.
      --
      --    var error = method_that_returns_error()
      --    if error != OK:
      --        printerr("Failure!")
      --
      --    # Or, alternatively:
      --    if error:
      --        printerr("Still failing!")
      --
      --  Note: Many functions do not return an error code, but will print error messages to standard output.
     (OK,
      --  Generic error.
      FAILED,
      --  Unavailable error.
      ERR_UNAVAILABLE,
      --  Unconfigured error.
      ERR_UNCONFIGURED,
      --  Unauthorized error.
      ERR_UNAUTHORIZED,
      --  Parameter range error.
      ERR_PARAMETER_RANGE_ERROR,
      --  Out of memory (OOM) error.
      ERR_OUT_OF_MEMORY,
      --  File: Not found error.
      ERR_FILE_NOT_FOUND,
      --  File: Bad drive error.
      ERR_FILE_BAD_DRIVE,
      --  File: Bad path error.
      ERR_FILE_BAD_PATH,
      --  File: No permission error.
      ERR_FILE_NO_PERMISSION,
      --  File: Already in use error.
      ERR_FILE_ALREADY_IN_USE,
      --  File: Can't open error.
      ERR_FILE_CANT_OPEN,
      --  File: Can't write error.
      ERR_FILE_CANT_WRITE,
      --  File: Can't read error.
      ERR_FILE_CANT_READ,
      --  File: Unrecognized error.
      ERR_FILE_UNRECOGNIZED,
      --  File: Corrupt error.
      ERR_FILE_CORRUPT,
      --  File: Missing dependencies error.
      ERR_FILE_MISSING_DEPENDENCIES,
      --  File: End of file (EOF) error.
      ERR_FILE_EOF,
      --  Can't open error.
      ERR_CANT_OPEN,
      --  Can't create error.
      ERR_CANT_CREATE,
      --  Query failed error.
      ERR_QUERY_FAILED,
      --  Already in use error.
      ERR_ALREADY_IN_USE,
      --  Locked error.
      ERR_LOCKED,
      --  Timeout error.
      ERR_TIMEOUT,
      --  Can't connect error.
      ERR_CANT_CONNECT,
      --  Can't resolve error.
      ERR_CANT_RESOLVE,
      --  Connection error.
      ERR_CONNECTION_ERROR,
      --  Can't acquire resource error.
      ERR_CANT_ACQUIRE_RESOURCE,
      --  Can't fork process error.
      ERR_CANT_FORK,
      --  Invalid data error.
      ERR_INVALID_DATA,
      --  Invalid parameter error.
      ERR_INVALID_PARAMETER,
      --  Already exists error.
      ERR_ALREADY_EXISTS,
      --  Does not exist error.
      ERR_DOES_NOT_EXIST,
      --  Database: Read error.
      ERR_DATABASE_CANT_READ,
      --  Database: Write error.
      ERR_DATABASE_CANT_WRITE,
      --  Compilation failed error.
      ERR_COMPILATION_FAILED,
      --  Method not found error.
      ERR_METHOD_NOT_FOUND,
      --  Linking failed error.
      ERR_LINK_FAILED,
      --  Script failed error.
      ERR_SCRIPT_FAILED,
      --  Cycling link (import cycle) error.
      ERR_CYCLIC_LINK,
      --  Invalid declaration error.
      ERR_INVALID_DECLARATION,
      --  Duplicate symbol error.
      ERR_DUPLICATE_SYMBOL,
      --  Parse error.
      ERR_PARSE_ERROR,
      --  Busy error.
      ERR_BUSY,
      --  Skip error.
      ERR_SKIP,
      --  Help error. Used internally when passing --version or --help as executable options.
      ERR_HELP,
      --  Bug error, caused by an implementation issue in the method.
      --  Note: If a built-in method returns this code, please open an issue on the GitHub Issue Tracker
      --  (https://github.com/godotengine/godot/issues).
      ERR_BUG,
      --  Printer on fire error (this is an easter egg, no built-in methods return this error code).
      ERR_PRINTER_ON_FIRE);
   for Error use
     (OK => 0,
      FAILED => 1,
      ERR_UNAVAILABLE => 2,
      ERR_UNCONFIGURED => 3,
      ERR_UNAUTHORIZED => 4,
      ERR_PARAMETER_RANGE_ERROR => 5,
      ERR_OUT_OF_MEMORY => 6,
      ERR_FILE_NOT_FOUND => 7,
      ERR_FILE_BAD_DRIVE => 8,
      ERR_FILE_BAD_PATH => 9,
      ERR_FILE_NO_PERMISSION => 10,
      ERR_FILE_ALREADY_IN_USE => 11,
      ERR_FILE_CANT_OPEN => 12,
      ERR_FILE_CANT_WRITE => 13,
      ERR_FILE_CANT_READ => 14,
      ERR_FILE_UNRECOGNIZED => 15,
      ERR_FILE_CORRUPT => 16,
      ERR_FILE_MISSING_DEPENDENCIES => 17,
      ERR_FILE_EOF => 18,
      ERR_CANT_OPEN => 19,
      ERR_CANT_CREATE => 20,
      ERR_QUERY_FAILED => 21,
      ERR_ALREADY_IN_USE => 22,
      ERR_LOCKED => 23,
      ERR_TIMEOUT => 24,
      ERR_CANT_CONNECT => 25,
      ERR_CANT_RESOLVE => 26,
      ERR_CONNECTION_ERROR => 27,
      ERR_CANT_ACQUIRE_RESOURCE => 28,
      ERR_CANT_FORK => 29,
      ERR_INVALID_DATA => 30,
      ERR_INVALID_PARAMETER => 31,
      ERR_ALREADY_EXISTS => 32,
      ERR_DOES_NOT_EXIST => 33,
      ERR_DATABASE_CANT_READ => 34,
      ERR_DATABASE_CANT_WRITE => 35,
      ERR_COMPILATION_FAILED => 36,
      ERR_METHOD_NOT_FOUND => 37,
      ERR_LINK_FAILED => 38,
      ERR_SCRIPT_FAILED => 39,
      ERR_CYCLIC_LINK => 40,
      ERR_INVALID_DECLARATION => 41,
      ERR_DUPLICATE_SYMBOL => 42,
      ERR_PARSE_ERROR => 43,
      ERR_BUSY => 44,
      ERR_SKIP => 45,
      ERR_HELP => 46,
      ERR_BUG => 47,
      ERR_PRINTER_ON_FIRE => 48);
   for Error'Size use 64;

   type PropertyHint is
      --  The property has no hint for the editor. However, the hint string is still read, which can be used
      --  to specify a suffix for a property that has no range limit (see PROPERTY_HINT_RANGE's description).
     (PROPERTY_HINT_NONE,
      --  Hints that an int, float, or packed/typed Array property containing int or float types should be
      --  within a range specified via the hint string "min,max" or "min,max,step". The hint string can
      --  optionally include "or_greater" and/or "or_less" to allow manual input going respectively above the
      --  max or below the min values.
      --  Example: "-360,360,1,or_greater,or_less".
      --  Additionally, other keywords can be included: "exp" for exponential range editing,
      --  "radians_as_degrees" for editing radian angles in degrees (the range values are also in degrees),
      --  "degrees" to hint at an angle, "prefer_slider" to show the slider for integers, "hide_control" to
      --  hide the slider or up-down arrows, and "suffix:px/s" to display a suffix indicating the value's unit
      --  (e.g. px/s for pixels per second).
      PROPERTY_HINT_RANGE,
      --  Hints that an int, String, or StringName property is an enumerated value to pick in a list specified
      --  via a hint string.
      --  The hint string is a comma separated list of names such as "Hello,Something,Else". Whitespace is not
      --  removed from either end of a name. For integer properties, the first name in the list has value 0,
      --  the next 1, and so on. Explicit values can also be specified by appending :integer to the name, e.g.
      --  "Zero,One,Three:3,Four,Six:6".
      PROPERTY_HINT_ENUM,
      --  Hints that a String or StringName property can be an enumerated value to pick in a list specified
      --  via a hint string such as "Hello,Something,Else". See PROPERTY_HINT_ENUM for details.
      --  Unlike PROPERTY_HINT_ENUM, a property with this hint still accepts arbitrary values and can be
      --  empty. The list of values serves to suggest possible values.
      PROPERTY_HINT_ENUM_SUGGESTION,
      --  Hints that a float property should be edited using a curve editor showing an exponential easing
      --  function. The hint string can include "attenuation" to flip the curve horizontally and/or
      --  "positive_only" to exclude in/out easing and limit values to be greater than or equal to zero. This
      --  displays differently to a property that uses PROPERTY_HINT_RANGE with the "exp" keyword, as it's
      --  edited with a slider instead of a curve editor.
      PROPERTY_HINT_EXP_EASING,
      --  Hints that a vector property should allow its components to be linked. For example, this allows
      --  Vector2.x and Vector2.y to be edited together. This hint is supported on Vector2, Vector2i, Vector3,
      --  Vector3i, Vector4, and Vector4i. The hint string can be used to specify a suffix indicating each
      --  value's unit with the "suffix:px/s" syntax.
      PROPERTY_HINT_LINK,
      --  Hints that an int property is a bitmask with named bit flags.
      --  The hint string is a comma separated list of names such as "Bit0,Bit1,Bit2,Bit3". Whitespace is not
      --  removed from either end of a name. The first name in the list has value 1, the next 2, then 4, 8, 16
      --  and so on. Explicit values can also be specified by appending :integer to the name, e.g.
      --  "A:4,B:8,C:16". You can also combine several flags ("A:4,B:8,AB:12,C:16").
      --  Note: A flag value must be at least 1 and at most 2 ** 32 - 1.
      --  Note: Unlike PROPERTY_HINT_ENUM, the previous explicit value is not taken into account. For the hint
      --  "A:16,B,C", A is 16, B is 2, C is 4.
      PROPERTY_HINT_FLAGS,
      --  Hints that an int property is a bitmask using the optionally named 2D render layers.
      PROPERTY_HINT_LAYERS_2D_RENDER,
      --  Hints that an int property is a bitmask using the optionally named 2D physics layers.
      PROPERTY_HINT_LAYERS_2D_PHYSICS,
      --  Hints that an int property is a bitmask using the optionally named 2D navigation layers.
      PROPERTY_HINT_LAYERS_2D_NAVIGATION,
      --  Hints that an int property is a bitmask using the optionally named 3D render layers.
      PROPERTY_HINT_LAYERS_3D_RENDER,
      --  Hints that an int property is a bitmask using the optionally named 3D physics layers.
      PROPERTY_HINT_LAYERS_3D_PHYSICS,
      --  Hints that an int property is a bitmask using the optionally named 3D navigation layers.
      PROPERTY_HINT_LAYERS_3D_NAVIGATION,
      --  Hints that a String property is a path to a file. Editing it will show a file dialog for picking the
      --  path. The hint string can be a set of filters with wildcards like "*.png,*.jpg". By default the file
      --  will be stored as UID whenever available. You can use ResourceUID methods to convert it back to
      --  path. For storing a raw path, use PROPERTY_HINT_FILE_PATH.
      PROPERTY_HINT_FILE,
      --  Hints that a String property is a path to a directory. Editing it will show a file dialog for
      --  picking the path.
      PROPERTY_HINT_DIR,
      --  Hints that a String property is an absolute path to a file outside the project folder. Editing it
      --  will show a file dialog for picking the path. The hint string can be a set of filters with
      --  wildcards, like "*.png,*.jpg".
      PROPERTY_HINT_GLOBAL_FILE,
      --  Hints that a String property is an absolute path to a directory outside the project folder. Editing
      --  it will show a file dialog for picking the path.
      PROPERTY_HINT_GLOBAL_DIR,
      --  Hints that a property is an instance of a Resource-derived type, optionally specified via the hint
      --  string (e.g. "Texture2D"). Editing it will show a popup menu of valid resource types to instantiate.
      PROPERTY_HINT_RESOURCE_TYPE,
      --  Hints that a String property is text with line breaks. Editing it will show a text input field where
      --  line breaks can be typed.
      --  The hint string can be set to "monospace" to force the input field to use a monospaced font.
      --  If the hint string "no_wrap" is set, the input field will not wrap lines at boundaries, instead
      --  resorting to making the area scrollable.
      PROPERTY_HINT_MULTILINE_TEXT,
      --  Hints that a String property is an Expression.
      PROPERTY_HINT_EXPRESSION,
      --  Hints that a String property should show a placeholder text on its input field, if empty. The hint
      --  string is the placeholder text to use.
      PROPERTY_HINT_PLACEHOLDER_TEXT,
      --  Hints that a Color property should be edited without affecting its transparency (Color.a is not
      --  editable).
      PROPERTY_HINT_COLOR_NO_ALPHA,
      --  Hints that the property's value is an object encoded as object ID, with its type specified in the
      --  hint string. Used by the debugger.
      PROPERTY_HINT_OBJECT_ID,
      --  If a property is String, hints that the property represents a particular type (class). This allows
      --  to select a type from the create dialog. The property will store the selected type as a string.
      --  If a property is Array, hints the editor how to show elements. The hint_string must encode nested
      --  types using ":" and "/".
      --  If a property is Dictionary, hints the editor how to show elements. The hint_string is the same as
      --  Array, with a ";" separating the key and value.
      --
      --    # Array of elem_type.
      --    hint_string = "%d:" % [elem_type]
      --    hint_string = "%d/%d:%s" % [elem_type, elem_hint, elem_hint_string]
      --    # Two-dimensional array of elem_type (array of arrays of elem_type).
      --    hint_string = "%d:%d:" % [TYPE_ARRAY, elem_type]
      --    hint_string = "%d:%d/%d:%s" % [TYPE_ARRAY, elem_type, elem_hint, elem_hint_string]
      --    # Three-dimensional array of elem_type (array of arrays of arrays of elem_type).
      --    hint_string = "%d:%d:%d:" % [TYPE_ARRAY, TYPE_ARRAY, elem_type]
      --    hint_string = "%d:%d:%d/%d:%s" % [TYPE_ARRAY, TYPE_ARRAY, elem_type, elem_hint, elem_hint_string]
      --
      --  Examples:
      --
      --    hint_string = "%d:" % [TYPE_INT] # Array of integers.
      --    hint_string = "%d/%d:1,10,1" % [TYPE_INT, PROPERTY_HINT_RANGE] # Array of integers (in range from 1 to 10).
      --    hint_string = "%d/%d:Zero,One,Two" % [TYPE_INT, PROPERTY_HINT_ENUM] # Array of integers (an enum).
      --    hint_string = "%d/%d:Zero,One,Three:3,Six:6" % [TYPE_INT, PROPERTY_HINT_ENUM] # Array of integers (an enum).
      --    hint_string = "%d/%d:*.png" % [TYPE_STRING, PROPERTY_HINT_FILE] # Array of strings (file paths).
      --    hint_string = "%d/%d:Texture2D" % [TYPE_OBJECT, PROPERTY_HINT_RESOURCE_TYPE] # Array of textures.
      --
      --    hint_string = "%d:%d:" % [TYPE_ARRAY, TYPE_FLOAT] # Two-dimensional array of floats.
      --    hint_string = "%d:%d/%d:" % [TYPE_ARRAY, TYPE_STRING, PROPERTY_HINT_MULTILINE_TEXT] # Two-dimensional array 
      --  of multiline strings.
      --    hint_string = "%d:%d/%d:-1,1,0.1" % [TYPE_ARRAY, TYPE_FLOAT, PROPERTY_HINT_RANGE] # Two-dimensional array of
      --   floats (in range from -1 to 1).
      --    hint_string = "%d:%d/%d:Texture2D" % [TYPE_ARRAY, TYPE_OBJECT, PROPERTY_HINT_RESOURCE_TYPE] # Two-dimensiona
      --  l array of textures.
      --
      --  Note: The trailing colon is required for properly detecting built-in types.
      PROPERTY_HINT_TYPE_STRING,
      PROPERTY_HINT_NODE_PATH_TO_EDITED_NODE,
      --  Hints that an object is too big to be sent via the debugger.
      PROPERTY_HINT_OBJECT_TOO_BIG,
      --  Hints that the hint string specifies valid node types for property of type NodePath.
      PROPERTY_HINT_NODE_PATH_VALID_TYPES,
      --  Hints that a String property is a path to a file. Editing it will show a file dialog for picking the
      --  path for the file to be saved at. The dialog has access to the project's directory. The hint string
      --  can be a set of filters with wildcards like "*.png,*.jpg". See also FileDialog.filters.
      PROPERTY_HINT_SAVE_FILE,
      --  Hints that a String property is a path to a file. Editing it will show a file dialog for picking the
      --  path for the file to be saved at. The dialog has access to the entire filesystem. The hint string
      --  can be a set of filters with wildcards like "*.png,*.jpg". See also FileDialog.filters.
      PROPERTY_HINT_GLOBAL_SAVE_FILE,
      PROPERTY_HINT_INT_IS_OBJECTID,
      --  Hints that an int property is a pointer. Used by GDExtension.
      PROPERTY_HINT_INT_IS_POINTER,
      --  Hints that a property is an Array with the stored type specified in the hint string. The hint string
      --  contains the type of the array (e.g. "String").
      --  Use the hint string format from PROPERTY_HINT_TYPE_STRING for more control over the stored type.
      PROPERTY_HINT_ARRAY_TYPE,
      --  Hints that a string property is a locale code. Editing it will show a locale dialog for picking
      --  language and country.
      PROPERTY_HINT_LOCALE_ID,
      --  Hints that a dictionary property is string translation map. Dictionary keys are locale codes and,
      --  values are translated strings.
      PROPERTY_HINT_LOCALIZABLE_STRING,
      --  Hints that a property is an instance of a Node-derived type, optionally specified via the hint
      --  string (e.g. "Node2D"). Editing it will show a dialog for picking a node from the scene.
      PROPERTY_HINT_NODE_TYPE,
      --  Hints that a quaternion property should disable the temporary euler editor.
      PROPERTY_HINT_HIDE_QUATERNION_EDIT,
      --  Hints that a string property is a password, and every character is replaced with the secret
      --  character.
      PROPERTY_HINT_PASSWORD,
      --  Hints that an integer property is a bitmask using the optionally named avoidance layers.
      PROPERTY_HINT_LAYERS_AVOIDANCE,
      --  Hints that a property is a Dictionary with the stored types specified in the hint string. The hint
      --  string contains the key and value types separated by a semicolon (e.g. "int;String").
      --  Use the hint string format from PROPERTY_HINT_TYPE_STRING for more control over the stored types.
      PROPERTY_HINT_DICTIONARY_TYPE,
      --  Hints that a Callable property should be displayed as a clickable button. When the button is
      --  pressed, the callable is called. The hint string specifies the button text and optionally an icon
      --  from the "EditorIcons" theme type.
      --
      --    "Click me!" - A button with the text "Click me!" and the default "Callable" icon.
      --    "Click me!,ColorRect" - A button with the text "Click me!" and the "ColorRect" icon.
      --
      --  Note: A Callable cannot be properly serialized and stored in a file, so it is recommended to use
      --  PROPERTY_USAGE_EDITOR instead of PROPERTY_USAGE_DEFAULT.
      PROPERTY_HINT_TOOL_BUTTON,
      --  Hints that a property will be changed on its own after setting, such as AudioStreamPlayer.playing or
      --  GPUParticles3D.emitting.
      PROPERTY_HINT_ONESHOT,
      --  Hints that a boolean property will enable the feature associated with the group that it occurs in.
      --  The property will be displayed as a checkbox on the group header. Only works within a group or
      --  subgroup.
      --  By default, disabling the property hides all properties in the group. Use the optional hint string
      --  "checkbox_only" to disable this behavior.
      PROPERTY_HINT_GROUP_ENABLE,
      --  Hints that a String or StringName property is the name of an input action. This allows the selection
      --  of any action name from the Input Map in the Project Settings. The hint string may contain two
      --  options separated by commas:
      --  - If it contains "show_builtin", built-in input actions are included in the selection.
      --  - If it contains "loose_mode", loose mode is enabled. This allows inserting any action name even if
      --  it's not present in the input map.
      PROPERTY_HINT_INPUT_NAME,
      --  Like PROPERTY_HINT_FILE, but the property is stored as a raw path, not UID. That means the reference
      --  will be broken if you move the file. Consider using PROPERTY_HINT_FILE when possible.
      PROPERTY_HINT_FILE_PATH,
      --  Hints that a String or StringName property is the name of an audio bus. This allows the selection of
      --  predefined bus names registered with the audio server.
      PROPERTY_HINT_AUDIO_BUS,
      --  Represents the size of the PropertyHint enum.
      PROPERTY_HINT_MAX);
   for PropertyHint use
     (PROPERTY_HINT_NONE => 0,
      PROPERTY_HINT_RANGE => 1,
      PROPERTY_HINT_ENUM => 2,
      PROPERTY_HINT_ENUM_SUGGESTION => 3,
      PROPERTY_HINT_EXP_EASING => 4,
      PROPERTY_HINT_LINK => 5,
      PROPERTY_HINT_FLAGS => 6,
      PROPERTY_HINT_LAYERS_2D_RENDER => 7,
      PROPERTY_HINT_LAYERS_2D_PHYSICS => 8,
      PROPERTY_HINT_LAYERS_2D_NAVIGATION => 9,
      PROPERTY_HINT_LAYERS_3D_RENDER => 10,
      PROPERTY_HINT_LAYERS_3D_PHYSICS => 11,
      PROPERTY_HINT_LAYERS_3D_NAVIGATION => 12,
      PROPERTY_HINT_FILE => 13,
      PROPERTY_HINT_DIR => 14,
      PROPERTY_HINT_GLOBAL_FILE => 15,
      PROPERTY_HINT_GLOBAL_DIR => 16,
      PROPERTY_HINT_RESOURCE_TYPE => 17,
      PROPERTY_HINT_MULTILINE_TEXT => 18,
      PROPERTY_HINT_EXPRESSION => 19,
      PROPERTY_HINT_PLACEHOLDER_TEXT => 20,
      PROPERTY_HINT_COLOR_NO_ALPHA => 21,
      PROPERTY_HINT_OBJECT_ID => 22,
      PROPERTY_HINT_TYPE_STRING => 23,
      PROPERTY_HINT_NODE_PATH_TO_EDITED_NODE => 24,
      PROPERTY_HINT_OBJECT_TOO_BIG => 25,
      PROPERTY_HINT_NODE_PATH_VALID_TYPES => 26,
      PROPERTY_HINT_SAVE_FILE => 27,
      PROPERTY_HINT_GLOBAL_SAVE_FILE => 28,
      PROPERTY_HINT_INT_IS_OBJECTID => 29,
      PROPERTY_HINT_INT_IS_POINTER => 30,
      PROPERTY_HINT_ARRAY_TYPE => 31,
      PROPERTY_HINT_LOCALE_ID => 32,
      PROPERTY_HINT_LOCALIZABLE_STRING => 33,
      PROPERTY_HINT_NODE_TYPE => 34,
      PROPERTY_HINT_HIDE_QUATERNION_EDIT => 35,
      PROPERTY_HINT_PASSWORD => 36,
      PROPERTY_HINT_LAYERS_AVOIDANCE => 37,
      PROPERTY_HINT_DICTIONARY_TYPE => 38,
      PROPERTY_HINT_TOOL_BUTTON => 39,
      PROPERTY_HINT_ONESHOT => 40,
      PROPERTY_HINT_GROUP_ENABLE => 42,
      PROPERTY_HINT_INPUT_NAME => 43,
      PROPERTY_HINT_FILE_PATH => 44,
      PROPERTY_HINT_AUDIO_BUS => 45,
      PROPERTY_HINT_MAX => 46);
   for PropertyHint'Size use 64;

   type PropertyUsageFlags is new Interfaces.Unsigned_64;
   --  The property is not stored, and does not display in the editor. This is the default for non-exported
   --  properties.
   PROPERTY_USAGE_NONE                      : constant PropertyUsageFlags := 0;
   --  The property is serialized and saved in the scene file (default for exported properties).
   PROPERTY_USAGE_STORAGE                   : constant PropertyUsageFlags := 2;
   --  Default usage but without showing the property in the editor (storage).
   PROPERTY_USAGE_NO_EDITOR                 : constant PropertyUsageFlags := 2;
   --  The property is shown in the EditorInspector (default for exported properties).
   PROPERTY_USAGE_EDITOR                    : constant PropertyUsageFlags := 4;
   --  Default usage (storage and editor).
   PROPERTY_USAGE_DEFAULT                   : constant PropertyUsageFlags := 6;
   --  The property is excluded from the class reference.
   PROPERTY_USAGE_INTERNAL                  : constant PropertyUsageFlags := 8;
   --  The property can be checked in the EditorInspector.
   PROPERTY_USAGE_CHECKABLE                 : constant PropertyUsageFlags := 16;
   --  The property is checked in the EditorInspector.
   PROPERTY_USAGE_CHECKED                   : constant PropertyUsageFlags := 32;
   --  Used to group properties together in the editor. See EditorInspector.
   PROPERTY_USAGE_GROUP                     : constant PropertyUsageFlags := 64;
   --  Used to categorize properties together in the editor.
   PROPERTY_USAGE_CATEGORY                  : constant PropertyUsageFlags := 128;
   --  Used to group properties together in the editor in a subgroup (under a group). See EditorInspector.
   PROPERTY_USAGE_SUBGROUP                  : constant PropertyUsageFlags := 256;
   --  The property is a bitfield, i.e. it contains multiple flags represented as bits.
   PROPERTY_USAGE_CLASS_IS_BITFIELD         : constant PropertyUsageFlags := 512;
   --  The property does not save its state in PackedScene.
   PROPERTY_USAGE_NO_INSTANCE_STATE         : constant PropertyUsageFlags := 1024;
   --  Editing the property prompts the user for restarting the editor.
   PROPERTY_USAGE_RESTART_IF_CHANGED        : constant PropertyUsageFlags := 2048;
   --  The property is a script variable. PROPERTY_USAGE_SCRIPT_VARIABLE can be used to distinguish between
   --  exported script variables from built-in variables (which don't have this usage flag). By default,
   --  PROPERTY_USAGE_SCRIPT_VARIABLE is not applied to variables that are created by overriding
   --  Object.Get_Property_List in a script.
   PROPERTY_USAGE_SCRIPT_VARIABLE           : constant PropertyUsageFlags := 4096;
   --  The property value of type Object will be stored even if its value is null.
   PROPERTY_USAGE_STORE_IF_NULL             : constant PropertyUsageFlags := 8192;
   --  If this property is modified, all inspector fields will be refreshed.
   PROPERTY_USAGE_UPDATE_ALL_IF_MODIFIED    : constant PropertyUsageFlags := 16384;
   PROPERTY_USAGE_SCRIPT_DEFAULT_VALUE      : constant PropertyUsageFlags := 32768;
   --  The property is a variable of enum type, i.e. it only takes named integer constants from its associated
   --  enumeration.
   PROPERTY_USAGE_CLASS_IS_ENUM             : constant PropertyUsageFlags := 65536;
   --  If property has nil as default value, its type will be Variant.
   PROPERTY_USAGE_NIL_IS_VARIANT            : constant PropertyUsageFlags := 131072;
   --  The property is the element count of a property array, i.e. a list of groups of related properties.
   --  Properties defined with this usage also need a specific class_name field in the form of label,prefix. The
   --  field may also include additional comma-separated options:
   --  - page_size=N: Overrides EditorSettings.interface/inspector/max_array_dictionary_items_per_page for this
   --  array.
   --  - add_button_text=text: The text displayed by the "Add Element" button.
   --  - static: The elements can't be re-arranged.
   --  - const: New elements can't be added.
   --  - numbered: An index will appear next to each element.
   --  - unfoldable: The array can't be folded.
   --  - swap_method=method_name: The method that will be called when two elements switch places. The method
   --  should take 2 int parameters, which will be indices of the elements being swapped.
   --  Note that making a full-fledged property array requires boilerplate code involving
   --  Object.Get_Property_List.
   PROPERTY_USAGE_ARRAY                     : constant PropertyUsageFlags := 262144;
   --  When duplicating a resource with Resource.Duplicate, and this flag is set on a property of that resource,
   --  the property should always be duplicated, regardless of the subresources bool parameter.
   PROPERTY_USAGE_ALWAYS_DUPLICATE          : constant PropertyUsageFlags := 524288;
   --  When duplicating a resource with Resource.Duplicate, and this flag is set on a property of that resource,
   --  the property should never be duplicated, regardless of the subresources bool parameter.
   PROPERTY_USAGE_NEVER_DUPLICATE           : constant PropertyUsageFlags := 1048576;
   --  The property is only shown in the editor if modern renderers are supported (the Compatibility rendering
   --  method is excluded).
   PROPERTY_USAGE_HIGH_END_GFX              : constant PropertyUsageFlags := 2097152;
   --  The NodePath property will always be relative to the scene's root. Mostly useful for local resources.
   PROPERTY_USAGE_NODE_PATH_FROM_SCENE_ROOT : constant PropertyUsageFlags := 4194304;
   --  Use when a resource is created on the fly, i.e. the getter will always return a different instance.
   --  ResourceSaver needs this information to properly save such resources.
   PROPERTY_USAGE_RESOURCE_NOT_PERSISTENT   : constant PropertyUsageFlags := 8388608;
   --  Inserting an animation key frame of this property will automatically increment the value, allowing to
   --  easily keyframe multiple values in a row.
   PROPERTY_USAGE_KEYING_INCREMENTS         : constant PropertyUsageFlags := 16777216;
   PROPERTY_USAGE_DEFERRED_SET_RESOURCE     : constant PropertyUsageFlags := 33554432;
   --  When this property is a Resource and base object is a Node, a resource instance will be automatically
   --  created whenever the node is created in the editor.
   PROPERTY_USAGE_EDITOR_INSTANTIATE_OBJECT : constant PropertyUsageFlags := 67108864;
   --  The property is considered a basic setting and will appear even when advanced mode is disabled. Used for
   --  project settings.
   PROPERTY_USAGE_EDITOR_BASIC_SETTING      : constant PropertyUsageFlags := 134217728;
   --  The property is read-only in the EditorInspector.
   PROPERTY_USAGE_READ_ONLY                 : constant PropertyUsageFlags := 268435456;
   --  An export preset property with this flag contains confidential information and is stored separately from
   --  the rest of the export preset configuration.
   PROPERTY_USAGE_SECRET                    : constant PropertyUsageFlags := 536870912;

   type MethodFlags is new Interfaces.Unsigned_64;
   --  Flag for a normal method.
   METHOD_FLAG_NORMAL           : constant MethodFlags := 1;
   --  Default method flags (normal).
   METHOD_FLAGS_DEFAULT         : constant MethodFlags := 1;
   --  Flag for an editor method.
   METHOD_FLAG_EDITOR           : constant MethodFlags := 2;
   --  Flag for a constant method.
   METHOD_FLAG_CONST            : constant MethodFlags := 4;
   --  Flag for a virtual method.
   METHOD_FLAG_VIRTUAL          : constant MethodFlags := 8;
   --  Flag for a method with a variable number of arguments.
   METHOD_FLAG_VARARG           : constant MethodFlags := 16;
   --  Flag for a static method.
   METHOD_FLAG_STATIC           : constant MethodFlags := 32;
   --  Used internally. Allows to not dump core virtual methods (such as Object.Notification) to the JSON API.
   METHOD_FLAG_OBJECT_CORE      : constant MethodFlags := 64;
   --  Flag for a virtual method that is required. In GDScript, this flag is set for abstract functions.
   METHOD_FLAG_VIRTUAL_REQUIRED : constant MethodFlags := 128;

   --  Print Text to the output, like GDScript's print ("...").
   procedure Print (Text : Standard.String);
   --  Print Text as an error, like GDScript's push_error ("...").
   procedure Push_Error (Text : Standard.String);
   --  Print Text as a warning, like GDScript's push_warning ("...").
   procedure Push_Warning (Text : Standard.String);

   --  Returns the sine of angle Angle_Rad in radians.
   --
   --    sin(0.523599)       # Returns 0.5
   --    sin(deg_to_rad(90)) # Returns 1.0
   function Sin (Angle_Rad : Long_Float) return Long_Float;

   --  Returns the cosine of angle Angle_Rad in radians.
   --
   --    cos(PI * 2)         # Returns 1.0
   --    cos(PI)             # Returns -1.0
   --    cos(deg_to_rad(90)) # Returns 0.0
   function Cos (Angle_Rad : Long_Float) return Long_Float;

   --  Returns the tangent of angle Angle_Rad in radians.
   --
   --    tan(deg_to_rad(45)) # Returns 1
   function Tan (Angle_Rad : Long_Float) return Long_Float;

   --  Returns the hyperbolic sine of X.
   --
   --    var a = log(2.0) # Returns 0.693147
   --    sinh(a) # Returns 0.75
   function Sinh (X : Long_Float) return Long_Float;

   --  Returns the hyperbolic cosine of X in radians.
   --
   --    print(cosh(1)) # Prints 1.543081
   function Cosh (X : Long_Float) return Long_Float;

   --  Returns the hyperbolic tangent of X.
   --
   --    var a = log(2.0) # Returns 0.693147
   --    tanh(a)          # Returns 0.6
   function Tanh (X : Long_Float) return Long_Float;

   --  Returns the arc sine of X in radians. Use to get the angle of sine X. X will be clamped between -1.0 and
   --  1.0 (inclusive), in order to prevent Asin from returning @GDScript.NAN.
   --
   --    # s is 0.523599 or 30 degrees if converted with rad_to_deg(s)
   --    var s = asin(0.5)
   function Asin (X : Long_Float) return Long_Float;

   --  Returns the arc cosine of X in radians. Use to get the angle of cosine X. X will be clamped between -1.0
   --  and 1.0 (inclusive), in order to prevent Acos from returning @GDScript.NAN.
   --
   --    # c is 0.523599 or 30 degrees if converted with rad_to_deg(c)
   --    var c = acos(0.866025)
   function Acos (X : Long_Float) return Long_Float;

   --  Returns the arc tangent of X in radians. Use it to get the angle from an angle's tangent in trigonometry.
   --  The method cannot know in which quadrant the angle should fall. See Atan_2 if you have both y and [code
   --  skip-lint]x[/code].
   --
   --    var a = atan(0.5) # a is 0.463648
   --
   --  If X is between -PI / 2 and PI / 2 (inclusive), atan(tan(x)) is equal to X.
   function Atan (X : Long_Float) return Long_Float;

   --  Returns the arc tangent of y/x in radians. Use to get the angle of tangent y/x. To compute the value, the
   --  method takes into account the sign of both arguments in order to determine the quadrant.
   --  Important note: The Y coordinate comes first, by convention.
   --
   --    var a = atan2(0, -1) # a is 3.141593
   function Atan_2 (Y : Long_Float; X : Long_Float) return Long_Float;

   --  Returns the hyperbolic arc (also called inverse) sine of X, returning a value in radians. Use it to get
   --  the angle from an angle's sine in hyperbolic space.
   --
   --    var a = asinh(0.9) # Returns 0.8088669356527824
   --    sinh(a) # Returns 0.9
   function Asinh (X : Long_Float) return Long_Float;

   --  Returns the hyperbolic arc (also called inverse) cosine of X, returning a value in radians. Use it to get
   --  the angle from an angle's cosine in hyperbolic space if X is larger or equal to 1. For values of X lower
   --  than 1, it will return 0, in order to prevent Acosh from returning @GDScript.NAN.
   --
   --    var a = acosh(2) # Returns 1.31695789692482
   --    cosh(a) # Returns 2
   --
   --    var b = acosh(-1) # Returns 0
   function Acosh (X : Long_Float) return Long_Float;

   --  Returns the hyperbolic arc (also called inverse) tangent of X, returning a value in radians. Use it to get
   --  the angle from an angle's tangent in hyperbolic space if X is between -1 and 1 (non-inclusive).
   --  In mathematics, the inverse hyperbolic tangent is only defined for -1 < X < 1 in the real set, so values
   --  equal or lower to -1 for X return negative @GDScript.INF and values equal or higher than 1 return positive
   --  @GDScript.INF in order to prevent Atanh from returning @GDScript.NAN.
   --
   --    var a = atanh(0.9) # Returns 1.47221948958322
   --    tanh(a) # Returns 0.9
   --
   --    var b = atanh(-2) # Returns -inf
   --    tanh(b) # Returns -1
   function Atanh (X : Long_Float) return Long_Float;

   --  Returns the square root of X, where X is a non-negative number.
   --
   --    sqrt(9)     # Returns 3
   --    sqrt(10.24) # Returns 3.2
   --    sqrt(-1)    # Returns NaN
   --
   --  Note: Negative values of X return NaN ("Not a Number"). In C#, if you need negative inputs, use
   --  System.Numerics.Complex.
   function Sqrt (X : Long_Float) return Long_Float;

   --  Returns the floating-point remainder of X divided by Y, keeping the sign of X.
   --
   --    var remainder = fmod(7, 5.5) # remainder is 1.5
   --
   --  For the integer remainder operation, use the % operator.
   function Fmod (X : Long_Float; Y : Long_Float) return Long_Float;

   --  Returns the floating-point modulus of X divided by Y, wrapping equally in positive and negative.
   --
   --    print(" (x)  (fmod(x, 1.5))   (fposmod(x, 1.5))")
   --    for i in 7:
   --        var x = i * 0.5 - 1.5
   --        print("%4.1f           %4.1f  | %4.1f" % [x, fmod(x, 1.5), fposmod(x, 1.5)])
   --
   --  Prints:
   --
   --     (x)  (fmod(x, 1.5))   (fposmod(x, 1.5))
   --    -1.5           -0.0  |  0.0
   --    -1.0           -1.0  |  0.5
   --    -0.5           -0.5  |  1.0
   --     0.0            0.0  |  0.0
   --     0.5            0.5  |  0.5
   --     1.0            1.0  |  1.0
   --     1.5            0.0  |  0.0
   function Fposmod (X : Long_Float; Y : Long_Float) return Long_Float;

   --  Returns the integer modulus of X divided by Y that wraps equally in positive and negative.
   --
   --    print("#(i)  (i % 3)   (posmod(i, 3))")
   --    for i in range(-3, 4):
   --        print("%2d       %2d  | %2d" % [i, i % 3, posmod(i, 3)])
   --
   --  Prints:
   --
   --    (i)  (i % 3)   (posmod(i, 3))
   --    -3        0  |  0
   --    -2       -2  |  1
   --    -1       -1  |  2
   --     0        0  |  0
   --     1        1  |  1
   --     2        2  |  2
   --     3        0  |  0
   function Posmod (X : Long_Long_Integer; Y : Long_Long_Integer) return Long_Long_Integer;

   --  Rounds X downward (towards negative infinity), returning the largest whole number that is not more than X.
   --  Supported types: int, float, Vector2, Vector2i, Vector3, Vector3i, Vector4, Vector4i.
   --
   --    var a = floor(2.99) # a is 2.0
   --    a = floor(-2.99)    # a is -3.0
   --
   --  See also Ceil, Round, and Snapped.
   --  Note: For better type safety, use Floorf, Floori, Vector2.Floor, Vector3.Floor, or Vector4.Floor.
   function Floor (X : Godot.Variant) return Godot.Variant;

   --  Rounds X downward (towards negative infinity), returning the largest whole number that is not more than X.
   --  A type-safe version of Floor, returning a float.
   function Floorf (X : Long_Float) return Long_Float;

   --  Rounds X downward (towards negative infinity), returning the largest whole number that is not more than X.
   --  A type-safe version of Floor, returning an int.
   --  Note: This function is not the same as int(x), which rounds towards 0.
   function Floori (X : Long_Float) return Long_Long_Integer;

   --  Rounds X upward (towards positive infinity), returning the smallest whole number that is not less than X.
   --  Supported types: int, float, Vector2, Vector2i, Vector3, Vector3i, Vector4, Vector4i.
   --
   --    var i = ceil(1.45) # i is 2.0
   --    i = ceil(1.001)    # i is 2.0
   --
   --  See also Floor, Round, and Snapped.
   --  Note: For better type safety, use Ceilf, Ceili, Vector2.Ceil, Vector3.Ceil, or Vector4.Ceil.
   function Ceil (X : Godot.Variant) return Godot.Variant;

   --  Rounds X upward (towards positive infinity), returning the smallest whole number that is not less than X.
   --  A type-safe version of Ceil, returning a float.
   function Ceilf (X : Long_Float) return Long_Float;

   --  Rounds X upward (towards positive infinity), returning the smallest whole number that is not less than X.
   --  A type-safe version of Ceil, returning an int.
   function Ceili (X : Long_Float) return Long_Long_Integer;

   --  Rounds X to the nearest whole number, with halfway cases rounded away from 0. Supported types: int, float,
   --  Vector2, Vector2i, Vector3, Vector3i, Vector4, Vector4i.
   --
   --    round(2.4) # Returns 2
   --    round(2.5) # Returns 3
   --    round(2.6) # Returns 3
   --
   --  See also Floor, Ceil, and Snapped.
   --  Note: For better type safety, use Roundf, Roundi, Vector2.Round, Vector3.Round, or Vector4.Round.
   function Round (X : Godot.Variant) return Godot.Variant;

   --  Rounds X to the nearest whole number, with halfway cases rounded away from 0.
   --  A type-safe version of Round, returning a float.
   function Roundf (X : Long_Float) return Long_Float;

   --  Rounds X to the nearest whole number, with halfway cases rounded away from 0.
   --  A type-safe version of Round, returning an int.
   function Roundi (X : Long_Float) return Long_Long_Integer;

   --  Returns the absolute value of a Variant parameter X (i.e. non-negative value). Supported types: int,
   --  float, Vector2, Vector2i, Vector3, Vector3i, Vector4, Vector4i.
   --
   --    var a = abs(-1)
   --    # a is 1
   --
   --    var b = abs(-1.2)
   --    # b is 1.2
   --
   --    var c = abs(Vector2(-3.5, -4))
   --    # c is (3.5, 4)
   --
   --    var d = abs(Vector2i(-5, -6))
   --    # d is (5, 6)
   --
   --    var e = abs(Vector3(-7, 8.5, -3.8))
   --    # e is (7, 8.5, 3.8)
   --
   --    var f = abs(Vector3i(-7, -8, -9))
   --    # f is (7, 8, 9)
   --
   --  Note: For better type safety, use Absf, Absi, Vector2.Abs_Value, Vector2i.Abs_Value, Vector3.Abs_Value,
   --  Vector3i.Abs_Value, Vector4.Abs_Value, or Vector4i.Abs_Value.
   function Abs_Value (X : Godot.Variant) return Godot.Variant;

   --  Returns the absolute value of float parameter X (i.e. positive value).
   --
   --    # a is 1.2
   --    var a = absf(-1.2)
   function Absf (X : Long_Float) return Long_Float;

   --  Returns the absolute value of int parameter X (i.e. positive value).
   --
   --    # a is 1
   --    var a = absi(-1)
   function Absi (X : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the same type of Variant as X, with -1 for negative values, 1 for positive values, and 0 for
   --  zeros. For nan values it returns 0.
   --  Supported types: int, float, Vector2, Vector2i, Vector3, Vector3i, Vector4, Vector4i.
   --
   --    sign(-6.0) # Returns -1
   --    sign(0.0)  # Returns 0
   --    sign(6.0)  # Returns 1
   --    sign(NAN)  # Returns 0
   --
   --    sign(Vector3(-6.0, 0.0, 6.0)) # Returns (-1, 0, 1)
   --
   --  Note: For better type safety, use Signf, Signi, Vector2.Sign, Vector2i.Sign, Vector3.Sign, Vector3i.Sign,
   --  Vector4.Sign, or Vector4i.Sign.
   function Sign (X : Godot.Variant) return Godot.Variant;

   --  Returns -1.0 if X is negative, 1.0 if X is positive, and 0.0 if X is zero. For nan values of X it returns
   --  0.0.
   --
   --    signf(-6.5) # Returns -1.0
   --    signf(0.0)  # Returns 0.0
   --    signf(6.5)  # Returns 1.0
   --    signf(NAN)  # Returns 0.0
   function Signf (X : Long_Float) return Long_Float;

   --  Returns -1 if X is negative, 1 if X is positive, and 0 if X is zero.
   --
   --    signi(-6) # Returns -1
   --    signi(0)  # Returns 0
   --    signi(6)  # Returns 1
   function Signi (X : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the multiple of Step that is the closest to X. This can also be used to round a floating-point
   --  number to an arbitrary number of decimals.
   --  The returned value is the same type of Variant as Step. Supported types: int, float, Vector2, Vector2i,
   --  Vector3, Vector3i, Vector4, Vector4i.
   --
   --    snapped(100, 32)  # Returns 96
   --    snapped(3.14159, 0.01)  # Returns 3.14
   --
   --    snapped(Vector2(34, 70), Vector2(8, 8))  # Returns (32, 72)
   --
   --  See also Ceil, Floor, and Round.
   --  Note: For better type safety, use Snappedf, Snappedi, Vector2.Snapped, Vector2i.Snapped, Vector3.Snapped,
   --  Vector3i.Snapped, Vector4.Snapped, or Vector4i.Snapped.
   function Snapped (X : Godot.Variant; Step : Godot.Variant) return Godot.Variant;

   --  Returns the multiple of Step that is the closest to X. This can also be used to round a floating-point
   --  number to an arbitrary number of decimals.
   --  A type-safe version of Snapped, returning a float.
   --
   --    snappedf(32.0, 2.5)  # Returns 32.5
   --    snappedf(3.14159, 0.01)  # Returns 3.14
   function Snappedf (X : Long_Float; Step : Long_Float) return Long_Float;

   --  Returns the multiple of Step that is the closest to X.
   --  A type-safe version of Snapped, returning an int.
   --
   --    snappedi(53, 16)  # Returns 48
   --    snappedi(4096, 100)  # Returns 4100
   function Snappedi (X : Long_Float; Step : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the result of Base raised to the power of Exp.
   --  In GDScript, this is the equivalent of the ** operator.
   --
   --    pow(2, 5)   # Returns 32.0
   --    pow(4, 1.5) # Returns 8.0
   function Pow (Base : Long_Float; Exp : Long_Float) return Long_Float;

   --  Returns the natural logarithm (https://en.wikipedia.org/wiki/Natural_logarithm) of X (base e
   --  (https://en.wikipedia.org/wiki/E_(mathematical_constant)), with e being approximately 2.71828). This is
   --  the amount of time needed to reach a certain level of continuous growth.
   --  Note: This is not the same as the "log" function on most calculators, which uses a base 10 logarithm. To
   --  use base 10 logarithm, use log(x) / log(10).
   --
   --    log(10) # Returns 2.302585
   --
   --  Note: The logarithm of 0 returns -inf, while negative values return -nan.
   function Log (X : Long_Float) return Long_Float;

   --  The natural exponential function. It raises the mathematical constant e to the power of X and returns it.
   --  e has an approximate value of 2.71828, and can be obtained with exp(1).
   --  For exponents to other bases use the method Pow.
   --
   --    var a = exp(2) # Approximately 7.39
   function Exp (X : Long_Float) return Long_Float;

   --  Returns true if X is a NaN ("Not a Number" or invalid) value. This method is needed as @GDScript.NAN is
   --  not equal to itself, which means x == NAN can't be used to check whether a value is a NaN.
   function Is_Nan (X : Long_Float) return Boolean;

   --  Returns true if X is either positive infinity or negative infinity. See also Is_Finite and Is_Nan.
   function Is_Inf (X : Long_Float) return Boolean;

   --  Returns true if A and B are approximately equal to each other.
   --  Here, "approximately equal" means that A and B are within a small internal epsilon of each other, which
   --  scales with the magnitude of the numbers.
   --  Infinity values of the same sign are considered equal.
   function Is_Equal_Approx (A : Long_Float; B : Long_Float) return Boolean;

   --  Returns true if X is zero or almost zero. The comparison is done using a tolerance calculation with a
   --  small internal epsilon.
   --  This function is faster than using Is_Equal_Approx with one value as zero.
   function Is_Zero_Approx (X : Long_Float) return Boolean;

   --  Returns whether X is a finite value, i.e. it is not @GDScript.NAN, positive infinity, or negative
   --  infinity. See also Is_Inf and Is_Nan.
   function Is_Finite (X : Long_Float) return Boolean;

   --  Returns an "eased" value of X based on an easing function defined with Curve. This easing function is
   --  based on an exponent. The Curve can be any floating-point number, with specific values leading to the
   --  following behaviors:
   --
   --    - Lower than -1.0 (exclusive): Ease in-out
   --    - -1.0: Linear
   --    - Between -1.0 and 0.0 (exclusive): Ease out-in
   --    - 0.0: Constant
   --    - Between 0.0 to 1.0 (exclusive): Ease out
   --    - 1.0: Linear
   --    - Greater than 1.0 (exclusive): Ease in
   --
   --  ease() curve values cheatsheet
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/ease_cheatsheet.png)
   --  See also Smoothstep. If you need to perform more advanced transitions, use Tween.Interpolate_Value.
   function Ease (X : Long_Float; Curve : Long_Float) return Long_Float;

   --  Returns the position of the first non-zero digit, after the decimal point. Note that the maximum return
   --  value is 10, which is a design decision in the implementation.
   --
   --    var n = step_decimals(5)       # n is 0
   --    n = step_decimals(1.0005)      # n is 4
   --    n = step_decimals(0.000000005) # n is 9
   function Step_Decimals (X : Long_Float) return Long_Long_Integer;

   --  Linearly interpolates between two values by the factor defined in Weight. To perform interpolation, Weight
   --  should be between 0.0 and 1.0 (inclusive). However, values outside this range are allowed and can be used
   --  to perform extrapolation. If this is not desired, use Clampf to limit Weight.
   --  Both From and To must be the same type. Supported types: int, float, Vector2, Vector3, Vector4, Color,
   --  Quaternion, Basis, Transform2D, Transform3D.
   --
   --    lerp(0, 4, 0.75) # Returns 3.0
   --
   --  See also Inverse_Lerp which performs the reverse of this operation. To perform eased interpolation with
   --  Lerp, combine it with Ease or Smoothstep. See also Remap to map a continuous series of values to another.
   --  Note: For better type safety, use Lerpf, Vector2.Lerp, Vector3.Lerp, Vector4.Lerp, Color.Lerp,
   --  Quaternion.Slerp, Basis.Slerp, Transform2D.Interpolate_With, or Transform3D.Interpolate_With.
   function Lerp
     (From   : Godot.Variant;
      To     : Godot.Variant;
      Weight : Godot.Variant) return Godot.Variant;

   --  Linearly interpolates between two values by the factor defined in Weight. To perform interpolation, Weight
   --  should be between 0.0 and 1.0 (inclusive). However, values outside this range are allowed and can be used
   --  to perform extrapolation. If this is not desired, use Clampf on the result of this function.
   --
   --    lerpf(0, 4, 0.75) # Returns 3.0
   --
   --  See also Inverse_Lerp which performs the reverse of this operation. To perform eased interpolation with
   --  Lerp, combine it with Ease or Smoothstep.
   function Lerpf
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   --  Cubic interpolates between two values by the factor defined in Weight with Pre and Post values.
   function Cubic_Interpolate
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float;

   --  Cubic interpolates between two rotation values with shortest path by the factor defined in Weight with Pre
   --  and Post values. See also Lerp_Angle.
   function Cubic_Interpolate_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float;

   --  Cubic interpolates between two values by the factor defined in Weight with Pre and Post values.
   --  It can perform smoother interpolation than Cubic_Interpolate by the time values.
   function Cubic_Interpolate_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float;

   --  Cubic interpolates between two rotation values with shortest path by the factor defined in Weight with Pre
   --  and Post values. See also Lerp_Angle.
   --  It can perform smoother interpolation than Cubic_Interpolate_Angle by the time values.
   function Cubic_Interpolate_Angle_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float;

   --  Returns the point at the given T on a one-dimensional Bezier curve
   --  (https://en.wikipedia.org/wiki/B%C3%A9zier_curve) defined by the given Control_1, Control_2, and End_Value
   --  points.
   function Bezier_Interpolate
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float;

   --  Returns the derivative at the given T on a one-dimensional Bezier curve
   --  (https://en.wikipedia.org/wiki/B%C3%A9zier_curve) defined by the given Control_1, Control_2, and End_Value
   --  points.
   function Bezier_Derivative
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float;

   --  Returns the difference between the two angles (in radians), in the range of [-PI, +PI]. When From and To
   --  are opposite, returns -PI if From is smaller than To, or PI otherwise.
   function Angle_Difference (From : Long_Float; To : Long_Float) return Long_Float;

   --  Linearly interpolates between two angles (in radians) by a Weight value between 0.0 and 1.0.
   --  Similar to Lerp, but interpolates correctly when the angles wrap around @GDScript.TAU. To perform eased
   --  interpolation with Lerp_Angle, combine it with Ease or Smoothstep.
   --
   --    extends Sprite
   --    var elapsed = 0.0
   --    func _process(delta):
   --        var min_angle = deg_to_rad(0.0)
   --        var max_angle = deg_to_rad(90.0)
   --        rotation = lerp_angle(min_angle, max_angle, elapsed)
   --        elapsed += delta
   --
   --  Note: This function lerps through the shortest path between From and To. However, when these two angles
   --  are approximately PI + k * TAU apart for any integer k, it's not obvious which way they lerp due to
   --  floating-point precision errors. For example, lerp_angle(0, PI, weight) lerps counter-clockwise, while
   --  lerp_angle(0, PI + 5 * TAU, weight) lerps clockwise.
   function Lerp_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   --  Returns an interpolation or extrapolation factor considering the range specified in From and To, and the
   --  interpolated value specified in Weight. The returned value will be between 0.0 and 1.0 if Weight is
   --  between From and To (inclusive). If Weight is located outside this range, then an extrapolation factor
   --  will be returned (return value lower than 0.0 or greater than 1.0). Use Clamp on the result of
   --  Inverse_Lerp if this is not desired.
   --
   --    # The interpolation ratio in the `lerp()` call below is 0.75.
   --    var middle = lerp(20, 30, 0.75)
   --    # middle is now 27.5.
   --
   --    # Now, we pretend to have forgotten the original ratio and want to get it back.
   --    var ratio = inverse_lerp(20, 30, 27.5)
   --    # ratio is now 0.75.
   --
   --  See also Lerp, which performs the reverse of this operation, and Remap to map a continuous series of
   --  values to another.
   function Inverse_Lerp
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   --  Maps a Value from range [istart, istop] to [ostart, ostop]. See also Lerp and Inverse_Lerp. If Value is
   --  outside [istart, istop], then the resulting value will also be outside [ostart, ostop]. If this is not
   --  desired, use Clamp on the result of this function.
   --
   --    remap(75, 0, 100, -1, 1) # Returns 0.5
   --
   --  For complex use cases where multiple ranges are needed, consider using Curve or Gradient instead.
   --  Note: If istart == istop, the return value is undefined (most likely NaN, INF, or -INF).
   function Remap
     (Value  : Long_Float;
      Istart : Long_Float;
      Istop  : Long_Float;
      Ostart : Long_Float;
      Ostop  : Long_Float) return Long_Float;

   --  Returns a smooth cubic Hermite interpolation between 0 and 1.
   --  For positive ranges (when from <= to) the return value is 0 when x <= from, and 1 when x >= to. If X lies
   --  between From and To, the return value follows an S-shaped curve that smoothly transitions from 0 to 1.
   --  For negative ranges (when from > to) the function is mirrored and returns 1 when x <= to and 0 when x >=
   --  from.
   --  This S-shaped curve is the cubic Hermite interpolator, given by f(y) = 3*y^2 - 2*y^3 where y = (x-from) /
   --  (to-from).
   --
   --    smoothstep(0, 2, -5.0) # Returns 0.0
   --    smoothstep(0, 2, 0.5) # Returns 0.15625
   --    smoothstep(0, 2, 1.0) # Returns 0.5
   --    smoothstep(0, 2, 2.0) # Returns 1.0
   --
   --  Compared to Ease with a curve value of -1.6521, Smoothstep returns the smoothest possible curve with no
   --  sudden changes in the derivative. If you need to perform more advanced transitions, use Tween or
   --  AnimationPlayer.
   --  Comparison between smoothstep() and ease(x, -1.6521) return values
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/smoothstep_ease_comparison.png)
   --  Smoothstep() return values with positive, zero, and negative ranges
   --  (https://raw.githubusercontent.com/godotengine/godot-docs/master/img/smoothstep_range.webp)
   function Smoothstep
     (From : Long_Float;
      To   : Long_Float;
      X    : Long_Float) return Long_Float;

   --  Moves From toward To by the Delta_Value amount. Will not go past To.
   --  Use a negative Delta_Value value to move away.
   --
   --    move_toward(5, 10, 4)    # Returns 9
   --    move_toward(10, 5, 4)    # Returns 6
   --    move_toward(5, 10, 9)    # Returns 10
   --    move_toward(10, 5, -1.5) # Returns 11.5
   function Move_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float;

   --  Rotates From toward To by the Delta_Value amount. Will not go past To.
   --  Similar to Move_Toward, but interpolates correctly when the angles wrap around @GDScript.TAU.
   --  If Delta_Value is negative, this function will rotate away from To, toward the opposite angle, and will
   --  not go past the opposite angle.
   function Rotate_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float;

   --  Converts an angle expressed in degrees to radians.
   --
   --    var r = deg_to_rad(180) # r is 3.141593
   function Deg_To_Rad (Deg : Long_Float) return Long_Float;

   --  Converts an angle expressed in radians to degrees.
   --
   --    rad_to_deg(0.523599) # Returns 30
   --    rad_to_deg(PI)       # Returns 180
   --    rad_to_deg(PI * 2)   # Returns 360
   function Rad_To_Deg (Rad : Long_Float) return Long_Float;

   --  Converts from linear energy to decibels (audio). Since volume is not normally linear, this can be used to
   --  implement volume sliders that behave as expected.
   --  Example: Change the Master bus's volume through a Slider node, which ranges from 0.0 to 1.0:
   --
   --    AudioServer.set_bus_volume_db(AudioServer.get_bus_index("Master"), linear_to_db($Slider.value))
   function Linear_To_Db (Lin : Long_Float) return Long_Float;

   --  Converts from decibels to linear energy (audio).
   function Db_To_Linear (Db : Long_Float) return Long_Float;

   --  Wraps the Variant Value between Min and Max. Min is inclusive while Max is exclusive. This can be used for
   --  creating loop-like behavior or infinite surfaces.
   --  Variant types int and float are supported. If any of the arguments is float, this function returns a
   --  float, otherwise it returns an int.
   --
   --    var a = wrap(4, 5, 10)
   --    # a is 9 (int)
   --
   --    var a = wrap(7, 5, 10)
   --    # a is 7 (int)
   --
   --    var a = wrap(10.5, 5, 10)
   --    # a is 5.5 (float)
   function Wrap
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant;

   --  Wraps the integer Value between Min and Max. Min is inclusive while Max is exclusive. This can be used for
   --  creating loop-like behavior or infinite surfaces.
   --
   --    # Infinite loop between 5 and 9
   --    frame = wrapi(frame + 1, 5, 10)
   --
   --
   --    # result is -2
   --    var result = wrapi(-6, -5, -1)
   function Wrapi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer;

   --  Wraps the float Value between Min and Max. Min is inclusive while Max is exclusive. This can be used for
   --  creating loop-like behavior or infinite surfaces.
   --
   --    # Infinite loop between 5.0 and 9.9
   --    value = wrapf(value + 0.1, 5.0, 10.0)
   --
   --
   --    # Infinite rotation (in radians)
   --    angle = wrapf(angle + 0.1, 0.0, TAU)
   --
   --
   --    # Infinite rotation (in radians)
   --    angle = wrapf(angle + 0.1, -PI, PI)
   --
   --  Note: If Min is 0, this is equivalent to Fposmod, so prefer using that instead. Wrapf is more flexible
   --  than using the Fposmod approach by giving the user control over the minimum value.
   function Wrapf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float;

   --  Returns the maximum of the given numeric values. This function can take any number of arguments.
   --
   --    max(1, 7, 3, -6, 5) # Returns 7
   --
   --  Note: When using this on vectors it will not perform component-wise maximum, and will pick the largest
   --  value when compared using x < y. To perform component-wise maximum, use Vector2.Max, Vector2i.Max,
   --  Vector3.Max, Vector3i.Max, Vector4.Max, and Vector4i.Max.
   function Max (Arguments : Godot.Variant_Array) return Godot.Variant;

   --  Returns the maximum of two int values.
   --
   --    maxi(1, 2)   # Returns 2
   --    maxi(-3, -4) # Returns -3
   function Maxi (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the maximum of two float values.
   --
   --    maxf(3.6, 24)   # Returns 24.0
   --    maxf(-3.99, -4) # Returns -3.99
   function Maxf (A : Long_Float; B : Long_Float) return Long_Float;

   --  Returns the minimum of the given numeric values. This function can take any number of arguments.
   --
   --    min(1, 7, 3, -6, 5) # Returns -6
   --
   --  Note: When using this on vectors it will not perform component-wise minimum, and will pick the smallest
   --  value when compared using x < y. To perform component-wise minimum, use Vector2.Min, Vector2i.Min,
   --  Vector3.Min, Vector3i.Min, Vector4.Min, and Vector4i.Min.
   function Min (Arguments : Godot.Variant_Array) return Godot.Variant;

   --  Returns the minimum of two int values.
   --
   --    mini(1, 2)   # Returns 1
   --    mini(-3, -4) # Returns -4
   function Mini (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer;

   --  Returns the minimum of two float values.
   --
   --    minf(3.6, 24)   # Returns 3.6
   --    minf(-3.99, -4) # Returns -4.0
   function Minf (A : Long_Float; B : Long_Float) return Long_Float;

   --  Clamps the Value, returning a Variant not less than Min and not more than Max. Any values that can be
   --  compared with the less than and greater than operators will work.
   --
   --    var a = clamp(-10, -1, 5)
   --    # a is -1
   --
   --    var b = clamp(8.1, 0.9, 5.5)
   --    # b is 5.5
   --
   --  Note: For better type safety, use Clampf, Clampi, Vector2.Clamp, Vector2i.Clamp, Vector3.Clamp,
   --  Vector3i.Clamp, Vector4.Clamp, Vector4i.Clamp, or Color.Clamp (not currently supported by this method).
   --  Note: When using this on vectors it will not perform component-wise clamping, and will pick Min if value <
   --  min or Max if value > max. To perform component-wise clamping use the methods listed above.
   function Clamp
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant;

   --  Clamps the Value, returning an int not less than Min and not more than Max.
   --
   --    var speed = 42
   --    var a = clampi(speed, 1, 20) # a is 20
   --
   --    speed = -10
   --    var b = clampi(speed, -1, 1) # b is -1
   function Clampi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer;

   --  Clamps the Value, returning a float not less than Min and not more than Max.
   --
   --    var speed = 42.1
   --    var a = clampf(speed, 1.0, 20.5) # a is 20.5
   --
   --    speed = -10.0
   --    var b = clampf(speed, -1.0, 1.0) # b is -1.0
   function Clampf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float;

   --  Returns the smallest integer power of 2 that is greater than or equal to Value.
   --
   --    nearest_po2(3) # Returns 4
   --    nearest_po2(4) # Returns 4
   --    nearest_po2(5) # Returns 8
   --
   --    nearest_po2(0)  # Returns 0 (this may not be expected)
   --    nearest_po2(-1) # Returns 0 (this may not be expected)
   --
   --  Warning: Due to its implementation, this method returns 0 rather than 1 for values less than or equal to
   --  0, with an exception for Value being the smallest negative 64-bit integer (-9223372036854775808) in which
   --  case the Value is returned unchanged.
   function Nearest_Po_2 (Value : Long_Long_Integer) return Long_Long_Integer;

   --  Wraps Value between 0 and the Length. If the limit is reached, the next value the function returns is
   --  decreased to the 0 side or increased to the Length side (like a triangle wave). If Length is less than
   --  zero, it becomes positive.
   --
   --    pingpong(-3.0, 3.0) # Returns 3.0
   --    pingpong(-2.0, 3.0) # Returns 2.0
   --    pingpong(-1.0, 3.0) # Returns 1.0
   --    pingpong(0.0, 3.0)  # Returns 0.0
   --    pingpong(1.0, 3.0)  # Returns 1.0
   --    pingpong(2.0, 3.0)  # Returns 2.0
   --    pingpong(3.0, 3.0)  # Returns 3.0
   --    pingpong(4.0, 3.0)  # Returns 2.0
   --    pingpong(5.0, 3.0)  # Returns 1.0
   --    pingpong(6.0, 3.0)  # Returns 0.0
   function Pingpong (Value : Long_Float; Length : Long_Float) return Long_Float;

   --  Randomizes the seed (or the internal state) of the random number generator. The current implementation
   --  uses a number based on the device's time.
   --  Note: This function is called automatically when the project is run. If you need to fix the seed to have
   --  consistent, reproducible results, use Seed to initialize the random number generator.
   procedure Randomize;

   --  Returns a random unsigned 32-bit integer. Use remainder to obtain a random value in the interval [0, N -
   --  1] (where N is smaller than 2^32).
   --
   --    randi()           # Returns random integer between 0 and 2^32 - 1
   --    randi() % 20      # Returns random integer between 0 and 19
   --    randi() % 100     # Returns random integer between 0 and 99
   --    randi() % 100 + 1 # Returns random integer between 1 and 100
   function Randi return Long_Long_Integer;

   --  Returns a random floating-point value between 0.0 and 1.0 (inclusive).
   --
   --    randf() # Returns e.g. 0.375671
   function Randf return Long_Float;

   --  Returns a random signed 32-bit integer between From and To (inclusive). If To is lesser than From, they
   --  are swapped.
   --
   --    randi_range(0, 1)      # Returns either 0 or 1
   --    randi_range(-10, 1000) # Returns random integer between -10 and 1000
   function Randi_Range (From : Long_Long_Integer; To : Long_Long_Integer) return Long_Long_Integer;

   --  Returns a random floating-point value between From and To (inclusive).
   --
   --    randf_range(0, 20.5) # Returns e.g. 7.45315
   --    randf_range(-10, 10) # Returns e.g. -3.844535
   function Randf_Range (From : Long_Float; To : Long_Float) return Long_Float;

   --  Returns a normally-distributed (https://en.wikipedia.org/wiki/Normal_distribution), pseudo-random
   --  floating-point value from the specified Mean and a standard Deviation. This is also known as a Gaussian
   --  distribution.
   --  Note: This method uses the Box-Muller transform
   --  (https://en.wikipedia.org/wiki/Box%E2%80%93Muller_transform) algorithm.
   function Randfn (Mean : Long_Float; Deviation : Long_Float) return Long_Float;

   --  Sets the seed for the random number generator to Base. Setting the seed manually can ensure consistent,
   --  repeatable results for most random functions.
   --
   --    var my_seed = "Godot Rocks".hash()
   --    seed(my_seed)
   --    var a = randf() + randi()
   --    seed(my_seed)
   --    var b = randf() + randi()
   --    # a and b are now identical
   procedure Seed (Base : Long_Long_Integer);

   --  Given a Seed, returns a PackedInt64Array of size 2, where its first element is the randomized int value,
   --  and the second element is the same as Seed. Passing the same Seed consistently returns the same array.
   --  Note: "Seed" here refers to the internal state of the pseudo random number generator, currently
   --  implemented as a 64 bit integer.
   --
   --    var a = rand_from_seed(4)
   --
   --    print(a[0]) # Prints 2879024997
   --    print(a[1]) # Prints 4
   function Rand_From_Seed (Seed : Long_Long_Integer) return Godot.PackedInt64Array;

   --  Returns a WeakRef instance holding a weak reference to Obj. Returns an empty WeakRef instance if Obj is
   --  null. Prints an error and returns null if Obj is neither Object-derived nor null.
   --  A weak reference to an object is not enough to keep the object alive: when the only remaining references
   --  to a referent are weak references, garbage collection is free to destroy the referent and reuse its memory
   --  for something else. However, until the object is actually destroyed the weak reference may return the
   --  object even if there are no strong references to it.
   function Weakref (Obj : Godot.Variant) return Godot.Variant;

   --  Returns the internal type of the given Variable, using the Variant.Type values.
   --
   --    var json = JSON.new()
   --    json.parse('["a", "b", "c"]')
   --    var result = json.get_data()
   --    if typeof(result) == TYPE_ARRAY:
   --        print(result[0]) # Prints "a"
   --    else:
   --        print("Unexpected result!")
   --
   --  See also Type_String.
   function Typeof (Variable : Godot.Variant) return Long_Long_Integer;

   --  Converts the given Variant to the given Type_Value, using the Variant.Type values. This method is generous
   --  with how it handles types, it can automatically convert between array types, convert numeric Strings to
   --  int, and converting most things to String.
   --  If the type conversion cannot be done, this method will return the default value for that type, for
   --  example converting Rect2 to Vector2 will always return Vector2.ZERO. This method will never show error
   --  messages as long as Type_Value is a valid Variant type.
   --  The returned value is a Variant, but the data inside and its type will be the same as the requested type.
   --
   --    type_convert("Hi!", TYPE_INT) # Returns 0
   --    type_convert("123", TYPE_INT) # Returns 123
   --    type_convert(123.4, TYPE_INT) # Returns 123
   --    type_convert(5, TYPE_VECTOR2) # Returns (0, 0)
   --    type_convert("Hi!", TYPE_NIL) # Returns null
   function Type_Convert (Variant_Value : Godot.Variant; Type_Value : Long_Long_Integer) return Godot.Variant;

   --  Converts one or more arguments of any Variant type to a String in the best way possible.
   --
   --    var a = [10, 20, 30]
   --    var b = str(a)
   --    print(len(a)) # Prints 3 (the number of elements in the array).
   --    print(len(b)) # Prints 12 (the length of the string "[10, 20, 30]").
   function Str (Arguments : Godot.Variant_Array) return Godot.GString;

   --  Returns a human-readable name for the given Error code.
   --
   --    print(OK)                              # Prints 0
   --    print(error_string(OK))                # Prints "OK"
   --    print(error_string(ERR_BUSY))          # Prints "Busy"
   --    print(error_string(ERR_OUT_OF_MEMORY)) # Prints "Out of memory"
   function Error_String (Error : Long_Long_Integer) return Godot.GString;

   --  Returns a human-readable name of the given Type_Value, using the Variant.Type values.
   --
   --    print(TYPE_INT) # Prints 2
   --    print(type_string(TYPE_INT)) # Prints "int"
   --    print(type_string(TYPE_STRING)) # Prints "String"
   --
   --  See also Typeof.
   function Type_String (Type_Value : Long_Long_Integer) return Godot.GString;

   --  Converts one or more arguments of any type to string in the best way possible and prints them to the
   --  console.
   --
   --    var a = [1, 2, 3]
   --    print("a", "b", a) # Prints "ab[1, 2, 3]"
   --
   --  Note: Consider using Push_Error and Push_Warning to print error and warning messages instead of Print or
   --  Print_Rich. This distinguishes them from print messages used for debugging purposes, while also displaying
   --  a stack trace when an error or warning is printed. See also Engine.print_to_stdout and
   --  ProjectSettings.application/run/disable_stdout.
   procedure Print (Arguments : Godot.Variant_Array);

   --  Converts one or more arguments of any type to string in the best way possible and prints them to the
   --  console.
   --  The following BBCode tags are supported: b, i, u, s, indent, code, url, center, right, color, bgcolor,
   --  fgcolor.
   --  URL tags support both URLs wrapped by a URL tag and URLs with a different title ([code skip-lint]text
   --  (address)[/code]). Support for URLs with a different title varies across terminal emulators. Most modern
   --  terminal emulators support them, but Terminal.app and conhost (the legacy Windows console) do not.
   --  When printing to standard output, the supported subset of BBCode is converted to ANSI escape codes for the
   --  terminal emulator to display. Support for ANSI escape codes varies across terminal emulators, especially
   --  for italic and strikethrough. In standard output, code is represented with faint text but without any font
   --  change. Unsupported tags are left as-is in standard output.
   --  [gdscript skip-lint]
   --  print_rich("Hello world!") # Prints "Hello world!", in green with a bold font.
   --  [/codeblock]
   --  [csharp skip-lint]
   --  GD.PrintRich("Hello world!"); // Prints "Hello world!", in green with a bold font.
   --  [/csharp]
   --  Note: Consider using Push_Error and Push_Warning to print error and warning messages instead of Print or
   --  Print_Rich. This distinguishes them from print messages used for debugging purposes, while also displaying
   --  a stack trace when an error or warning is printed.
   --  Note: Output displayed in the editor supports clickable [code skip-lint]text (address)[/code] tags. The
   --  [code skip-lint][/code] tag's address value is handled by OS.Shell_Open when clicked.
   procedure Print_Rich (Arguments : Godot.Variant_Array);

   --  Prints one or more arguments to strings in the best way possible to standard error line.
   --
   --    printerr("prints to stderr")
   procedure Printerr (Arguments : Godot.Variant_Array);

   --  Prints one or more arguments to the console with a tab between each argument.
   --
   --    printt("A", "B", "C") # Prints "A       B       C"
   procedure Printt (Arguments : Godot.Variant_Array);

   --  Prints one or more arguments to the console with a space between each argument.
   --
   --    prints("A", "B", "C") # Prints "A B C"
   procedure Prints (Arguments : Godot.Variant_Array);

   --  Prints one or more arguments to strings in the best way possible to the OS terminal. Unlike Print, no
   --  newline is automatically added at the end.
   --  Note: The OS terminal is not the same as the editor's Output dock. The output sent to the OS terminal can
   --  be seen when running Godot from a terminal. On Windows, this requires using the console.exe executable.
   --
   --    # Prints "ABC" to terminal.
   --    printraw("A")
   --    printraw("B")
   --    printraw("C")
   procedure Printraw (Arguments : Godot.Variant_Array);

   --  If verbose mode is enabled (OS.Is_Stdout_Verbose returning true), converts one or more arguments of any
   --  type to string in the best way possible and prints them to the console.
   procedure Print_Verbose (Arguments : Godot.Variant_Array);

   --  Pushes an error message to Godot's built-in debugger and to the OS terminal.
   --
   --    push_error("test error") # Prints "test error" to debugger and terminal as an error.
   --
   --  Note: This function does not pause project execution. To print an error message and pause project
   --  execution in debug builds, use assert(false, "test error") instead.
   procedure Push_Error (Arguments : Godot.Variant_Array);

   --  Pushes a warning message to Godot's built-in debugger and to the OS terminal.
   --
   --    push_warning("test warning") # Prints "test warning" to debugger and terminal as a warning.
   procedure Push_Warning (Arguments : Godot.Variant_Array);

   --  Converts a Variant Variable to a formatted String that can then be parsed using Str_To_Var.
   --
   --    var a = { "a": 1, "b": 2 }
   --    print(var_to_str(a))
   --
   --  Prints:
   --
   --    {
   --        "a": 1,
   --        "b": 2
   --    }
   --
   --  Note: Converting Signal or Callable is not supported and will result in an empty value for these types,
   --  regardless of their data.
   function Var_To_Str (Variable : Godot.Variant) return Godot.GString;

   --  Converts a formatted String that was returned by Var_To_Str to the original Variant.
   --
   --    var data = '{ "a": 1, "b": 2 }' # data is a String
   --    var dict = str_to_var(data)     # dict is a Dictionary
   --    print(dict["a"])                # Prints 1
   function Str_To_Var (String : Godot.GString) return Godot.Variant;

   --  Encodes a Variant value to a byte array, without encoding objects. Deserialization can be done with
   --  Bytes_To_Var.
   --  Note: If you need object serialization, see Var_To_Bytes_With_Objects.
   --  Note: Encoding Callable is not supported and will result in an empty value, regardless of the data.
   function Var_To_Bytes (Variable : Godot.Variant) return Godot.PackedByteArray;

   --  Decodes a byte array back to a Variant value, without decoding objects.
   --  Note: If you need object deserialization, see Bytes_To_Var_With_Objects.
   function Bytes_To_Var (Bytes : Godot.PackedByteArray) return Godot.Variant;

   --  Encodes a Variant value to a byte array. Encoding objects is allowed (and can potentially include
   --  executable code). Deserialization can be done with Bytes_To_Var_With_Objects.
   --  Note: Encoding Callable is not supported and will result in an empty value, regardless of the data.
   function Var_To_Bytes_With_Objects (Variable : Godot.Variant) return Godot.PackedByteArray;

   --  Decodes a byte array back to a Variant value. Decoding objects is allowed.
   --  Warning: Deserialized object can contain code which gets executed. Do not use this option if the
   --  serialized object comes from untrusted sources to avoid potential security threats (remote code
   --  execution).
   function Bytes_To_Var_With_Objects (Bytes : Godot.PackedByteArray) return Godot.Variant;

   --  Returns the integer hash of the passed Variable.
   --
   --    print(hash("a")) # Prints 177670
   function Hash (Variable : Godot.Variant) return Long_Long_Integer;

   --  Returns the Object that corresponds to Instance_Id. All Objects have a unique instance ID. See also
   --  Object.Get_Instance_Id.
   --
   --    var drink = "water"
   --
   --    func _ready():
   --        var id = get_instance_id()
   --        var instance = instance_from_id(id)
   --        print(instance.drink) # Prints "water"
   function Instance_From_Id (Instance_Id : Long_Long_Integer) return Godot.Wrapper'Class;

   --  Returns true if the Object that corresponds to Id is a valid object (e.g. has not been deleted from
   --  memory). All Objects have a unique instance ID.
   function Is_Instance_Id_Valid (Id : Long_Long_Integer) return Boolean;

   --  Returns true if Instance is a valid Object (e.g. has not been deleted from memory).
   function Is_Instance_Valid (Instance : Godot.Variant) return Boolean;

   --  Allocates a unique ID which can be used by the implementation to construct an RID. This is used mainly
   --  from native extensions to implement servers.
   function Rid_Allocate_Id return Long_Long_Integer;

   --  Creates an RID from a Base. This is used mainly from native extensions to build servers.
   function Rid_From_Int_64 (Base : Long_Long_Integer) return Godot.RID;

   --  Returns true, for value types, if A and B share the same value. Returns true, for reference types, if the
   --  references of A and B are the same.
   --
   --    # Vector2 is a value type
   --    var vec2_a = Vector2(0, 0)
   --    var vec2_b = Vector2(0, 0)
   --    var vec2_c = Vector2(1, 1)
   --    is_same(vec2_a, vec2_a)  # true
   --    is_same(vec2_a, vec2_b)  # true
   --    is_same(vec2_a, vec2_c)  # false
   --
   --    # Array is a reference type
   --    var arr_a = []
   --    var arr_b = []
   --    is_same(arr_a, arr_a)  # true
   --    is_same(arr_a, arr_b)  # false
   --
   --  These are Variant value types: null, bool, int, float, String, StringName, Vector2, Vector2i, Vector3,
   --  Vector3i, Vector4, Vector4i, Rect2, Rect2i, Transform2D, Transform3D, Plane, Quaternion, AABB, Basis,
   --  Projection, Color, NodePath, RID, Callable and Signal.
   --  These are Variant reference types: Object, Dictionary, Array, PackedByteArray, PackedInt32Array,
   --  PackedInt64Array, PackedFloat32Array, PackedFloat64Array, PackedStringArray, PackedVector2Array,
   --  PackedVector3Array, PackedVector4Array, and PackedColorArray.
   function Is_Same (A : Godot.Variant; B : Godot.Variant) return Boolean;

end Godot.Global_Scope;
