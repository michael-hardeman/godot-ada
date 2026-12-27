--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamWAV is

   --  Stores audio data loaded from WAV files.
   --
   --  AudioStreamWAV stores sound samples loaded from WAV files. To play the stored sound, use an
   --  AudioStreamPlayer (for non-positional audio) or AudioStreamPlayer2D/AudioStreamPlayer3D (for positional
   --  audio). The sound can be looped.
   --  This class can also be used to store dynamically-generated PCM audio data. See also AudioStreamGenerator
   --  for procedural audio generation.
   type AudioStreamWAV is new Godot.AudioStream.AudioStream with null record;

   type Format is
      --  8-bit PCM audio codec.
     (FORMAT_8_BITS,
      --  16-bit PCM audio codec.
      FORMAT_16_BITS,
      --  Audio is lossily compressed as IMA ADPCM.
      FORMAT_IMA_ADPCM,
      --  Audio is lossily compressed as Quite OK Audio (https://qoaformat.org/).
      FORMAT_QOA);
   for Format use
     (FORMAT_8_BITS => 0,
      FORMAT_16_BITS => 1,
      FORMAT_IMA_ADPCM => 2,
      FORMAT_QOA => 3);
   for Format'Size use 64;

   type LoopMode is
      --  Audio does not loop.
     (LOOP_DISABLED,
      --  Audio loops the data between loop_begin and loop_end, playing forward only.
      LOOP_FORWARD,
      --  Audio loops the data between loop_begin and loop_end, playing back and forth.
      LOOP_PINGPONG,
      --  Audio loops the data between loop_begin and loop_end, playing backward only.
      LOOP_BACKWARD);
   for LoopMode use
     (LOOP_DISABLED => 0,
      LOOP_FORWARD => 1,
      LOOP_PINGPONG => 2,
      LOOP_BACKWARD => 3);
   for LoopMode'Size use 64;

   --  A new AudioStreamWAV, like AudioStreamWAV.new () in GDScript.
   function Create return AudioStreamWAV'Class;

   --  Creates a new AudioStreamWAV instance from the given buffer. The buffer must contain WAV data.
   --  The keys and values of Options match the properties of ResourceImporterWAV. The usage of Options is
   --  identical to AudioStreamWAV.Load_From_File.
   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray;
      Options     : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   --  Creates a new AudioStreamWAV instance from the given file path. The file must be in WAV format.
   --  The keys and values of Options match the properties of ResourceImporterWAV.
   --  Example: Load the first file dropped as a WAV and play it:
   --
   --    @onready var audio_player = $AudioStreamPlayer
   --
   --    func _ready():
   --        get_window().files_dropped.connect(_on_files_dropped)
   --
   --    func _on_files_dropped(files):
   --        if files[0].get_extension() == "wav":
   --            audio_player.stream = AudioStreamWAV.load_from_file(files[0], {
   --                    "force/max_rate": true,
   --                    "force/max_rate_hz": 11025
   --                })
   --            audio_player.play()
   function Load_From_File
     (Path    : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.AudioStreamWAV.AudioStreamWAV'Class;

   --  Contains the audio data in bytes.
   --  Note: If format is set to FORMAT_8_BITS, this property expects signed 8-bit PCM data. To convert from
   --  unsigned 8-bit PCM, subtract 128 from each byte.
   --  Note: If format is set to FORMAT_QOA, this property expects data from a full QOA file.
   procedure Set_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV; Data : Godot.PackedByteArray);

   --  Contains the audio data in bytes.
   --  Note: If format is set to FORMAT_8_BITS, this property expects signed 8-bit PCM data. To convert from
   --  unsigned 8-bit PCM, subtract 128 from each byte.
   --  Note: If format is set to FORMAT_QOA, this property expects data from a full QOA file.
   function Get_Data (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.PackedByteArray;

   --  Audio format.
   procedure Set_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV; Format_Value : Godot.AudioStreamWAV.Format);

   --  Audio format.
   function Get_Format (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.Format;

   --  The loop mode.
   procedure Set_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Mode : Godot.AudioStreamWAV.LoopMode);

   --  The loop mode.
   function Get_Loop_Mode (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.AudioStreamWAV.LoopMode;

   --  The loop start point (in number of samples, relative to the beginning of the stream).
   procedure Set_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_Begin : Integer);

   --  The loop start point (in number of samples, relative to the beginning of the stream).
   function Get_Loop_Begin (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   --  The loop end point (in number of samples, relative to the beginning of the stream).
   procedure Set_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV; Loop_End : Integer);

   --  The loop end point (in number of samples, relative to the beginning of the stream).
   function Get_Loop_End (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   --  The sample rate for mixing this audio. Higher values require more storage space, but result in better
   --  quality.
   --  In games, common sample rates in use are 11025, 16000, 22050, 32000, 44100, and 48000.
   --  According to the Nyquist-Shannon sampling theorem
   --  (https://en.wikipedia.org/wiki/Nyquist%E2%80%93Shannon_sampling_theorem), there is no quality difference
   --  to human hearing when going past 40,000 Hz (since most humans can only hear up to ~20,000 Hz, often less).
   --  If you are using lower-pitched sounds such as voices, lower sample rates such as 32000 or 22050 may be
   --  usable with no loss in quality.
   procedure Set_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV; Mix_Rate : Integer);

   --  The sample rate for mixing this audio. Higher values require more storage space, but result in better
   --  quality.
   --  In games, common sample rates in use are 11025, 16000, 22050, 32000, 44100, and 48000.
   --  According to the Nyquist-Shannon sampling theorem
   --  (https://en.wikipedia.org/wiki/Nyquist%E2%80%93Shannon_sampling_theorem), there is no quality difference
   --  to human hearing when going past 40,000 Hz (since most humans can only hear up to ~20,000 Hz, often less).
   --  If you are using lower-pitched sounds such as voices, lower sample rates such as 32000 or 22050 may be
   --  usable with no loss in quality.
   function Get_Mix_Rate (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Integer;

   --  If true, audio is stereo.
   procedure Set_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV; Stereo : Boolean);

   --  If true, audio is stereo.
   function Is_Stereo (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Boolean;

   --  Contains user-defined tags if found in the WAV data.
   --  Commonly used tags include title, artist, album, tracknumber, and date (date does not have a standard date
   --  format).
   --  Note: No tag is guaranteed to be present in every file, so make sure to account for the keys not always
   --  existing.
   --  Note: Only WAV files using a LIST chunk with an identifier of INFO to encode the tags are currently
   --  supported.
   procedure Set_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV; Tags : Godot.Dictionary);

   --  Contains user-defined tags if found in the WAV data.
   --  Commonly used tags include title, artist, album, tracknumber, and date (date does not have a standard date
   --  format).
   --  Note: No tag is guaranteed to be present in every file, so make sure to account for the keys not always
   --  existing.
   --  Note: Only WAV files using a LIST chunk with an identifier of INFO to encode the tags are currently
   --  supported.
   function Get_Tags (Self : Godot.AudioStreamWAV.AudioStreamWAV) return Godot.Dictionary;

   --  Saves the AudioStreamWAV as a WAV file to Path. Samples with IMA ADPCM or Quite OK Audio formats can't be
   --  saved.
   --  Note: A .wav extension is automatically appended to Path if it is missing.
   function Save_To_Wav
     (Self : Godot.AudioStreamWAV.AudioStreamWAV;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   --  Save_To_Wav, raising Godot_Error unless the result is OK.
   procedure Save_To_Wav (Self : Godot.AudioStreamWAV.AudioStreamWAV; Path : Godot.GString);

   --  Make Extended, an Ada type derived from AudioStreamWAV, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamWAV.AudioStreamWAV with private;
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
      --  Override this method to customize the returned value of Instantiate_Playback. Should return a new
      --  AudioStreamPlayback created when the stream is played (such as by an AudioStreamPlayer). (Godot's
      --  _instantiate_playback; in full: Godot.AudioStream.Extension)
      Instantiate_Playback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := null;
      --  Override this method to customize the name assigned to this audio stream. (Godot's _get_stream_name;
      --  in full: Godot.AudioStream.Extension)
      Get_Stream_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Override this method to customize the returned value of Get_Length. Should return the length of this
      --  audio stream, in seconds. (Godot's _get_length; in full: Godot.AudioStream.Extension)
      Get_Length :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      --  Override this method to customize the returned value of Is_Monophonic. Should return true if this
      --  audio stream only supports one channel. (Godot's _is_monophonic; in full:
      --  Godot.AudioStream.Extension)
      Is_Monophonic :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Overridable method. Should return the tempo of this audio stream, in beats per minute (BPM). Used by
      --  the engine to determine the position of every beat. (Godot's _get_bpm; in full:
      --  Godot.AudioStream.Extension)
      Get_Bpm :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      --  Overridable method. Should return the total number of beats of this audio stream. Used by the engine
      --  to determine the position of every beat. (Godot's _get_beat_count; in full:
      --  Godot.AudioStream.Extension)
      Get_Beat_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Override this method to customize the tags for this audio stream. Should return a Dictionary of
      --  strings with the tag as the key and its content as the value. (Godot's _get_tags; in full:
      --  Godot.AudioStream.Extension)
      Get_Tags :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      --  Return the controllable parameters of this stream. This array contains dictionaries with a property
      --  info description format (see Object.Get_Property_List). Additionally, the default value for this
      --  parameter must be added tho each dictionary in "default_value" field. (Godot's _get_parameter_list;
      --  in full: Godot.AudioStream.Extension)
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      --  Override this method to return true if this stream has a loop. (Godot's _has_loop; in full:
      --  Godot.AudioStream.Extension)
      Has_Loop :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Override this method to return the bar beats of this stream. (Godot's _get_bar_beats; in full:
      --  Godot.AudioStream.Extension)
      Get_Bar_Beats :
        access function
          (Self : in out Extended)
          return Integer := null;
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
        (Extended, Name, "AudioStreamWAV", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamWAV;
