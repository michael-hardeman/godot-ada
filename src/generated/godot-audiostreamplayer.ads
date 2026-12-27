--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer is

   --  A node for audio playback.
   --
   --  The AudioStreamPlayer node plays an audio stream non-positionally. It is ideal for user interfaces, menus,
   --  or background music.
   --  To use this node, stream needs to be set to a valid AudioStream resource. Playing more than one sound at
   --  the same time is also supported, see max_polyphony.
   --  If you need to play audio at a specific position, use AudioStreamPlayer2D or AudioStreamPlayer3D instead.
   type AudioStreamPlayer is new Godot.Node.Node with null record;

   type MixTarget is
      --  The audio will be played only on the first channel. This is the default.
     (MIX_TARGET_STEREO,
      --  The audio will be played on all surround channels.
      MIX_TARGET_SURROUND,
      --  The audio will be played on the second channel, which is usually the center.
      MIX_TARGET_CENTER);
   for MixTarget use
     (MIX_TARGET_STEREO => 0,
      MIX_TARGET_SURROUND => 1,
      MIX_TARGET_CENTER => 2);
   for MixTarget'Size use 64;

   --  A new AudioStreamPlayer, like AudioStreamPlayer.new () in GDScript.
   function Create return AudioStreamPlayer'Class;

   --  The AudioStream resource to be played. Setting this property stops all currently playing sounds. If left
   --  empty, the AudioStreamPlayer does not work.
   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  The AudioStream resource to be played. Setting this property stops all currently playing sounds. If left
   --  empty, the AudioStreamPlayer does not work.
   function Get_Stream (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStream.AudioStream'Class;

   --  Volume of sound, in decibels. This is an offset of the stream's volume.
   --  Note: To convert between decibel and linear energy (like most volume sliders do), use volume_linear, or
   --  @GlobalScope.Db_To_Linear and @GlobalScope.Linear_To_Db.
   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Volume_Db : Float);

   --  Volume of sound, in decibels. This is an offset of the stream's volume.
   --  Note: To convert between decibel and linear energy (like most volume sliders do), use volume_linear, or
   --  @GlobalScope.Db_To_Linear and @GlobalScope.Linear_To_Db.
   function Get_Volume_Db (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   --  Volume of sound, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Volume_Linear : Float);

   --  Volume of sound, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   --  The audio's pitch and tempo, as a multiplier of the stream's sample rate. A value of 2.0 doubles the
   --  audio's pitch, while a value of 0.5 halves the pitch.
   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Pitch_Scale : Float);

   --  The audio's pitch and tempo, as a multiplier of the stream's sample rate. A value of 2.0 doubles the
   --  audio's pitch, while a value of 0.5 halves the pitch.
   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   --  Plays a sound from the beginning, or the given From_Position in seconds.
   procedure Play (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; From_Position : Float := 0.0);

   --  Restarts all sounds to be played from the given To_Position, in seconds. Does nothing if no sounds are
   --  playing.
   procedure Seek (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; To_Position : Float);

   --  Stops all sounds from this node.
   procedure Stop (Self : Godot.AudioStreamPlayer.AudioStreamPlayer);

   --  If true, this node is playing sounds. Setting this property has the same effect as Play and Stop.
   function Is_Playing (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   --  Returns the position in the AudioStream of the latest sound, in seconds. Returns 0.0 if no sounds are
   --  playing.
   --  Note: The position is not always accurate, as the AudioServer does not mix audio every processed frame. To
   --  get more accurate results, add AudioServer.Get_Time_Since_Last_Mix to the returned position.
   --  Note: This method always returns 0.0 if the stream is an AudioStreamInteractive, since it can have
   --  multiple clips playing at once.
   function Get_Playback_Position (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   --  The target bus name. All sounds from this node will be playing on this bus.
   --  Note: At runtime, if no bus with the given name exists, all sounds will fall back on "Master". See also
   --  AudioServer.Get_Bus_Name.
   procedure Set_Bus (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Bus : Godot.StringName);

   --  The target bus name. All sounds from this node will be playing on this bus.
   --  Note: At runtime, if no bus with the given name exists, all sounds will fall back on "Master". See also
   --  AudioServer.Get_Bus_Name.
   function Get_Bus (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.StringName;

   --  If true, this node calls Play when entering the tree.
   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Enable : Boolean);

   --  If true, this node calls Play when entering the tree.
   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   --  The mix target channels. Has no effect when two speakers or less are detected (see
   --  AudioServer.SpeakerMode).
   procedure Set_Mix_Target
     (Self       : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Mix_Target : Godot.AudioStreamPlayer.MixTarget);

   --  The mix target channels. Has no effect when two speakers or less are detected (see
   --  AudioServer.SpeakerMode).
   function Get_Mix_Target
     (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStreamPlayer.MixTarget;

   --  If true, this node is playing sounds. Setting this property has the same effect as Play and Stop.
   procedure Set_Playing (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Enable : Boolean);

   --  If true, the sounds are paused. Setting stream_paused to false resumes all sounds.
   --  Note: This property is automatically changed when exiting or entering the tree, or this node is paused
   --  (see Node.process_mode).
   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Pause : Boolean);

   --  If true, the sounds are paused. Setting stream_paused to false resumes all sounds.
   --  Note: This property is automatically changed when exiting or entering the tree, or this node is paused
   --  (see Node.process_mode).
   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   --  The maximum number of sounds this node can play at the same time. Calling Play after this value is reached
   --  will cut off the oldest sounds.
   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Max_Polyphony : Integer);

   --  The maximum number of sounds this node can play at the same time. Calling Play after this value is reached
   --  will cut off the oldest sounds.
   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Integer;

   --  Returns true if any sound is active, even if stream_paused is set to true. See also playing and
   --  Get_Stream_Playback.
   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   --  Returns the latest AudioStreamPlayback of this node, usually the most recently created by Play. If no
   --  sounds are playing, this method fails and returns an empty playback.
   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Playback_Type : Godot.AudioServer.PlaybackType);

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioServer.PlaybackType;

   --  Make Extended, an Ada type derived from AudioStreamPlayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayer.AudioStreamPlayer with private;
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
        (Extended, Name, "AudioStreamPlayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamPlayer;
