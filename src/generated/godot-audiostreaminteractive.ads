--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamInteractive is

   --  Audio stream that can playback music interactively, combining clips and a transition table.
   --
   --  This is an audio stream that can playback music interactively, combining clips and a transition table.
   --  Clips must be added first, and then the transition rules via the Add_Transition. Additionally, this stream
   --  exports a property parameter to control the playback via AudioStreamPlayer, AudioStreamPlayer2D, or
   --  AudioStreamPlayer3D.
   --  The way this is used is by filling a number of clips, then configuring the transition table. From there,
   --  clips are selected for playback and the music will smoothly go from the current to the new one while using
   --  the corresponding transition rule defined in the transition table.
   type AudioStreamInteractive is new Godot.AudioStream.AudioStream with null record;

   --  This constant describes that any clip is valid for a specific transition as either source or destination.
   CLIP_ANY : constant := -1;

   type TransitionFromTime is
      --  Start transition as soon as possible, don't wait for any specific time position.
     (TRANSITION_FROM_TIME_IMMEDIATE,
      --  Transition when the clip playback position reaches the next beat.
      TRANSITION_FROM_TIME_NEXT_BEAT,
      --  Transition when the clip playback position reaches the next bar.
      TRANSITION_FROM_TIME_NEXT_BAR,
      --  Transition when the current clip finished playing.
      TRANSITION_FROM_TIME_END);
   for TransitionFromTime use
     (TRANSITION_FROM_TIME_IMMEDIATE => 0,
      TRANSITION_FROM_TIME_NEXT_BEAT => 1,
      TRANSITION_FROM_TIME_NEXT_BAR => 2,
      TRANSITION_FROM_TIME_END => 3);
   for TransitionFromTime'Size use 64;

   type TransitionToTime is
      --  Transition to the same position in the destination clip. This is useful when both clips have exactly
      --  the same length and the music should fade between them.
     (TRANSITION_TO_TIME_SAME_POSITION,
      --  Transition to the start of the destination clip.
      TRANSITION_TO_TIME_START,
      --  Transition to the last played position in the destination clip, if there was a previous transition
      --  from that clip. Otherwise, plays from the start of the destination clip.
      TRANSITION_TO_TIME_PREVIOUS_POSITION);
   for TransitionToTime use
     (TRANSITION_TO_TIME_SAME_POSITION => 0,
      TRANSITION_TO_TIME_START => 1,
      TRANSITION_TO_TIME_PREVIOUS_POSITION => 2);
   for TransitionToTime'Size use 64;

   type FadeMode is
      --  Do not use fade for the transition. This is useful when transitioning from a clip-end to
      --  clip-beginning, and each clip has their begin/end.
     (FADE_DISABLED,
      --  Use a fade-in in the next clip, let the current clip finish.
      FADE_IN,
      --  Use a fade-out in the current clip, the next clip will start by itself.
      FADE_OUT,
      --  Use a cross-fade between clips.
      FADE_CROSS,
      --  Use automatic fade logic depending on the transition from/to. It is recommended to use this by
      --  default.
      FADE_AUTOMATIC);
   for FadeMode use
     (FADE_DISABLED => 0,
      FADE_IN => 1,
      FADE_OUT => 2,
      FADE_CROSS => 3,
      FADE_AUTOMATIC => 4);
   for FadeMode'Size use 64;

   type AutoAdvanceMode is
      --  Disable auto-advance (default).
     (AUTO_ADVANCE_DISABLED,
      --  Enable auto-advance, a clip must be specified.
      AUTO_ADVANCE_ENABLED,
      --  Enable auto-advance, but instead of specifying a clip, the playback will return to hold (see
      --  Add_Transition).
      AUTO_ADVANCE_RETURN_TO_HOLD);
   for AutoAdvanceMode use
     (AUTO_ADVANCE_DISABLED => 0,
      AUTO_ADVANCE_ENABLED => 1,
      AUTO_ADVANCE_RETURN_TO_HOLD => 2);
   for AutoAdvanceMode'Size use 64;

   --  A new AudioStreamInteractive, like AudioStreamInteractive.new () in GDScript.
   function Create return AudioStreamInteractive'Class;

   --  Amount of clips contained in this interactive player.
   procedure Set_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Count : Integer);

   --  Amount of clips contained in this interactive player.
   function Get_Clip_Count (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer;

   --  Index of the initial clip, which will be played first when this stream is played.
   procedure Set_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive; Clip_Index : Integer);

   --  Index of the initial clip, which will be played first when this stream is played.
   function Get_Initial_Clip (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Integer;

   --  Set the name of the current clip (for easier identification).
   procedure Set_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Name       : Godot.StringName);

   --  Return the name of a clip.
   function Get_Clip_Name
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.StringName;

   --  Set the AudioStream associated with the current clip.
   procedure Set_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Stream     : Godot.AudioStream.AudioStream'Class);

   --  Return the AudioStream associated with a clip.
   function Get_Clip_Stream
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStream.AudioStream'Class;

   --  Set whether a clip will auto-advance by changing the auto-advance mode.
   procedure Set_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer;
      Mode       : Godot.AudioStreamInteractive.AutoAdvanceMode);

   --  Return whether a clip has auto-advance enabled. See Set_Clip_Auto_Advance.
   function Get_Clip_Auto_Advance
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Godot.AudioStreamInteractive.AutoAdvanceMode;

   --  Set the index of the next clip towards which this clip will auto advance to when finished. If the clip
   --  being played loops, then auto-advance will be ignored.
   procedure Set_Clip_Auto_Advance_Next_Clip
     (Self                   : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index             : Integer;
      Auto_Advance_Next_Clip : Integer);

   --  Return the clip towards which the clip referenced by Clip_Index will auto-advance to.
   function Get_Clip_Auto_Advance_Next_Clip
     (Self       : Godot.AudioStreamInteractive.AudioStreamInteractive;
      Clip_Index : Integer) return Integer;

   --  Add a transition between two clips. Provide the indices of the source and destination clips, or use the
   --  CLIP_ANY constant to indicate that transition happens to/from any clip to this one.
   --  * From_Time indicates the moment in the current clip the transition will begin after triggered.
   --  * To_Time indicates the time in the next clip that the playback will start from.
   --  * Fade_Mode indicates how the fade will happen between clips. If unsure, just use FADE_AUTOMATIC which
   --  uses the most common type of fade for each situation.
   --  * Fade_Beats indicates how many beats the fade will take. Using decimals is allowed.
   --  * Use_Filler_Clip indicates that there will be a filler clip used between the source and destination
   --  clips.
   --  * Filler_Clip the index of the filler clip.
   --  * If Hold_Previous is used, then this clip will be remembered. This can be used together with
   --  AUTO_ADVANCE_RETURN_TO_HOLD to return to this clip after another is done playing.
   procedure Add_Transition
     (Self            : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip       : Integer;
      To_Clip         : Integer;
      From_Time       : Godot.AudioStreamInteractive.TransitionFromTime;
      To_Time         : Godot.AudioStreamInteractive.TransitionToTime;
      Fade_Mode       : Godot.AudioStreamInteractive.FadeMode;
      Fade_Beats      : Float;
      Use_Filler_Clip : Boolean := False;
      Filler_Clip     : Integer := -1;
      Hold_Previous   : Boolean := False);

   --  Returns true if a given transition exists (was added via Add_Transition).
   function Has_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   --  Erase a transition by providing From_Clip and To_Clip clip indices. CLIP_ANY can be used for either
   --  argument or both.
   procedure Erase_Transition
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer);

   --  Return the list of transitions (from, to interleaved).
   function Get_Transition_List
     (Self : Godot.AudioStreamInteractive.AudioStreamInteractive) return Godot.PackedInt32Array;

   --  Return the source time position for a transition (see Add_Transition).
   function Get_Transition_From_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionFromTime;

   --  Return the destination time position for a transition (see Add_Transition).
   function Get_Transition_To_Time
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.TransitionToTime;

   --  Return the mode for a transition (see Add_Transition).
   function Get_Transition_Fade_Mode
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Godot.AudioStreamInteractive.FadeMode;

   --  Return the time (in beats) for a transition (see Add_Transition).
   function Get_Transition_Fade_Beats
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Float;

   --  Return whether a transition uses the filler clip functionality (see Add_Transition).
   function Is_Transition_Using_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   --  Return the filler clip for a transition (see Add_Transition).
   function Get_Transition_Filler_Clip
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Integer;

   --  Return whether a transition uses the hold previous functionality (see Add_Transition).
   function Is_Transition_Holding_Previous
     (Self      : Godot.AudioStreamInteractive.AudioStreamInteractive;
      From_Clip : Integer;
      To_Clip   : Integer) return Boolean;

   --  Make Extended, an Ada type derived from AudioStreamInteractive, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamInteractive.AudioStreamInteractive with private;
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
        (Extended, Name, "AudioStreamInteractive", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamInteractive;
