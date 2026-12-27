--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.InputEventWithModifiers;
with Godot.Properties;
with Godot.Signals;

package Godot.InputEventKey is

   --  Represents a key on a keyboard being pressed or released.
   --
   --  An input event for keys on a keyboard. Supports key presses, key releases and echo events. It can also be
   --  received in Node.Unhandled_Key_Input.
   --  Note: Events received from the keyboard usually have all properties set. Event mappings should have only
   --  one of the keycode, physical_keycode or unicode set.
   --  When events are compared, properties are checked in the following priority - keycode, physical_keycode and
   --  unicode. Events with the first matching value will be considered equal.
   type InputEventKey is new Godot.InputEventWithModifiers.InputEventWithModifiers with null record;

   --  A new InputEventKey, like InputEventKey.new () in GDScript.
   function Create return InputEventKey'Class;

   --  If true, the key's state is pressed. If false, the key's state is released.
   procedure Set_Pressed (Self : Godot.InputEventKey.InputEventKey; Pressed : Boolean);

   --  Latin label printed on the key in the current keyboard layout, which corresponds to one of the Key
   --  constants. Key codes are meant for shortcuts expressed with a standard Latin keyboard, such as Ctrl + S
   --  for a "Save" shortcut.
   --  To get a human-readable representation of the InputEventKey, use OS.get_keycode_string(event.keycode)
   --  where event is the InputEventKey.
   --
   --    +-----+ +-----+
   --    | Q   | | Q   | - "Q" - keycode
   --    |   ? | |  ? | - "?" and "?" - key_label
   --    +-----+ +-----+
   procedure Set_Keycode (Self : Godot.InputEventKey.InputEventKey; Keycode : Godot.Global_Scope.Key);

   --  Latin label printed on the key in the current keyboard layout, which corresponds to one of the Key
   --  constants. Key codes are meant for shortcuts expressed with a standard Latin keyboard, such as Ctrl + S
   --  for a "Save" shortcut.
   --  To get a human-readable representation of the InputEventKey, use OS.get_keycode_string(event.keycode)
   --  where event is the InputEventKey.
   --
   --    +-----+ +-----+
   --    | Q   | | Q   | - "Q" - keycode
   --    |   ? | |  ? | - "?" and "?" - key_label
   --    +-----+ +-----+
   function Get_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  Represents the physical location of a key on the 101/102-key US QWERTY keyboard, which corresponds to one
   --  of the Key constants. Physical key codes meant for game input, such as WASD movement, where only the
   --  location of the keys is important.
   --  To get a human-readable representation of the InputEventKey, use OS.Get_Keycode_String in combination with
   --  DisplayServer.Keyboard_Get_Keycode_From_Physical or DisplayServer.Keyboard_Get_Label_From_Physical:
   --
   --    func _input(event):
   --        if event is InputEventKey:
   --            var keycode = DisplayServer.keyboard_get_keycode_from_physical(event.physical_keycode)
   --            var label = DisplayServer.keyboard_get_label_from_physical(event.physical_keycode)
   --            print(OS.get_keycode_string(keycode))
   --            print(OS.get_keycode_string(label))
   procedure Set_Physical_Keycode
     (Self             : Godot.InputEventKey.InputEventKey;
      Physical_Keycode : Godot.Global_Scope.Key);

   --  Represents the physical location of a key on the 101/102-key US QWERTY keyboard, which corresponds to one
   --  of the Key constants. Physical key codes meant for game input, such as WASD movement, where only the
   --  location of the keys is important.
   --  To get a human-readable representation of the InputEventKey, use OS.Get_Keycode_String in combination with
   --  DisplayServer.Keyboard_Get_Keycode_From_Physical or DisplayServer.Keyboard_Get_Label_From_Physical:
   --
   --    func _input(event):
   --        if event is InputEventKey:
   --            var keycode = DisplayServer.keyboard_get_keycode_from_physical(event.physical_keycode)
   --            var label = DisplayServer.keyboard_get_label_from_physical(event.physical_keycode)
   --            print(OS.get_keycode_string(keycode))
   --            print(OS.get_keycode_string(label))
   function Get_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  Represents the localized label printed on the key in the current keyboard layout, which corresponds to one
   --  of the Key constants or any valid Unicode character. Key labels are meant for key prompts.
   --  For keyboard layouts with a single label on the key, it is equivalent to keycode.
   --  To get a human-readable representation of the InputEventKey, use OS.get_keycode_string(event.key_label)
   --  where event is the InputEventKey.
   --
   --    +-----+ +-----+
   --    | Q   | | Q   | - "Q" - keycode
   --    |   ? | |  ? | - "?" and "?" - key_label
   --    +-----+ +-----+
   procedure Set_Key_Label (Self : Godot.InputEventKey.InputEventKey; Key_Label : Godot.Global_Scope.Key);

   --  Represents the localized label printed on the key in the current keyboard layout, which corresponds to one
   --  of the Key constants or any valid Unicode character. Key labels are meant for key prompts.
   --  For keyboard layouts with a single label on the key, it is equivalent to keycode.
   --  To get a human-readable representation of the InputEventKey, use OS.get_keycode_string(event.key_label)
   --  where event is the InputEventKey.
   --
   --    +-----+ +-----+
   --    | Q   | | Q   | - "Q" - keycode
   --    |   ? | |  ? | - "?" and "?" - key_label
   --    +-----+ +-----+
   function Get_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  The key Unicode character code (when relevant), shifted by modifier keys. Unicode character codes for
   --  composite characters and complex scripts may not be available unless IME input mode is active. See
   --  Window.Set_Ime_Active for more information. Unicode character codes are meant for text input.
   --  Note: This property is set by the engine only for a pressed event. If the event is sent by an IME or a
   --  virtual keyboard, no corresponding key released event is sent.
   procedure Set_Unicode (Self : Godot.InputEventKey.InputEventKey; Unicode : Wide_Wide_Character);

   --  The key Unicode character code (when relevant), shifted by modifier keys. Unicode character codes for
   --  composite characters and complex scripts may not be available unless IME input mode is active. See
   --  Window.Set_Ime_Active for more information. Unicode character codes are meant for text input.
   --  Note: This property is set by the engine only for a pressed event. If the event is sent by an IME or a
   --  virtual keyboard, no corresponding key released event is sent.
   function Get_Unicode (Self : Godot.InputEventKey.InputEventKey) return Wide_Wide_Character;

   --  Represents the location of a key which has both left and right versions, such as Shift or Alt.
   procedure Set_Location (Self : Godot.InputEventKey.InputEventKey; Location : Godot.Global_Scope.KeyLocation);

   --  Represents the location of a key which has both left and right versions, such as Shift or Alt.
   function Get_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.KeyLocation;

   --  If true, the key was already pressed before this event. An echo event is a repeated key event sent when
   --  the user is holding down the key.
   --  Note: The rate at which echo events are sent is typically around 20 events per second (after holding down
   --  the key for roughly half a second). However, the key repeat delay/speed can be changed by the user or
   --  disabled entirely in the operating system settings. To ensure your project works correctly on all
   --  configurations, do not assume the user has a specific key repeat configuration in your project's behavior.
   procedure Set_Echo (Self : Godot.InputEventKey.InputEventKey; Echo : Boolean);

   --  Returns the Latin keycode combined with modifier keys such as Shift or Alt. See also
   --  InputEventWithModifiers.
   --  To get a human-readable representation of the InputEventKey with modifiers, use
   --  OS.get_keycode_string(event.get_keycode_with_modifiers()) where event is the InputEventKey.
   function Get_Keycode_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  Returns the physical keycode combined with modifier keys such as Shift or Alt. See also
   --  InputEventWithModifiers.
   --  To get a human-readable representation of the InputEventKey with modifiers, use
   --  OS.get_keycode_string(event.get_physical_keycode_with_modifiers()) where event is the InputEventKey.
   function Get_Physical_Keycode_With_Modifiers
     (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  Returns the localized key label combined with modifier keys such as Shift or Alt. See also
   --  InputEventWithModifiers.
   --  To get a human-readable representation of the InputEventKey with modifiers, use
   --  OS.get_keycode_string(event.get_key_label_with_modifiers()) where event is the InputEventKey.
   function Get_Key_Label_With_Modifiers (Self : Godot.InputEventKey.InputEventKey) return Godot.Global_Scope.Key;

   --  Returns a String representation of the event's keycode and modifiers.
   function As_Text_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   --  Returns a String representation of the event's physical_keycode and modifiers.
   function As_Text_Physical_Keycode (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   --  Returns a String representation of the event's key_label and modifiers.
   function As_Text_Key_Label (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   --  Returns a String representation of the event's location. This will be a blank string if the event is not
   --  specific to a location.
   function As_Text_Location (Self : Godot.InputEventKey.InputEventKey) return Godot.GString;

   --  Make Extended, an Ada type derived from InputEventKey, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.InputEventKey.InputEventKey with private;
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
        (Extended, Name, "InputEventKey", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.InputEventKey;
