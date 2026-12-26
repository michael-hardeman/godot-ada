--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GRange;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Range.
package Godot.Virtuals.GRange is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.GRange.GRange with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           New_Value : Long_Float);
   procedure Value_Changed (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.GRange;
