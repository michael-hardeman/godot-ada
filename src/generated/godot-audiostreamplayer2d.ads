--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node2D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer2D is

   --  Plays positional sound in 2D space.
   --
   --  Plays audio that is attenuated with distance to the listener.
   --  By default, audio is heard from the screen center. This can be changed by adding an AudioListener2D node
   --  to the scene and enabling it by calling AudioListener2D.Make_Current on it.
   --  See also AudioStreamPlayer to play a sound non-positionally.
   --  Note: Hiding an AudioStreamPlayer2D node does not disable its audio output. To temporarily disable an
   --  AudioStreamPlayer2D's audio output, set volume_db to a very low value like -100 (which isn't audible to
   --  human hearing).
   type AudioStreamPlayer2D is new Godot.Node2D.Node2D with null record;

   --  A new AudioStreamPlayer2D, like AudioStreamPlayer2D.new () in GDScript.
   function Create return AudioStreamPlayer2D'Class;

   --  The AudioStream object to be played.
   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  The AudioStream object to be played.
   function Get_Stream
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.AudioStream.AudioStream'Class;

   --  Base volume before attenuation, in decibels.
   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Volume_Db : Float);

   --  Base volume before attenuation, in decibels.
   function Get_Volume_Db (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  Base volume before attenuation, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Volume_Linear : Float);

   --  Base volume before attenuation, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pitch_Scale : Float);

   --  The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  Queues the audio to play on the next physics frame, from the given position From_Position, in seconds.
   procedure Play (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; From_Position : Float := 0.0);

   --  Sets the position from which audio will be played, in seconds.
   procedure Seek (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; To_Position : Float);

   --  Stops the audio.
   procedure Stop (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D);

   --  If true, audio is playing or is queued to be played (see Play).
   function Is_Playing (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   --  Returns the position in the AudioStream.
   function Get_Playback_Position (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  Bus on which this audio is playing.
   --  Note: When setting this property, keep in mind that no validation is performed to see if the given name
   --  matches an existing bus. This is because audio bus layouts might be loaded after this property is set. If
   --  this given name can't be resolved at runtime, it will fall back to "Master".
   procedure Set_Bus (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Bus : Godot.StringName);

   --  Bus on which this audio is playing.
   --  Note: When setting this property, keep in mind that no validation is performed to see if the given name
   --  matches an existing bus. This is because audio bus layouts might be loaded after this property is set. If
   --  this given name can't be resolved at runtime, it will fall back to "Master".
   function Get_Bus (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.StringName;

   --  If true, audio plays when added to scene tree.
   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Enable : Boolean);

   --  If true, audio plays when added to scene tree.
   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   --  If true, audio is playing or is queued to be played (see Play).
   procedure Set_Playing (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Enable : Boolean);

   --  Maximum distance from which audio is still hearable.
   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pixels : Float);

   --  Maximum distance from which audio is still hearable.
   function Get_Max_Distance (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  The volume is attenuated over distance with this as an exponent.
   procedure Set_Attenuation (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Curve : Float);

   --  The volume is attenuated over distance with this as an exponent.
   function Get_Attenuation (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  Determines which Area2D layers affect the sound for reverb and audio bus effects. Areas can be used to
   --  redirect AudioStreams so that they play in a certain audio bus. An example of how you might use this is
   --  making a "water" area so that sounds played in the water are redirected through an audio bus to make them
   --  sound like they are being played underwater.
   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Mask : Interfaces.Unsigned_32);

   --  Determines which Area2D layers affect the sound for reverb and audio bus effects. Areas can be used to
   --  redirect AudioStreams so that they play in a certain audio bus. An example of how you might use this is
   --  making a "water" area so that sounds played in the water are redirected through an audio bus to make them
   --  sound like they are being played underwater.
   function Get_Area_Mask (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Interfaces.Unsigned_32;

   --  If true, the playback is paused. You can resume it by setting stream_paused to false.
   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Pause : Boolean);

   --  If true, the playback is paused. You can resume it by setting stream_paused to false.
   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   --  The maximum number of sounds this node can play at the same time. Playing additional sounds after this
   --  value is reached will cut off the oldest sounds.
   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Max_Polyphony : Integer);

   --  The maximum number of sounds this node can play at the same time. Playing additional sounds after this
   --  value is reached will cut off the oldest sounds.
   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Integer;

   --  Scales the panning strength for this node by multiplying the base
   --  ProjectSettings.audio/general/2d_panning_strength with this factor. Higher values will pan audio from left
   --  to right more dramatically than lower values.
   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D; Panning_Strength : Float);

   --  Scales the panning strength for this node by multiplying the base
   --  ProjectSettings.audio/general/2d_panning_strength with this factor. Higher values will pan audio from left
   --  to right more dramatically than lower values.
   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Float;

   --  Returns whether the AudioStreamPlayer can return the AudioStreamPlayback object or not.
   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Boolean;

   --  Returns the AudioStreamPlayback object associated with this AudioStreamPlayer2D.
   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D;
      Playback_Type : Godot.AudioServer.PlaybackType);

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer2D.AudioStreamPlayer2D) return Godot.AudioServer.PlaybackType;

   --  Make Extended, an Ada type derived from AudioStreamPlayer2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayer2D.AudioStreamPlayer2D with private;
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
      --  Called when CanvasItem has been requested to redraw (after Queue_Redraw is called, either manually
      --  or by the engine). (Godot's _draw; in full: Godot.CanvasItem.Extension)
      Draw :
        access procedure
          (Self : in out Extended) := null;
      --  Called on each idle frame, prior to rendering, and after physics ticks have been processed.
      --  Delta_Value is the time between frames in seconds. (Godot's _process; in full: Godot.Node.Extension)
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called once on each physics tick, and allows Nodes to synchronize their logic with physics ticks.
      --  Delta_Value is the logical time between physics ticks in seconds and is equal to Engine.time_scale /
      --  Engine.physics_ticks_per_second. (Godot's _physics_process; in full: Godot.Node.Extension)
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      --  Called when the node enters the SceneTree (e.g. upon instantiating, scene changing, or after calling
      --  Add_Child in a script). If the node has children, its Enter_Tree callback will be called first, and
      --  then that of the children. (Godot's _enter_tree; in full: Godot.Node.Extension)
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is about to leave the SceneTree (e.g. upon freeing, scene changing, or after
      --  calling Remove_Child in a script). If the node has children, its Exit_Tree callback will be called
      --  last, after all its children have left the tree. (Godot's _exit_tree; in full: Godot.Node.Extension)
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      --  Called when the node is "ready", i.e. when both the node and its children have entered the scene
      --  tree. If the node has children, their Ready callbacks get triggered first, and the parent node will
      --  receive the ready notification afterwards. (Godot's _ready; in full: Godot.Node.Extension)
      Ready :
        access procedure
          (Self : in out Extended) := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script. (Godot's _get_configuration_warnings; in full:
      --  Godot.Node.Extension)
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  The elements in the array returned from this method are displayed as warnings in the Scene dock if
      --  the script that overrides it is a tool script, and accessibility warnings are enabled in the editor
      --  settings. (Godot's _get_accessibility_configuration_warnings; in full: Godot.Node.Extension)
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Called when there is an input event. The input event propagates up through the node tree until a
      --  node consumes it. (Godot's _input; in full: Godot.Node.Extension)
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey, InputEventShortcut, or InputEventJoypadButton hasn't been consumed by
      --  Input or any GUI Control item. It is called before Unhandled_Key_Input and Unhandled_Input. The
      --  input event propagates up through the node tree until a node consumes it. (Godot's _shortcut_input;
      --  in full: Godot.Node.Extension)
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEvent hasn't been consumed by Input or any GUI Control item. It is called after
      --  Shortcut_Input and after Unhandled_Key_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_input; in full: Godot.Node.Extension)
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called when an InputEventKey hasn't been consumed by Input or any GUI Control item. It is called
      --  after Shortcut_Input but before Unhandled_Input. The input event propagates up through the node tree
      --  until a node consumes it. (Godot's _unhandled_key_input; in full: Godot.Node.Extension)
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      --  Called during accessibility information updates to determine the currently focused sub-element,
      --  should return a sub-element RID or the value returned by Get_Accessibility_Element. (Godot's
      --  _get_focused_accessibility_element; in full: Godot.Node.Extension)
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AudioStreamPlayer2D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamPlayer2D;
