--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BaseButton;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of BaseButton.
package Godot.Virtuals.BaseButton is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.BaseButton.BaseButton with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Pressed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.BaseButton.BaseButton with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Toggled_On : Boolean);
   procedure Toggled (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.BaseButton;
