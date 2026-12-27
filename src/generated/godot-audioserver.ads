--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioBusLayout;
limited with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;
limited with Godot.AudioStream;

package Godot.AudioServer is

   --  Server interface for low-level audio access.
   --
   --  AudioServer is a low-level server interface for audio access. It is in charge of creating sample data
   --  (playable audio) as well as its playback via a voice interface.
   type AudioServer is new Godot.Object.Object with null record;

   type SpeakerMode is
      --  Two or fewer speakers were detected.
     (SPEAKER_MODE_STEREO,
      --  A 3.1 channel surround setup was detected.
      SPEAKER_SURROUND_31,
      --  A 5.1 channel surround setup was detected.
      SPEAKER_SURROUND_51,
      --  A 7.1 channel surround setup was detected.
      SPEAKER_SURROUND_71);
   for SpeakerMode use
     (SPEAKER_MODE_STEREO => 0,
      SPEAKER_SURROUND_31 => 1,
      SPEAKER_SURROUND_51 => 2,
      SPEAKER_SURROUND_71 => 3);
   for SpeakerMode'Size use 64;

   type PlaybackType is
      --  The playback will be considered of the type declared at
      --  ProjectSettings.audio/general/default_playback_type.
     (PLAYBACK_TYPE_DEFAULT,
      --  Force the playback to be considered as a stream.
      PLAYBACK_TYPE_STREAM,
      --  Force the playback to be considered as a sample. This can provide lower latency and more stable
      --  playback (with less risk of audio crackling), at the cost of having less flexibility.
      --  Note: Only currently supported on the web platform.
      --  Note: AudioEffects are not supported when playback is considered as a sample.
      PLAYBACK_TYPE_SAMPLE,
      --  Represents the size of the PlaybackType enum.
      PLAYBACK_TYPE_MAX);
   for PlaybackType use
     (PLAYBACK_TYPE_DEFAULT => 0,
      PLAYBACK_TYPE_STREAM => 1,
      PLAYBACK_TYPE_SAMPLE => 2,
      PLAYBACK_TYPE_MAX => 3);
   for PlaybackType'Size use 64;

   --  The engine's one instance of this class.
   function Singleton return AudioServer;

   --  A new AudioServer, like AudioServer.new () in GDScript.
   function Create return AudioServer'Class;

   --  Number of available audio buses.
   procedure Set_Bus_Count (Self : Godot.AudioServer.AudioServer; Amount : Integer);

   --  Number of available audio buses.
   function Get_Bus_Count (Self : Godot.AudioServer.AudioServer) return Integer;

   --  Removes the bus at index Index.
   procedure Remove_Bus (Self : Godot.AudioServer.AudioServer; Index : Integer);

   --  Adds a bus at At_Position.
   procedure Add_Bus (Self : Godot.AudioServer.AudioServer; At_Position : Integer := -1);

   --  Moves the bus from index Index to index To_Index.
   procedure Move_Bus
     (Self     : Godot.AudioServer.AudioServer;
      Index    : Integer;
      To_Index : Integer);

   --  Sets the name of the bus at index Bus_Idx to Name.
   procedure Set_Bus_Name
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Name    : Godot.GString);

   --  Returns the name of the bus with the index Bus_Idx.
   function Get_Bus_Name (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.GString;

   --  Returns the index of the bus with the name Bus_Name. Returns -1 if no bus with the specified name exist.
   function Get_Bus_Index (Self : Godot.AudioServer.AudioServer; Bus_Name : Godot.StringName) return Integer;

   --  Returns the number of channels of the bus at index Bus_Idx.
   function Get_Bus_Channels (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer;

   --  Sets the volume in decibels of the bus at index Bus_Idx to Volume_Db.
   procedure Set_Bus_Volume_Db
     (Self      : Godot.AudioServer.AudioServer;
      Bus_Idx   : Integer;
      Volume_Db : Float);

   --  Returns the volume of the bus at index Bus_Idx in dB.
   function Get_Bus_Volume_Db (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float;

   --  Sets the volume as a linear value of the bus at index Bus_Idx to Volume_Linear.
   --  Note: Using this method is equivalent to calling Set_Bus_Volume_Db with the result of
   --  @GlobalScope.Linear_To_Db on a value.
   procedure Set_Bus_Volume_Linear
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Volume_Linear : Float);

   --  Returns the volume of the bus at index Bus_Idx as a linear value.
   --  Note: The returned value is equivalent to the result of @GlobalScope.Db_To_Linear on the result of
   --  Get_Bus_Volume_Db.
   function Get_Bus_Volume_Linear (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Float;

   --  Connects the output of the bus at Bus_Idx to the bus named Send.
   procedure Set_Bus_Send
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Send    : Godot.StringName);

   --  Returns the name of the bus that the bus at index Bus_Idx sends to.
   function Get_Bus_Send (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Godot.StringName;

   --  If true, the bus at index Bus_Idx is in solo mode.
   procedure Set_Bus_Solo
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   --  If true, the bus at index Bus_Idx is in solo mode.
   function Is_Bus_Solo (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   --  If true, the bus at index Bus_Idx is muted.
   procedure Set_Bus_Mute
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   --  If true, the bus at index Bus_Idx is muted.
   function Is_Bus_Mute (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   --  If true, the bus at index Bus_Idx is bypassing effects.
   procedure Set_Bus_Bypass_Effects
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Enable  : Boolean);

   --  If true, the bus at index Bus_Idx is bypassing effects.
   function Is_Bus_Bypassing_Effects (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Boolean;

   --  Adds an AudioEffect effect to the bus Bus_Idx at At_Position.
   procedure Add_Bus_Effect
     (Self        : Godot.AudioServer.AudioServer;
      Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1);

   --  Removes the effect at index Effect_Idx from the bus at index Bus_Idx.
   procedure Remove_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer);

   --  Returns the number of effects on the bus at Bus_Idx.
   function Get_Bus_Effect_Count (Self : Godot.AudioServer.AudioServer; Bus_Idx : Integer) return Integer;

   --  Returns the AudioEffect at position Effect_Idx in bus Bus_Idx.
   function Get_Bus_Effect
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class;

   --  Returns the AudioEffectInstance assigned to the given bus and effect indices (and optionally channel).
   function Get_Bus_Effect_Instance
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class;

   --  Swaps the position of two effects in bus Bus_Idx.
   procedure Swap_Bus_Effects
     (Self          : Godot.AudioServer.AudioServer;
      Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer);

   --  If true, the effect at index Effect_Idx on the bus at index Bus_Idx is enabled.
   procedure Set_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean);

   --  If true, the effect at index Effect_Idx on the bus at index Bus_Idx is enabled.
   function Is_Bus_Effect_Enabled
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Idx    : Integer;
      Effect_Idx : Integer) return Boolean;

   --  Returns the peak volume of the left speaker at bus index Bus_Idx and channel index Channel.
   function Get_Bus_Peak_Volume_Left_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float;

   --  Returns the peak volume of the right speaker at bus index Bus_Idx and channel index Channel.
   function Get_Bus_Peak_Volume_Right_Db
     (Self    : Godot.AudioServer.AudioServer;
      Bus_Idx : Integer;
      Channel : Integer) return Float;

   --  Scales the rate at which audio is played (i.e. setting it to 0.5 will make the audio be played at half its
   --  speed). See also Engine.time_scale to affect the general simulation speed, which is independent from
   --  AudioServer.playback_speed_scale.
   procedure Set_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer; Scale : Float);

   --  Scales the rate at which audio is played (i.e. setting it to 0.5 will make the audio be played at half its
   --  speed). See also Engine.time_scale to affect the general simulation speed, which is independent from
   --  AudioServer.playback_speed_scale.
   function Get_Playback_Speed_Scale (Self : Godot.AudioServer.AudioServer) return Float;

   --  Locks the audio driver's main loop.
   --  Note: Remember to unlock it afterwards.
   procedure Lock (Self : Godot.AudioServer.AudioServer);

   --  Unlocks the audio driver's main loop. (After locking it, you should always unlock it.)
   procedure Unlock (Self : Godot.AudioServer.AudioServer);

   --  Returns the speaker configuration.
   function Get_Speaker_Mode (Self : Godot.AudioServer.AudioServer) return Godot.AudioServer.SpeakerMode;

   --  Returns the sample rate at the output of the AudioServer.
   function Get_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float;

   --  Returns the sample rate at the input of the AudioServer.
   function Get_Input_Mix_Rate (Self : Godot.AudioServer.AudioServer) return Float;

   --  Returns the name of the current audio driver. The default usually depends on the operating system, but may
   --  be overridden via the --audio-driver command line argument
   --  ($DOCS_URL/tutorials/editor/command_line_tutorial.html). --headless also automatically sets the audio
   --  driver to Dummy. See also ProjectSettings.audio/driver/driver.
   function Get_Driver_Name (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   --  Returns the names of all audio output devices detected on the system.
   function Get_Output_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray;

   --  Name of the current device for audio output (see Get_Output_Device_List). On systems with multiple audio
   --  outputs (such as analog, USB and HDMI audio), this can be used to select the audio output device. The
   --  value "Default" will play audio on the system-wide default audio output. If an invalid device name is set,
   --  the value will be reverted back to "Default".
   function Get_Output_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   --  Name of the current device for audio output (see Get_Output_Device_List). On systems with multiple audio
   --  outputs (such as analog, USB and HDMI audio), this can be used to select the audio output device. The
   --  value "Default" will play audio on the system-wide default audio output. If an invalid device name is set,
   --  the value will be reverted back to "Default".
   procedure Set_Output_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString);

   --  Returns the relative time until the next mix occurs, in seconds.
   function Get_Time_To_Next_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float;

   --  Returns the relative time since the last mix occurred, in seconds.
   function Get_Time_Since_Last_Mix (Self : Godot.AudioServer.AudioServer) return Long_Float;

   --  Returns the audio driver's effective output latency. This is based on
   --  ProjectSettings.audio/driver/output_latency, but the exact returned value will differ depending on the
   --  operating system and audio driver.
   --  Note: This can be expensive; it is not recommended to call Get_Output_Latency every frame.
   function Get_Output_Latency (Self : Godot.AudioServer.AudioServer) return Long_Float;

   --  Returns the names of all audio input devices detected on the system.
   --  Note: ProjectSettings.audio/driver/enable_input must be true for audio input to work. See also that
   --  setting's description for caveats related to permissions and operating system privacy settings.
   function Get_Input_Device_List (Self : Godot.AudioServer.AudioServer) return Godot.PackedStringArray;

   --  Name of the current device for audio input (see Get_Input_Device_List). On systems with multiple audio
   --  inputs (such as analog, USB and HDMI audio), this can be used to select the audio input device. The value
   --  "Default" will record audio on the system-wide default audio input. If an invalid device name is set, the
   --  value will be reverted back to "Default".
   --  Note: ProjectSettings.audio/driver/enable_input must be true for audio input to work. See also that
   --  setting's description for caveats related to permissions and operating system privacy settings.
   function Get_Input_Device (Self : Godot.AudioServer.AudioServer) return Godot.GString;

   --  Name of the current device for audio input (see Get_Input_Device_List). On systems with multiple audio
   --  inputs (such as analog, USB and HDMI audio), this can be used to select the audio input device. The value
   --  "Default" will record audio on the system-wide default audio input. If an invalid device name is set, the
   --  value will be reverted back to "Default".
   --  Note: ProjectSettings.audio/driver/enable_input must be true for audio input to work. See also that
   --  setting's description for caveats related to permissions and operating system privacy settings.
   procedure Set_Input_Device (Self : Godot.AudioServer.AudioServer; Name : Godot.GString);

   --  If Active is true, starts the microphone input stream specified by input_device or returns an error if it
   --  failed.
   --  If Active is false, stops the input stream if it is running.
   function Set_Input_Device_Active
     (Self   : Godot.AudioServer.AudioServer;
      Active : Boolean) return Godot.Global_Scope.Error;

   --  Set_Input_Device_Active, raising Godot_Error unless the result is OK.
   procedure Set_Input_Device_Active (Self : Godot.AudioServer.AudioServer; Active : Boolean);

   --  Returns the number of frames available to read using Get_Input_Frames.
   function Get_Input_Frames_Available (Self : Godot.AudioServer.AudioServer) return Integer;

   --  Returns the absolute size of the microphone input buffer. This is set to a multiple of the audio latency
   --  and can be used to estimate the minimum rate at which the frames need to be fetched.
   function Get_Input_Buffer_Length_Frames (Self : Godot.AudioServer.AudioServer) return Integer;

   --  Returns a PackedVector2Array containing exactly Frames audio samples from the internal microphone buffer
   --  if available, otherwise returns an empty PackedVector2Array.
   --  The buffer is filled at the rate of Get_Input_Mix_Rate frames per second when Set_Input_Device_Active has
   --  successfully been set to true.
   --  The samples are signed floating-point PCM values between -1 and 1.
   function Get_Input_Frames (Self : Godot.AudioServer.AudioServer; Frames : Integer) return Godot.PackedVector2Array;

   --  Overwrites the currently used AudioBusLayout.
   procedure Set_Bus_Layout
     (Self       : Godot.AudioServer.AudioServer;
      Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class);

   --  Generates an AudioBusLayout using the available buses and effects.
   function Generate_Bus_Layout
     (Self : Godot.AudioServer.AudioServer) return Godot.AudioBusLayout.AudioBusLayout'Class;

   --  If set to true, all instances of AudioStreamPlayback will call AudioStreamPlayback.Tag_Used_Streams every
   --  mix step.
   --  Note: This is enabled by default in the editor, as it is used by editor plugins for the audio stream
   --  previews.
   procedure Set_Enable_Tagging_Used_Audio_Streams (Self : Godot.AudioServer.AudioServer; Enable : Boolean);

   --  If true, the stream is registered as a sample. The engine will not have to register it before playing the
   --  sample.
   --  If false, the stream will have to be registered before playing it. To prevent lag spikes, register the
   --  stream as sample with Register_Stream_As_Sample.
   function Is_Stream_Registered_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class) return Boolean;

   --  Forces the registration of a stream as a sample.
   --  Note: Lag spikes may occur when calling this method, especially on single-threaded builds. It is suggested
   --  to call this method while loading assets, where the lag spike could be masked, instead of registering the
   --  sample right before it needs to be played.
   procedure Register_Stream_As_Sample
     (Self   : Godot.AudioServer.AudioServer;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  The methods above, called on the Singleton.
   procedure Set_Bus_Count (Amount : Integer);
   function Get_Bus_Count return Integer;
   procedure Remove_Bus (Index : Integer);
   procedure Add_Bus (At_Position : Integer := -1);
   procedure Move_Bus (Index : Integer; To_Index : Integer);
   procedure Set_Bus_Name (Bus_Idx : Integer; Name : Godot.GString);
   function Get_Bus_Name (Bus_Idx : Integer) return Godot.GString;
   function Get_Bus_Index (Bus_Name : Godot.StringName) return Integer;
   function Get_Bus_Channels (Bus_Idx : Integer) return Integer;
   procedure Set_Bus_Volume_Db (Bus_Idx : Integer; Volume_Db : Float);
   function Get_Bus_Volume_Db (Bus_Idx : Integer) return Float;
   procedure Set_Bus_Volume_Linear (Bus_Idx : Integer; Volume_Linear : Float);
   function Get_Bus_Volume_Linear (Bus_Idx : Integer) return Float;
   procedure Set_Bus_Send (Bus_Idx : Integer; Send : Godot.StringName);
   function Get_Bus_Send (Bus_Idx : Integer) return Godot.StringName;
   procedure Set_Bus_Solo (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Solo (Bus_Idx : Integer) return Boolean;
   procedure Set_Bus_Mute (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Mute (Bus_Idx : Integer) return Boolean;
   procedure Set_Bus_Bypass_Effects (Bus_Idx : Integer; Enable : Boolean);
   function Is_Bus_Bypassing_Effects (Bus_Idx : Integer) return Boolean;
   procedure Add_Bus_Effect
     (Bus_Idx     : Integer;
      Effect      : Godot.AudioEffect.AudioEffect'Class;
      At_Position : Integer := -1);
   procedure Remove_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer);
   function Get_Bus_Effect_Count (Bus_Idx : Integer) return Integer;
   function Get_Bus_Effect (Bus_Idx : Integer; Effect_Idx : Integer) return Godot.AudioEffect.AudioEffect'Class;
   function Get_Bus_Effect_Instance
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Channel    : Integer := 0) return Godot.AudioEffectInstance.AudioEffectInstance'Class;
   procedure Swap_Bus_Effects
     (Bus_Idx       : Integer;
      Effect_Idx    : Integer;
      By_Effect_Idx : Integer);
   procedure Set_Bus_Effect_Enabled
     (Bus_Idx    : Integer;
      Effect_Idx : Integer;
      Enabled    : Boolean);
   function Is_Bus_Effect_Enabled (Bus_Idx : Integer; Effect_Idx : Integer) return Boolean;
   function Get_Bus_Peak_Volume_Left_Db (Bus_Idx : Integer; Channel : Integer) return Float;
   function Get_Bus_Peak_Volume_Right_Db (Bus_Idx : Integer; Channel : Integer) return Float;
   procedure Set_Playback_Speed_Scale (Scale : Float);
   function Get_Playback_Speed_Scale return Float;
   procedure Lock;
   procedure Unlock;
   function Get_Speaker_Mode return Godot.AudioServer.SpeakerMode;
   function Get_Mix_Rate return Float;
   function Get_Input_Mix_Rate return Float;
   function Get_Driver_Name return Godot.GString;
   function Get_Output_Device_List return Godot.PackedStringArray;
   function Get_Output_Device return Godot.GString;
   procedure Set_Output_Device (Name : Godot.GString);
   function Get_Time_To_Next_Mix return Long_Float;
   function Get_Time_Since_Last_Mix return Long_Float;
   function Get_Output_Latency return Long_Float;
   function Get_Input_Device_List return Godot.PackedStringArray;
   function Get_Input_Device return Godot.GString;
   procedure Set_Input_Device (Name : Godot.GString);
   function Set_Input_Device_Active (Active : Boolean) return Godot.Global_Scope.Error;
   procedure Set_Input_Device_Active (Active : Boolean);
   function Get_Input_Frames_Available return Integer;
   function Get_Input_Buffer_Length_Frames return Integer;
   function Get_Input_Frames (Frames : Integer) return Godot.PackedVector2Array;
   procedure Set_Bus_Layout (Bus_Layout : Godot.AudioBusLayout.AudioBusLayout'Class);
   function Generate_Bus_Layout return Godot.AudioBusLayout.AudioBusLayout'Class;
   procedure Set_Enable_Tagging_Used_Audio_Streams (Enable : Boolean);
   function Is_Stream_Registered_As_Sample (Stream : Godot.AudioStream.AudioStream'Class) return Boolean;
   procedure Register_Stream_As_Sample (Stream : Godot.AudioStream.AudioStream'Class);

   --  Make Extended, an Ada type derived from AudioServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioServer.AudioServer with private;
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
        (Extended, Name, "AudioServer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioServer;
