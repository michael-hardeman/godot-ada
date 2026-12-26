--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectChorus is

   type AudioEffectChorus is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectChorus, like AudioEffectChorus.new () in GDScript.
   function Create return AudioEffectChorus'Class;

   procedure Set_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voices : Integer);

   function Get_Voice_Count (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Integer;

   procedure Set_Voice_Delay_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Delay_Ms  : Float);

   function Get_Voice_Delay_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Voice_Rate_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Rate_Hz   : Float);

   function Get_Voice_Rate_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Voice_Depth_Ms
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Depth_Ms  : Float);

   function Get_Voice_Depth_Ms (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Voice_Level_Db
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Level_Db  : Float);

   function Get_Voice_Level_Db (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Voice_Cutoff_Hz
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Cutoff_Hz : Float);

   function Get_Voice_Cutoff_Hz (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Voice_Pan
     (Self      : Godot.AudioEffectChorus.AudioEffectChorus;
      Voice_Idx : Integer;
      Pan       : Float);

   function Get_Voice_Pan (Self : Godot.AudioEffectChorus.AudioEffectChorus; Voice_Idx : Integer) return Float;

   procedure Set_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float);

   function Get_Wet (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float;

   procedure Set_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus; Amount : Float);

   function Get_Dry (Self : Godot.AudioEffectChorus.AudioEffectChorus) return Float;

   --  Make Extended, an Ada type derived from AudioEffectChorus, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectChorus.AudioEffectChorus with private;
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

end Godot.AudioEffectChorus;
