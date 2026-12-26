--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectReverb is

   type AudioEffectReverb is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectReverb, like AudioEffectReverb.new () in GDScript.
   function Create return AudioEffectReverb'Class;

   procedure Set_Predelay_Msec (Self : Godot.AudioEffectReverb.AudioEffectReverb; Msec : Float);

   function Get_Predelay_Msec (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Predelay_Feedback (Self : Godot.AudioEffectReverb.AudioEffectReverb; Feedback : Float);

   function Get_Predelay_Feedback (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Room_Size (Self : Godot.AudioEffectReverb.AudioEffectReverb; Size : Float);

   function Get_Room_Size (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Damping (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float);

   function Get_Damping (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Spread (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float);

   function Get_Spread (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Dry (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float);

   function Get_Dry (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Wet (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float);

   function Get_Wet (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   procedure Set_Hpf (Self : Godot.AudioEffectReverb.AudioEffectReverb; Amount : Float);

   function Get_Hpf (Self : Godot.AudioEffectReverb.AudioEffectReverb) return Float;

   --  Make Extended, an Ada type derived from AudioEffectReverb, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectReverb.AudioEffectReverb with private;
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

end Godot.AudioEffectReverb;
