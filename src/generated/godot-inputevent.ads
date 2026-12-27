--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;

package Godot.InputEvent is

   --  Abstract base class for input events.
   --
   --  Abstract base class of all types of input events. See Node.Input.
   type InputEvent is new Godot.Resource.Resource with null record;

   --  Device ID used for emulated mouse input from a touchscreen, or for emulated touch input from a mouse. This
   --  can be used to distinguish emulated mouse input from physical mouse input, or emulated touch input from
   --  physical touch input.
   DEVICE_ID_EMULATION : constant := -1;
   --  Device ID used for input from a keyboard. This can be used to distinguish keyboard input events from
   --  joypad input events.
   DEVICE_ID_KEYBOARD : constant := 16;
   --  Device ID used for input from a mouse. This can be used to distinguish mouse input events from joypad
   --  input events.
   DEVICE_ID_MOUSE : constant := 32;

   --  The event's device ID.
   --  Note: device can be negative for special use cases that don't refer to devices physically present on the
   --  system. See DEVICE_ID_EMULATION.
   procedure Set_Device (Self : Godot.InputEvent.InputEvent; Device : Integer);

   --  The event's device ID.
   --  Note: device can be negative for special use cases that don't refer to devices physically present on the
   --  system. See DEVICE_ID_EMULATION.
   function Get_Device (Self : Godot.InputEvent.InputEvent) return Integer;

   --  Returns true if this input event matches a pre-defined action of any type.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Is_Action
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true if the given action matches this event and is being pressed (and is not an echo event for
   --  InputEventKey events, unless Allow_Echo is true). Not relevant for events of type InputEventMouseMotion or
   --  InputEventScreenDrag.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   --  Note: Due to keyboard ghosting, Is_Action_Pressed may return false even if one of the action's keys is
   --  pressed. See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the
   --  documentation for more information.
   function Is_Action_Pressed
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Allow_Echo  : Boolean := False;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns true if the given action matches this event and is released (i.e. not pressed). Not relevant for
   --  events of type InputEventMouseMotion or InputEventScreenDrag.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Is_Action_Released
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Boolean;

   --  Returns a value between 0.0 and 1.0 depending on the given action's state. Useful for getting the value of
   --  events of type InputEventJoypadMotion.
   --  If Exact_Match is false, it ignores additional input modifiers for InputEventKey and InputEventMouseButton
   --  events, and the direction for InputEventJoypadMotion events.
   function Get_Action_Strength
     (Self        : Godot.InputEvent.InputEvent;
      Action      : Godot.StringName;
      Exact_Match : Boolean := False) return Float;

   --  Returns true if this input event has been canceled.
   function Is_Canceled (Self : Godot.InputEvent.InputEvent) return Boolean;

   --  Returns true if this input event is pressed. Not relevant for events of type InputEventMouseMotion or
   --  InputEventScreenDrag.
   --  Note: Due to keyboard ghosting, Is_Pressed may return false even if one of the action's keys is pressed.
   --  See Input examples ($DOCS_URL/tutorials/inputs/input_examples.html#keyboard-events) in the documentation
   --  for more information.
   function Is_Pressed (Self : Godot.InputEvent.InputEvent) return Boolean;

   --  Returns true if this input event is released. Not relevant for events of type InputEventMouseMotion or
   --  InputEventScreenDrag.
   function Is_Released (Self : Godot.InputEvent.InputEvent) return Boolean;

   --  Returns true if this input event is an echo event (only for events of type InputEventKey). An echo event
   --  is a repeated key event sent when the user is holding down the key. Any other event type returns false.
   --  Note: The rate at which echo events are sent is typically around 20 events per second (after holding down
   --  the key for roughly half a second). However, the key repeat delay/speed can be changed by the user or
   --  disabled entirely in the operating system settings. To ensure your project works correctly on all
   --  configurations, do not assume the user has a specific key repeat configuration in your project's behavior.
   function Is_Echo (Self : Godot.InputEvent.InputEvent) return Boolean;

   --  Returns a String representation of the event.
   function As_Text (Self : Godot.InputEvent.InputEvent) return Godot.GString;

   --  Returns true if the specified Event matches this event. Only valid for action events, which include key
   --  (InputEventKey), button (InputEventMouseButton or InputEventJoypadButton), axis InputEventJoypadMotion,
   --  and action (InputEventAction) events.
   --  If Exact_Match is false, the check ignores additional input modifiers for InputEventKey and
   --  InputEventMouseButton events, and the direction for InputEventJoypadMotion events.
   --  Note: This method only considers the event configuration (such as the keyboard key or the joypad axis),
   --  not state information like Is_Pressed, Is_Released, Is_Echo, or Is_Canceled.
   function Is_Match
     (Self        : Godot.InputEvent.InputEvent;
      Event       : Godot.InputEvent.InputEvent'Class;
      Exact_Match : Boolean := True) return Boolean;

   --  Returns true if this input event's type is one that can be assigned to an input action: InputEventKey,
   --  InputEventMouseButton, InputEventJoypadButton, InputEventJoypadMotion, InputEventAction. Returns false for
   --  all other input event types.
   function Is_Action_Type (Self : Godot.InputEvent.InputEvent) return Boolean;

   --  Returns true if the given input event and this input event can be added together (only for events of type
   --  InputEventMouseMotion).
   --  The given input event's position, global position and speed will be copied. The resulting relative is a
   --  sum of both events. Both events' modifiers have to be identical.
   function Accumulate
     (Self       : Godot.InputEvent.InputEvent;
      With_Event : Godot.InputEvent.InputEvent'Class) return Boolean;

   --  Returns a copy of the given input event which has been offset by Local_Ofs and transformed by Xform.
   --  Relevant for events of type InputEventMouseButton, InputEventMouseMotion, InputEventScreenTouch,
   --  InputEventScreenDrag, InputEventMagnifyGesture and InputEventPanGesture.
   function Xformed_By
     (Self      : Godot.InputEvent.InputEvent;
      Xform     : Godot.Transform2D;
      Local_Ofs : Godot.Vector2 := Godot.Vector2'(0.0, 0.0)) return Godot.InputEvent.InputEvent'Class;

   --  Make Extended, an Ada type derived from InputEvent, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEvent.InputEvent with private;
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
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "InputEvent", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.InputEvent;
