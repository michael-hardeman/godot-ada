--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.OpenXRSpatialComponentData;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of OpenXRSpatialComponentData.
package Godot.Virtuals.OpenXRSpatialComponentData is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Capacity : Interfaces.Unsigned_32);
   procedure Set_Capacity (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_64;
   procedure Get_Component_Type (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.OpenXRSpatialComponentData.OpenXRSpatialComponentData with private;
      Callback :
        access function
          (Self : in out Extended;
           Next : Interfaces.Unsigned_64)
          return Interfaces.Unsigned_64;
   procedure Get_Structure_Data (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.OpenXRSpatialComponentData;
