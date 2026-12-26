--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CameraFeed;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of CameraFeed.
package Godot.Virtuals.CameraFeed is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Activate_Feed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Deactivate_Feed (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Callback :
        access function
          (Self       : in out Extended;
           Index      : Integer;
           Parameters : Godot.Dictionary)
          return Boolean;
   procedure Set_Format (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.CameraFeed.CameraFeed with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Formats (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.CameraFeed;
