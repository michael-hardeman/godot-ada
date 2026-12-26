--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;

--  GDScript's global scope: global enums (Error, Key, MouseButton...), constants and utility functions
--  (Print, Lerp, Randf...).
package Godot.Global_Scope is

   UINT8_MAX : constant := 255;
   UINT16_MAX : constant := 65535;
   UINT32_MAX : constant := 4294967295;
   INT8_MIN : constant := -128;
   INT8_MAX : constant := 127;
   INT16_MIN : constant := -32768;
   INT16_MAX : constant := 32767;
   INT32_MIN : constant := -2147483648;
   INT32_MAX : constant := 2147483647;
   INT64_MIN : constant := -9223372036854775808;
   INT64_MAX : constant := 9223372036854775807;

   type Side is
     (SIDE_LEFT,
      SIDE_TOP,
      SIDE_RIGHT,
      SIDE_BOTTOM);
   for Side use
     (SIDE_LEFT => 0,
      SIDE_TOP => 1,
      SIDE_RIGHT => 2,
      SIDE_BOTTOM => 3);
   for Side'Size use 64;

   type Corner is
     (CORNER_TOP_LEFT,
      CORNER_TOP_RIGHT,
      CORNER_BOTTOM_RIGHT,
      CORNER_BOTTOM_LEFT);
   for Corner use
     (CORNER_TOP_LEFT => 0,
      CORNER_TOP_RIGHT => 1,
      CORNER_BOTTOM_RIGHT => 2,
      CORNER_BOTTOM_LEFT => 3);
   for Corner'Size use 64;

   type Orientation is
     (HORIZONTAL,
      VERTICAL);
   for Orientation use
     (HORIZONTAL => 0,
      VERTICAL => 1);
   for Orientation'Size use 64;

   type ClockDirection is
     (CLOCKWISE,
      COUNTERCLOCKWISE);
   for ClockDirection use
     (CLOCKWISE => 0,
      COUNTERCLOCKWISE => 1);
   for ClockDirection'Size use 64;

   type HorizontalAlignment is
     (HORIZONTAL_ALIGNMENT_LEFT,
      HORIZONTAL_ALIGNMENT_CENTER,
      HORIZONTAL_ALIGNMENT_RIGHT,
      HORIZONTAL_ALIGNMENT_FILL);
   for HorizontalAlignment use
     (HORIZONTAL_ALIGNMENT_LEFT => 0,
      HORIZONTAL_ALIGNMENT_CENTER => 1,
      HORIZONTAL_ALIGNMENT_RIGHT => 2,
      HORIZONTAL_ALIGNMENT_FILL => 3);
   for HorizontalAlignment'Size use 64;

   type VerticalAlignment is
     (VERTICAL_ALIGNMENT_TOP,
      VERTICAL_ALIGNMENT_CENTER,
      VERTICAL_ALIGNMENT_BOTTOM,
      VERTICAL_ALIGNMENT_FILL);
   for VerticalAlignment use
     (VERTICAL_ALIGNMENT_TOP => 0,
      VERTICAL_ALIGNMENT_CENTER => 1,
      VERTICAL_ALIGNMENT_BOTTOM => 2,
      VERTICAL_ALIGNMENT_FILL => 3);
   for VerticalAlignment'Size use 64;

   type InlineAlignment is
     (INLINE_ALIGNMENT_TOP_TO,
      INLINE_ALIGNMENT_CENTER_TO,
      INLINE_ALIGNMENT_BOTTOM_TO,
      INLINE_ALIGNMENT_BASELINE_TO,
      INLINE_ALIGNMENT_TO_CENTER,
      INLINE_ALIGNMENT_CENTER,
      INLINE_ALIGNMENT_TO_BASELINE,
      INLINE_ALIGNMENT_TO_BOTTOM,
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
   INLINE_ALIGNMENT_TO_TOP : constant InlineAlignment := INLINE_ALIGNMENT_TOP_TO;
   INLINE_ALIGNMENT_TOP : constant InlineAlignment := INLINE_ALIGNMENT_TOP_TO;
   INLINE_ALIGNMENT_IMAGE_MASK : constant InlineAlignment := INLINE_ALIGNMENT_BASELINE_TO;
   INLINE_ALIGNMENT_TEXT_MASK : constant InlineAlignment := INLINE_ALIGNMENT_TO_BOTTOM;

   type EulerOrder is
     (EULER_ORDER_XYZ,
      EULER_ORDER_XZY,
      EULER_ORDER_YXZ,
      EULER_ORDER_YZX,
      EULER_ORDER_ZXY,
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
     (KEY_NONE,
      KEY_SPACE,
      KEY_EXCLAM,
      KEY_QUOTEDBL,
      KEY_NUMBERSIGN,
      KEY_DOLLAR,
      KEY_PERCENT,
      KEY_AMPERSAND,
      KEY_APOSTROPHE,
      KEY_PARENLEFT,
      KEY_PARENRIGHT,
      KEY_ASTERISK,
      KEY_PLUS,
      KEY_COMMA,
      KEY_MINUS,
      KEY_PERIOD,
      KEY_SLASH,
      KEY_0,
      KEY_1,
      KEY_2,
      KEY_3,
      KEY_4,
      KEY_5,
      KEY_6,
      KEY_7,
      KEY_8,
      KEY_9,
      KEY_COLON,
      KEY_SEMICOLON,
      KEY_LESS,
      KEY_EQUAL,
      KEY_GREATER,
      KEY_QUESTION,
      KEY_AT,
      KEY_A,
      KEY_B,
      KEY_C,
      KEY_D,
      KEY_E,
      KEY_F,
      KEY_G,
      KEY_H,
      KEY_I,
      KEY_J,
      KEY_K,
      KEY_L,
      KEY_M,
      KEY_N,
      KEY_O,
      KEY_P,
      KEY_Q,
      KEY_R,
      KEY_S,
      KEY_T,
      KEY_U,
      KEY_V,
      KEY_W,
      KEY_X,
      KEY_Y,
      KEY_Z,
      KEY_BRACKETLEFT,
      KEY_BACKSLASH,
      KEY_BRACKETRIGHT,
      KEY_ASCIICIRCUM,
      KEY_UNDERSCORE,
      KEY_QUOTELEFT,
      KEY_BRACELEFT,
      KEY_BAR,
      KEY_BRACERIGHT,
      KEY_ASCIITILDE,
      KEY_YEN,
      KEY_SECTION,
      KEY_SPECIAL,
      KEY_ESCAPE,
      KEY_TAB,
      KEY_BACKTAB,
      KEY_BACKSPACE,
      KEY_ENTER,
      KEY_KP_ENTER,
      KEY_INSERT,
      KEY_DELETE,
      KEY_PAUSE,
      KEY_PRINT,
      KEY_SYSREQ,
      KEY_CLEAR,
      KEY_HOME,
      KEY_END,
      KEY_LEFT,
      KEY_UP,
      KEY_RIGHT,
      KEY_DOWN,
      KEY_PAGEUP,
      KEY_PAGEDOWN,
      KEY_SHIFT,
      KEY_CTRL,
      KEY_META,
      KEY_ALT,
      KEY_CAPSLOCK,
      KEY_NUMLOCK,
      KEY_SCROLLLOCK,
      KEY_F1,
      KEY_F2,
      KEY_F3,
      KEY_F4,
      KEY_F5,
      KEY_F6,
      KEY_F7,
      KEY_F8,
      KEY_F9,
      KEY_F10,
      KEY_F11,
      KEY_F12,
      KEY_F13,
      KEY_F14,
      KEY_F15,
      KEY_F16,
      KEY_F17,
      KEY_F18,
      KEY_F19,
      KEY_F20,
      KEY_F21,
      KEY_F22,
      KEY_F23,
      KEY_F24,
      KEY_F25,
      KEY_F26,
      KEY_F27,
      KEY_F28,
      KEY_F29,
      KEY_F30,
      KEY_F31,
      KEY_F32,
      KEY_F33,
      KEY_F34,
      KEY_F35,
      KEY_MENU,
      KEY_HYPER,
      KEY_HELP,
      KEY_BACK,
      KEY_FORWARD,
      KEY_STOP,
      KEY_REFRESH,
      KEY_VOLUMEDOWN,
      KEY_VOLUMEMUTE,
      KEY_VOLUMEUP,
      KEY_MEDIAPLAY,
      KEY_MEDIASTOP,
      KEY_MEDIAPREVIOUS,
      KEY_MEDIANEXT,
      KEY_MEDIARECORD,
      KEY_HOMEPAGE,
      KEY_FAVORITES,
      KEY_SEARCH,
      KEY_STANDBY,
      KEY_OPENURL,
      KEY_LAUNCHMAIL,
      KEY_LAUNCHMEDIA,
      KEY_LAUNCH0,
      KEY_LAUNCH1,
      KEY_LAUNCH2,
      KEY_LAUNCH3,
      KEY_LAUNCH4,
      KEY_LAUNCH5,
      KEY_LAUNCH6,
      KEY_LAUNCH7,
      KEY_LAUNCH8,
      KEY_LAUNCH9,
      KEY_LAUNCHA,
      KEY_LAUNCHB,
      KEY_LAUNCHC,
      KEY_LAUNCHD,
      KEY_LAUNCHE,
      KEY_LAUNCHF,
      KEY_GLOBE,
      KEY_KEYBOARD,
      KEY_JIS_EISU,
      KEY_JIS_KANA,
      KEY_KP_MULTIPLY,
      KEY_KP_DIVIDE,
      KEY_KP_SUBTRACT,
      KEY_KP_PERIOD,
      KEY_KP_ADD,
      KEY_KP_0,
      KEY_KP_1,
      KEY_KP_2,
      KEY_KP_3,
      KEY_KP_4,
      KEY_KP_5,
      KEY_KP_6,
      KEY_KP_7,
      KEY_KP_8,
      KEY_KP_9,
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
   KEY_CODE_MASK         : constant KeyModifierMask := 8388607;
   KEY_MASK_CMD_OR_CTRL  : constant KeyModifierMask := 16777216;
   KEY_MASK_SHIFT        : constant KeyModifierMask := 33554432;
   KEY_MASK_ALT          : constant KeyModifierMask := 67108864;
   KEY_MASK_META         : constant KeyModifierMask := 134217728;
   KEY_MASK_CTRL         : constant KeyModifierMask := 268435456;
   KEY_MASK_KPAD         : constant KeyModifierMask := 536870912;
   KEY_MASK_GROUP_SWITCH : constant KeyModifierMask := 1073741824;
   KEY_MODIFIER_MASK     : constant KeyModifierMask := 2130706432;

   type KeyLocation is
     (KEY_LOCATION_UNSPECIFIED,
      KEY_LOCATION_LEFT,
      KEY_LOCATION_RIGHT);
   for KeyLocation use
     (KEY_LOCATION_UNSPECIFIED => 0,
      KEY_LOCATION_LEFT => 1,
      KEY_LOCATION_RIGHT => 2);
   for KeyLocation'Size use 64;

   type MouseButton is
     (MOUSE_BUTTON_NONE,
      MOUSE_BUTTON_LEFT,
      MOUSE_BUTTON_RIGHT,
      MOUSE_BUTTON_MIDDLE,
      MOUSE_BUTTON_WHEEL_UP,
      MOUSE_BUTTON_WHEEL_DOWN,
      MOUSE_BUTTON_WHEEL_LEFT,
      MOUSE_BUTTON_WHEEL_RIGHT,
      MOUSE_BUTTON_XBUTTON1,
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
   MOUSE_BUTTON_MASK_LEFT        : constant MouseButtonMask := 1;
   MOUSE_BUTTON_MASK_RIGHT       : constant MouseButtonMask := 2;
   MOUSE_BUTTON_MASK_MIDDLE      : constant MouseButtonMask := 4;
   MOUSE_BUTTON_MASK_MB_XBUTTON1 : constant MouseButtonMask := 128;
   MOUSE_BUTTON_MASK_MB_XBUTTON2 : constant MouseButtonMask := 256;

   type JoyButton is
     (JOY_BUTTON_INVALID,
      JOY_BUTTON_A,
      JOY_BUTTON_B,
      JOY_BUTTON_X,
      JOY_BUTTON_Y,
      JOY_BUTTON_BACK,
      JOY_BUTTON_GUIDE,
      JOY_BUTTON_START,
      JOY_BUTTON_LEFT_STICK,
      JOY_BUTTON_RIGHT_STICK,
      JOY_BUTTON_LEFT_SHOULDER,
      JOY_BUTTON_RIGHT_SHOULDER,
      JOY_BUTTON_DPAD_UP,
      JOY_BUTTON_DPAD_DOWN,
      JOY_BUTTON_DPAD_LEFT,
      JOY_BUTTON_DPAD_RIGHT,
      JOY_BUTTON_MISC1,
      JOY_BUTTON_PADDLE1,
      JOY_BUTTON_PADDLE2,
      JOY_BUTTON_PADDLE3,
      JOY_BUTTON_PADDLE4,
      JOY_BUTTON_TOUCHPAD,
      JOY_BUTTON_MISC2,
      JOY_BUTTON_MISC3,
      JOY_BUTTON_MISC4,
      JOY_BUTTON_MISC5,
      JOY_BUTTON_MISC6,
      JOY_BUTTON_SDL_MAX,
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
     (JOY_AXIS_INVALID,
      JOY_AXIS_LEFT_X,
      JOY_AXIS_LEFT_Y,
      JOY_AXIS_RIGHT_X,
      JOY_AXIS_RIGHT_Y,
      JOY_AXIS_TRIGGER_LEFT,
      JOY_AXIS_TRIGGER_RIGHT,
      JOY_AXIS_SDL_MAX,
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
     (MIDI_MESSAGE_NONE,
      MIDI_MESSAGE_NOTE_OFF,
      MIDI_MESSAGE_NOTE_ON,
      MIDI_MESSAGE_AFTERTOUCH,
      MIDI_MESSAGE_CONTROL_CHANGE,
      MIDI_MESSAGE_PROGRAM_CHANGE,
      MIDI_MESSAGE_CHANNEL_PRESSURE,
      MIDI_MESSAGE_PITCH_BEND,
      MIDI_MESSAGE_SYSTEM_EXCLUSIVE,
      MIDI_MESSAGE_QUARTER_FRAME,
      MIDI_MESSAGE_SONG_POSITION_POINTER,
      MIDI_MESSAGE_SONG_SELECT,
      MIDI_MESSAGE_TUNE_REQUEST,
      MIDI_MESSAGE_TIMING_CLOCK,
      MIDI_MESSAGE_START,
      MIDI_MESSAGE_CONTINUE,
      MIDI_MESSAGE_STOP,
      MIDI_MESSAGE_ACTIVE_SENSING,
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
     (OK,
      FAILED,
      ERR_UNAVAILABLE,
      ERR_UNCONFIGURED,
      ERR_UNAUTHORIZED,
      ERR_PARAMETER_RANGE_ERROR,
      ERR_OUT_OF_MEMORY,
      ERR_FILE_NOT_FOUND,
      ERR_FILE_BAD_DRIVE,
      ERR_FILE_BAD_PATH,
      ERR_FILE_NO_PERMISSION,
      ERR_FILE_ALREADY_IN_USE,
      ERR_FILE_CANT_OPEN,
      ERR_FILE_CANT_WRITE,
      ERR_FILE_CANT_READ,
      ERR_FILE_UNRECOGNIZED,
      ERR_FILE_CORRUPT,
      ERR_FILE_MISSING_DEPENDENCIES,
      ERR_FILE_EOF,
      ERR_CANT_OPEN,
      ERR_CANT_CREATE,
      ERR_QUERY_FAILED,
      ERR_ALREADY_IN_USE,
      ERR_LOCKED,
      ERR_TIMEOUT,
      ERR_CANT_CONNECT,
      ERR_CANT_RESOLVE,
      ERR_CONNECTION_ERROR,
      ERR_CANT_ACQUIRE_RESOURCE,
      ERR_CANT_FORK,
      ERR_INVALID_DATA,
      ERR_INVALID_PARAMETER,
      ERR_ALREADY_EXISTS,
      ERR_DOES_NOT_EXIST,
      ERR_DATABASE_CANT_READ,
      ERR_DATABASE_CANT_WRITE,
      ERR_COMPILATION_FAILED,
      ERR_METHOD_NOT_FOUND,
      ERR_LINK_FAILED,
      ERR_SCRIPT_FAILED,
      ERR_CYCLIC_LINK,
      ERR_INVALID_DECLARATION,
      ERR_DUPLICATE_SYMBOL,
      ERR_PARSE_ERROR,
      ERR_BUSY,
      ERR_SKIP,
      ERR_HELP,
      ERR_BUG,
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
     (PROPERTY_HINT_NONE,
      PROPERTY_HINT_RANGE,
      PROPERTY_HINT_ENUM,
      PROPERTY_HINT_ENUM_SUGGESTION,
      PROPERTY_HINT_EXP_EASING,
      PROPERTY_HINT_LINK,
      PROPERTY_HINT_FLAGS,
      PROPERTY_HINT_LAYERS_2D_RENDER,
      PROPERTY_HINT_LAYERS_2D_PHYSICS,
      PROPERTY_HINT_LAYERS_2D_NAVIGATION,
      PROPERTY_HINT_LAYERS_3D_RENDER,
      PROPERTY_HINT_LAYERS_3D_PHYSICS,
      PROPERTY_HINT_LAYERS_3D_NAVIGATION,
      PROPERTY_HINT_FILE,
      PROPERTY_HINT_DIR,
      PROPERTY_HINT_GLOBAL_FILE,
      PROPERTY_HINT_GLOBAL_DIR,
      PROPERTY_HINT_RESOURCE_TYPE,
      PROPERTY_HINT_MULTILINE_TEXT,
      PROPERTY_HINT_EXPRESSION,
      PROPERTY_HINT_PLACEHOLDER_TEXT,
      PROPERTY_HINT_COLOR_NO_ALPHA,
      PROPERTY_HINT_OBJECT_ID,
      PROPERTY_HINT_TYPE_STRING,
      PROPERTY_HINT_NODE_PATH_TO_EDITED_NODE,
      PROPERTY_HINT_OBJECT_TOO_BIG,
      PROPERTY_HINT_NODE_PATH_VALID_TYPES,
      PROPERTY_HINT_SAVE_FILE,
      PROPERTY_HINT_GLOBAL_SAVE_FILE,
      PROPERTY_HINT_INT_IS_OBJECTID,
      PROPERTY_HINT_INT_IS_POINTER,
      PROPERTY_HINT_ARRAY_TYPE,
      PROPERTY_HINT_LOCALE_ID,
      PROPERTY_HINT_LOCALIZABLE_STRING,
      PROPERTY_HINT_NODE_TYPE,
      PROPERTY_HINT_HIDE_QUATERNION_EDIT,
      PROPERTY_HINT_PASSWORD,
      PROPERTY_HINT_LAYERS_AVOIDANCE,
      PROPERTY_HINT_DICTIONARY_TYPE,
      PROPERTY_HINT_TOOL_BUTTON,
      PROPERTY_HINT_ONESHOT,
      PROPERTY_HINT_GROUP_ENABLE,
      PROPERTY_HINT_INPUT_NAME,
      PROPERTY_HINT_FILE_PATH,
      PROPERTY_HINT_AUDIO_BUS,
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
   PROPERTY_USAGE_NONE                      : constant PropertyUsageFlags := 0;
   PROPERTY_USAGE_STORAGE                   : constant PropertyUsageFlags := 2;
   PROPERTY_USAGE_NO_EDITOR                 : constant PropertyUsageFlags := 2;
   PROPERTY_USAGE_EDITOR                    : constant PropertyUsageFlags := 4;
   PROPERTY_USAGE_DEFAULT                   : constant PropertyUsageFlags := 6;
   PROPERTY_USAGE_INTERNAL                  : constant PropertyUsageFlags := 8;
   PROPERTY_USAGE_CHECKABLE                 : constant PropertyUsageFlags := 16;
   PROPERTY_USAGE_CHECKED                   : constant PropertyUsageFlags := 32;
   PROPERTY_USAGE_GROUP                     : constant PropertyUsageFlags := 64;
   PROPERTY_USAGE_CATEGORY                  : constant PropertyUsageFlags := 128;
   PROPERTY_USAGE_SUBGROUP                  : constant PropertyUsageFlags := 256;
   PROPERTY_USAGE_CLASS_IS_BITFIELD         : constant PropertyUsageFlags := 512;
   PROPERTY_USAGE_NO_INSTANCE_STATE         : constant PropertyUsageFlags := 1024;
   PROPERTY_USAGE_RESTART_IF_CHANGED        : constant PropertyUsageFlags := 2048;
   PROPERTY_USAGE_SCRIPT_VARIABLE           : constant PropertyUsageFlags := 4096;
   PROPERTY_USAGE_STORE_IF_NULL             : constant PropertyUsageFlags := 8192;
   PROPERTY_USAGE_UPDATE_ALL_IF_MODIFIED    : constant PropertyUsageFlags := 16384;
   PROPERTY_USAGE_SCRIPT_DEFAULT_VALUE      : constant PropertyUsageFlags := 32768;
   PROPERTY_USAGE_CLASS_IS_ENUM             : constant PropertyUsageFlags := 65536;
   PROPERTY_USAGE_NIL_IS_VARIANT            : constant PropertyUsageFlags := 131072;
   PROPERTY_USAGE_ARRAY                     : constant PropertyUsageFlags := 262144;
   PROPERTY_USAGE_ALWAYS_DUPLICATE          : constant PropertyUsageFlags := 524288;
   PROPERTY_USAGE_NEVER_DUPLICATE           : constant PropertyUsageFlags := 1048576;
   PROPERTY_USAGE_HIGH_END_GFX              : constant PropertyUsageFlags := 2097152;
   PROPERTY_USAGE_NODE_PATH_FROM_SCENE_ROOT : constant PropertyUsageFlags := 4194304;
   PROPERTY_USAGE_RESOURCE_NOT_PERSISTENT   : constant PropertyUsageFlags := 8388608;
   PROPERTY_USAGE_KEYING_INCREMENTS         : constant PropertyUsageFlags := 16777216;
   PROPERTY_USAGE_DEFERRED_SET_RESOURCE     : constant PropertyUsageFlags := 33554432;
   PROPERTY_USAGE_EDITOR_INSTANTIATE_OBJECT : constant PropertyUsageFlags := 67108864;
   PROPERTY_USAGE_EDITOR_BASIC_SETTING      : constant PropertyUsageFlags := 134217728;
   PROPERTY_USAGE_READ_ONLY                 : constant PropertyUsageFlags := 268435456;
   PROPERTY_USAGE_SECRET                    : constant PropertyUsageFlags := 536870912;

   type MethodFlags is new Interfaces.Unsigned_64;
   METHOD_FLAG_NORMAL           : constant MethodFlags := 1;
   METHOD_FLAGS_DEFAULT         : constant MethodFlags := 1;
   METHOD_FLAG_EDITOR           : constant MethodFlags := 2;
   METHOD_FLAG_CONST            : constant MethodFlags := 4;
   METHOD_FLAG_VIRTUAL          : constant MethodFlags := 8;
   METHOD_FLAG_VARARG           : constant MethodFlags := 16;
   METHOD_FLAG_STATIC           : constant MethodFlags := 32;
   METHOD_FLAG_OBJECT_CORE      : constant MethodFlags := 64;
   METHOD_FLAG_VIRTUAL_REQUIRED : constant MethodFlags := 128;

   --  Print Text to the output, like GDScript's print ("...").
   procedure Print (Text : Standard.String);
   --  Print Text as an error, like GDScript's push_error ("...").
   procedure Push_Error (Text : Standard.String);
   --  Print Text as a warning, like GDScript's push_warning ("...").
   procedure Push_Warning (Text : Standard.String);

   function Sin (Angle_Rad : Long_Float) return Long_Float;

   function Cos (Angle_Rad : Long_Float) return Long_Float;

   function Tan (Angle_Rad : Long_Float) return Long_Float;

   function Sinh (X : Long_Float) return Long_Float;

   function Cosh (X : Long_Float) return Long_Float;

   function Tanh (X : Long_Float) return Long_Float;

   function Asin (X : Long_Float) return Long_Float;

   function Acos (X : Long_Float) return Long_Float;

   function Atan (X : Long_Float) return Long_Float;

   function Atan_2 (Y : Long_Float; X : Long_Float) return Long_Float;

   function Asinh (X : Long_Float) return Long_Float;

   function Acosh (X : Long_Float) return Long_Float;

   function Atanh (X : Long_Float) return Long_Float;

   function Sqrt (X : Long_Float) return Long_Float;

   function Fmod (X : Long_Float; Y : Long_Float) return Long_Float;

   function Fposmod (X : Long_Float; Y : Long_Float) return Long_Float;

   function Posmod (X : Long_Long_Integer; Y : Long_Long_Integer) return Long_Long_Integer;

   function Floor (X : Godot.Variant) return Godot.Variant;

   function Floorf (X : Long_Float) return Long_Float;

   function Floori (X : Long_Float) return Long_Long_Integer;

   function Ceil (X : Godot.Variant) return Godot.Variant;

   function Ceilf (X : Long_Float) return Long_Float;

   function Ceili (X : Long_Float) return Long_Long_Integer;

   function Round (X : Godot.Variant) return Godot.Variant;

   function Roundf (X : Long_Float) return Long_Float;

   function Roundi (X : Long_Float) return Long_Long_Integer;

   function Abs_Value (X : Godot.Variant) return Godot.Variant;

   function Absf (X : Long_Float) return Long_Float;

   function Absi (X : Long_Long_Integer) return Long_Long_Integer;

   function Sign (X : Godot.Variant) return Godot.Variant;

   function Signf (X : Long_Float) return Long_Float;

   function Signi (X : Long_Long_Integer) return Long_Long_Integer;

   function Snapped (X : Godot.Variant; Step : Godot.Variant) return Godot.Variant;

   function Snappedf (X : Long_Float; Step : Long_Float) return Long_Float;

   function Snappedi (X : Long_Float; Step : Long_Long_Integer) return Long_Long_Integer;

   function Pow (Base : Long_Float; Exp : Long_Float) return Long_Float;

   function Log (X : Long_Float) return Long_Float;

   function Exp (X : Long_Float) return Long_Float;

   function Is_Nan (X : Long_Float) return Boolean;

   function Is_Inf (X : Long_Float) return Boolean;

   function Is_Equal_Approx (A : Long_Float; B : Long_Float) return Boolean;

   function Is_Zero_Approx (X : Long_Float) return Boolean;

   function Is_Finite (X : Long_Float) return Boolean;

   function Ease (X : Long_Float; Curve : Long_Float) return Long_Float;

   function Step_Decimals (X : Long_Float) return Long_Long_Integer;

   function Lerp
     (From   : Godot.Variant;
      To     : Godot.Variant;
      Weight : Godot.Variant) return Godot.Variant;

   function Lerpf
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   function Cubic_Interpolate
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float;

   function Cubic_Interpolate_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float) return Long_Float;

   function Cubic_Interpolate_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float;

   function Cubic_Interpolate_Angle_In_Time
     (From   : Long_Float;
      To     : Long_Float;
      Pre    : Long_Float;
      Post   : Long_Float;
      Weight : Long_Float;
      To_T   : Long_Float;
      Pre_T  : Long_Float;
      Post_T : Long_Float) return Long_Float;

   function Bezier_Interpolate
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float;

   function Bezier_Derivative
     (Start     : Long_Float;
      Control_1 : Long_Float;
      Control_2 : Long_Float;
      End_Value : Long_Float;
      T         : Long_Float) return Long_Float;

   function Angle_Difference (From : Long_Float; To : Long_Float) return Long_Float;

   function Lerp_Angle
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   function Inverse_Lerp
     (From   : Long_Float;
      To     : Long_Float;
      Weight : Long_Float) return Long_Float;

   function Remap
     (Value  : Long_Float;
      Istart : Long_Float;
      Istop  : Long_Float;
      Ostart : Long_Float;
      Ostop  : Long_Float) return Long_Float;

   function Smoothstep
     (From : Long_Float;
      To   : Long_Float;
      X    : Long_Float) return Long_Float;

   function Move_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float;

   function Rotate_Toward
     (From        : Long_Float;
      To          : Long_Float;
      Delta_Value : Long_Float) return Long_Float;

   function Deg_To_Rad (Deg : Long_Float) return Long_Float;

   function Rad_To_Deg (Rad : Long_Float) return Long_Float;

   function Linear_To_Db (Lin : Long_Float) return Long_Float;

   function Db_To_Linear (Db : Long_Float) return Long_Float;

   function Wrap
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant;

   function Wrapi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer;

   function Wrapf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float;

   function Max (Arguments : Godot.Variant_Array) return Godot.Variant;

   function Maxi (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer;

   function Maxf (A : Long_Float; B : Long_Float) return Long_Float;

   function Min (Arguments : Godot.Variant_Array) return Godot.Variant;

   function Mini (A : Long_Long_Integer; B : Long_Long_Integer) return Long_Long_Integer;

   function Minf (A : Long_Float; B : Long_Float) return Long_Float;

   function Clamp
     (Value : Godot.Variant;
      Min   : Godot.Variant;
      Max   : Godot.Variant) return Godot.Variant;

   function Clampi
     (Value : Long_Long_Integer;
      Min   : Long_Long_Integer;
      Max   : Long_Long_Integer) return Long_Long_Integer;

   function Clampf
     (Value : Long_Float;
      Min   : Long_Float;
      Max   : Long_Float) return Long_Float;

   function Nearest_Po_2 (Value : Long_Long_Integer) return Long_Long_Integer;

   function Pingpong (Value : Long_Float; Length : Long_Float) return Long_Float;

   procedure Randomize;

   function Randi return Long_Long_Integer;

   function Randf return Long_Float;

   function Randi_Range (From : Long_Long_Integer; To : Long_Long_Integer) return Long_Long_Integer;

   function Randf_Range (From : Long_Float; To : Long_Float) return Long_Float;

   function Randfn (Mean : Long_Float; Deviation : Long_Float) return Long_Float;

   procedure Seed (Base : Long_Long_Integer);

   function Rand_From_Seed (Seed : Long_Long_Integer) return Godot.PackedInt64Array;

   function Weakref (Obj : Godot.Variant) return Godot.Variant;

   function Typeof (Variable : Godot.Variant) return Long_Long_Integer;

   function Type_Convert (Variant_Value : Godot.Variant; Type_Value : Long_Long_Integer) return Godot.Variant;

   function Str (Arguments : Godot.Variant_Array) return Godot.GString;

   function Error_String (Error : Long_Long_Integer) return Godot.GString;

   function Type_String (Type_Value : Long_Long_Integer) return Godot.GString;

   procedure Print (Arguments : Godot.Variant_Array);

   procedure Print_Rich (Arguments : Godot.Variant_Array);

   procedure Printerr (Arguments : Godot.Variant_Array);

   procedure Printt (Arguments : Godot.Variant_Array);

   procedure Prints (Arguments : Godot.Variant_Array);

   procedure Printraw (Arguments : Godot.Variant_Array);

   procedure Print_Verbose (Arguments : Godot.Variant_Array);

   procedure Push_Error (Arguments : Godot.Variant_Array);

   procedure Push_Warning (Arguments : Godot.Variant_Array);

   function Var_To_Str (Variable : Godot.Variant) return Godot.GString;

   function Str_To_Var (String : Godot.GString) return Godot.Variant;

   function Var_To_Bytes (Variable : Godot.Variant) return Godot.PackedByteArray;

   function Bytes_To_Var (Bytes : Godot.PackedByteArray) return Godot.Variant;

   function Var_To_Bytes_With_Objects (Variable : Godot.Variant) return Godot.PackedByteArray;

   function Bytes_To_Var_With_Objects (Bytes : Godot.PackedByteArray) return Godot.Variant;

   function Hash (Variable : Godot.Variant) return Long_Long_Integer;

   function Instance_From_Id (Instance_Id : Long_Long_Integer) return Godot.Wrapper'Class;

   function Is_Instance_Id_Valid (Id : Long_Long_Integer) return Boolean;

   function Is_Instance_Valid (Instance : Godot.Variant) return Boolean;

   function Rid_Allocate_Id return Long_Long_Integer;

   function Rid_From_Int_64 (Base : Long_Long_Integer) return Godot.RID;

   function Is_Same (A : Godot.Variant; B : Godot.Variant) return Boolean;

end Godot.Global_Scope;
