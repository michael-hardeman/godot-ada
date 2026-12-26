--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.InputEvent;
with Godot.SubViewportContainer;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of SubViewportContainer.
package Godot.Virtuals.SubViewportContainer is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.SubViewportContainer.SubViewportContainer with private;
      Callback :
        access function
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class)
          return Boolean;
   procedure Propagate_Input_Event (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.SubViewportContainer;
