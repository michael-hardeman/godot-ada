--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialCapabilityConfigurationBaseHeader;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of
--  OpenXRSpatialCapabilityConfigurationBaseHeader.
package Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
        with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Valid_Configuration (Instance, Arguments, Result : System.Address);

   generic
      type Extended
        is new Godot.OpenXRSpatialCapabilityConfigurationBaseHeader.OpenXRSpatialCapabilityConfigurationBaseHeader
        with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64;
   procedure Get_Configuration (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.OpenXRSpatialCapabilityConfigurationBaseHeader;
