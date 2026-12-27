--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamRandomizer is

   --  Wraps a pool of audio streams with pitch and volume shifting.
   --
   --  Picks a random AudioStream from the pool, depending on the playback mode, and applies random pitch
   --  shifting and volume shifting during playback.
   type AudioStreamRandomizer is new Godot.AudioStream.AudioStream with null record;

   type PlaybackMode is
      --  Pick a stream at random according to the probability weights chosen for each stream, but avoid
      --  playing the same stream twice in a row whenever possible. If only 1 sound is present in the pool,
      --  the same sound will always play, effectively allowing repeats to occur.
     (PLAYBACK_RANDOM_NO_REPEATS,
      --  Pick a stream at random according to the probability weights chosen for each stream. If only 1 sound
      --  is present in the pool, the same sound will always play.
      PLAYBACK_RANDOM,
      --  Play streams in the order they appear in the stream pool. If only 1 sound is present in the pool,
      --  the same sound will always play.
      PLAYBACK_SEQUENTIAL);
   for PlaybackMode use
     (PLAYBACK_RANDOM_NO_REPEATS => 0,
      PLAYBACK_RANDOM => 1,
      PLAYBACK_SEQUENTIAL => 2);
   for PlaybackMode'Size use 64;

   --  A new AudioStreamRandomizer, like AudioStreamRandomizer.new () in GDScript.
   function Create return AudioStreamRandomizer'Class;

   --  Insert a stream at the specified index. If the index is less than zero, the insertion occurs at the end of
   --  the underlying pool.
   procedure Add_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class;
      Weight : Float := 1.0);

   --  Move a stream from one index to another.
   procedure Move_Stream
     (Self       : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index_From : Integer;
      Index_To   : Integer);

   --  Remove the stream at the specified index.
   procedure Remove_Stream (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Index : Integer);

   --  Set the AudioStream at the specified index.
   procedure Set_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class);

   --  Returns the stream at the specified index.
   function Get_Stream
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Godot.AudioStream.AudioStream'Class;

   --  Set the probability weight of the stream at the specified index. The higher this value, the more likely
   --  that the randomizer will choose this stream during random playback modes.
   procedure Set_Stream_Probability_Weight
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Weight : Float);

   --  Returns the probability weight associated with the stream at the given index.
   function Get_Stream_Probability_Weight
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Float;

   --  The number of streams in the stream pool.
   procedure Set_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Count : Integer);

   --  The number of streams in the stream pool.
   function Get_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Integer;

   --  The largest possible frequency multiplier of the random pitch variation. Pitch will be randomly chosen
   --  within a range of [code skip-lint]1.0 / random_pitch[/code] and [code skip-lint]random_pitch[/code]. A
   --  value of 1.0 means no variation. A value of 2.0 means pitch will be randomized between double and half.
   --  Note: Setting this property also sets random_pitch_semitones.
   procedure Set_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Scale : Float);

   --  The largest possible frequency multiplier of the random pitch variation. Pitch will be randomly chosen
   --  within a range of [code skip-lint]1.0 / random_pitch[/code] and [code skip-lint]random_pitch[/code]. A
   --  value of 1.0 means no variation. A value of 2.0 means pitch will be randomized between double and half.
   --  Note: Setting this property also sets random_pitch_semitones.
   function Get_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   --  The largest possible distance, in semitones, of the random pitch variation. A value of 0.0 means no
   --  variation.
   --  Note: Setting this property also sets random_pitch.
   procedure Set_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Semitones : Float);

   --  The largest possible distance, in semitones, of the random pitch variation. A value of 0.0 means no
   --  variation.
   --  Note: Setting this property also sets random_pitch.
   function Get_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   --  The intensity of random volume variation. Volume will be increased or decreased by a random value up to
   --  [code skip-lint]random_volume_offset_db[/code]. A value of 0.0 means no variation. A value of 3.0 means
   --  volume will be randomized between -3.0 dB and +3.0 dB.
   procedure Set_Random_Volume_Offset_Db
     (Self      : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Db_Offset : Float);

   --  The intensity of random volume variation. Volume will be increased or decreased by a random value up to
   --  [code skip-lint]random_volume_offset_db[/code]. A value of 0.0 means no variation. A value of 3.0 means
   --  volume will be randomized between -3.0 dB and +3.0 dB.
   function Get_Random_Volume_Offset_Db (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   --  Controls how this AudioStreamRandomizer picks which AudioStream to play next.
   procedure Set_Playback_Mode
     (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Mode : Godot.AudioStreamRandomizer.PlaybackMode);

   --  Controls how this AudioStreamRandomizer picks which AudioStream to play next.
   function Get_Playback_Mode
     (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Godot.AudioStreamRandomizer.PlaybackMode;

   --  Make Extended, an Ada type derived from AudioStreamRandomizer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamRandomizer.AudioStreamRandomizer with private;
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
        (Extended, Name, "AudioStreamRandomizer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamRandomizer;
