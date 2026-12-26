--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Logger;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Logger.
package Godot.Virtuals.Logger is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Logger.Logger with private;
      Callback :
        access procedure
          (Self              : in out Extended;
           Function_Value    : Godot.GString;
           File              : Godot.GString;
           Line              : Integer;
           Code              : Godot.GString;
           Rationale         : Godot.GString;
           Editor_Notify     : Boolean;
           Error_Type        : Integer;
           Script_Backtraces : Godot.GArray);
   procedure Log_Error (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Logger.Logger with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Message : Godot.GString;
           Error   : Boolean);
   procedure Log_Message (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Logger;
