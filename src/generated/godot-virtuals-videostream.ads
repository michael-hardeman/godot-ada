--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VideoStream;
with Godot.VideoStreamPlayback;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of VideoStream.
package Godot.Virtuals.VideoStream is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.VideoStream.VideoStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.VideoStreamPlayback.VideoStreamPlayback'Class;
   procedure Instantiate_Playback (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.VideoStream;
