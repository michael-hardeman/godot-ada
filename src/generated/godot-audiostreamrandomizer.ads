--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Signals;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamRandomizer is

   type AudioStreamRandomizer is new Godot.AudioStream.AudioStream with null record;

   type PlaybackMode is
     (PLAYBACK_RANDOM_NO_REPEATS,
      PLAYBACK_RANDOM,
      PLAYBACK_SEQUENTIAL);
   for PlaybackMode use
     (PLAYBACK_RANDOM_NO_REPEATS => 0,
      PLAYBACK_RANDOM => 1,
      PLAYBACK_SEQUENTIAL => 2);
   for PlaybackMode'Size use 64;

   --  A new AudioStreamRandomizer, like AudioStreamRandomizer.new () in GDScript.
   function Create return AudioStreamRandomizer'Class;

   procedure Add_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class;
      Weight : Float := 1.0);

   procedure Move_Stream
     (Self       : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index_From : Integer;
      Index_To   : Integer);

   procedure Remove_Stream (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Index : Integer);

   procedure Set_Stream
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Stream : Godot.AudioStream.AudioStream'Class);

   function Get_Stream
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Stream_Probability_Weight
     (Self   : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index  : Integer;
      Weight : Float);

   function Get_Stream_Probability_Weight
     (Self  : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Index : Integer) return Float;

   procedure Set_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Count : Integer);

   function Get_Streams_Count (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Integer;

   procedure Set_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Scale : Float);

   function Get_Random_Pitch (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   procedure Set_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer; Semitones : Float);

   function Get_Random_Pitch_Semitones (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   procedure Set_Random_Volume_Offset_Db
     (Self      : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Db_Offset : Float);

   function Get_Random_Volume_Offset_Db (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer) return Float;

   procedure Set_Playback_Mode
     (Self : Godot.AudioStreamRandomizer.AudioStreamRandomizer;
      Mode : Godot.AudioStreamRandomizer.PlaybackMode);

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
      Instantiate_Playback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class := null;
      Get_Stream_Name :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Get_Length :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Is_Monophonic :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bpm :
        access function
          (Self : in out Extended)
          return Long_Float := null;
      Get_Beat_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Tags :
        access function
          (Self : in out Extended)
          return Godot.Dictionary := null;
      Get_Parameter_List :
        access function
          (Self : in out Extended)
          return Godot.GArray := null;
      Has_Loop :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Bar_Beats :
        access function
          (Self : in out Extended)
          return Integer := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "AudioStreamRandomizer", Runs_In_Editor, Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioStreamRandomizer;
