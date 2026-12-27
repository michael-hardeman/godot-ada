--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectChorus is

   --  Adds a chorus audio effect to an audio bus.
   --  Gives the impression of multiple audio sources.
   --
   --  A "chorus" effect creates multiple copies of the original audio (called "voices") with variations in
   --  pitch, and layers on top of the original, giving the impression that the sound comes from multiple
   --  sources. This creates spectral and spatial movement.
   --  Each voice is played a short period of time after the original audio, controlled by delay. An internal
   --  low-frequency oscillator (LFO) controls their pitch, and depth controls the LFO's maximum amount.
   --  In the real world, this kind of effect is found in pianos, choirs, and instrument ensembles.
   --  This effect can also be used to widen mono audio and make digital sounds have a more natural or analog
   --  quality.
   type AudioEffectChorus is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectChorus, like AudioEffectChorus.new () in GDScript.
   function Create return AudioEffectChorus'Class;

   --  The number of voices in the effect. Value can range from 1 to 4.
   procedure Set_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voices : Integer);

   --  The number of voices in the effect. Value can range from 1 to 4.
   function Get_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Integer;

   --  Sets the delay of a given Voice_Idx in milliseconds, compared to the original audio. Value can range from
   --  0 to 50.
   procedure Set_Voice_Delay_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Delay_Ms  : Float);

   --  Returns the delay of a given Voice_Idx in milliseconds, compared to the original audio.
   function Get_Voice_Delay_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  Sets the rate of a given Voice_Idx's low-frequency oscillator in Hz. Value can range from 0.1 to 20.
   procedure Set_Voice_Rate_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Rate_Hz   : Float);

   --  Returns the rate of a given Voice_Idx's low-frequency oscillator in Hz.
   function Get_Voice_Rate_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  Sets the depth of a given Voice_Idx's low-frequency oscillator in milliseconds. Value can range from 0 to
   --  20.
   procedure Set_Voice_Depth_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Depth_Ms  : Float);

   --  Returns the depth of a given Voice_Idx's low-frequency oscillator in milliseconds.
   function Get_Voice_Depth_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  Sets the gain of a given Voice_Idx in dB. Value can range from -60 to 24.
   procedure Set_Voice_Level_Db
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Level_Db  : Float);

   --  Returns the gain of a given Voice_Idx in dB.
   function Get_Voice_Level_Db (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  Sets the frequency threshold of a given Voice_Idx's low-pass filter in Hz. Frequencies above Cutoff_Hz are
   --  removed from Voice_Idx. Value can range from 1 to 20500.
   procedure Set_Voice_Cutoff_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Cutoff_Hz : Float);

   --  Returns the frequency threshold of a given Voice_Idx's low-pass filter in Hz. Frequencies above this value
   --  are removed from the voice.
   function Get_Voice_Cutoff_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  Sets the pan position of a given Voice_Idx. Negative values pan the sound to the left, positive pan to the
   --  right. Value can range from -1 to 1.
   procedure Set_Voice_Pan
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Pan       : Float);

   --  Returns the pan position of a given Voice_Idx. Negative values mean the left channel, positive mean the
   --  right.
   function Get_Voice_Pan (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   --  The volume ratio of all voices. Value can range from 0 to 1.
   procedure Set_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float);

   --  The volume ratio of all voices. Value can range from 0 to 1.
   function Get_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float;

   --  The volume ratio of the original audio. Value can range from 0 to 1.
   procedure Set_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float);

   --  The volume ratio of the original audio. Value can range from 0 to 1.
   function Get_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float;

   --  Make Extended, an Ada type derived from AudioEffectChorus, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectChorus.AudioEffectChorus with private;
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
        (Extended, Name, "AudioEffectChorus", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioEffectChorus;
