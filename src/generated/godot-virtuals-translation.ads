--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Translation;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of Translation.
package Godot.Virtuals.Translation is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.Translation.Translation with private;
      Callback :
        access function
          (Self               : in out Extended;
           Src_Message        : Godot.StringName;
           Src_Plural_Message : Godot.StringName;
           N                  : Integer;
           Context            : Godot.StringName)
          return Godot.StringName;
   procedure Get_Plural_Message (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.Translation.Translation with private;
      Callback :
        access function
          (Self        : in out Extended;
           Src_Message : Godot.StringName;
           Context     : Godot.StringName)
          return Godot.StringName;
   procedure Get_Message (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.Translation;
