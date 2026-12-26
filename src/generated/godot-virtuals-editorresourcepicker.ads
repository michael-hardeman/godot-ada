--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.EditorResourcePicker;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of EditorResourcePicker.
package Godot.Virtuals.EditorResourcePicker is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.EditorResourcePicker.EditorResourcePicker with private;
      Callback :
        access procedure
          (Self      : in out Extended;
           Menu_Node : Godot.Object.Object'Class);
   procedure Set_Create_Options (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.EditorResourcePicker.EditorResourcePicker with private;
      Callback :
        access function
          (Self : in out Extended;
           Id   : Integer)
          return Boolean;
   procedure Handle_Menu_Selected (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.EditorResourcePicker;
