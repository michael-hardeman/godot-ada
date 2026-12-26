--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisualInstance3D;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of VisualInstance3D.
package Godot.Virtuals.VisualInstance3D is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.VisualInstance3D.VisualInstance3D with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.AABB;
   procedure Get_Aabb (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.VisualInstance3D;
