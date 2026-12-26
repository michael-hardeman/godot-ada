--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node;
with Godot.Signals;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer is

   type AudioStreamPlayer is new Godot.Node.Node with null record;

   type MixTarget is
     (MIX_TARGET_STEREO,
      MIX_TARGET_SURROUND,
      MIX_TARGET_CENTER);
   for MixTarget use
     (MIX_TARGET_STEREO => 0,
      MIX_TARGET_SURROUND => 1,
      MIX_TARGET_CENTER => 2);
   for MixTarget'Size use 64;

   --  A new AudioStreamPlayer, like AudioStreamPlayer.new () in GDScript.
   function Create return AudioStreamPlayer'Class;

   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Stream : Godot.AudioStream.AudioStream'Class);

   function Get_Stream (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Volume_Db : Float);

   function Get_Volume_Db (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Volume_Linear : Float);

   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Pitch_Scale : Float);

   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   procedure Play (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; From_Position : Float := 0.0);

   procedure Seek (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; To_Position : Float);

   procedure Stop (Self : Godot.AudioStreamPlayer.AudioStreamPlayer);

   function Is_Playing (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Float;

   procedure Set_Bus (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Bus : Godot.StringName);

   function Get_Bus (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.StringName;

   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Enable : Boolean);

   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   procedure Set_Mix_Target
     (Self       : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Mix_Target : Godot.AudioStreamPlayer.MixTarget);

   function Get_Mix_Target
     (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStreamPlayer.MixTarget;

   procedure Set_Playing (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Enable : Boolean);

   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Pause : Boolean);

   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer.AudioStreamPlayer; Max_Polyphony : Integer);

   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Integer;

   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Boolean;

   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer.AudioStreamPlayer) return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer.AudioStreamPlayer;
      Playback_Type : Godot.AudioServer.PlaybackType);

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
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      package Shared is new Godot.Classes (Extended, Name, "AudioStreamPlayer", Runs_In_Editor, Notification);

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

end Godot.AudioStreamPlayer;
