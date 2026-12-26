--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ResourceImporter;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of ResourceImporter.
package Godot.Virtuals.ResourceImporter is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.ResourceImporter.ResourceImporter with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Godot.PackedStringArray;
   procedure Get_Build_Dependencies (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.ResourceImporter;
