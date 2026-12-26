--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Signals;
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

   --  Godot types: the result is Array[int].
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

      --  Typed forms of Add_Property and Add_Method, for Ada values instead of Variants. A Value, Argument_N
      --  or Result_Type needs To_Variant and From_Variant, which default to the ones visible where you
      --  instantiate (Godot has them for Boolean, Long_Long_Integer, Long_Float, String, Wrapper'Class and
      --  the built-ins); Kind, Kind_N and Result_Kind are their Variant_Type. Instantiate at library level:
      --
      --     function Speed (Self : Player) return Long_Float is (Self.Speed);
      --     procedure Set_Speed (Self : in out Player; Value : Long_Float);
      --     package Speed_Property is new Player_Class.Typed_Property
      --       (Long_Float, TYPE_FLOAT, Speed, Set_Speed);
      --     function Jump (Self : in out Player; Height : Long_Float) return Boolean;
      --     package Jump_Method is new Player_Class.Function_1
      --       (Long_Float, TYPE_FLOAT, Boolean, TYPE_BOOL, Jump);
      --     ...  after Register: Speed_Property.Add ("speed"); Jump_Method.Add ("jump", "height");
      --
      --  More arguments, defaults and static methods take the Variant forms.
      generic
         type Value (<>) is private;
         Kind : Godot.Variant_Type;
         with function Get (Self : Extended) return Value;
         with procedure Set (Self : in out Extended; Item : Value);
         with function To_Variant (Item : Value) return Godot.Variant is <>;
         with function From_Variant (Item : Godot.Variant) return Value is <>;
      package Typed_Property is
         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT);
      end Typed_Property;

      generic
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended) return Result_Type;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_0 is
         procedure Add (Method_Name : Standard.String);
      end Function_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Function_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         type Result_Type (<>) is private;
         Result_Kind : Godot.Variant_Type;
         with function Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2) return Result_Type;
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
         with function To_Variant (Item : Result_Type) return Godot.Variant is <>;
      package Function_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Function_2;

      generic
         with procedure Call (Self : in out Extended);
      package Procedure_0 is
         procedure Add (Method_Name : Standard.String);
      end Procedure_0;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
      package Procedure_1 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1");
      end Procedure_1;

      generic
         type Argument_1 (<>) is private;
         Kind_1 : Godot.Variant_Type;
         type Argument_2 (<>) is private;
         Kind_2 : Godot.Variant_Type;
         with procedure Call (Self : in out Extended; Item_1 : Argument_1; Item_2 : Argument_2);
         with function From_Variant (Item : Godot.Variant) return Argument_1 is <>;
         with function From_Variant (Item : Godot.Variant) return Argument_2 is <>;
      package Procedure_2 is
         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2");
      end Procedure_2;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.Input;
