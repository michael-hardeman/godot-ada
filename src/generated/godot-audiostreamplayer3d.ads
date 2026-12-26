--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
with Interfaces;
limited with Godot.AudioServer;
limited with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;
limited with Godot.InputEvent;

package Godot.AudioStreamPlayer3D is

   type AudioStreamPlayer3D is new Godot.Node3D.Node3D with null record;

   type AttenuationModel is
     (ATTENUATION_INVERSE_DISTANCE,
      ATTENUATION_INVERSE_SQUARE_DISTANCE,
      ATTENUATION_LOGARITHMIC,
      ATTENUATION_DISABLED);
   for AttenuationModel use
     (ATTENUATION_INVERSE_DISTANCE => 0,
      ATTENUATION_INVERSE_SQUARE_DISTANCE => 1,
      ATTENUATION_LOGARITHMIC => 2,
      ATTENUATION_DISABLED => 3);
   for AttenuationModel'Size use 64;

   type DopplerTracking is
     (DOPPLER_TRACKING_DISABLED,
      DOPPLER_TRACKING_IDLE_STEP,
      DOPPLER_TRACKING_PHYSICS_STEP);
   for DopplerTracking use
     (DOPPLER_TRACKING_DISABLED => 0,
      DOPPLER_TRACKING_IDLE_STEP => 1,
      DOPPLER_TRACKING_PHYSICS_STEP => 2);
   for DopplerTracking'Size use 64;

   --  A new AudioStreamPlayer3D, like AudioStreamPlayer3D.new () in GDScript.
   function Create return AudioStreamPlayer3D'Class;

   procedure Set_Stream
     (Self   : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Stream : Godot.AudioStream.AudioStream'Class);

   function Get_Stream
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStream.AudioStream'Class;

   procedure Set_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Db : Float);

   function Get_Volume_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Volume_Linear : Float);

   function Get_Volume_Linear (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Unit_Size : Float);

   function Get_Unit_Size (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Db : Float);

   function Get_Max_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pitch_Scale : Float);

   function Get_Pitch_Scale (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Play (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; From_Position : Float := 0.0);

   procedure Seek (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; To_Position : Float);

   procedure Stop (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D);

   function Is_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   function Get_Playback_Position (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Bus : Godot.StringName);

   function Get_Bus (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.StringName;

   procedure Set_Autoplay (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   function Is_Autoplay_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Playing (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enable : Boolean);

   procedure Set_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Meters : Float);

   function Get_Max_Distance (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Mask : Interfaces.Unsigned_32);

   function Get_Area_Mask (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Interfaces.Unsigned_32;

   procedure Set_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   function Get_Emission_Angle (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Enabled : Boolean);

   function Is_Emission_Angle_Enabled (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Db   : Float);

   function Get_Emission_Angle_Filter_Attenuation_Db
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Degrees : Float);

   function Get_Attenuation_Filter_Cutoff_Hz (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Db : Float);

   function Get_Attenuation_Filter_Db (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   procedure Set_Attenuation_Model
     (Self  : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Model : Godot.AudioStreamPlayer3D.AttenuationModel);

   function Get_Attenuation_Model
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.AttenuationModel;

   procedure Set_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Mode : Godot.AudioStreamPlayer3D.DopplerTracking);

   function Get_Doppler_Tracking
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Godot.AudioStreamPlayer3D.DopplerTracking;

   procedure Set_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Pause : Boolean);

   function Get_Stream_Paused (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   procedure Set_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Max_Polyphony : Integer);

   function Get_Max_Polyphony (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Integer;

   procedure Set_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D; Panning_Strength : Float);

   function Get_Panning_Strength (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Float;

   function Has_Stream_Playback (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D) return Boolean;

   function Get_Stream_Playback
     (Self : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D)
     return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;

   procedure Set_Playback_Type
     (Self          : Godot.AudioStreamPlayer3D.AudioStreamPlayer3D;
      Playback_Type : Godot.AudioServer.PlaybackType);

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

      package Shared is new Godot.Classes (Extended, Name, "AudioStreamPlayer3D", Runs_In_Editor, Notification);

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

end Godot.AudioStreamPlayer3D;
