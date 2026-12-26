--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectDelay is

   type AudioEffectDelay is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectDelay, like AudioEffectDelay.new () in GDScript.
   function Create return AudioEffectDelay'Class;

   procedure Set_Dry (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Dry (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_1_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean);

   function Is_Tap_1_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean;

   procedure Set_Tap_1_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_1_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_1_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_1_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_1_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_1_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_2_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean);

   function Is_Tap_2_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean;

   procedure Set_Tap_2_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_2_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_2_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_2_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Tap_2_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Tap_2_Pan (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Feedback_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Boolean);

   function Is_Feedback_Active (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Boolean;

   procedure Set_Feedback_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Feedback_Delay_Ms (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Feedback_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Feedback_Level_Db (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   procedure Set_Feedback_Lowpass (Self : Godot.AudioEffectDelay.AudioEffectDelay; Amount : Float);

   function Get_Feedback_Lowpass (Self : Godot.AudioEffectDelay.AudioEffectDelay) return Float;

   --  Make Extended, an Ada type derived from AudioEffectDelay, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectDelay.AudioEffectDelay with private;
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

end Godot.AudioEffectDelay;
