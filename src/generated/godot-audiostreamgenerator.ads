--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
limited with Godot.AudioStreamPlayback;

package Godot.AudioStreamGenerator is

   type AudioStreamGenerator is new Godot.AudioStream.AudioStream with null record;

   type AudioStreamGeneratorMixRate is
     (MIX_RATE_OUTPUT,
      MIX_RATE_INPUT,
      MIX_RATE_CUSTOM,
      MIX_RATE_MAX);
   for AudioStreamGeneratorMixRate use
     (MIX_RATE_OUTPUT => 0,
      MIX_RATE_INPUT => 1,
      MIX_RATE_CUSTOM => 2,
      MIX_RATE_MAX => 3);
   for AudioStreamGeneratorMixRate'Size use 64;

   --  A new AudioStreamGenerator, like AudioStreamGenerator.new () in GDScript.
   function Create return AudioStreamGenerator'Class;

   procedure Set_Mix_Rate (Self : Godot.AudioStreamGenerator.AudioStreamGenerator; Hz : Float);

   function Get_Mix_Rate (Self : Godot.AudioStreamGenerator.AudioStreamGenerator) return Float;

   procedure Set_Mix_Rate_Mode
     (Self : Godot.AudioStreamGenerator.AudioStreamGenerator;
      Mode : Godot.AudioStreamGenerator.AudioStreamGeneratorMixRate);

   function Get_Mix_Rate_Mode
     (Self : Godot.AudioStreamGenerator.AudioStreamGenerator)
     return Godot.AudioStreamGenerator.AudioStreamGeneratorMixRate;

   procedure Set_Buffer_Length (Self : Godot.AudioStreamGenerator.AudioStreamGenerator; Seconds : Float);

   function Get_Buffer_Length (Self : Godot.AudioStreamGenerator.AudioStreamGenerator) return Float;

   --  Make Extended, an Ada type derived from AudioStreamGenerator, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioStreamGenerator.AudioStreamGenerator with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioStreamGenerator;
