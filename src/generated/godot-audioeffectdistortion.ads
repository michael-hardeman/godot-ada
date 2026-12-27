--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectDistortion is

   --  Adds a distortion audio effect to an audio bus.
   --  Remaps audio samples using a nonlinear function to achieve a distorted sound.
   --
   --  A "distortion" effect modifies the waveform via a nonlinear mathematical function (see available ones in
   --  Mode), based on the amplitude of the waveform's samples.
   --  Note: In a nonlinear function, an input sample at x amplitude value, will either have its amplitude
   --  increased or decreased to a y value, based on the function value at x, which is why even at the same
   --  drive, the output sound will vary depending on the input's volume. To change the volume while maintaining
   --  the output waveform, use post_gain.
   --  In this effect, each type is a different nonlinear function. The different types available are: clip,
   --  atan, lofi (bitcrush), overdrive, and waveshape. Every distortion type available here is symmetric:
   --  negative amplitude values are affected the same way as positive ones.
   --  Although distortion will always change frequency content, usually by introducing high harmonics, different
   --  distortion types offer a range of sound qualities; from "soft" and "warm", to "crunchy" and "abrasive".
   --  For games, it can help simulate sound coming from some saturated device or speaker very efficiently. It
   --  can also help the audio stand out in a mix, by introducing higher frequencies and increasing the volume.
   --  Note: Although usually imperceptible, an enabled distortion effect still changes the sound even when drive
   --  is set to 0. This is not a bug. If this behavior is undesirable, consider disabling the effect using
   --  AudioServer.Set_Bus_Effect_Enabled.
   type AudioEffectDistortion is new Godot.AudioEffect.AudioEffect with null record;

   type Mode is
      --  Flattens the waveform at 0 dB in a sharp manner. drive increases amplitude of samples exponentially.
      --  This mode functions as a hard clipper if drive is set to 0, and is the only mode that clips audio
      --  signals at 0 dB.
     (MODE_CLIP,
      --  Flattens the waveform in a smooth manner, following an arctangent curve. The audio decreases in
      --  volume, before flattening peaks to PI * 4.0 (linear value), if it was normalized beforehand.
      MODE_ATAN,
      --  Decreases audio bit depth to achieve a low-resolution audio signal, going from 16-bit to 2-bit. Can
      --  be used to emulate the sound of early digital audio devices.
      MODE_LOFI,
      --  Emulates the warm distortion produced by a field effect transistor, which is commonly used in
      --  solid-state musical instrument amplifiers. drive has no effect in this mode.
      MODE_OVERDRIVE,
      --  Flattens the waveform in a smooth manner, until it reaches a sharp peak at drive = 1, following a
      --  generic absolute sigmoid function.
      MODE_WAVESHAPE);
   for Mode use
     (MODE_CLIP => 0,
      MODE_ATAN => 1,
      MODE_LOFI => 2,
      MODE_OVERDRIVE => 3,
      MODE_WAVESHAPE => 4);
   for Mode'Size use 64;

   --  A new AudioEffectDistortion, like AudioEffectDistortion.new () in GDScript.
   function Create return AudioEffectDistortion'Class;

   --  Distortion type. Changes the nonlinear function used to distort the waveform. See Mode.
   procedure Set_Mode
     (Self       : Godot.AudioEffectDistortion.AudioEffectDistortion;
      Mode_Value : Godot.AudioEffectDistortion.Mode);

   --  Distortion type. Changes the nonlinear function used to distort the waveform. See Mode.
   function Get_Mode
     (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Godot.AudioEffectDistortion.Mode;

   --  Gain before the effect, in dB. Value can range from -60 to 60.
   procedure Set_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Pre_Gain : Float);

   --  Gain before the effect, in dB. Value can range from -60 to 60.
   function Get_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   --  High-pass filter, in Hz. Frequencies higher than this value will not be affected by the distortion. Value
   --  can range from 1 to 20000.
   procedure Set_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Keep_Hf_Hz : Float);

   --  High-pass filter, in Hz. Frequencies higher than this value will not be affected by the distortion. Value
   --  can range from 1 to 20000.
   function Get_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   --  Distortion intensity. Controls how much of the input audio is affected by the distortion curve by moving
   --  from a linear function to a nonlinear one. Value can range from 0 to 1.
   procedure Set_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Drive : Float);

   --  Distortion intensity. Controls how much of the input audio is affected by the distortion curve by moving
   --  from a linear function to a nonlinear one. Value can range from 0 to 1.
   function Get_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   --  Gain after the effect, in dB. Value can range from -80 to 24.
   procedure Set_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Post_Gain : Float);

   --  Gain after the effect, in dB. Value can range from -80 to 24.
   function Get_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   --  Make Extended, an Ada type derived from AudioEffectDistortion, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectDistortion.AudioEffectDistortion with private;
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
      --  Override this method to customize the AudioEffectInstance created when this effect is applied on a
      --  bus in the editor's Audio panel, or through AudioServer.Add_Bus_Effect. (Godot's _instantiate; in
      --  full: Godot.AudioEffect.Extension)
      Instantiate :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class := null;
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
        (Extended, Name, "AudioEffectDistortion", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioEffectDistortion;
