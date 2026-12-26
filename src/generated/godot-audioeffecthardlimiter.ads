--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectHardLimiter is

   type AudioEffectHardLimiter is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectHardLimiter, like AudioEffectHardLimiter.new () in GDScript.
   function Create return AudioEffectHardLimiter'Class;

   procedure Set_Ceiling_Db (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter; Ceiling : Float);

   function Get_Ceiling_Db (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter) return Float;

   procedure Set_Pre_Gain_Db (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter; Pre_Gain : Float);

   function Get_Pre_Gain_Db (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter) return Float;

   procedure Set_Release (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter; Release : Float);

   function Get_Release (Self : Godot.AudioEffectHardLimiter.AudioEffectHardLimiter) return Float;

   --  Make Extended, an Ada type derived from AudioEffectHardLimiter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectHardLimiter.AudioEffectHardLimiter with private;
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

end Godot.AudioEffectHardLimiter;
