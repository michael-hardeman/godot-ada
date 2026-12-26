--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Container;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Container.
package Godot.Virtuals.Container is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Container.Container with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array;
   procedure Get_Allowed_Size_Flags_Horizontal (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Container.Container with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array;
   procedure Get_Allowed_Size_Flags_Vertical (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Container;
