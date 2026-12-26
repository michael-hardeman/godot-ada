--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
limited with Godot.InputEvent;
limited with Godot.Resource;

package Godot.Input is

   type Input is new Godot.Object.Object with null record;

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

   function Is_Anything_Pressed (Self : Godot.Input.Input) return Boolean;

   function Is_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   function Is_Physical_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   function Is_Key_Label_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean;

   function Is_Mouse_Button_Pressed
     (Self   : Godot.Input.Input;
      Button : Godot.Global_Scope.MouseButton) return Boolean;

   function Is_Joy_Button_Pressed
     (Self   : Godot.Input.Input;
      Device : Integer;
      Button : Godot.Global_Scope.JoyButton) return Boolean;

   function Is_Action_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Just_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Just_Released
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Just_Pressed_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;

   function Is_Action_Just_Released_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean;

   function Get_Action_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   function Get_Action_Raw_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   function Get_Axis
     (Self            : Godot.Input.Input;
      Negative_Action : Godot.StringName;
      Positive_Action : Godot.StringName) return Float;

   function Get_Vector
     (Self       : Godot.Input.Input;
      Negative_X : Godot.StringName;
      Positive_X : Godot.StringName;
      Negative_Y : Godot.StringName;
      Positive_Y : Godot.StringName;
      Deadzone   : Float := -1.0) return Godot.Vector2;

   procedure Add_Joy_Mapping
     (Self            : Godot.Input.Input;
      Mapping         : Godot.GString;
      Update_Existing : Boolean := False);

   procedure Remove_Joy_Mapping (Self : Godot.Input.Input; Guid : Godot.GString);

   function Is_Joy_Known (Self : Godot.Input.Input; Device : Integer) return Boolean;

   function Get_Joy_Axis
     (Self   : Godot.Input.Input;
      Device : Integer;
      Axis   : Godot.Global_Scope.JoyAxis) return Float;

   function Get_Joy_Name (Self : Godot.Input.Input; Device : Integer) return Godot.GString;

   function Get_Joy_Guid (Self : Godot.Input.Input; Device : Integer) return Godot.GString;

   function Get_Joy_Info (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary;

   function Should_Ignore_Device
     (Self       : Godot.Input.Input;
      Vendor_Id  : Integer;
      Product_Id : Integer) return Boolean;

   function Get_Connected_Joypads (Self : Godot.Input.Input) return Godot.GArray;

   function Get_Joy_Vibration_Strength (Self : Godot.Input.Input; Device : Integer) return Godot.Vector2;

   function Get_Joy_Vibration_Duration (Self : Godot.Input.Input; Device : Integer) return Float;

   function Get_Joy_Vibration_Remaining_Duration (Self : Godot.Input.Input; Device : Integer) return Float;

   function Is_Joy_Vibrating (Self : Godot.Input.Input; Device : Integer) return Boolean;

   function Has_Joy_Vibration (Self : Godot.Input.Input; Device : Integer) return Boolean;

   procedure Start_Joy_Vibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Weak_Magnitude   : Float;
      Strong_Magnitude : Float;
      Duration         : Float := 0.0);

   procedure Stop_Joy_Vibration (Self : Godot.Input.Input; Device : Integer);

   procedure Vibrate_Handheld
     (Self        : Godot.Input.Input;
      Duration_Ms : Integer := 500;
      Amplitude   : Float := -1.0);

   procedure Set_Ignore_Joypad_On_Unfocused_Application (Self : Godot.Input.Input; Enable : Boolean);

   function Is_Ignoring_Joypad_On_Unfocused_Application (Self : Godot.Input.Input) return Boolean;

   function Get_Gravity (Self : Godot.Input.Input) return Godot.Vector3;

   function Get_Accelerometer (Self : Godot.Input.Input) return Godot.Vector3;

   function Get_Magnetometer (Self : Godot.Input.Input) return Godot.Vector3;

   function Get_Gyroscope (Self : Godot.Input.Input) return Godot.Vector3;

   function Get_Device_Orientation (Self : Godot.Input.Input) return Godot.Quaternion;

   function Get_Joy_Accelerometer (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   function Get_Joy_Gravity (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   function Get_Joy_Gyroscope (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3;

   function Get_Joy_Motion_Sensors_Rate (Self : Godot.Input.Input; Device : Integer) return Float;

   function Is_Joy_Motion_Sensors_Enabled (Self : Godot.Input.Input; Device : Integer) return Boolean;

   procedure Set_Joy_Motion_Sensors_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean);

   function Has_Joy_Motion_Sensors (Self : Godot.Input.Input; Device : Integer) return Boolean;

   procedure Start_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   procedure Stop_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   procedure Clear_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer);

   function Get_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary;

   procedure Set_Joy_Motion_Sensors_Calibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Calibration_Info : Godot.Dictionary);

   function Is_Joy_Motion_Sensors_Calibrated (Self : Godot.Input.Input; Device : Integer) return Boolean;

   function Is_Joy_Motion_Sensors_Calibrating (Self : Godot.Input.Input; Device : Integer) return Boolean;

   procedure Set_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean);

   function Is_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer) return Boolean;

   function Get_Joy_Touchpad_Finger_Position
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Godot.Vector2;

   function Get_Joy_Touchpad_Finger_Pressure
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Float;

   function Get_Joy_Touchpad_Fingers
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Touchpad : Integer := 0) return Godot.PackedInt32Array;

   function Get_Joy_Num_Touchpads (Self : Godot.Input.Input; Device : Integer) return Integer;

   procedure Set_Gravity (Self : Godot.Input.Input; Value : Godot.Vector3);

   procedure Set_Accelerometer (Self : Godot.Input.Input; Value : Godot.Vector3);

   procedure Set_Magnetometer (Self : Godot.Input.Input; Value : Godot.Vector3);

   procedure Set_Gyroscope (Self : Godot.Input.Input; Value : Godot.Vector3);

   procedure Set_Device_Orientation (Self : Godot.Input.Input; Value : Godot.Quaternion);

   procedure Set_Joy_Light
     (Self        : Godot.Input.Input;
      Device      : Integer;
      Color_Value : Godot.Color);

   function Has_Joy_Light (Self : Godot.Input.Input; Device : Integer) return Boolean;

   function Get_Last_Mouse_Velocity (Self : Godot.Input.Input) return Godot.Vector2;

   function Get_Last_Mouse_Screen_Velocity (Self : Godot.Input.Input) return Godot.Vector2;

   function Get_Mouse_Button_Mask (Self : Godot.Input.Input) return Godot.Global_Scope.MouseButtonMask;

   procedure Set_Mouse_Mode (Self : Godot.Input.Input; Mode : Godot.Input.MouseMode);

   function Get_Mouse_Mode (Self : Godot.Input.Input) return Godot.Input.MouseMode;

   procedure Warp_Mouse (Self : Godot.Input.Input; Position : Godot.Vector2);

   procedure Action_Press
     (Self     : Godot.Input.Input;
      Action   : Godot.StringName;
      Strength : Float := 1.0);

   procedure Action_Release (Self : Godot.Input.Input; Action : Godot.StringName);

   procedure Set_Default_Cursor_Shape
     (Self  : Godot.Input.Input;
      Shape : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW);

   function Get_Current_Cursor_Shape (Self : Godot.Input.Input) return Godot.Input.CursorShape;

   procedure Set_Custom_Mouse_Cursor
     (Self    : Godot.Input.Input;
      Image   : Godot.Resource.Resource'Class;
      Shape   : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0));

   procedure Parse_Input_Event (Self : Godot.Input.Input; Event : Godot.InputEvent.InputEvent'Class);

   procedure Set_Use_Accumulated_Input (Self : Godot.Input.Input; Enable : Boolean);

   function Is_Using_Accumulated_Input (Self : Godot.Input.Input) return Boolean;

   procedure Flush_Buffered_Events (Self : Godot.Input.Input);

   procedure Set_Emulate_Mouse_From_Touch (Self : Godot.Input.Input; Enable : Boolean);

   function Is_Emulating_Mouse_From_Touch (Self : Godot.Input.Input) return Boolean;

   procedure Set_Emulate_Touch_From_Mouse (Self : Godot.Input.Input; Enable : Boolean);

   function Is_Emulating_Touch_From_Mouse (Self : Godot.Input.Input) return Boolean;

   --  Make Extended, an Ada type derived from Input, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Input.Input with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Input;
