--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectAmplify is

   type AudioEffectAmplify is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectAmplify, like AudioEffectAmplify.new () in GDScript.
   function Create return AudioEffectAmplify'Class;

   procedure Set_Volume_Db (Self : Godot.AudioEffectAmplify.AudioEffectAmplify; Volume : Float);

   function Get_Volume_Db (Self : Godot.AudioEffectAmplify.AudioEffectAmplify) return Float;

   procedure Set_Volume_Linear (Self : Godot.AudioEffectAmplify.AudioEffectAmplify; Volume : Float);

   function Get_Volume_Linear (Self : Godot.AudioEffectAmplify.AudioEffectAmplify) return Float;

   --  Make Extended, an Ada type derived from AudioEffectAmplify, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectAmplify.AudioEffectAmplify with private;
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

end Godot.AudioEffectAmplify;
