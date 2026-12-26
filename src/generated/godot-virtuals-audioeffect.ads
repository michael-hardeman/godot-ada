--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioEffect;
with Godot.AudioEffectInstance;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AudioEffect.
package Godot.Virtuals.AudioEffect is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AudioEffect.AudioEffect with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioEffectInstance.AudioEffectInstance'Class;
   procedure Instantiate (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AudioEffect;
