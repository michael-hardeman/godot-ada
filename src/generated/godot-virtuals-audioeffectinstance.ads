--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffectInstance;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AudioEffectInstance.
package Godot.Virtuals.AudioEffectInstance is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AudioEffectInstance.AudioEffectInstance with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Src_Buffer   : System.Address;
           R_Dst_Buffer : System.Address;
           Frame_Count  : Integer);
   procedure Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioEffectInstance.AudioEffectInstance with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Process_Silence (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AudioEffectInstance;
