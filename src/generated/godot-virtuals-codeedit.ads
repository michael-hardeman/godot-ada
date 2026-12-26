--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CodeEdit;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CodeEdit.
package Godot.Virtuals.CodeEdit is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CodeEdit.CodeEdit with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Replace : Boolean);
   procedure Confirm_Code_Completion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CodeEdit.CodeEdit with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Force : Boolean);
   procedure Request_Code_Completion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CodeEdit.CodeEdit with private;
      Callback :
        access function
          (Self       : in out Extended;
           Candidates : Godot.GArray)
          return Godot.GArray;
   procedure Filter_Code_Completion_Candidates (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CodeEdit;
