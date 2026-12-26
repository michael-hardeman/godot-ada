--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorProperty;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorProperty.
package Godot.Virtuals.EditorProperty is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorProperty.EditorProperty with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Update_Property (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorProperty.EditorProperty with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Read_Only : Boolean);
   procedure Set_Read_Only (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorProperty;
