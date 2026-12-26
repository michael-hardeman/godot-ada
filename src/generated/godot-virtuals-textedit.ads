--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.TextEdit;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of TextEdit.
package Godot.Virtuals.TextEdit is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self         : in out Extended;
           Unicode_Char : Integer;
           Caret_Index  : Integer);
   procedure Handle_Unicode_Input (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer);
   procedure Backspace (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer);
   procedure Cut (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer);
   procedure Copy (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer);
   procedure Paste (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.TextEdit.TextEdit with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Caret_Index : Integer);
   procedure Paste_Primary_Clipboard (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.TextEdit;
