--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
with System;
limited with Godot.AudioSamplePlayback;

package Godot.AudioStreamPlayback is

   --  Meta class for playing back audio.
   --
   --  Can play, loop, pause a scroll through audio. See AudioStream and AudioStreamOggVorbis for usage.
   type AudioStreamPlayback is new Godot.RefCounted.RefCounted with null record;

   --  A new AudioStreamPlayback, like AudioStreamPlayback.new () in GDScript.
   function Create return AudioStreamPlayback'Class;

   --  Associates AudioSamplePlayback to this AudioStreamPlayback for playing back the audio sample of this
   --  stream.
   procedure Set_Sample_Playback
     (Self            : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Playback_Sample : Godot.AudioSamplePlayback.AudioSamplePlayback'Class);

   --  Returns the AudioSamplePlayback associated with this AudioStreamPlayback for playing back the audio sample
   --  of this stream.
   function Get_Sample_Playback
     (Self : Godot.AudioStreamPlayback.AudioStreamPlayback)
     return Godot.AudioSamplePlayback.AudioSamplePlayback'Class;

   --  Mixes up to Frames of audio from the stream from the current position, at a rate of Rate_Scale, advancing
   --  the stream.
   --  Returns a PackedVector2Array where each element holds the left and right channel volume levels of each
   --  frame.
   --  Note: Can return fewer frames than requested, make sure to use the size of the return value.
   function Mix_Audio
     (Self       : Godot.AudioStreamPlayback.AudioStreamPlayback;
      Rate_Scale : Float;
      Frames     : Integer) return Godot.PackedVector2Array;

   --  Starts the stream from the given From_Pos, in seconds.
   procedure Start (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; From_Pos : Long_Float := 0.0);

   --  Seeks the stream at the given Time, in seconds.
   procedure Seek (Self : Godot.AudioStreamPlayback.AudioStreamPlayback; Time : Long_Float := 0.0);

   --  Stops the stream.
   procedure Stop (Self : Godot.AudioStreamPlayback.AudioStreamPlayback);

   --  Returns the number of times the stream has looped.
   function Get_Loop_Count (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Integer;

   --  Returns the current position in the stream, in seconds.
   function Get_Playback_Position (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Long_Float;

   --  Returns true if the stream is playing.
   function Is_Playing (Self : Godot.AudioStreamPlayback.AudioStreamPlayback) return Boolean;

   --  Make Extended, an Ada type derived from AudioStreamPlayback, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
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
      --  Override this method to customize what happens when the playback starts at the given position, such
      --  as by calling AudioStreamPlayer.Play.
      Start :
        access procedure
          (Self     : in out Extended;
           From_Pos : Long_Float) := null;
      --  Override this method to customize what happens when the playback is stopped, such as by calling
      --  AudioStreamPlayer.Stop.
      Stop :
        access procedure
          (Self : in out Extended) := null;
      --  Overridable method. Should return true if this playback is active and playing its audio stream.
      Is_Playing :
        access function
          (Self : in out Extended)
          return Boolean := null;
      --  Overridable method. Should return how many times this audio stream has looped. Most built-in
      --  playbacks always return 0.
      Get_Loop_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Overridable method. Should return the current progress along the audio stream, in seconds.
      Get_Playback_Position :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      --  Override this method to customize what happens when seeking this audio stream at the given Position,
      --  such as by calling AudioStreamPlayer.Seek.
      Seek :
        access procedure
          (Self     : in out Extended;
           Position : Long_Float) := null;
      --  Override this method to customize how the audio stream is mixed. This method is called even if the
      --  playback is not active.
      --  Note: It is not useful to override this method in GDScript or C#. Only GDExtension can take
      --  advantage of it.
      Mix :
        access function
          (Self       : in out Extended;
           Buffer     : System.Address;
           Rate_Scale : Float;
           Frames     : Integer)
          return Integer := null;
      --  Overridable method. Called whenever the audio stream is mixed if the playback is active and
      --  AudioServer.Set_Enable_Tagging_Used_Audio_Streams has been set to true. Editor plugins may use this
      --  method to "tag" the current position along the audio stream and display it in a preview.
      Tag_Used_Streams :
        access procedure
          (Self : in out Extended) := null;
      --  Set the current value of a playback parameter by name (see AudioStream.Get_Parameter_List).
      Set_Parameter :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant) := null;
      --  Return the current value of a playback parameter by name (see AudioStream.Get_Parameter_List).
      Get_Parameter :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.Variant := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "AudioStreamPlayback", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioStreamPlayback;
