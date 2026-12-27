--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.InputEvent;
with Godot.Properties;
with Godot.Signals;

package Godot.InputEventMIDI is

   --  Represents a MIDI message from a MIDI device, such as a musical keyboard.
   --
   --  InputEventMIDI stores information about messages from MIDI (https://en.wikipedia.org/wiki/MIDI) (Musical
   --  Instrument Digital Interface) devices. These may include musical keyboards, synthesizers, and drum
   --  machines.
   --  MIDI messages can be received over a 5-pin MIDI connector or over USB. If your device supports both be
   --  sure to check the settings in the device to see which output it is using.
   --  By default, Godot does not detect MIDI devices. You need to call OS.Open_Midi_Inputs, first. You can check
   --  which devices are detected with OS.Get_Connected_Midi_Inputs, and close the connection with
   --  OS.Close_Midi_Inputs.
   --
   --    func _ready():
   --        OS.open_midi_inputs()
   --        print(OS.get_connected_midi_inputs())
   --
   --    func _input(input_event):
   --        if input_event is InputEventMIDI:
   --            _print_midi_info(input_event)
   --
   --    func _print_midi_info(midi_event):
   --        print(midi_event)
   --        print("Channel ", midi_event.channel)
   --        print("Message ", midi_event.message)
   --        print("Pitch ", midi_event.pitch)
   --        print("Velocity ", midi_event.velocity)
   --        print("Instrument ", midi_event.instrument)
   --        print("Pressure ", midi_event.pressure)
   --        print("Controller number: ", midi_event.controller_number)
   --        print("Controller value: ", midi_event.controller_value)
   --
   --  Note: Godot does not support MIDI output, so there is no way to emit MIDI messages from Godot. Only MIDI
   --  input is supported.
   --  Note: On the Web platform, using MIDI input requires a browser permission to be granted first. This
   --  permission request is performed when calling OS.Open_Midi_Inputs. MIDI input will not work until the user
   --  accepts the permission request.
   type InputEventMIDI is new Godot.InputEvent.InputEvent with null record;

   --  A new InputEventMIDI, like InputEventMIDI.new () in GDScript.
   function Create return InputEventMIDI'Class;

   --  The MIDI channel of this message, ranging from 0 to 15. MIDI channel 9 is reserved for percussion
   --  instruments.
   procedure Set_Channel (Self : Godot.InputEventMIDI.InputEventMIDI; Channel : Integer);

   --  The MIDI channel of this message, ranging from 0 to 15. MIDI channel 9 is reserved for percussion
   --  instruments.
   function Get_Channel (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  Represents the type of MIDI message (see the MIDIMessage enum).
   --  For more information, see the MIDI message status byte list chart
   --  (https://www.midi.org/specifications-old/item/table-2-expanded-messages-list-status-bytes).
   procedure Set_Message (Self : Godot.InputEventMIDI.InputEventMIDI; Message : Godot.Global_Scope.MIDIMessage);

   --  Represents the type of MIDI message (see the MIDIMessage enum).
   --  For more information, see the MIDI message status byte list chart
   --  (https://www.midi.org/specifications-old/item/table-2-expanded-messages-list-status-bytes).
   function Get_Message (Self : Godot.InputEventMIDI.InputEventMIDI) return Godot.Global_Scope.MIDIMessage;

   --  The pitch index number of this MIDI message. This value ranges from 0 to 127.
   --  On a piano, the middle C is 60, followed by a C-sharp (61), then a D (62), and so on. Each octave is split
   --  in offsets of 12. See the "MIDI note number" column of the piano key frequency chart
   --  (https://en.wikipedia.org/wiki/Piano_key_frequencies) a full list.
   procedure Set_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI; Pitch : Integer);

   --  The pitch index number of this MIDI message. This value ranges from 0 to 127.
   --  On a piano, the middle C is 60, followed by a C-sharp (61), then a D (62), and so on. Each octave is split
   --  in offsets of 12. See the "MIDI note number" column of the piano key frequency chart
   --  (https://en.wikipedia.org/wiki/Piano_key_frequencies) a full list.
   function Get_Pitch (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  The velocity of the MIDI message. This value ranges from 0 to 127. For a musical keyboard, this
   --  corresponds to how quickly the key was pressed, and is rarely above 110 in practice.
   --  Note: Some MIDI devices may send a MIDI_MESSAGE_NOTE_ON message with 0 velocity and expect it to be
   --  treated the same as a MIDI_MESSAGE_NOTE_OFF message. If necessary, this can be handled with a few lines of
   --  code:
   --
   --    func _input(event):
   --        if event is InputEventMIDI:
   --            if event.message == MIDI_MESSAGE_NOTE_ON and event.velocity > 0:
   --                print("Note pressed!")
   procedure Set_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI; Velocity : Integer);

   --  The velocity of the MIDI message. This value ranges from 0 to 127. For a musical keyboard, this
   --  corresponds to how quickly the key was pressed, and is rarely above 110 in practice.
   --  Note: Some MIDI devices may send a MIDI_MESSAGE_NOTE_ON message with 0 velocity and expect it to be
   --  treated the same as a MIDI_MESSAGE_NOTE_OFF message. If necessary, this can be handled with a few lines of
   --  code:
   --
   --    func _input(event):
   --        if event is InputEventMIDI:
   --            if event.message == MIDI_MESSAGE_NOTE_ON and event.velocity > 0:
   --                print("Note pressed!")
   function Get_Velocity (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  The instrument (also called program or preset) used on this MIDI message. This value ranges from 0 to 127.
   --  To see what each value means, refer to the General MIDI's instrument list
   --  (https://en.wikipedia.org/wiki/General_MIDI#Program_change_events). Keep in mind that the list is off by 1
   --  because it does not begin from 0. A value of 0 corresponds to the acoustic grand piano.
   procedure Set_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI; Instrument : Integer);

   --  The instrument (also called program or preset) used on this MIDI message. This value ranges from 0 to 127.
   --  To see what each value means, refer to the General MIDI's instrument list
   --  (https://en.wikipedia.org/wiki/General_MIDI#Program_change_events). Keep in mind that the list is off by 1
   --  because it does not begin from 0. A value of 0 corresponds to the acoustic grand piano.
   function Get_Instrument (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  The strength of the key being pressed. This value ranges from 0 to 127.
   --  Note: For many devices, this value is always 0. Other devices such as musical keyboards may simulate
   --  pressure by changing the velocity, instead.
   procedure Set_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI; Pressure : Integer);

   --  The strength of the key being pressed. This value ranges from 0 to 127.
   --  Note: For many devices, this value is always 0. Other devices such as musical keyboards may simulate
   --  pressure by changing the velocity, instead.
   function Get_Pressure (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  The unique number of the controller, if message is MIDI_MESSAGE_CONTROL_CHANGE, otherwise this is 0. This
   --  value can be used to identify sliders for volume, balance, and panning, as well as switches and pedals on
   --  the MIDI device. See the General MIDI specification
   --  (https://en.wikipedia.org/wiki/General_MIDI#Controller_events) for a small list.
   procedure Set_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Number : Integer);

   --  The unique number of the controller, if message is MIDI_MESSAGE_CONTROL_CHANGE, otherwise this is 0. This
   --  value can be used to identify sliders for volume, balance, and panning, as well as switches and pedals on
   --  the MIDI device. See the General MIDI specification
   --  (https://en.wikipedia.org/wiki/General_MIDI#Controller_events) for a small list.
   function Get_Controller_Number (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  The value applied to the controller. If message is MIDI_MESSAGE_CONTROL_CHANGE, this value ranges from 0
   --  to 127, otherwise it is 0. See also controller_value.
   procedure Set_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI; Controller_Value : Integer);

   --  The value applied to the controller. If message is MIDI_MESSAGE_CONTROL_CHANGE, this value ranges from 0
   --  to 127, otherwise it is 0. See also controller_value.
   function Get_Controller_Value (Self : Godot.InputEventMIDI.InputEventMIDI) return Integer;

   --  Make Extended, an Ada type derived from InputEventMIDI, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventMIDI.InputEventMIDI with private;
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
        (Extended, Name, "InputEventMIDI", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.InputEventMIDI;
