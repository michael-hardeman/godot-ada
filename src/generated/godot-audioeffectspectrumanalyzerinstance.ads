--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with System;

package Godot.AudioEffectSpectrumAnalyzerInstance is

   type AudioEffectSpectrumAnalyzerInstance is new Godot.AudioEffectInstance.AudioEffectInstance with null record;

   type MagnitudeMode is
     (MAGNITUDE_AVERAGE,
      MAGNITUDE_MAX);
   for MagnitudeMode use
     (MAGNITUDE_AVERAGE => 0,
      MAGNITUDE_MAX => 1);
   for MagnitudeMode'Size use 64;

   function Get_Magnitude_For_Frequency_Range
     (Self    : Godot.AudioEffectSpectrumAnalyzerInstance.AudioEffectSpectrumAnalyzerInstance;
      From_Hz : Float;
      To_Hz   : Float;
      Mode    : Godot.AudioEffectSpectrumAnalyzerInstance.MagnitudeMode :=
        Godot.AudioEffectSpectrumAnalyzerInstance.MAGNITUDE_MAX)
     return Godot.Vector2;

   --  Make Extended, an Ada type derived from AudioEffectSpectrumAnalyzerInstance, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectSpectrumAnalyzerInstance.AudioEffectSpectrumAnalyzerInstance with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self         : in out Extended;
           Src_Buffer   : System.Address;
           R_Dst_Buffer : System.Address;
           Frame_Count  : Integer) := null;
      Process_Silence :
        access function
          (Self : in out Extended)
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioEffectSpectrumAnalyzerInstance;
