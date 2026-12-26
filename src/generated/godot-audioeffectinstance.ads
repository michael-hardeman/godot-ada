--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with System;

package Godot.AudioEffectInstance is

   type AudioEffectInstance is new Godot.RefCounted.RefCounted with null record;

   --  A new AudioEffectInstance, like AudioEffectInstance.new () in GDScript.
   function Create return AudioEffectInstance'Class;

   --  Make Extended, an Ada type derived from AudioEffectInstance, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AudioEffectInstance.AudioEffectInstance with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process :
        access procedure
          (Self         : in out Extended;
           Src_Buffer   : System.Address;
           R_Dst_Buffer : System.Address;
           Frame_Count  : Integer) := null;
      Process_Silence :
        access function
          (Self : in out Extended)
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.AudioEffectInstance;
