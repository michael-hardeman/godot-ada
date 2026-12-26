--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectCompressor is

   type AudioEffectCompressor is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectCompressor, like AudioEffectCompressor.new () in GDScript.
   function Create return AudioEffectCompressor'Class;

   procedure Set_Threshold (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Threshold : Float);

   function Get_Threshold (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Ratio (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Ratio : Float);

   function Get_Ratio (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Gain (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Gain : Float);

   function Get_Gain (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Attack_Us (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Attack_Us : Float);

   function Get_Attack_Us (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Release_Ms (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Release_Ms : Float);

   function Get_Release_Ms (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Mix (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Mix : Float);

   function Get_Mix (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Float;

   procedure Set_Sidechain (Self : Godot.AudioEffectCompressor.AudioEffectCompressor; Sidechain : Godot.StringName);

   function Get_Sidechain (Self : Godot.AudioEffectCompressor.AudioEffectCompressor) return Godot.StringName;

   --  Make Extended, an Ada type derived from AudioEffectCompressor, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectCompressor.AudioEffectCompressor with private;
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

end Godot.AudioEffectCompressor;
