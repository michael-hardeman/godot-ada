--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.Input is

   --  A singleton for handling inputs.
   --
   --  The Input singleton handles key presses, mouse buttons and movement, gamepads, and input actions. Actions
   --  and their events can be set in the Input Map tab in Project > Project Settings, or with the InputMap
   --  class.
   --  Note: Input's methods reflect the global input state and are not affected by Control.Accept_Event or
   --  Viewport.Set_Input_As_Handled, as those methods only deal with the way input is propagated in the
   --  SceneTree.
   type Input is new Godot.Object.Object with null record;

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

   type CursorShape is
      --  Arrow cursor. Standard, default pointing cursor.
     (CURSOR_ARROW,
      --  I-beam cursor. Usually used to show where the text cursor will appear when the mouse is clicked.
      CURSOR_IBEAM,
      --  Pointing hand cursor. Usually used to indicate the pointer is over a link or other interactable
      --  item.
      CURSOR_POINTING_HAND,
      --  Cross cursor. Typically appears over regions in which a drawing operation can be performed or for
      --  selections.
      CURSOR_CROSS,
      --  Wait cursor. Indicates that the application is busy performing an operation, and that it cannot be
      --  used during the operation (e.g. something is blocking its main thread).
      CURSOR_WAIT,
      --  Busy cursor. Indicates that the application is busy performing an operation, and that it is still
      --  usable during the operation.
      CURSOR_BUSY,
      --  Drag cursor. Usually displayed when dragging something.
      --  Note: Windows lacks a dragging cursor, so CURSOR_DRAG is the same as CURSOR_MOVE for this platform.
      CURSOR_DRAG,
      --  Can drop cursor. Usually displayed when dragging something to indicate that it can be dropped at the
      --  current position.
      CURSOR_CAN_DROP,
      --  Forbidden cursor. Indicates that the current action is forbidden (for example, when dragging
      --  something) or that the control at a position is disabled.
      CURSOR_FORBIDDEN,
      --  Vertical resize mouse cursor. A double-headed vertical arrow. It tells the user they can resize the
      --  window or the panel vertically.
      CURSOR_VSIZE,
      --  Horizontal resize mouse cursor. A double-headed horizontal arrow. It tells the user they can resize
      --  the window or the panel horizontally.
      CURSOR_HSIZE,
      --  Window resize mouse cursor. The cursor is a double-headed arrow that goes from the bottom left to
      --  the top right. It tells the user they can resize the window or the panel both horizontally and
      --  vertically.
      CURSOR_BDIAGSIZE,
      --  Window resize mouse cursor. The cursor is a double-headed arrow that goes from the top left to the
      --  bottom right, the opposite of CURSOR_BDIAGSIZE. It tells the user they can resize the window or the
      --  panel both horizontally and vertically.
      CURSOR_FDIAGSIZE,
      --  Move cursor. Indicates that something can be moved.
      CURSOR_MOVE,
      --  Vertical split mouse cursor. On Windows, it's the same as CURSOR_VSIZE.
      CURSOR_VSPLIT,
      --  Horizontal split mouse cursor. On Windows, it's the same as CURSOR_HSIZE.
      CURSOR_HSPLIT,
      --  Help cursor. Usually a question mark.
      CURSOR_HELP);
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
      CURSOR_HELP => 16);
   for CursorShape'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return Input;

   --  Returns true if any action, key, joypad button, or mouse button is being pressed. This will also return
   --  true if any action is simulated via code by calling Action_Press.
   function Is_Anything_Pressed (Self : Godot.Input.Input) return Boolean;

   --  Returns true if you are pressing the Latin key in the current keyboard layout. You can pass a Key
   --  constant.
   --  Is_Key_Pressed is only recommended over Is_Physical_Key_Pressed in non-game applications. This ensures
   --  that shortcut keys behave as expected depending on the user's keyboard layout, as keyboard shortcuts are
   --  generally dependent on the keyboard layout in non-game applications. If in doubt, use
   --  Is_Physical_Key_Pressed.
   --  Note: Due to keyboard ghosting, Is_Key_Pressed may return false even if one of the action's keys is
   --  pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   --  Note: If you want to check if a key was just pressed by using its keycode, use Godot's input action system
   --  with Is_Action_Just_Pressed or use the Node.Input method like this instead:
   --
   --    func _input(event):
   --        if event is InputEventKey and not event.is_echo() and event.is_pressed() and event.keycode == KEY_SPACE:
   --            pass # Your code here.
   function Is_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   --  Returns true if you are pressing the key in the physical location on the 101/102-key US QWERTY keyboard.
   --  You can pass a Key constant.
   --  Is_Physical_Key_Pressed is recommended over Is_Key_Pressed for in-game actions, as it will make W/A/S/D
   --  layouts work regardless of the user's keyboard layout. Is_Physical_Key_Pressed will also ensure that the
   --  top row number keys work on any keyboard layout. If in doubt, use Is_Physical_Key_Pressed.
   --  Note: Due to keyboard ghosting, Is_Physical_Key_Pressed may return false even if one of the action's keys
   --  is pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   --  Note: If you want to check if a key was just pressed by using its physical keycode, use Godot's input
   --  action system with Is_Action_Just_Pressed or use the Node.Input method like this instead:
   --
   --    func _input(event):
   --        if event is InputEventKey and not event.is_echo() and event.is_pressed() and event.physical_keycode == KEY_
   --  SPACE:
   --            pass # Your code here.
   function Is_Physical_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   --  Returns true if you are pressing the key with the Keycode printed on it. You can pass a Key constant or
   --  any Unicode character code.
   --  Note: If you want to check if a key was just pressed by using its label, use Godot's input action system
   --  with Is_Action_Just_Pressed or use the Node.Input method like this instead:
   --
   --    func _input(event):
   --        if event is InputEventKey and not event.is_echo() and event.is_pressed() and event.key_label == KEY_SPACE:
   --            pass # Your code here.
   function Is_Key_Label_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   --  Returns true if you are pressing the mouse button specified with MouseButton.
   --  Note: If you want to check if a mouse button was just pressed, use Godot's input action system with
   --  Is_Action_Just_Pressed or use the Node.Input method like this instead:
   --
   --    func _input(event):
   --        if event is InputEventMouseButton and event.is_pressed() and event.button_index == MOUSE_BUTTON_LEFT:
   --            pass # Your code here.
   function Is_Mouse_Button_Pressed
     (Self   : Godot.Input.Input;
      Button : Godot.Global_Scope.MouseButton) return Boolean;

   --  Returns true if you are pressing the joypad button at index Button.
   --  Note: If you want to check if a joypad button was just pressed, use Godot's input action system with
   --  Is_Action_Just_Pressed or use the Node.Input method like this instead:
   --
   --    func _input(event):
   --        if event is InputEventJoypadButton and event.is_pressed() and event.button_index == JOY_BUTTON_A:
   --            pass # Your code here.
   function Is_Joy_Button_Pressed
     (Self   : Godot.Input.Input;
      Device : Integer;
      Button : Godot.Global_Scope.JoyButton) return Boolean;

   --  Returns true if you are pressing the action event.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   --  Note: Due to keyboard ghosting, Is_Action_Pressed may return false even if one of the action's keys is
   --  pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   function Is_Action_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true when the user has started pressing the action event in the current frame or physics tick. It
   --  will only return true on the frame or tick that the user pressed down the button.
   --  This is useful for code that needs to run only once when an action is pressed, instead of every frame
   --  while it's pressed.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   --  Note: Returning true does not imply that the action is still pressed. An action can be pressed and
   --  released again rapidly, and true will still be returned so as not to miss input.
   --  Note: Due to keyboard ghosting, Is_Action_Just_Pressed may return false even if one of the action's keys
   --  is pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   --  Note: During input handling (e.g. Node.Input), use InputEvent.Is_Action_Pressed instead to query the
   --  action state of the current event. See also Is_Action_Just_Pressed_By_Event.
   function Is_Action_Just_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true when the user stops pressing the action event in the current frame or physics tick. It will
   --  only return true on the frame or tick that the user releases the button.
   --  Note: Returning true does not imply that the action is still not pressed. An action can be released and
   --  pressed again rapidly, and true will still be returned so as not to miss input.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   --  Note: During input handling (e.g. Node.Input), use InputEvent.Is_Action_Released instead to query the
   --  action state of the current event. See also Is_Action_Just_Released_By_Event.
   function Is_Action_Just_Released
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true when the user has started pressing the action event in the current frame or physics tick, and
   --  the first event that triggered action press in the current frame/physics tick was Event. It will only
   --  return true on the frame or tick that the user pressed down the button.
   --  This is useful for code that needs to run only once when an action is pressed, and the action is processed
   --  during input handling (e.g. Node.Input).
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   --  Note: Returning true does not imply that the action is still pressed. An action can be pressed and
   --  released again rapidly, and true will still be returned so as not to miss input.
   --  Note: Due to keyboard ghosting, Is_Action_Just_Pressed may return false even if one of the action's keys
   --  is pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   function Is_Action_Just_Pressed_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true when the user stops pressing the action event in the current frame or physics tick, and the
   --  first event that triggered action release in the current frame/physics tick was Event. It will only return
   --  true on the frame or tick that the user releases the button.
   --  This is useful when an action is processed during input handling (e.g. Node.Input).
   --  Note: Returning true does not imply that the action is still not pressed. An action can be released and
   --  pressed again rapidly, and true will still be returned so as not to miss input.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Is_Action_Just_Released_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns a value between 0.0 and 1.0 representing the intensity of the given action. In a joypad, for
   --  example, the further away the axis (analog sticks or L2, R2 triggers) is from the dead zone, the closer
   --  the value will be to 1.0. If the action is mapped to a control that has no axis such as the keyboard, the
   --  value returned will be 0.0 or 1.0.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Get_Action_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   --  Returns a value between 0.0 and 1.0 representing the raw intensity of the given action, ignoring the
   --  action's deadzone. In most cases, you should use Get_Action_Strength instead.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Get_Action_Raw_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   --  Returns axis input value by specifying two actions, one negative and one positive.
   --  This is a shorthand for writing Input.get_action_strength("positive_action") -
   --  Input.get_action_strength("negative_action").
   function Get_Axis
     (Self            : Godot.Input.Input;
      Negative_Action : Godot.StringName;
      Positive_Action : Godot.StringName) return Float;

   --  Returns an input vector by specifying four actions for the positive and negative X and Y axes.
   --  This method is useful when getting vector input, such as from a joystick, directional pad, arrows, or
   --  WASD. The vector has its length limited to 1.0 and has a circular deadzone, which is useful for using
   --  vector input as movement.
   --  By default, the deadzone is automatically calculated from the average of the action deadzones. However,
   --  you can override the deadzone to be whatever you want (on the range of 0.0 to 1.0).
   function Get_Vector
     (Self       : Godot.Input.Input;
      Negative_X : Godot.StringName;
      Positive_X : Godot.StringName;
      Negative_Y : Godot.StringName;
      Positive_Y : Godot.StringName;
      Deadzone   : Float := -1.0) return Godot.Vector2;

   --  Adds a new joypad mapping entry (in SDL format) to the mapping database, and optionally updates the
   --  already connected devices.
   --  Note: See SDL documentation (https://wiki.libsdl.org/SDL3/SDL_AddGamepadMapping#remarks) for more
   --  information about the SDL controller mapping format.
   procedure Add_Joy_Mapping
     (Self            : Godot.Input.Input;
      Mapping         : Godot.GString;
      Update_Existing : Boolean := False);

   --  Removes all mappings from the internal database that match the given GUID. All currently connected joypads
   --  that use this GUID will become unmapped.
   --  On Android, Godot will map to an internal fallback mapping.
   procedure Remove_Joy_Mapping (Self : Godot.Input.Input; Guid : Godot.GString);

   --  Returns true if the system knows the specified device. This means that it sets all button and axis
   --  indices. Unknown joypads are not expected to match these constants, but you can still retrieve events from
   --  them.
   function Is_Joy_Known (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Returns the current value of the joypad axis at index Axis.
   function Get_Joy_Axis
     (Self   : Godot.Input.Input;
      Device : Integer;
      Axis   : Godot.Global_Scope.JoyAxis) return Float;

   --  Returns the name of the joypad at the specified device index, e.g. PS4 Controller. Godot uses the SDL game
   --  controller database (https://github.com/gabomdq/SDL_GameControllerDB) to determine gamepad names.
   function Get_Joy_Name (Self : Godot.Input.Input; Device : Integer) return Godot.GString;

   --  Returns an SDL-compatible device GUID on platforms that use gamepad remapping, e.g.
   --  030000004c050000c405000000010000. Returns an empty string if it cannot be found. Godot uses SDL's internal
   --  mappings, supplemented by community-contributed mappings, to determine gamepad names and mappings based on
   --  this GUID.
   function Get_Joy_Guid (Self : Godot.Input.Input; Device : Integer) return Godot.GString;

   --  Returns a dictionary with extra platform-specific information about the device, e.g. the raw gamepad name
   --  from the OS or the Steam Input index.
   --  On Windows, Linux, macOS, and iOS, the dictionary contains the following fields:
   --  raw_name: The name of the controller as it came from the OS, before getting renamed by the controller
   --  database.
   --  vendor_id: The USB vendor ID of the device.
   --  product_id: The USB product ID of the device.
   --  serial_number: The serial number of the device. This key won't be present if the serial number is
   --  unavailable.
   --  The dictionary can also include the following fields under selected platforms:
   --  steam_input_index: The Steam Input gamepad index (Windows, Linux, and macOS only). If the device is not a
   --  Steam Input device this key won't be present.
   --  xinput_index: The index of the controller in the XInput system (Windows only). This key won't be present
   --  for devices not handled by XInput.
   --  Note: The returned dictionary is always empty on Android and Web.
   function Get_Joy_Info (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary;

   --  Queries whether an input device should be ignored or not. Devices can be ignored by setting the
   --  environment variable SDL_GAMECONTROLLER_IGNORE_DEVICES. See SDL documentation
   --  (https://wiki.libsdl.org/SDL3/SDL_HINT_GAMECONTROLLER_IGNORE_DEVICES) for more information.
   --  Note: Some 3rd party tools can contribute to the list of ignored devices. For example, SteamInput creates
   --  virtual devices from physical devices for remapping purposes. To avoid handling the same input device
   --  twice, the original device is added to the ignore list.
   function Should_Ignore_Device
     (Self       : Godot.Input.Input;
      Vendor_Id  : Integer;
      Product_Id : Integer) return Boolean;

   --  Returns an Array containing the device IDs of all currently connected joypads.
   --  Note: The order of connected joypads can not be guaranteed to be the same after a project and/or the
   --  editor is restarted, because Godot doesn't save the order of joypad connections. Joypads are registered in
   --  the order they are discovered by Godot.
   --  Godot types: the result is Array[int].
   function Get_Connected_Joypads (Self : Godot.Input.Input) return Godot.GArray;

   --  Returns the strength of the joypad vibration: x is the strength of the weak motor, and y is the strength
   --  of the strong motor.
   --  Note: This method returns the same values that were passed to Start_Joy_Vibration, and these values do not
   --  change when the joypad's vibration runs out, they only get reset after a call to Stop_Joy_Vibration.
   --  If you want to check if a joypad is still vibrating, use Is_Joy_Vibrating instead.
   function Get_Joy_Vibration_Strength (Self : Godot.Input.Input; Device : Integer) return Godot.Vector2;

   --  Returns the duration of the current vibration effect in seconds.
   --  Note: This method returns the same value that was passed to Start_Joy_Vibration, and this value does not
   --  change when the joypad's vibration runs out, it only gets reset after a call to Stop_Joy_Vibration.
   --  If you want to check if a joypad is still vibrating, use Is_Joy_Vibrating instead.
   function Get_Joy_Vibration_Duration (Self : Godot.Input.Input; Device : Integer) return Float;

   --  Returns the remaining duration of the current vibration effect in seconds.
   function Get_Joy_Vibration_Remaining_Duration (Self : Godot.Input.Input; Device : Integer) return Float;

   --  Returns true if the joypad is still vibrating after a call to Start_Joy_Vibration.
   --  Unlike Get_Joy_Vibration_Strength and Get_Joy_Vibration_Duration, this method returns false after the
   --  joypad's vibration runs out.
   function Is_Joy_Vibrating (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Returns true if the joypad supports vibration. See also Start_Joy_Vibration.
   --  Note: For macOS, vibration is only supported in macOS 11 and later. When connected via USB, vibration is
   --  only supported for major brand controllers (except Xbox One and Xbox Series X/S controllers) due to macOS
   --  limitations.
   function Has_Joy_Vibration (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Starts vibrating the joypad. See also Has_Joy_Vibration and Is_Joy_Vibrating.
   --  Joypads usually come with two rumble motors, a strong and a weak one.
   --  Weak_Magnitude is the strength of the weak motor (between 0.0 and 1.0).
   --  Strong_Magnitude is the strength of the strong motor (between 0.0 and 1.0).
   --  Duration is the duration of the effect in seconds (a duration of 0.0 will try to play the vibration as
   --  long as possible, which is about 65 seconds).
   --  The vibration can be stopped early by calling Stop_Joy_Vibration.
   --  See also Get_Joy_Vibration_Strength and Get_Joy_Vibration_Duration.
   --  Note: For macOS, vibration is only supported in macOS 11 and later. When connected via USB, vibration is
   --  only supported for major brand controllers (except Xbox One and Xbox Series X/S controllers) due to macOS
   --  limitations.
   procedure Start_Joy_Vibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Weak_Magnitude   : Float;
      Strong_Magnitude : Float;
      Duration         : Float := 0.0);

   --  Stops the vibration of the joypad started with Start_Joy_Vibration.
   procedure Stop_Joy_Vibration (Self : Godot.Input.Input; Device : Integer);

   --  Starts vibrating the handheld device for the specified duration in milliseconds.
   --  Amplitude is the strength of the vibration, as a value between 0.0 and 1.0. If set to -1.0, the default
   --  vibration strength of the device is used.
   --  Note: This method is implemented on Android, iOS, and Web. It has no effect on other platforms.
   --  Note: For Android, Vibrate_Handheld requires enabling the VIBRATE permission in the export preset.
   --  Otherwise, Vibrate_Handheld will have no effect.
   --  Note: For iOS, specifying the duration is only supported in iOS 13 and later.
   --  Note: For Web, the amplitude cannot be changed.
   --  Note: Some web browsers such as Safari and Firefox for Android do not support Vibrate_Handheld.
   --  Note: Device settings such as vibration on/off, "do not disturb" mode or specific haptic feedback on/off
   --  may prevent Vibrate_Handheld effects.
   procedure Vibrate_Handheld
     (Self        : Godot.Input.Input;
      Duration_Ms : Integer := 500;
      Amplitude   : Float := -1.0);

   --  If true, joypad input (including motion sensors) and LED light changes will be ignored and joypad
   --  vibration will be stopped when the application is not focused.
   procedure Set_Ignore_Joypad_On_Unfocused_Application (Self : Godot.Input.Input; Enable : Boolean);

   --  If true, joypad input (including motion sensors) and LED light changes will be ignored and joypad
   --  vibration will be stopped when the application is not focused.
   function Is_Ignoring_Joypad_On_Unfocused_Application (Self : Godot.Input.Input) return Boolean;

   --  Returns the gravity in m/s2 of the device's accelerometer sensor, if the device has one. Otherwise, the
   --  method returns Vector3.ZERO.
   --  Note: This method only works on Android and iOS. On other platforms, it always returns Vector3.ZERO.
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_gravity must be enabled.
   function Get_Gravity (Self : Godot.Input.Input) return Godot.Vector3;

   --  Returns the acceleration in m/s2 of the device's accelerometer sensor, if the device has one. Otherwise,
   --  the method returns Vector3.ZERO.
   --  Note this method returns an empty Vector3 when running from the editor even when your device has an
   --  accelerometer. You must export your project to a supported device to read values from the accelerometer.
   --  Note: This method only works on Android and iOS. On other platforms, it always returns Vector3.ZERO.
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_accelerometer must be enabled.
   function Get_Accelerometer (Self : Godot.Input.Input) return Godot.Vector3;

   --  Returns the magnetic field strength in micro-Tesla for all axes of the device's magnetometer sensor, if
   --  the device has one. Otherwise, the method returns Vector3.ZERO.
   --  Note: This method only works on Android and iOS. On other platforms, it always returns Vector3.ZERO.
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_magnetometer must be enabled.
   function Get_Magnetometer (Self : Godot.Input.Input) return Godot.Vector3;

   --  Returns the rotation rate in rad/s around a device's X, Y, and Z axes of the gyroscope sensor, if the
   --  device has one. Otherwise, the method returns Vector3.ZERO.
   --  Note: This method only works on Android and iOS. On other platforms, it always returns Vector3.ZERO.
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_gyroscope must be enabled.
   function Get_Gyroscope (Self : Godot.Input.Input) return Godot.Vector3;

   --  Returns the device's orientation as a Quaternion, using hardware-level sensor fusion for stable,
   --  drift-free results. If the device does not support orientation sensing, the method returns
   --  Quaternion.IDENTITY.
   --  The returned quaternion represents the rotation from the device coordinate frame to the world coordinate
   --  frame. In portrait mode, the device's coordinate system is: X right, Y up, Z towards viewer.
   --  Note: This method only works on Android and iOS. On other platforms, it always returns
   --  Quaternion.IDENTITY.
   --  Note: For Android, ProjectSettings.input_devices/sensors/enable_device_orientation must be enabled.
   --
   --    var orientation := Input.get_device_orientation()
   --    var euler := orientation.get_euler()
   --    var roll := euler.z  # Device roll angle in radians.
   function Get_Device_Orientation (Self : Godot.Input.Input) return Godot.Quaternion;

   --  Returns the acceleration, including the force of gravity, in m/s2 of the joypad's accelerometer sensor, if
   --  the joypad has one and it's currently enabled. Otherwise, the method returns Vector3.ZERO. See also
   --  Get_Joy_Gravity and Set_Joy_Motion_Sensors_Enabled.
   --  For a joypad held in front of you, the returned axes are defined as follows:
   --  +X ... -X: left ... right;
   --  +Y ... -Y: bottom ... top;
   --  +Z ... -Z: farther ... closer.
   --  The gravity part value is measured as a vector with length of 9.8 away from the center of the Earth, which
   --  is a negative Y value.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Accelerometer (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   --  Returns the gravity in m/s2 of the joypad's accelerometer sensor, if the joypad has one and it's currently
   --  enabled. Otherwise, the method returns Vector3.ZERO. See also Get_Joy_Accelerometer and
   --  Set_Joy_Motion_Sensors_Enabled.
   --  For a joypad held in front of you, the returned axes are defined as follows:
   --  +X ... -X: left ... right;
   --  +Y ... -Y: bottom ... top;
   --  +Z ... -Z: farther ... closer.
   --  The gravity part value is measured as a vector with length of 9.8 away from the center of the Earth, which
   --  is a negative Y value.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Gravity (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   --  Returns the rotation rate in rad/s around a joypad's X, Y, and Z axes of the gyroscope sensor, if the
   --  joypad has one and it's currently enabled. Otherwise, the method returns Vector3.ZERO. See also
   --  Set_Joy_Motion_Sensors_Enabled.
   --  The rotation is positive in the counter-clockwise direction.
   --  For a joypad held in front of you, the returned axes are defined as follows:
   --  X: Angular speed around the X axis (pitch);
   --  Y: Angular speed around the Y axis (yaw);
   --  Z: Angular speed around the Z axis (roll).
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad gyroscope and gyroscope
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Gyroscope (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   --  Returns the joypad's motion sensor rate in Hz, if the joypad has motion sensors and they're currently
   --  enabled. See also Set_Joy_Motion_Sensors_Enabled.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Motion_Sensors_Rate (Self : Godot.Input.Input; Device : Integer) return Float;

   --  Returns true if the requested joypad has motion sensors (gyroscope and/or accelerometer) and they are
   --  currently enabled. See also Set_Joy_Motion_Sensors_Enabled and Has_Joy_Motion_Sensors.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Is_Joy_Motion_Sensors_Enabled (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Enables or disables the motion sensors (gyroscope and/or accelerometer), if available, on the specified
   --  joypad.
   --  While the motion sensors are enabled, the gyroscope is calibrated automatically by default; see
   --  Set_Joy_Motion_Sensors_Auto_Calibration_Enabled.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  It's recommended to disable the motion sensors when they're no longer being used, because otherwise it
   --  might drain the controller battery faster.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Set_Joy_Motion_Sensors_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean);

   --  Returns true if the joypad has motion sensors (gyroscope and/or accelerometer).
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Has_Joy_Motion_Sensors (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Starts the process of manually calibrating the specified joypad's gyroscope, if it has one.
   --  Once a joypad's gyroscope has been calibrated correctly (e.g. laying still on a table without being
   --  rotated), Get_Joy_Gyroscope will return values close or equal to Vector3.ZERO when the joypad is not being
   --  rotated.
   --  Since the gyroscope is calibrated automatically by default (see
   --  Set_Joy_Motion_Sensors_Auto_Calibration_Enabled), most games don't need to calibrate manually. If
   --  automatic calibration is enabled, it's paused while the manual calibration is in progress, and resumes
   --  when Stop_Joy_Motion_Sensors_Calibration is called.
   --  Here's an example of how to use joypad gyroscope and gyroscope calibration in your games:
   --
   --    const GYRO_SENSITIVITY = 10.0
   --
   --    func _ready():
   --        # In this example we only use the first connected joypad (id 0).
   --        if 0 not in Input.get_connected_joypads():
   --            return
   --
   --        if not Input.has_joy_motion_sensors(0):
   --            return
   --
   --        # We must enable the motion sensors before using them.
   --        Input.set_joy_motion_sensors_enabled(0, true)
   --
   --        # (Tell the users here that they need to put their joypads on a flat surface and wait for confirmation.)
   --
   --        # Start the calibration process.
   --        calibrate_motion()
   --
   --    func _process(delta):
   --        # Only move the object if the joypad motion sensors are calibrated.
   --        if Input.is_joy_motion_sensors_calibrated(0):
   --            move_object(delta)
   --
   --    func calibrate_motion():
   --        Input.start_joy_motion_sensors_calibration(0)
   --
   --        # Wait for some time.
   --        await get_tree().create_timer(1.0).timeout
   --
   --        Input.stop_joy_motion_sensors_calibration(0)
   --        # The joypad is now calibrated.
   --
   --    func move_object(delta):
   --        var node: Node3D = ... # Put your node here.
   --
   --        var gyro := Input.get_joy_gyroscope(0)
   --        node.rotation.x -= -gyro.y * GYRO_SENSITIVITY * delta # Use rotation around the Y axis (yaw) here.
   --        node.rotation.y += -gyro.x * GYRO_SENSITIVITY * delta # Use rotation around the X axis (pitch) here.
   --
   --  Note: Accelerometer sensor doesn't usually require calibration.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Start_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   --  Stops the manual calibration process of the specified joypad's motion sensors.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Stop_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   --  Clears the calibration information for the specified joypad's motion sensors, if it has any and if they
   --  were calibrated.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Clear_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   --  Returns the calibration information about the specified joypad's motion sensors in the form of a
   --  Dictionary, if it has any and if they have been calibrated, otherwise returns an empty Dictionary.
   --  The dictionary contains the following fields:
   --  gyroscope_offset: average offset in gyroscope values from Vector2.ZERO in rad/s.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary;

   --  Sets the specified joypad's calibration information. See also Get_Joy_Motion_Sensors_Calibration.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Set_Joy_Motion_Sensors_Calibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Calibration_Info : Godot.Dictionary);

   --  Returns true if the joypad's motion sensors have been calibrated.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Is_Joy_Motion_Sensors_Calibrated (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Returns true if the joypad's motion sensors are currently being manually calibrated.
   --  See Start_Joy_Motion_Sensors_Calibration for an example on how to use joypad motion sensors and
   --  calibration in your games.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Is_Joy_Motion_Sensors_Calibrating (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Enables or disables automatic calibration of the joypad's gyroscope. Automatic calibration is enabled by
   --  default, so most games don't need to call this or perform any calibration.
   --  While enabled, the gyroscope calibration is continuously refined whenever the joypad is detected to be
   --  held still, easing corrections in gradually. This removes the need for a dedicated calibration step in
   --  most games and keeps up with calibration drift, e.g. from the controller warming up during play.
   --  When automatic calibration is disabled, the last calibrated values remain in effect.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Set_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean);

   --  Returns true if automatic calibration is enabled on the joypad's motion sensors. Automatic calibration is
   --  enabled by default. See also Set_Joy_Motion_Sensors_Auto_Calibration_Enabled.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Is_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer) return Boolean;

   --  Returns the position of the specified finger on the specified touchpad on the joypad. The X and Y values,
   --  if the specified finger is touching the specified touchpad, are in the range from 0.0 to 1.0, with (0.0,
   --  0.0) representing the top-left corner of the touchpad and (1.0, 1.0) representing the bottom-right corner.
   --  If the joypad doesn't have the specified touchpad or the specified finger is not currently touching the
   --  touchpad, this method returns Vector2(-1.0, -1.0).
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Touchpad_Finger_Position
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Godot.Vector2;

   --  Returns the pressure of the specified finger on the specified touchpad on the joypad. The return value, if
   --  the specified finger is touching the specified touchpad, is in the range from 0.0 to 1.0.
   --  If the joypad doesn't have the specified touchpad or the specified finger is not currently touching the
   --  touchpad, this method returns -1.0.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Touchpad_Finger_Pressure
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Float;

   --  Returns an array of finger IDs that are currently touching the specified touchpad on the joypad. If the
   --  joypad doesn't have the specified touchpad or no fingers are currently touching this touchpad, this method
   --  returns an empty array.
   --  Note: To retrieve the positions of the touchpad fingers, use Get_Joy_Touchpad_Finger_Position.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Touchpad_Fingers
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Touchpad : Integer := 0) return Godot.PackedInt32Array;

   --  Returns the number of touchpads on the specified joypad, if it has any. Otherwise, the method returns 0.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Get_Joy_Num_Touchpads (Self : Godot.Input.Input; Device : Integer) return Integer;

   --  Sets the gravity value of the accelerometer sensor. Can be used for debugging on devices without a
   --  hardware sensor, for example in an editor on a PC.
   --  Note: This value can be immediately overwritten by the hardware sensor value on Android and iOS.
   procedure Set_Gravity (Self : Godot.Input.Input; Value : Godot.Vector3);

   --  Sets the acceleration value of the accelerometer sensor. Can be used for debugging on devices without a
   --  hardware sensor, for example in an editor on a PC.
   --  Note: This value can be immediately overwritten by the hardware sensor value on Android and iOS.
   procedure Set_Accelerometer (Self : Godot.Input.Input; Value : Godot.Vector3);

   --  Sets the value of the magnetic field of the magnetometer sensor. Can be used for debugging on devices
   --  without a hardware sensor, for example in an editor on a PC.
   --  Note: This value can be immediately overwritten by the hardware sensor value on Android and iOS.
   procedure Set_Magnetometer (Self : Godot.Input.Input; Value : Godot.Vector3);

   --  Sets the value of the rotation rate of the gyroscope sensor. Can be used for debugging on devices without
   --  a hardware sensor, for example in an editor on a PC.
   --  Note: This value can be immediately overwritten by the hardware sensor value on Android and iOS.
   procedure Set_Gyroscope (Self : Godot.Input.Input; Value : Godot.Vector3);

   --  Sets the device orientation quaternion. Can be used for debugging on devices without a hardware sensor,
   --  for example in an editor on a PC.
   --  Note: This value can be immediately overwritten by the hardware sensor value on Android and iOS.
   procedure Set_Device_Orientation (Self : Godot.Input.Input; Value : Godot.Quaternion);

   --  Sets the joypad's LED light, if available, to the specified color. See also Has_Joy_Light.
   --  Note: There is no way to get the color of the light from a joypad. If you need to know the assigned color,
   --  store it separately.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   procedure Set_Joy_Light
     (Self        : Godot.Input.Input;
      Device      : Integer;
      Color_Value : Godot.Color);

   --  Returns true if the joypad has an LED light that can change colors and/or brightness. See also
   --  Set_Joy_Light.
   --  Note: This feature is only supported on Windows, Linux, macOS, and iOS.
   function Has_Joy_Light (Self : Godot.Input.Input; Device : Integer) return Boolean;

   --  Returns the last mouse velocity. To provide a precise and jitter-free velocity, mouse velocity is only
   --  calculated every 0.1s. Therefore, mouse velocity will lag mouse movements.
   function Get_Last_Mouse_Velocity (Self : Godot.Input.Input) return Godot.Vector2;

   --  Returns the last mouse velocity in screen coordinates. To provide a precise and jitter-free velocity,
   --  mouse velocity is only calculated every 0.1s. Therefore, mouse velocity will lag mouse movements.
   function Get_Last_Mouse_Screen_Velocity (Self : Godot.Input.Input) return Godot.Vector2;

   --  Returns mouse buttons as a bitmask. If multiple mouse buttons are pressed at the same time, the bits are
   --  added together. Equivalent to DisplayServer.Mouse_Get_Button_State.
   function Get_Mouse_Button_Mask (Self : Godot.Input.Input) return Godot.Global_Scope.MouseButtonMask;

   --  Controls the mouse mode.
   procedure Set_Mouse_Mode (Self : Godot.Input.Input; Mode : Godot.Input.MouseMode);

   --  Controls the mouse mode.
   function Get_Mouse_Mode (Self : Godot.Input.Input) return Godot.Input.MouseMode;

   --  Sets the mouse position to the specified vector, provided in pixels and relative to an origin at the upper
   --  left corner of the currently focused Window Manager game window.
   --  Mouse position is clipped to the limits of the screen resolution, or to the limits of the game window if
   --  MouseMode is set to MOUSE_MODE_CONFINED or MOUSE_MODE_CONFINED_HIDDEN.
   --  Note: Warp_Mouse is only supported on Windows, macOS and Linux. It has no effect on Android, iOS and Web.
   procedure Warp_Mouse (Self : Godot.Input.Input; Position : Godot.Vector2);

   --  Simulates pressing the specified input action.
   --  The Strength can be used for non-boolean actions, it's ranged between 0.0 and 1.0 representing the
   --  intensity of the given action.
   --  Note: This method will not cause any Node.Input calls. It is intended to be used with Is_Action_Pressed
   --  and Is_Action_Just_Pressed. If you want to simulate _input, use Parse_Input_Event instead.
   procedure Action_Press
     (Self     : Godot.Input.Input;
      Action   : Godot.StringName;
      Strength : Float := 1.0);

   --  Releases the specified input action, if the action is currently pressed.
   procedure Action_Release (Self : Godot.Input.Input; Action : Godot.StringName);

   --  Sets the default cursor shape to be used in the viewport instead of CURSOR_ARROW.
   --  Note: If you want to change the default cursor shape for Control's nodes, use
   --  Control.mouse_default_cursor_shape instead.
   --  Note: This method generates an InputEventMouseMotion to update cursor immediately.
   procedure Set_Default_Cursor_Shape
     (Self  : Godot.Input.Input;
      Shape : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW);

   --  Returns the currently assigned cursor shape.
   function Get_Current_Cursor_Shape (Self : Godot.Input.Input) return Godot.Input.CursorShape;

   --  Sets a custom mouse cursor image, which is only visible inside the game window, for the given mouse Shape.
   --  The hotspot can also be specified. Passing null to the image parameter resets to the system cursor.
   --  Image can be either Texture2D or Image and its size must be lower than or equal to 256x256. To avoid
   --  rendering issues, sizes lower than or equal to 128x128 are recommended.
   --  Hotspot must be within Image's size.
   --  Note: AnimatedTextures aren't supported as custom mouse cursors. If using an AnimatedTexture, only the
   --  first frame will be displayed.
   --  Note: The Lossless, Lossy or Uncompressed compression modes are recommended. The Video RAM compression
   --  mode can be used, but it will be decompressed on the CPU, which means loading times are slowed down and no
   --  memory is saved compared to lossless modes.
   --  Note: On the web platform, the maximum allowed cursor image size is 128x128. Cursor images larger than
   --  32x32 will also only be displayed if the mouse cursor image is entirely located within the page for
   --  security reasons (https://chromestatus.com/feature/5825971391299584).
   procedure Set_Custom_Mouse_Cursor
     (Self    : Godot.Input.Input;
      Image   : Godot.Resource.Resource'Class;
      Shape   : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   --  Feeds an InputEvent to the game. Can be used to artificially trigger input events from code. Also
   --  generates Node.Input calls.
   --
   --    var cancel_event = InputEventAction.new()
   --    cancel_event.action = "ui_cancel"
   --    cancel_event.pressed = true
   --    Input.parse_input_event(cancel_event)
   --
   --  Note: Calling this function has no influence on the operating system. So for example sending an
   --  InputEventMouseMotion will not move the OS mouse cursor to the specified position (use Warp_Mouse instead)
   --  and sending Alt/Cmd + Tab as InputEventKey won't toggle between active windows.
   procedure Parse_Input_Event (Self : Godot.Input.Input; Event : Godot.InputEvent.InputEvent'Class);

   --  If true, similar input events sent by the operating system are accumulated. When input accumulation is
   --  enabled, all input events generated during a frame will be merged and emitted when the frame is done
   --  rendering. Therefore, this limits the number of input method calls per second to the rendering FPS.
   --  Input accumulation can be disabled to get slightly more precise/reactive input at the cost of increased
   --  CPU usage. In applications where drawing freehand lines is required, input accumulation should generally
   --  be disabled while the user is drawing the line to get results that closely follow the actual input.
   --  Note: Input accumulation is enabled by default.
   procedure Set_Use_Accumulated_Input (Self : Godot.Input.Input; Enable : Boolean);

   --  If true, similar input events sent by the operating system are accumulated. When input accumulation is
   --  enabled, all input events generated during a frame will be merged and emitted when the frame is done
   --  rendering. Therefore, this limits the number of input method calls per second to the rendering FPS.
   --  Input accumulation can be disabled to get slightly more precise/reactive input at the cost of increased
   --  CPU usage. In applications where drawing freehand lines is required, input accumulation should generally
   --  be disabled while the user is drawing the line to get results that closely follow the actual input.
   --  Note: Input accumulation is enabled by default.
   function Is_Using_Accumulated_Input (Self : Godot.Input.Input) return Boolean;

   --  Sends all buffered input events to the game loop. These events may have been buffered as a result of
   --  accumulated input (use_accumulated_input) or agile input flushing
   --  (ProjectSettings.input_devices/buffering/agile_event_flushing).
   --  The engine will already do this itself at key execution points (at least once per frame). However, this
   --  can be useful in advanced cases where you want precise control over the timing of event handling.
   procedure Flush_Buffered_Events (Self : Godot.Input.Input);

   --  If true, sends mouse input events when tapping or swiping on the touchscreen. See also
   --  ProjectSettings.input_devices/pointing/emulate_mouse_from_touch.
   procedure Set_Emulate_Mouse_From_Touch (Self : Godot.Input.Input; Enable : Boolean);

   --  If true, sends mouse input events when tapping or swiping on the touchscreen. See also
   --  ProjectSettings.input_devices/pointing/emulate_mouse_from_touch.
   function Is_Emulating_Mouse_From_Touch (Self : Godot.Input.Input) return Boolean;

   --  If true, sends touch input events when clicking or dragging the mouse. See also
   --  ProjectSettings.input_devices/pointing/emulate_touch_from_mouse.
   procedure Set_Emulate_Touch_From_Mouse (Self : Godot.Input.Input; Enable : Boolean);

   --  If true, sends touch input events when clicking or dragging the mouse. See also
   --  ProjectSettings.input_devices/pointing/emulate_touch_from_mouse.
   function Is_Emulating_Touch_From_Mouse (Self : Godot.Input.Input) return Boolean;

   --  The methods above, called on the Singleton.
   function Is_Anything_Pressed return Boolean;
   function Is_Key_Pressed (Keycode : Godot.Global_Scope.Key) return Boolean;
   function Is_Physical_Key_Pressed (Keycode : Godot.Global_Scope.Key) return Boolean;
   function Is_Key_Label_Pressed (Keycode : Godot.Global_Scope.Key) return Boolean;
   function Is_Mouse_Button_Pressed (Button : Godot.Global_Scope.MouseButton) return Boolean;
   function Is_Joy_Button_Pressed (Device : Integer; Button : Godot.Global_Scope.JoyButton) return Boolean;
   function Is_Action_Pressed (Action : Godot.StringName; Exact_Match : Boolean := False) return Boolean;
   function Is_Action_Just_Pressed (Action : Godot.StringName; Exact_Match : Boolean := False) return Boolean;
   function Is_Action_Just_Released (Action : Godot.StringName; Exact_Match : Boolean := False) return Boolean;
   function Is_Action_Just_Pressed_By_Event
     (Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;
   function Is_Action_Just_Released_By_Event
     (Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;
   function Get_Action_Strength (Action : Godot.StringName; Exact_Match : Boolean := False) return Float;
   function Get_Action_Raw_Strength (Action : Godot.StringName; Exact_Match : Boolean := False) return Float;
   function Get_Axis (Negative_Action : Godot.StringName; Positive_Action : Godot.StringName) return Float;
   function Get_Vector
     (Negative_X : Godot.StringName;
      Positive_X : Godot.StringName;
      Negative_Y : Godot.StringName;
      Positive_Y : Godot.StringName;
      Deadzone   : Float := -1.0) return Godot.Vector2;
   procedure Add_Joy_Mapping (Mapping : Godot.GString; Update_Existing : Boolean := False);
   procedure Remove_Joy_Mapping (Guid : Godot.GString);
   function Is_Joy_Known (Device : Integer) return Boolean;
   function Get_Joy_Axis (Device : Integer; Axis : Godot.Global_Scope.JoyAxis) return Float;
   function Get_Joy_Name (Device : Integer) return Godot.GString;
   function Get_Joy_Guid (Device : Integer) return Godot.GString;
   function Get_Joy_Info (Device : Integer) return Godot.Dictionary;
   function Should_Ignore_Device (Vendor_Id : Integer; Product_Id : Integer) return Boolean;
   function Get_Connected_Joypads return Godot.GArray;
   function Get_Joy_Vibration_Strength (Device : Integer) return Godot.Vector2;
   function Get_Joy_Vibration_Duration (Device : Integer) return Float;
   function Get_Joy_Vibration_Remaining_Duration (Device : Integer) return Float;
   function Is_Joy_Vibrating (Device : Integer) return Boolean;
   function Has_Joy_Vibration (Device : Integer) return Boolean;
   procedure Start_Joy_Vibration
     (Device           : Integer;
      Weak_Magnitude   : Float;
      Strong_Magnitude : Float;
      Duration         : Float := 0.0);
   procedure Stop_Joy_Vibration (Device : Integer);
   procedure Vibrate_Handheld (Duration_Ms : Integer := 500; Amplitude : Float := -1.0);
   procedure Set_Ignore_Joypad_On_Unfocused_Application (Enable : Boolean);
   function Is_Ignoring_Joypad_On_Unfocused_Application return Boolean;
   function Get_Gravity return Godot.Vector3;
   function Get_Accelerometer return Godot.Vector3;
   function Get_Magnetometer return Godot.Vector3;
   function Get_Gyroscope return Godot.Vector3;
   function Get_Device_Orientation return Godot.Quaternion;
   function Get_Joy_Accelerometer (Device : Integer) return Godot.Vector3;
   function Get_Joy_Gravity (Device : Integer) return Godot.Vector3;
   function Get_Joy_Gyroscope (Device : Integer) return Godot.Vector3;
   function Get_Joy_Motion_Sensors_Rate (Device : Integer) return Float;
   function Is_Joy_Motion_Sensors_Enabled (Device : Integer) return Boolean;
   procedure Set_Joy_Motion_Sensors_Enabled (Device : Integer; Enable : Boolean);
   function Has_Joy_Motion_Sensors (Device : Integer) return Boolean;
   procedure Start_Joy_Motion_Sensors_Calibration (Device : Integer);
   procedure Stop_Joy_Motion_Sensors_Calibration (Device : Integer);
   procedure Clear_Joy_Motion_Sensors_Calibration (Device : Integer);
   function Get_Joy_Motion_Sensors_Calibration (Device : Integer) return Godot.Dictionary;
   procedure Set_Joy_Motion_Sensors_Calibration (Device : Integer; Calibration_Info : Godot.Dictionary);
   function Is_Joy_Motion_Sensors_Calibrated (Device : Integer) return Boolean;
   function Is_Joy_Motion_Sensors_Calibrating (Device : Integer) return Boolean;
   procedure Set_Joy_Motion_Sensors_Auto_Calibration_Enabled (Device : Integer; Enable : Boolean);
   function Is_Joy_Motion_Sensors_Auto_Calibration_Enabled (Device : Integer) return Boolean;
   function Get_Joy_Touchpad_Finger_Position
     (Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Godot.Vector2;
   function Get_Joy_Touchpad_Finger_Pressure
     (Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Float;
   function Get_Joy_Touchpad_Fingers (Device : Integer; Touchpad : Integer := 0) return Godot.PackedInt32Array;
   function Get_Joy_Num_Touchpads (Device : Integer) return Integer;
   procedure Set_Gravity (Value : Godot.Vector3);
   procedure Set_Accelerometer (Value : Godot.Vector3);
   procedure Set_Magnetometer (Value : Godot.Vector3);
   procedure Set_Gyroscope (Value : Godot.Vector3);
   procedure Set_Device_Orientation (Value : Godot.Quaternion);
   procedure Set_Joy_Light (Device : Integer; Color_Value : Godot.Color);
   function Has_Joy_Light (Device : Integer) return Boolean;
   function Get_Last_Mouse_Velocity return Godot.Vector2;
   function Get_Last_Mouse_Screen_Velocity return Godot.Vector2;
   function Get_Mouse_Button_Mask return Godot.Global_Scope.MouseButtonMask;
   procedure Set_Mouse_Mode (Mode : Godot.Input.MouseMode);
   function Get_Mouse_Mode return Godot.Input.MouseMode;
   procedure Warp_Mouse (Position : Godot.Vector2);
   procedure Action_Press (Action : Godot.StringName; Strength : Float := 1.0);
   procedure Action_Release (Action : Godot.StringName);
   procedure Set_Default_Cursor_Shape (Shape : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW);
   function Get_Current_Cursor_Shape return Godot.Input.CursorShape;
   procedure Set_Custom_Mouse_Cursor
     (Image   : Godot.Resource.Resource'Class;
      Shape   : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));
   procedure Parse_Input_Event (Event : Godot.InputEvent.InputEvent'Class);
   procedure Set_Use_Accumulated_Input (Enable : Boolean);
   function Is_Using_Accumulated_Input return Boolean;
   procedure Flush_Buffered_Events;
   procedure Set_Emulate_Mouse_From_Touch (Enable : Boolean);
   function Is_Emulating_Mouse_From_Touch return Boolean;
   procedure Set_Emulate_Touch_From_Mouse (Enable : Boolean);
   function Is_Emulating_Touch_From_Mouse return Boolean;

   --  Make Extended, an Ada type derived from Input, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Input.Input with private;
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
        (Extended, Name, "Input", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.Input;
