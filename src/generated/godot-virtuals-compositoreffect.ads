--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CompositorEffect;
with Godot.RenderData;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CompositorEffect.
package Godot.Virtuals.CompositorEffect is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CompositorEffect.CompositorEffect with private;
      Callback :
        access procedure
          (Self                 : in out Extended;
           Effect_Callback_Type : Integer;
           Render_Data          : Godot.RenderData.RenderData'Class);
   procedure Render_Callback (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CompositorEffect;
