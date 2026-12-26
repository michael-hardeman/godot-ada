--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CharFXTransform;
with Godot.RichTextEffect;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of RichTextEffect.
package Godot.Virtuals.RichTextEffect is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.RichTextEffect.RichTextEffect with private;
      Callback :
        access function
          (Self    : in out Extended;
           Char_Fx : Godot.CharFXTransform.CharFXTransform'Class)
          return Boolean;
   procedure Process_Custom_Fx (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.RichTextEffect;
