--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PrimitiveMesh;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PrimitiveMesh.
package Godot.Virtuals.PrimitiveMesh is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PrimitiveMesh.PrimitiveMesh with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Create_Mesh_Array (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PrimitiveMesh;
