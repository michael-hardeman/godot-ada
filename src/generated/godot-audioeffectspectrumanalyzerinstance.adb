--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Godot.Virtuals.AudioEffectInstance;

package body Godot.AudioEffectSpectrumAnalyzerInstance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.AudioEffectSpectrumAnalyzerInstance.AudioEffectSpectrumAnalyzerInstance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Magnitude_For_Frequency_Range_Bind : Runtime.Method_Cache;

   function Get_Magnitude_For_Frequency_Range
     (Self    : Godot.AudioEffectSpectrumAnalyzerInstance.AudioEffectSpectrumAnalyzerInstance;
      From_Hz : Float;
      To_Hz   : Float;
      Mode    : Godot.AudioEffectSpectrumAnalyzerInstance.MagnitudeMode :=
        Godot.AudioEffectSpectrumAnalyzerInstance.MAGNITUDE_MAX)
     return Godot.Vector2 is
      From_Hz_Argument : aliased constant Long_Float := Long_Float (From_Hz);
      To_Hz_Argument : aliased constant Long_Float := Long_Float (To_Hz);
      Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.AudioEffectSpectrumAnalyzerInstance.MagnitudeMode'Enum_Rep (Mode);
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Magnitude_For_Frequency_Range_Bind, "AudioEffectSpectrumAnalyzerInstance",
         "get_magnitude_for_frequency_range", 797993915, Runtime.Not_Null (Godot.Handle (Self)),
         [From_Hz_Argument'Address, To_Hz_Argument'Address, Mode_Argument'Address], Result'Address);
      return Result;
   end Get_Magnitude_For_Frequency_Range;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Process_Callback :
        access procedure
          (Self         : in out Extended;
           Src_Buffer   : System.Address;
           R_Dst_Buffer : System.Address;
           Frame_Count  : Integer) := Process;
      procedure Process_Thunk
        is new Godot.Virtuals.AudioEffectInstance.Process
          (Extended, Process_Callback);
      Process_Silence_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Process_Silence;
      procedure Process_Silence_Thunk
        is new Godot.Virtuals.AudioEffectInstance.Process_Silence
          (Extended, Process_Silence_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Process /= null then
            Shared.Add_Virtual ("_process", Process_Thunk'Unrestricted_Access);
         end if;
         if Process_Silence /= null then
            Shared.Add_Virtual ("_process_silence", Process_Silence_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("AudioEffectSpectrumAnalyzerInstance",
        Godot.AudioEffectSpectrumAnalyzerInstance.AudioEffectSpectrumAnalyzerInstance'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.AudioEffectSpectrumAnalyzerInstance;
