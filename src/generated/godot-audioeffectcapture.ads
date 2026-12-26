--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
limited with Godot.AudioEffectInstance;

package Godot.AudioEffectCapture is

   type AudioEffectCapture is new Godot.AudioEffect.AudioEffect with null record;

   --  A new AudioEffectCapture, like AudioEffectCapture.new () in GDScript.
   function Create return AudioEffectCapture'Class;

   function Can_Get_Buffer (Self : Godot.AudioEffectCapture.AudioEffectCapture; Frames : Integer) return Boolean;

   function Get_Buffer
     (Self   : Godot.AudioEffectCapture.AudioEffectCapture;
      Frames : Integer) return Godot.PackedVector2Array;

   procedure Clear_Buffer (Self : Godot.AudioEffectCapture.AudioEffectCapture);

   procedure Set_Buffer_Length (Self : Godot.AudioEffectCapture.AudioEffectCapture; Buffer_Length_Seconds : Float);

   function Get_Buffer_Length (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Float;

   function Get_Frames_Available (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Integer;

   function Get_Discarded_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Long_Long_Integer;

   function Get_Buffer_Length_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Integer;

   function Get_Pushed_Frames (Self : Godot.AudioEffectCapture.AudioEffectCapture) return Long_Long_Integer;

   --  Make Extended, an Ada type derived from AudioEffectCapture, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectCapture.AudioEffectCapture with private;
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

end Godot.AudioEffectCapture;
