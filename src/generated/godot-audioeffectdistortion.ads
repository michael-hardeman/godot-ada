--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectDistortion is

   type AudioEffectDistortion is new Godot.AudioEffect.AudioEffect with null record;

   type Mode is
     (MODE_CLIP,
      MODE_ATAN,
      MODE_LOFI,
      MODE_OVERDRIVE,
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

   procedure Set_Mode
     (Self       : Godot.AudioEffectDistortion.AudioEffectDistortion;
      Mode_Value : Godot.AudioEffectDistortion.Mode);

   function Get_Mode
     (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Godot.AudioEffectDistortion.Mode;

   procedure Set_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Pre_Gain : Float);

   function Get_Pre_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   procedure Set_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Keep_Hf_Hz : Float);

   function Get_Keep_Hf_Hz (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   procedure Set_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Drive : Float);

   function Get_Drive (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   procedure Set_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion; Post_Gain : Float);

   function Get_Post_Gain (Self : Godot.AudioEffectDistortion.AudioEffectDistortion) return Float;

   --  Make Extended, an Ada type derived from AudioEffectDistortion, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectDistortion.AudioEffectDistortion with private;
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

end Godot.AudioEffectDistortion;
