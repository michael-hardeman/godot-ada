--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MainLoop;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of MainLoop.
package Godot.Virtuals.MainLoop is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Initialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
      Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean;
   procedure Physics_Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
      Callback :
        access function
          (Self        : in out Extended;
           Delta_Value : Long_Float)
          return Boolean;
   procedure Process (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MainLoop.MainLoop with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Finalize (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.MainLoop;
