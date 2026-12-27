--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;
limited with Godot.OggPacketSequence;

package Godot.AudioStreamOggVorbis is

   --  A class representing an Ogg Vorbis audio stream.
   --
   --  The AudioStreamOggVorbis class is a specialized AudioStream for handling Ogg Vorbis file formats. It
   --  offers functionality for loading and playing back Ogg Vorbis files, as well as managing looping and other
   --  playback properties. More info can be found in ResourceImporterOggVorbis.
   --  This class is part of the audio stream system, which also supports WAV files through the AudioStreamWAV
   --  class, and MP3 files through the AudioStreamMP3 class.
   type AudioStreamOggVorbis is new Godot.AudioStream.AudioStream with null record;

   --  A new AudioStreamOggVorbis, like AudioStreamOggVorbis.new () in GDScript.
   function Create return AudioStreamOggVorbis'Class;

   --  Creates a new AudioStreamOggVorbis instance from the given buffer. The buffer must contain Ogg Vorbis
   --  data.
   function Load_From_Buffer
     (Stream_Data : Godot.PackedByteArray) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   --  Creates a new AudioStreamOggVorbis instance from the given file path. The file must be in Ogg Vorbis
   --  format.
   function Load_From_File (Path : Godot.GString) return Godot.AudioStreamOggVorbis.AudioStreamOggVorbis'Class;

   --  Contains the raw Ogg data for this stream.
   procedure Set_Packet_Sequence
     (Self            : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis;
      Packet_Sequence : Godot.OggPacketSequence.OggPacketSequence'Class);

   --  Contains the raw Ogg data for this stream.
   function Get_Packet_Sequence
     (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Godot.OggPacketSequence.OggPacketSequence'Class;

   --  If true, the stream will play again from the specified loop_offset once it reaches the end of the audio
   --  track, or once it reaches the end of the last beat according to the amount specified in beat_count. Useful
   --  for ambient sounds and background music.
   procedure Set_Loop (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Enable : Boolean);

   --  If true, the stream will play again from the specified loop_offset once it reaches the end of the audio
   --  track, or once it reaches the end of the last beat according to the amount specified in beat_count. Useful
   --  for ambient sounds and background music.
   function Has_Loop (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Boolean;

   --  Time in seconds at which the stream starts after being looped.
   procedure Set_Loop_Offset (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Seconds : Long_Float);

   --  Time in seconds at which the stream starts after being looped.
   function Get_Loop_Offset (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Long_Float;

   --  The tempo of the audio track, measured in beats per minute.
   procedure Set_Bpm (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Bpm : Long_Float);

   --  The tempo of the audio track, measured in beats per minute.
   function Get_Bpm (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Long_Float;

   --  The length of the audio track, in beats. The actual duration of the audio file might be longer than what
   --  is indicated by this property. It defines the end of the audio for looping, AudioStreamPlaylist, and
   --  AudioStreamInteractive.
   procedure Set_Beat_Count (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Count : Integer);

   --  The length of the audio track, in beats. The actual duration of the audio file might be longer than what
   --  is indicated by this property. It defines the end of the audio for looping, AudioStreamPlaylist, and
   --  AudioStreamInteractive.
   function Get_Beat_Count (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Integer;

   --  The number of beats within a single bar in the audio track.
   procedure Set_Bar_Beats (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Count : Integer);

   --  The number of beats within a single bar in the audio track.
   function Get_Bar_Beats (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Integer;

   --  Contains user-defined tags if found in the Ogg Vorbis data.
   --  Commonly used tags include title, artist, album, tracknumber, and date (date does not have a standard date
   --  format).
   --  Note: No tag is guaranteed to be present in every file, so make sure to account for the keys not always
   --  existing.
   procedure Set_Tags (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis; Tags : Godot.Dictionary);

   --  Contains user-defined tags if found in the Ogg Vorbis data.
   --  Commonly used tags include title, artist, album, tracknumber, and date (date does not have a standard date
   --  format).
   --  Note: No tag is guaranteed to be present in every file, so make sure to account for the keys not always
   --  existing.
   function Get_Tags (Self : Godot.AudioStreamOggVorbis.AudioStreamOggVorbis) return Godot.Dictionary;

   --  Make Extended, an Ada type derived from AudioStreamOggVorbis, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamOggVorbis.AudioStreamOggVorbis with private;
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
        (Extended, Name, "AudioStreamOggVorbis", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamOggVorbis;
