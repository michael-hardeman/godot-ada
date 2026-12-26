--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectLimiter is

   type AudioEffectLimiter is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectLimiter, like AudioEffectLimiter.new () in GDScript.
   function Create return AudioEffectLimiter'Class;

   procedure Set_Ceiling_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Ceiling : Float);

   function Get_Ceiling_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float;

   procedure Set_Threshold_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Threshold : Float);

   function Get_Threshold_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float;

   procedure Set_Soft_Clip_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Soft_Clip : Float);

   function Get_Soft_Clip_Db (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float;

   procedure Set_Soft_Clip_Ratio (Self : Godot.AudioEffectLimiter.AudioEffectLimiter; Soft_Clip : Float);

   function Get_Soft_Clip_Ratio (Self : Godot.AudioEffectLimiter.AudioEffectLimiter) return Float;

   --  Make Extended, an Ada type derived from AudioEffectLimiter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectLimiter.AudioEffectLimiter with private;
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

end Godot.AudioEffectLimiter;
