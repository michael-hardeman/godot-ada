--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRStructureBase;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of OpenXRStructureBase.
package Godot.Virtuals.OpenXRStructureBase is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.OpenXRStructureBase.OpenXRStructureBase with private;
      Callback :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64;
   procedure Get_Header (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.OpenXRStructureBase;
