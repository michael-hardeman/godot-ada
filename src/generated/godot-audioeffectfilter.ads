--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectFilter is

   type AudioEffectFilter is new Godot.AudioEffect.AudioEffect with null record;

   type FilterDB is
     (FILTER_6DB,
      FILTER_12DB,
      FILTER_18DB,
      FILTER_24DB);
   for FilterDB use
     (FILTER_6DB => 0,
      FILTER_12DB => 1,
      FILTER_18DB => 2,
      FILTER_24DB => 3);
   for FilterDB'Size use 64;

   --  A new AudioEffectFilter, like AudioEffectFilter.new () in GDScript.
   function Create return AudioEffectFilter'Class;

   procedure Set_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter; Freq : Float);

   function Get_Cutoff (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   procedure Set_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float);

   function Get_Resonance (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   procedure Set_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Float);

   function Get_Gain (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Float;

   procedure Set_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter; Amount : Godot.AudioEffectFilter.FilterDB);

   function Get_Db (Self : Godot.AudioEffectFilter.AudioEffectFilter) return Godot.AudioEffectFilter.FilterDB;

   --  Make Extended, an Ada type derived from AudioEffectFilter, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectFilter.AudioEffectFilter with private;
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

end Godot.AudioEffectFilter;
