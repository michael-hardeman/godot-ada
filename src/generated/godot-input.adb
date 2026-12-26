--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.Resource;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Input is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Input.Input do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Input is
   begin
      return Input (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Input"), Input'Tag, Counted => False,
        Owned => False));
   end Singleton;

   Is_Anything_Pressed_Bind : Runtime.Method_Cache;

   function Is_Anything_Pressed (Self : Godot.Input.Input) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Anything_Pressed_Bind, "Input", "is_anything_pressed", 36873697, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Anything_Pressed;

   Is_Key_Pressed_Bind : Runtime.Method_Cache;

   function Is_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Key_Pressed_Bind, "Input", "is_key_pressed", 1938909964, Godot.Handle (Self),
         [Keycode_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Key_Pressed;

   Is_Physical_Key_Pressed_Bind : Runtime.Method_Cache;

   function Is_Physical_Key_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Physical_Key_Pressed_Bind, "Input", "is_physical_key_pressed", 1938909964, Godot.Handle (Self),
         [Keycode_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Physical_Key_Pressed;

   Is_Key_Label_Pressed_Bind : Runtime.Method_Cache;

   function Is_Key_Label_Pressed (Self : Godot.Input.Input; Keycode : Godot.Global_Scope.Key) return Boolean is
      Keycode_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.Key'Enum_Rep (Keycode);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Key_Label_Pressed_Bind, "Input", "is_key_label_pressed", 1938909964, Godot.Handle (Self),
         [Keycode_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Key_Label_Pressed;

   Is_Mouse_Button_Pressed_Bind : Runtime.Method_Cache;

   function Is_Mouse_Button_Pressed
     (Self   : Godot.Input.Input;
      Button : Godot.Global_Scope.MouseButton) return Boolean is
      Button_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.MouseButton'Enum_Rep (Button);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Mouse_Button_Pressed_Bind, "Input", "is_mouse_button_pressed", 1821097125, Godot.Handle (Self),
         [Button_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Mouse_Button_Pressed;

   Is_Joy_Button_Pressed_Bind : Runtime.Method_Cache;

   function Is_Joy_Button_Pressed
     (Self   : Godot.Input.Input;
      Device : Integer;
      Button : Godot.Global_Scope.JoyButton) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Button_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.JoyButton'Enum_Rep (Button);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Button_Pressed_Bind, "Input", "is_joy_button_pressed", 787208542, Godot.Handle (Self),
         [Device_Argument'Address, Button_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Button_Pressed;

   Is_Action_Pressed_Bind : Runtime.Method_Cache;

   function Is_Action_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Pressed_Bind, "Input", "is_action_pressed", 1558498928, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Pressed;

   Is_Action_Just_Pressed_Bind : Runtime.Method_Cache;

   function Is_Action_Just_Pressed
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Just_Pressed_Bind, "Input", "is_action_just_pressed", 1558498928, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Just_Pressed;

   Is_Action_Just_Released_Bind : Runtime.Method_Cache;

   function Is_Action_Just_Released
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Just_Released_Bind, "Input", "is_action_just_released", 1558498928, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Action_Just_Released;

   Is_Action_Just_Pressed_By_Event_Bind : Runtime.Method_Cache;

   function Is_Action_Just_Pressed_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Just_Pressed_By_Event_Bind, "Input", "is_action_just_pressed_by_event", 551972873,
         Godot.Handle (Self), [Action.Value.Native'Address, Event_Argument'Address, Exact_Match_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Action_Just_Pressed_By_Event;

   Is_Action_Just_Released_By_Event_Bind : Runtime.Method_Cache;

   function Is_Action_Just_Released_By_Event
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := False) return Boolean is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Action_Just_Released_By_Event_Bind, "Input", "is_action_just_released_by_event", 551972873,
         Godot.Handle (Self), [Action.Value.Native'Address, Event_Argument'Address, Exact_Match_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Action_Just_Released_By_Event;

   Get_Action_Strength_Bind : Runtime.Method_Cache;

   function Get_Action_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Action_Strength_Bind, "Input", "get_action_strength", 801543509, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Action_Strength;

   Get_Action_Raw_Strength_Bind : Runtime.Method_Cache;

   function Get_Action_Raw_Strength
     (Self        : Godot.Input.Input;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float is
      Exact_Match_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Exact_Match);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Action_Raw_Strength_Bind, "Input", "get_action_raw_strength", 801543509, Godot.Handle (Self),
         [Action.Value.Native'Address, Exact_Match_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Action_Raw_Strength;

   Get_Axis_Bind : Runtime.Method_Cache;

   function Get_Axis
     (Self            : Godot.Input.Input;
      Negative_Action : Godot.StringName;
      Positive_Action : Godot.StringName) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Axis_Bind, "Input", "get_axis", 1958752504, Godot.Handle (Self),
         [Negative_Action.Value.Native'Address, Positive_Action.Value.Native'Address], Result'Address);
      return Float (Result);
   end Get_Axis;

   Get_Vector_Bind : Runtime.Method_Cache;

   function Get_Vector
     (Self       : Godot.Input.Input;
      Negative_X : Godot.StringName;
      Positive_X : Godot.StringName;
      Negative_Y : Godot.StringName;
      Positive_Y : Godot.StringName;
      Deadzone   : Float := -1.0) return Godot.Vector2 is
      Deadzone_Argument : aliased constant Long_Float := Long_Float (Deadzone);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Vector_Bind, "Input", "get_vector", 2479607902, Godot.Handle (Self),
         [Negative_X.Value.Native'Address, Positive_X.Value.Native'Address, Negative_Y.Value.Native'Address,
         Positive_Y.Value.Native'Address, Deadzone_Argument'Address], Result'Address);
      return Result;
   end Get_Vector;

   Add_Joy_Mapping_Bind : Runtime.Method_Cache;

   procedure Add_Joy_Mapping
     (Self            : Godot.Input.Input;
      Mapping         : Godot.GString;
      Update_Existing : Boolean := False) is
      Update_Existing_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Update_Existing);
   begin
      Runtime.Call (Add_Joy_Mapping_Bind, "Input", "add_joy_mapping", 1168363258, Godot.Handle (Self),
         [Mapping.Value.Native'Address, Update_Existing_Argument'Address], System.Null_Address);
   end Add_Joy_Mapping;

   Remove_Joy_Mapping_Bind : Runtime.Method_Cache;

   procedure Remove_Joy_Mapping (Self : Godot.Input.Input; Guid : Godot.GString) is
   begin
      Runtime.Call (Remove_Joy_Mapping_Bind, "Input", "remove_joy_mapping", 83702148, Godot.Handle (Self),
         [Guid.Value.Native'Address], System.Null_Address);
   end Remove_Joy_Mapping;

   Is_Joy_Known_Bind : Runtime.Method_Cache;

   function Is_Joy_Known (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Known_Bind, "Input", "is_joy_known", 3067735520, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Known;

   Get_Joy_Axis_Bind : Runtime.Method_Cache;

   function Get_Joy_Axis
     (Self   : Godot.Input.Input;
      Device : Integer;
      Axis   : Godot.Global_Scope.JoyAxis) return Float is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Axis_Argument : aliased constant Interfaces.Integer_64 := Godot.Global_Scope.JoyAxis'Enum_Rep (Axis);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joy_Axis_Bind, "Input", "get_joy_axis", 4063175957, Godot.Handle (Self),
         [Device_Argument'Address, Axis_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joy_Axis;

   Get_Joy_Name_Bind : Runtime.Method_Cache;

   function Get_Joy_Name (Self : Godot.Input.Input; Device : Integer) return Godot.GString is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Joy_Name_Bind, "Input", "get_joy_name", 990163283, Godot.Handle (Self),
         [Device_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Joy_Name;

   Get_Joy_Guid_Bind : Runtime.Method_Cache;

   function Get_Joy_Guid (Self : Godot.Input.Input; Device : Integer) return Godot.GString is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Joy_Guid_Bind, "Input", "get_joy_guid", 844755477, Godot.Handle (Self),
         [Device_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Joy_Guid;

   Get_Joy_Info_Bind : Runtime.Method_Cache;

   function Get_Joy_Info (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Joy_Info_Bind, "Input", "get_joy_info", 3485342025, Godot.Handle (Self),
         [Device_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Joy_Info;

   Should_Ignore_Device_Bind : Runtime.Method_Cache;

   function Should_Ignore_Device
     (Self       : Godot.Input.Input;
      Vendor_Id  : Integer;
      Product_Id : Integer) return Boolean is
      Vendor_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Vendor_Id);
      Product_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Product_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Should_Ignore_Device_Bind, "Input", "should_ignore_device", 2522259332, Godot.Handle (Self),
         [Vendor_Id_Argument'Address, Product_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Should_Ignore_Device;

   Get_Connected_Joypads_Bind : Runtime.Method_Cache;

   function Get_Connected_Joypads (Self : Godot.Input.Input) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Connected_Joypads_Bind, "Input", "get_connected_joypads", 2915620761, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Joypads;

   Get_Joy_Vibration_Strength_Bind : Runtime.Method_Cache;

   function Get_Joy_Vibration_Strength (Self : Godot.Input.Input; Device : Integer) return Godot.Vector2 is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Joy_Vibration_Strength_Bind, "Input", "get_joy_vibration_strength", 3114997196,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Result;
   end Get_Joy_Vibration_Strength;

   Get_Joy_Vibration_Duration_Bind : Runtime.Method_Cache;

   function Get_Joy_Vibration_Duration (Self : Godot.Input.Input; Device : Integer) return Float is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joy_Vibration_Duration_Bind, "Input", "get_joy_vibration_duration", 4025615559,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joy_Vibration_Duration;

   Get_Joy_Vibration_Remaining_Duration_Bind : Runtime.Method_Cache;

   function Get_Joy_Vibration_Remaining_Duration (Self : Godot.Input.Input; Device : Integer) return Float is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joy_Vibration_Remaining_Duration_Bind, "Input", "get_joy_vibration_remaining_duration",
         4025615559, Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joy_Vibration_Remaining_Duration;

   Is_Joy_Vibrating_Bind : Runtime.Method_Cache;

   function Is_Joy_Vibrating (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Vibrating_Bind, "Input", "is_joy_vibrating", 3067735520, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Vibrating;

   Has_Joy_Vibration_Bind : Runtime.Method_Cache;

   function Has_Joy_Vibration (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Joy_Vibration_Bind, "Input", "has_joy_vibration", 1116898809, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Joy_Vibration;

   Start_Joy_Vibration_Bind : Runtime.Method_Cache;

   procedure Start_Joy_Vibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Weak_Magnitude   : Float;
      Strong_Magnitude : Float;
      Duration         : Float := 0.0) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Weak_Magnitude_Argument : aliased constant Long_Float := Long_Float (Weak_Magnitude);
      Strong_Magnitude_Argument : aliased constant Long_Float := Long_Float (Strong_Magnitude);
      Duration_Argument : aliased constant Long_Float := Long_Float (Duration);
   begin
      Runtime.Call (Start_Joy_Vibration_Bind, "Input", "start_joy_vibration", 2576575033, Godot.Handle (Self),
         [Device_Argument'Address, Weak_Magnitude_Argument'Address, Strong_Magnitude_Argument'Address,
         Duration_Argument'Address], System.Null_Address);
   end Start_Joy_Vibration;

   Stop_Joy_Vibration_Bind : Runtime.Method_Cache;

   procedure Stop_Joy_Vibration (Self : Godot.Input.Input; Device : Integer) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Stop_Joy_Vibration_Bind, "Input", "stop_joy_vibration", 1286410249, Godot.Handle (Self),
         [Device_Argument'Address], System.Null_Address);
   end Stop_Joy_Vibration;

   Vibrate_Handheld_Bind : Runtime.Method_Cache;

   procedure Vibrate_Handheld
     (Self        : Godot.Input.Input;
      Duration_Ms : Integer := 500;
      Amplitude   : Float := -1.0) is
      Duration_Ms_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Duration_Ms);
      Amplitude_Argument : aliased constant Long_Float := Long_Float (Amplitude);
   begin
      Runtime.Call (Vibrate_Handheld_Bind, "Input", "vibrate_handheld", 544894297, Godot.Handle (Self),
         [Duration_Ms_Argument'Address, Amplitude_Argument'Address], System.Null_Address);
   end Vibrate_Handheld;

   Set_Ignore_Joypad_On_Unfocused_Application_Bind : Runtime.Method_Cache;

   procedure Set_Ignore_Joypad_On_Unfocused_Application (Self : Godot.Input.Input; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Ignore_Joypad_On_Unfocused_Application_Bind, "Input",
         "set_ignore_joypad_on_unfocused_application", 2586408642, Godot.Handle (Self), [Enable_Argument'Address],
         System.Null_Address);
   end Set_Ignore_Joypad_On_Unfocused_Application;

   Is_Ignoring_Joypad_On_Unfocused_Application_Bind : Runtime.Method_Cache;

   function Is_Ignoring_Joypad_On_Unfocused_Application (Self : Godot.Input.Input) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ignoring_Joypad_On_Unfocused_Application_Bind, "Input",
         "is_ignoring_joypad_on_unfocused_application", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Is_Ignoring_Joypad_On_Unfocused_Application;

   Get_Gravity_Bind : Runtime.Method_Cache;

   function Get_Gravity (Self : Godot.Input.Input) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gravity_Bind, "Input", "get_gravity", 3360562783, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result;
   end Get_Gravity;

   Get_Accelerometer_Bind : Runtime.Method_Cache;

   function Get_Accelerometer (Self : Godot.Input.Input) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Accelerometer_Bind, "Input", "get_accelerometer", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Accelerometer;

   Get_Magnetometer_Bind : Runtime.Method_Cache;

   function Get_Magnetometer (Self : Godot.Input.Input) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Magnetometer_Bind, "Input", "get_magnetometer", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Magnetometer;

   Get_Gyroscope_Bind : Runtime.Method_Cache;

   function Get_Gyroscope (Self : Godot.Input.Input) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Gyroscope_Bind, "Input", "get_gyroscope", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Gyroscope;

   Get_Device_Orientation_Bind : Runtime.Method_Cache;

   function Get_Device_Orientation (Self : Godot.Input.Input) return Godot.Quaternion is
      Result : aliased Godot.Quaternion;
   begin
      Runtime.Call (Get_Device_Orientation_Bind, "Input", "get_device_orientation", 1222331677, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Device_Orientation;

   Get_Joy_Accelerometer_Bind : Runtime.Method_Cache;

   function Get_Joy_Accelerometer (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3 is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joy_Accelerometer_Bind, "Input", "get_joy_accelerometer", 711720468, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result;
   end Get_Joy_Accelerometer;

   Get_Joy_Gravity_Bind : Runtime.Method_Cache;

   function Get_Joy_Gravity (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3 is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joy_Gravity_Bind, "Input", "get_joy_gravity", 711720468, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result;
   end Get_Joy_Gravity;

   Get_Joy_Gyroscope_Bind : Runtime.Method_Cache;

   function Get_Joy_Gyroscope (Self : Godot.Input.Input; Device : Integer) return Godot.Vector3 is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Joy_Gyroscope_Bind, "Input", "get_joy_gyroscope", 711720468, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result;
   end Get_Joy_Gyroscope;

   Get_Joy_Motion_Sensors_Rate_Bind : Runtime.Method_Cache;

   function Get_Joy_Motion_Sensors_Rate (Self : Godot.Input.Input; Device : Integer) return Float is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joy_Motion_Sensors_Rate_Bind, "Input", "get_joy_motion_sensors_rate", 2339986948,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Joy_Motion_Sensors_Rate;

   Is_Joy_Motion_Sensors_Enabled_Bind : Runtime.Method_Cache;

   function Is_Joy_Motion_Sensors_Enabled (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Motion_Sensors_Enabled_Bind, "Input", "is_joy_motion_sensors_enabled", 1116898809,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Motion_Sensors_Enabled;

   Set_Joy_Motion_Sensors_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Joy_Motion_Sensors_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Joy_Motion_Sensors_Enabled_Bind, "Input", "set_joy_motion_sensors_enabled", 300928843,
         Godot.Handle (Self), [Device_Argument'Address, Enable_Argument'Address], System.Null_Address);
   end Set_Joy_Motion_Sensors_Enabled;

   Has_Joy_Motion_Sensors_Bind : Runtime.Method_Cache;

   function Has_Joy_Motion_Sensors (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Joy_Motion_Sensors_Bind, "Input", "has_joy_motion_sensors", 1116898809, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Joy_Motion_Sensors;

   Start_Joy_Motion_Sensors_Calibration_Bind : Runtime.Method_Cache;

   procedure Start_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Start_Joy_Motion_Sensors_Calibration_Bind, "Input", "start_joy_motion_sensors_calibration",
         1286410249, Godot.Handle (Self), [Device_Argument'Address], System.Null_Address);
   end Start_Joy_Motion_Sensors_Calibration;

   Stop_Joy_Motion_Sensors_Calibration_Bind : Runtime.Method_Cache;

   procedure Stop_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Stop_Joy_Motion_Sensors_Calibration_Bind, "Input", "stop_joy_motion_sensors_calibration",
         1286410249, Godot.Handle (Self), [Device_Argument'Address], System.Null_Address);
   end Stop_Joy_Motion_Sensors_Calibration;

   Clear_Joy_Motion_Sensors_Calibration_Bind : Runtime.Method_Cache;

   procedure Clear_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Clear_Joy_Motion_Sensors_Calibration_Bind, "Input", "clear_joy_motion_sensors_calibration",
         1286410249, Godot.Handle (Self), [Device_Argument'Address], System.Null_Address);
   end Clear_Joy_Motion_Sensors_Calibration;

   Get_Joy_Motion_Sensors_Calibration_Bind : Runtime.Method_Cache;

   function Get_Joy_Motion_Sensors_Calibration (Self : Godot.Input.Input; Device : Integer) return Godot.Dictionary is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Joy_Motion_Sensors_Calibration_Bind, "Input", "get_joy_motion_sensors_calibration",
         3485342025, Godot.Handle (Self), [Device_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Joy_Motion_Sensors_Calibration;

   Set_Joy_Motion_Sensors_Calibration_Bind : Runtime.Method_Cache;

   procedure Set_Joy_Motion_Sensors_Calibration
     (Self             : Godot.Input.Input;
      Device           : Integer;
      Calibration_Info : Godot.Dictionary) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
   begin
      Runtime.Call (Set_Joy_Motion_Sensors_Calibration_Bind, "Input", "set_joy_motion_sensors_calibration", 64545446,
         Godot.Handle (Self), [Device_Argument'Address, Calibration_Info.Value.Native'Address], System.Null_Address);
   end Set_Joy_Motion_Sensors_Calibration;

   Is_Joy_Motion_Sensors_Calibrated_Bind : Runtime.Method_Cache;

   function Is_Joy_Motion_Sensors_Calibrated (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Motion_Sensors_Calibrated_Bind, "Input", "is_joy_motion_sensors_calibrated", 1116898809,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Motion_Sensors_Calibrated;

   Is_Joy_Motion_Sensors_Calibrating_Bind : Runtime.Method_Cache;

   function Is_Joy_Motion_Sensors_Calibrating (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Motion_Sensors_Calibrating_Bind, "Input", "is_joy_motion_sensors_calibrating", 1116898809,
         Godot.Handle (Self), [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Is_Joy_Motion_Sensors_Calibrating;

   Set_Joy_Motion_Sensors_Auto_Calibration_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer;
      Enable : Boolean) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Joy_Motion_Sensors_Auto_Calibration_Enabled_Bind, "Input",
         "set_joy_motion_sensors_auto_calibration_enabled", 300928843, Godot.Handle (Self), [Device_Argument'Address,
         Enable_Argument'Address], System.Null_Address);
   end Set_Joy_Motion_Sensors_Auto_Calibration_Enabled;

   Is_Joy_Motion_Sensors_Auto_Calibration_Enabled_Bind : Runtime.Method_Cache;

   function Is_Joy_Motion_Sensors_Auto_Calibration_Enabled
     (Self   : Godot.Input.Input;
      Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Joy_Motion_Sensors_Auto_Calibration_Enabled_Bind, "Input",
         "is_joy_motion_sensors_auto_calibration_enabled", 1116898809, Godot.Handle (Self), [Device_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Is_Joy_Motion_Sensors_Auto_Calibration_Enabled;

   Get_Joy_Touchpad_Finger_Position_Bind : Runtime.Method_Cache;

   function Get_Joy_Touchpad_Finger_Position
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Godot.Vector2 is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Finger_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Finger);
      Touchpad_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Touchpad);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Joy_Touchpad_Finger_Position_Bind, "Input", "get_joy_touchpad_finger_position", 4135671252,
         Godot.Handle (Self), [Device_Argument'Address, Finger_Argument'Address, Touchpad_Argument'Address],
         Result'Address);
      return Result;
   end Get_Joy_Touchpad_Finger_Position;

   Get_Joy_Touchpad_Finger_Pressure_Bind : Runtime.Method_Cache;

   function Get_Joy_Touchpad_Finger_Pressure
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Finger   : Integer;
      Touchpad : Integer := 0) return Float is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Finger_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Finger);
      Touchpad_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Touchpad);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Joy_Touchpad_Finger_Pressure_Bind, "Input", "get_joy_touchpad_finger_pressure", 4212583121,
         Godot.Handle (Self), [Device_Argument'Address, Finger_Argument'Address, Touchpad_Argument'Address],
         Result'Address);
      return Float (Result);
   end Get_Joy_Touchpad_Finger_Pressure;

   Get_Joy_Touchpad_Fingers_Bind : Runtime.Method_Cache;

   function Get_Joy_Touchpad_Fingers
     (Self     : Godot.Input.Input;
      Device   : Integer;
      Touchpad : Integer := 0) return Godot.PackedInt32Array is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Touchpad_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Touchpad);
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Joy_Touchpad_Fingers_Bind, "Input", "get_joy_touchpad_fingers", 3923454890,
         Godot.Handle (Self), [Device_Argument'Address, Touchpad_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Joy_Touchpad_Fingers;

   Get_Joy_Num_Touchpads_Bind : Runtime.Method_Cache;

   function Get_Joy_Num_Touchpads (Self : Godot.Input.Input; Device : Integer) return Integer is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joy_Num_Touchpads_Bind, "Input", "get_joy_num_touchpads", 923996154, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Joy_Num_Touchpads;

   Set_Gravity_Bind : Runtime.Method_Cache;

   procedure Set_Gravity (Self : Godot.Input.Input; Value : Godot.Vector3) is
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call (Set_Gravity_Bind, "Input", "set_gravity", 3460891852, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Gravity;

   Set_Accelerometer_Bind : Runtime.Method_Cache;

   procedure Set_Accelerometer (Self : Godot.Input.Input; Value : Godot.Vector3) is
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call (Set_Accelerometer_Bind, "Input", "set_accelerometer", 3460891852, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Accelerometer;

   Set_Magnetometer_Bind : Runtime.Method_Cache;

   procedure Set_Magnetometer (Self : Godot.Input.Input; Value : Godot.Vector3) is
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call (Set_Magnetometer_Bind, "Input", "set_magnetometer", 3460891852, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Magnetometer;

   Set_Gyroscope_Bind : Runtime.Method_Cache;

   procedure Set_Gyroscope (Self : Godot.Input.Input; Value : Godot.Vector3) is
      Value_Argument : aliased constant Godot.Vector3 := Value;
   begin
      Runtime.Call (Set_Gyroscope_Bind, "Input", "set_gyroscope", 3460891852, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Gyroscope;

   Set_Device_Orientation_Bind : Runtime.Method_Cache;

   procedure Set_Device_Orientation (Self : Godot.Input.Input; Value : Godot.Quaternion) is
      Value_Argument : aliased constant Godot.Quaternion := Value;
   begin
      Runtime.Call (Set_Device_Orientation_Bind, "Input", "set_device_orientation", 1727505552, Godot.Handle (Self),
         [Value_Argument'Address], System.Null_Address);
   end Set_Device_Orientation;

   Set_Joy_Light_Bind : Runtime.Method_Cache;

   procedure Set_Joy_Light
     (Self        : Godot.Input.Input;
      Device      : Integer;
      Color_Value : Godot.Color) is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Color_Value_Argument : aliased constant Godot.Color := Color_Value;
   begin
      Runtime.Call (Set_Joy_Light_Bind, "Input", "set_joy_light", 2878471219, Godot.Handle (Self),
         [Device_Argument'Address, Color_Value_Argument'Address], System.Null_Address);
   end Set_Joy_Light;

   Has_Joy_Light_Bind : Runtime.Method_Cache;

   function Has_Joy_Light (Self : Godot.Input.Input; Device : Integer) return Boolean is
      Device_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Device);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Joy_Light_Bind, "Input", "has_joy_light", 1116898809, Godot.Handle (Self),
         [Device_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Joy_Light;

   Get_Last_Mouse_Velocity_Bind : Runtime.Method_Cache;

   function Get_Last_Mouse_Velocity (Self : Godot.Input.Input) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Last_Mouse_Velocity_Bind, "Input", "get_last_mouse_velocity", 1497962370, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Last_Mouse_Velocity;

   Get_Last_Mouse_Screen_Velocity_Bind : Runtime.Method_Cache;

   function Get_Last_Mouse_Screen_Velocity (Self : Godot.Input.Input) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Last_Mouse_Screen_Velocity_Bind, "Input", "get_last_mouse_screen_velocity", 1497962370,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Last_Mouse_Screen_Velocity;

   Get_Mouse_Button_Mask_Bind : Runtime.Method_Cache;

   function Get_Mouse_Button_Mask (Self : Godot.Input.Input) return Godot.Global_Scope.MouseButtonMask is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mouse_Button_Mask_Bind, "Input", "get_mouse_button_mask", 2512161324, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.MouseButtonMask (Runtime.To_Unsigned_64 (Result));
   end Get_Mouse_Button_Mask;

   Set_Mouse_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mouse_Mode (Self : Godot.Input.Input; Mode : Godot.Input.MouseMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.Input.MouseMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Mouse_Mode_Bind, "Input", "set_mouse_mode", 2228490894, Godot.Handle (Self),
         [Mode_Argument'Address], System.Null_Address);
   end Set_Mouse_Mode;

   Get_Mouse_Mode_Bind : Runtime.Method_Cache;

   function Get_Mouse_Mode (Self : Godot.Input.Input) return Godot.Input.MouseMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mouse_Mode_Bind, "Input", "get_mouse_mode", 965286182, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Input.MouseMode'Enum_Val (Result);
   end Get_Mouse_Mode;

   Warp_Mouse_Bind : Runtime.Method_Cache;

   procedure Warp_Mouse (Self : Godot.Input.Input; Position : Godot.Vector2) is
      Position_Argument : aliased constant Godot.Vector2 := Position;
   begin
      Runtime.Call (Warp_Mouse_Bind, "Input", "warp_mouse", 743155724, Godot.Handle (Self),
         [Position_Argument'Address], System.Null_Address);
   end Warp_Mouse;

   Action_Press_Bind : Runtime.Method_Cache;

   procedure Action_Press
     (Self     : Godot.Input.Input;
      Action   : Godot.StringName;
      Strength : Float := 1.0) is
      Strength_Argument : aliased constant Long_Float := Long_Float (Strength);
   begin
      Runtime.Call (Action_Press_Bind, "Input", "action_press", 1713091165, Godot.Handle (Self),
         [Action.Value.Native'Address, Strength_Argument'Address], System.Null_Address);
   end Action_Press;

   Action_Release_Bind : Runtime.Method_Cache;

   procedure Action_Release (Self : Godot.Input.Input; Action : Godot.StringName) is
   begin
      Runtime.Call (Action_Release_Bind, "Input", "action_release", 3304788590, Godot.Handle (Self),
         [Action.Value.Native'Address], System.Null_Address);
   end Action_Release;

   Set_Default_Cursor_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Default_Cursor_Shape
     (Self  : Godot.Input.Input;
      Shape : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW) is
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.Input.CursorShape'Enum_Rep (Shape);
   begin
      Runtime.Call (Set_Default_Cursor_Shape_Bind, "Input", "set_default_cursor_shape", 2124816902,
         Godot.Handle (Self), [Shape_Argument'Address], System.Null_Address);
   end Set_Default_Cursor_Shape;

   Get_Current_Cursor_Shape_Bind : Runtime.Method_Cache;

   function Get_Current_Cursor_Shape (Self : Godot.Input.Input) return Godot.Input.CursorShape is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Cursor_Shape_Bind, "Input", "get_current_cursor_shape", 3455658929,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Input.CursorShape'Enum_Val (Result);
   end Get_Current_Cursor_Shape;

   Set_Custom_Mouse_Cursor_Bind : Runtime.Method_Cache;

   procedure Set_Custom_Mouse_Cursor
     (Self    : Godot.Input.Input;
      Image   : Godot.Resource.Resource'Class;
      Shape   : Godot.Input.CursorShape := Godot.Input.CURSOR_ARROW;
      Hotspot : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) is
      Image_Argument : aliased constant System.Address := Godot.Handle (Image);
      Shape_Argument : aliased constant Interfaces.Integer_64 := Godot.Input.CursorShape'Enum_Rep (Shape);
      Hotspot_Argument : aliased constant Godot.Vector2 := Hotspot;
   begin
      Runtime.Call (Set_Custom_Mouse_Cursor_Bind, "Input", "set_custom_mouse_cursor", 703945977, Godot.Handle (Self),
         [Image_Argument'Address, Shape_Argument'Address, Hotspot_Argument'Address], System.Null_Address);
   end Set_Custom_Mouse_Cursor;

   Parse_Input_Event_Bind : Runtime.Method_Cache;

   procedure Parse_Input_Event (Self : Godot.Input.Input; Event : Godot.InputEvent.InputEvent'Class) is
      Event_Argument : aliased constant System.Address := Godot.Handle (Event);
   begin
      Runtime.Call (Parse_Input_Event_Bind, "Input", "parse_input_event", 3754044979, Godot.Handle (Self),
         [Event_Argument'Address], System.Null_Address);
   end Parse_Input_Event;

   Set_Use_Accumulated_Input_Bind : Runtime.Method_Cache;

   procedure Set_Use_Accumulated_Input (Self : Godot.Input.Input; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Use_Accumulated_Input_Bind, "Input", "set_use_accumulated_input", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Use_Accumulated_Input;

   Is_Using_Accumulated_Input_Bind : Runtime.Method_Cache;

   function Is_Using_Accumulated_Input (Self : Godot.Input.Input) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Using_Accumulated_Input_Bind, "Input", "is_using_accumulated_input", 2240911060,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Using_Accumulated_Input;

   Flush_Buffered_Events_Bind : Runtime.Method_Cache;

   procedure Flush_Buffered_Events (Self : Godot.Input.Input) is
   begin
      Runtime.Call (Flush_Buffered_Events_Bind, "Input", "flush_buffered_events", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flush_Buffered_Events;

   Set_Emulate_Mouse_From_Touch_Bind : Runtime.Method_Cache;

   procedure Set_Emulate_Mouse_From_Touch (Self : Godot.Input.Input; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Emulate_Mouse_From_Touch_Bind, "Input", "set_emulate_mouse_from_touch", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Emulate_Mouse_From_Touch;

   Is_Emulating_Mouse_From_Touch_Bind : Runtime.Method_Cache;

   function Is_Emulating_Mouse_From_Touch (Self : Godot.Input.Input) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emulating_Mouse_From_Touch_Bind, "Input", "is_emulating_mouse_from_touch", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emulating_Mouse_From_Touch;

   Set_Emulate_Touch_From_Mouse_Bind : Runtime.Method_Cache;

   procedure Set_Emulate_Touch_From_Mouse (Self : Godot.Input.Input; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Emulate_Touch_From_Mouse_Bind, "Input", "set_emulate_touch_from_mouse", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Emulate_Touch_From_Mouse;

   Is_Emulating_Touch_From_Mouse_Bind : Runtime.Method_Cache;

   function Is_Emulating_Touch_From_Mouse (Self : Godot.Input.Input) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Emulating_Touch_From_Mouse_Bind, "Input", "is_emulating_touch_from_mouse", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Emulating_Touch_From_Mouse;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "Input", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("Input", Godot.Input.Input'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.Input;
