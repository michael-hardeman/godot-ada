--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorScript;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorScript.
package Godot.Virtuals.EditorScript is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorScript.EditorScript with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Run (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorScript;
