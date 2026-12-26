--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectPhaser is

   type AudioEffectPhaser is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectPhaser, like AudioEffectPhaser.new () in GDScript.
   function Create return AudioEffectPhaser'Class;

   procedure Set_Range_Min_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float);

   function Get_Range_Min_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float;

   procedure Set_Range_Max_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float);

   function Get_Range_Max_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float;

   procedure Set_Rate_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Hz : Float);

   function Get_Rate_Hz (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float;

   procedure Set_Feedback (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Fbk : Float);

   function Get_Feedback (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float;

   procedure Set_Depth (Self : Godot.AudioEffectPhaser.AudioEffectPhaser; Depth : Float);

   function Get_Depth (Self : Godot.AudioEffectPhaser.AudioEffectPhaser) return Float;

   --  Make Extended, an Ada type derived from AudioEffectPhaser, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectPhaser.AudioEffectPhaser with private;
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

end Godot.AudioEffectPhaser;
