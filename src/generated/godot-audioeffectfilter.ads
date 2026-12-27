--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Signals;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectFilter is

   --  Base class for filters. Use effects that inherit this class instead of using it directly.
   --
   --  A "filter" controls the gain of frequencies, using cutoff_hz as a frequency threshold. Filters can help to
   --  give room for each sound, and create interesting effects.
   --  There are different types of filter that inherit this class:
   --  Shelf filters: AudioEffectLowShelfFilter and AudioEffectHighShelfFilter
   --  Band-pass and notch filters: AudioEffectBandPassFilter, AudioEffectBandLimitFilter, and
   --  AudioEffectNotchFilter
   --  Low/high-pass filters: AudioEffectLowPassFilter and AudioEffectHighPassFilter
   type AudioEffectFilter is new Godot.AudioEffect.AudioEffect with null record;

   type FilterDB is
      --  Cutting off at 6 dB per octave. One octave is twice the frequency above cutoff_hz, or half the
      --  frequency below cutoff_hz.
     (FILTER_6DB,
      --  Cutting off at 12 dB per octave. One octave is twice the frequency above cutoff_hz, or half the
      --  frequency below cutoff_hz.
      FILTER_12DB,
      --  Cutting off at 18 dB per octave. One octave is twice the frequency above cutoff_hz, or half the
      --  frequency below cutoff_hz.
      FILTER_18DB,
      --  Cutting off at 24 dB per octave. One octave is twice the frequency above cutoff_hz, or half the
      --  frequency below cutoff_hz.
      FILTER_24DB);
   for FilterDB use
     (FILTER_6DB => 0,
      FILTER_12DB => 1,
      FILTER_18DB => 2,
      FILTER_24DB => 3);
   for FilterDB'Size use 64;

   --  A new AudioEffectFilter, like AudioEffectFilter.new () in GDScript.
   function Create return AudioEffectFilter'Class;

   --  Frequency threshold for the filter, in Hz. Value can range from 1 to 20500.
   procedure Set_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter; Freq : Float);

   --  Frequency threshold for the filter, in Hz. Value can range from 1 to 20500.
   function Get_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   --  Gain at or directly next to the cutoff_hz frequency threshold. Value can range from 0 to 1.
   --  Its exact behavior depends on the selected filter type:
   --  - For shelf filters, it accentuates or masks the order by increasing frequencies right next to the
   --  cutoff_hz frequency and decreasing frequencies on the opposite side.
   --  - For the band-pass and notch filters, it widens or narrows the filter at the cutoff_hz frequency
   --  threshold.
   --  - For low/high-pass filters, it increases or decreases frequencies at the cutoff_hz frequency threshold.
   procedure Set_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float);

   --  Gain at or directly next to the cutoff_hz frequency threshold. Value can range from 0 to 1.
   --  Its exact behavior depends on the selected filter type:
   --  - For shelf filters, it accentuates or masks the order by increasing frequencies right next to the
   --  cutoff_hz frequency and decreasing frequencies on the opposite side.
   --  - For the band-pass and notch filters, it widens or narrows the filter at the cutoff_hz frequency
   --  threshold.
   --  - For low/high-pass filters, it increases or decreases frequencies at the cutoff_hz frequency threshold.
   function Get_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   --  Gain of the frequencies affected by the filter. This property is only available for
   --  AudioEffectLowShelfFilter and AudioEffectHighShelfFilter. Value can range from 0 to 4.
   procedure Set_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float);

   --  Gain of the frequencies affected by the filter. This property is only available for
   --  AudioEffectLowShelfFilter and AudioEffectHighShelfFilter. Value can range from 0 to 4.
   function Get_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   --  Steepness of the cutoff curve in dB per octave (twice the frequency above cutoff_hz, or half the frequency
   --  below cutoff_hz), also known as the "order" of the filter. Higher orders have a more aggressive cutoff.
   procedure Set_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Godot.AudioEffectFilter.FilterDB);

   --  Steepness of the cutoff curve in dB per octave (twice the frequency above cutoff_hz, or half the frequency
   --  below cutoff_hz), also known as the "order" of the filter. Higher orders have a more aggressive cutoff.
   function Get_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Godot.AudioEffectFilter.FilterDB;

   --  Make Extended, an Ada type derived from AudioEffectFilter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectFilter.AudioEffectFilter with private;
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
        (Extended, Name, "AudioEffectFilter", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.AudioEffectFilter;
