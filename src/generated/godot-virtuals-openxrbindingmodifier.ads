--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRBindingModifier;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of OpenXRBindingModifier.
package Godot.Virtuals.OpenXRBindingModifier is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.OpenXRBindingModifier.OpenXRBindingModifier with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Description (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRBindingModifier.OpenXRBindingModifier with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray;
   procedure Get_Ip_Modification (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.OpenXRBindingModifier;
