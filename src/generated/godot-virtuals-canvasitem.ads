--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CanvasItem;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CanvasItem.
package Godot.Virtuals.CanvasItem is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CanvasItem.CanvasItem with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Draw (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CanvasItem;
