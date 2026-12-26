--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectPitchShift is

   type AudioEffectPitchShift is new Godot.AudioEffect.AudioEffect with null record;

   type FFTSize is
     (FFT_SIZE_256,
      FFT_SIZE_512,
      FFT_SIZE_1024,
      FFT_SIZE_2048,
      FFT_SIZE_4096,
      FFT_SIZE_MAX);
   for FFTSize use
     (FFT_SIZE_256 => 0,
      FFT_SIZE_512 => 1,
      FFT_SIZE_1024 => 2,
      FFT_SIZE_2048 => 3,
      FFT_SIZE_4096 => 4,
      FFT_SIZE_MAX => 5);
   for FFTSize'Size use 64;

   --  A new AudioEffectPitchShift, like AudioEffectPitchShift.new () in GDScript.
   function Create return AudioEffectPitchShift'Class;

   procedure Set_Pitch_Scale (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift; Rate : Float);

   function Get_Pitch_Scale (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Float;

   procedure Set_Oversampling (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift; Amount : Integer);

   function Get_Oversampling (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Integer;

   procedure Set_Fft_Size
     (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift;
      Size : Godot.AudioEffectPitchShift.FFTSize);

   function Get_Fft_Size
     (Self : Godot.AudioEffectPitchShift.AudioEffectPitchShift) return Godot.AudioEffectPitchShift.FFTSize;

   --  Make Extended, an Ada type derived from AudioEffectPitchShift, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectPitchShift.AudioEffectPitchShift with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Instantiate :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class := null;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioEffectPitchShift;
