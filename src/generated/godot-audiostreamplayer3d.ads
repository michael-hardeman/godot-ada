--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Properties;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer3D is

   --  Plays positional sound in 3D space.
   --
   --  Plays audio with positional sound effects, based on the relative position of the audio listener.
   --  Positional effects include distance attenuation, directionality, and the Doppler effect. For greater
   --  realism, a low-pass filter is applied to distant sounds. This can be disabled by setting
   --  attenuation_filter_cutoff_hz to 20500.
   --  By default, audio is heard from the camera position. This can be changed by adding an AudioListener3D node
   --  to the scene and enabling it by calling AudioListener3D.Make_Current on it.
   --  See also AudioStreamPlayer to play a sound non-positionally.
   --  Note: Hiding an AudioStreamPlayer3D node does not disable its audio output. To temporarily disable an
   --  AudioStreamPlayer3D's audio output, set volume_db to a very low value like -100 (which isn't audible to
   --  human hearing).
   type AudioStreamPlayer3D is new Godot.Node3D.Node3D with null record;

   type AttenuationModel is
      --  Attenuation of loudness according to linear distance.
     (ATTENUATION_INVERSE_DISTANCE,
      --  Attenuation of loudness according to squared distance.
      ATTENUATION_INVERSE_SQUARE_DISTANCE,
      --  Attenuation of loudness according to logarithmic distance.
      ATTENUATION_LOGARITHMIC,
      --  No attenuation of loudness according to distance. The sound will still be heard positionally, unlike
      --  an AudioStreamPlayer. ATTENUATION_DISABLED can be combined with a max_distance value greater than
      --  0.0 to achieve linear attenuation clamped to a sphere of a defined size.
      ATTENUATION_DISABLED);
   for AttenuationModel use
     (ATTENUATION_INVERSE_DISTANCE => 0,
      ATTENUATION_INVERSE_SQUARE_DISTANCE => 1,
      ATTENUATION_LOGARITHMIC => 2,
      ATTENUATION_DISABLED => 3);
   for AttenuationModel'Size use 64;

   type DopplerTracking is
      --  Disables doppler tracking.
     (DOPPLER_TRACKING_DISABLED,
      --  Executes doppler tracking during process frames (see Node.NOTIFICATION_INTERNAL_PROCESS).
      DOPPLER_TRACKING_IDLE_STEP,
      --  Executes doppler tracking during physics frames (see Node.NOTIFICATION_INTERNAL_PHYSICS_PROCESS).
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new AudioStreamPlayer3D, like AudioStreamPlayer3D.new () in GDScript.
   function Create return AudioStreamPlayer3D'Class;

   --  The AudioStream resource to be played.
   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  The AudioStream resource to be played.
   function Get_Stream
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStream.AudioStream'Class;

   --  The base sound level before attenuation, in decibels.
   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Db : Float);

   --  The base sound level before attenuation, in decibels.
   function Get_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  The base sound level before attenuation, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Linear : Float);

   --  The base sound level before attenuation, as a linear value.
   --  Note: This member modifies volume_db for convenience. The returned value is equivalent to the result of
   --  @GlobalScope.Db_To_Linear on volume_db. Setting this member is equivalent to setting volume_db to the
   --  result of @GlobalScope.Linear_To_Db on a value.
   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  The factor for the attenuation effect. Higher values make the sound audible over a larger distance.
   procedure Set_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Unit_Size : Float);

   --  The factor for the attenuation effect. Higher values make the sound audible over a larger distance.
   function Get_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Sets the absolute maximum of the sound level, in decibels.
   procedure Set_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Db : Float);

   --  Sets the absolute maximum of the sound level, in decibels.
   function Get_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pitch_Scale : Float);

   --  The pitch and the tempo of the audio, as a multiplier of the audio sample's sample rate.
   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Queues the audio to play on the next physics frame, from the given position From_Position, in seconds.
   procedure Play (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; From_Position : Float := 0.0);

   --  Sets the position from which audio will be played, in seconds.
   procedure Seek (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; To_Position : Float);

   --  Stops the audio.
   procedure Stop (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D);

   --  If true, audio is playing or is queued to be played (see Play).
   function Is_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   --  Returns the position in the AudioStream.
   function Get_Playback_Position (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  The bus on which this audio is playing.
   --  Note: When setting this property, keep in mind that no validation is performed to see if the given name
   --  matches an existing bus. This is because audio bus layouts might be loaded after this property is set. If
   --  this given name can't be resolved at runtime, it will fall back to "Master".
   procedure Set_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Bus : Godot.StringName);

   --  The bus on which this audio is playing.
   --  Note: When setting this property, keep in mind that no validation is performed to see if the given name
   --  matches an existing bus. This is because audio bus layouts might be loaded after this property is set. If
   --  this given name can't be resolved at runtime, it will fall back to "Master".
   function Get_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.StringName;

   --  If true, audio plays when the AudioStreamPlayer3D node is added to scene tree.
   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   --  If true, audio plays when the AudioStreamPlayer3D node is added to scene tree.
   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   --  If true, audio is playing or is queued to be played (see Play).
   procedure Set_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   --  The distance past which the sound can no longer be heard at all. Only has an effect if set to a value
   --  greater than 0.0. max_distance works in tandem with unit_size. However, unlike unit_size whose behavior
   --  depends on the attenuation_model, max_distance always works in a linear fashion. This can be used to
   --  prevent the AudioStreamPlayer3D from requiring audio mixing when the listener is far away, which saves CPU
   --  resources.
   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Meters : Float);

   --  The distance past which the sound can no longer be heard at all. Only has an effect if set to a value
   --  greater than 0.0. max_distance works in tandem with unit_size. However, unlike unit_size whose behavior
   --  depends on the attenuation_model, max_distance always works in a linear fashion. This can be used to
   --  prevent the AudioStreamPlayer3D from requiring audio mixing when the listener is far away, which saves CPU
   --  resources.
   function Get_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Determines which Area3D layers affect the sound for reverb and audio bus effects. Areas can be used to
   --  redirect AudioStreams so that they play in a certain audio bus. An example of how you might use this is
   --  making a "water" area so that sounds played in the water are redirected through an audio bus to make them
   --  sound like they are being played underwater.
   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Mask : Interfaces.Unsigned_32);

   --  Determines which Area3D layers affect the sound for reverb and audio bus effects. Areas can be used to
   --  redirect AudioStreams so that they play in a certain audio bus. An example of how you might use this is
   --  making a "water" area so that sounds played in the water are redirected through an audio bus to make them
   --  sound like they are being played underwater.
   function Get_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Interfaces.Unsigned_32;

   --  The angle in which the audio reaches a listener unattenuated.
   procedure Set_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   --  The angle in which the audio reaches a listener unattenuated.
   function Get_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  If true, the audio should be attenuated according to the direction of the sound.
   procedure Set_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enabled : Boolean);

   --  If true, the audio should be attenuated according to the direction of the sound.
   function Is_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   --  Attenuation factor used if listener is outside of emission_angle_degrees and emission_angle_enabled is
   --  set, in decibels.
   procedure Set_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Db   : Float);

   --  Attenuation factor used if listener is outside of emission_angle_degrees and emission_angle_enabled is
   --  set, in decibels.
   function Get_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  The cutoff frequency of the attenuation low-pass filter, in Hz. A sound above this frequency is attenuated
   --  more than a sound below this frequency. To disable this effect, set this to 20500 as this frequency is
   --  above the human hearing limit.
   procedure Set_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   --  The cutoff frequency of the attenuation low-pass filter, in Hz. A sound above this frequency is attenuated
   --  more than a sound below this frequency. To disable this effect, set this to 20500 as this frequency is
   --  above the human hearing limit.
   function Get_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Amount how much the filter affects the loudness, in decibels.
   procedure Set_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Db : Float);

   --  Amount how much the filter affects the loudness, in decibels.
   function Get_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Decides if audio should get quieter with distance linearly, quadratically, logarithmically, or not be
   --  affected by distance, effectively disabling attenuation.
   procedure Set_Attenuation_Model
     (Self  : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Model : Godot.AudioStreamPlayer3D.AttenuationModel);

   --  Decides if audio should get quieter with distance linearly, quadratically, logarithmically, or not be
   --  affected by distance, effectively disabling attenuation.
   function Get_Attenuation_Model
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.AttenuationModel;

   --  Decides in which step the Doppler effect should be calculated.
   --  Note: If doppler_tracking is not DOPPLER_TRACKING_DISABLED but the current Camera3D/AudioListener3D has
   --  doppler tracking disabled, the Doppler effect will be heard but will not take the movement of the current
   --  listener into account. If accurate Doppler effect is desired, doppler tracking should be enabled on both
   --  the AudioStreamPlayer3D and the current Camera3D/AudioListener3D.
   procedure Set_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Mode : Godot.AudioStreamPlayer3D.DopplerTracking);

   --  Decides in which step the Doppler effect should be calculated.
   --  Note: If doppler_tracking is not DOPPLER_TRACKING_DISABLED but the current Camera3D/AudioListener3D has
   --  doppler tracking disabled, the Doppler effect will be heard but will not take the movement of the current
   --  listener into account. If accurate Doppler effect is desired, doppler tracking should be enabled on both
   --  the AudioStreamPlayer3D and the current Camera3D/AudioListener3D.
   function Get_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.DopplerTracking;

   --  If true, the playback is paused. You can resume it by setting stream_paused to false.
   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pause : Boolean);

   --  If true, the playback is paused. You can resume it by setting stream_paused to false.
   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   --  The maximum number of sounds this node can play at the same time. Playing additional sounds after this
   --  value is reached will cut off the oldest sounds.
   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Polyphony : Integer);

   --  The maximum number of sounds this node can play at the same time. Playing additional sounds after this
   --  value is reached will cut off the oldest sounds.
   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Integer;

   --  Scales the panning strength for this node by multiplying the base
   --  ProjectSettings.audio/general/3d_panning_strength by this factor. If the product is 0.0 then stereo
   --  panning is disabled and the volume is the same for all channels. If the product is 1.0 then one of the
   --  channels will be muted when the sound is located exactly to the left (or right) of the listener.
   --  Two speaker stereo arrangements implement the WebAudio standard for StereoPannerNode Panning
   --  (https://webaudio.github.io/web-audio-api/#stereopanner-algorithm) where the volume is cosine of half the
   --  azimuth angle to the ear.
   --  For other speaker arrangements such as the 5.1 and 7.1 the SPCAP (Speaker-Placement Correction Amplitude)
   --  algorithm is implemented.
   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Panning_Strength : Float);

   --  Scales the panning strength for this node by multiplying the base
   --  ProjectSettings.audio/general/3d_panning_strength by this factor. If the product is 0.0 then stereo
   --  panning is disabled and the volume is the same for all channels. If the product is 1.0 then one of the
   --  channels will be muted when the sound is located exactly to the left (or right) of the listener.
   --  Two speaker stereo arrangements implement the WebAudio standard for StereoPannerNode Panning
   --  (https://webaudio.github.io/web-audio-api/#stereopanner-algorithm) where the volume is cosine of half the
   --  azimuth angle to the ear.
   --  For other speaker arrangements such as the 5.1 and 7.1 the SPCAP (Speaker-Placement Correction Amplitude)
   --  algorithm is implemented.
   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   --  Returns whether the AudioStreamPlayer can return the AudioStreamPlayback object or not.
   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   --  Returns the AudioStreamPlayback object associated with this AudioStreamPlayer3D.
   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Playback_Type : Godot.AudioServer.PlaybackType);

   --  The playback type of the stream player. If set other than to the default value, it will force that
   --  playback type.
   function Get_Playback_Type
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioServer.PlaybackType;

   --  Make Extended, an Ada type derived from AudioStreamPlayer3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayer3D.AudioStreamPlayer3D with private;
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
        (Extended, Name, "AudioStreamPlayer3D", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamPlayer3D;
