--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Texture2D;
with Godot.VideoStreamPlayback;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of VideoStreamPlayback.
package Godot.Virtuals.VideoStreamPlayback is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Stop (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Play (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Playing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Paused : Boolean);
   procedure Set_Paused (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Paused (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Get_Length (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Get_Playback_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Time : Long_Float);
   procedure Seek (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Idx  : Integer);
   procedure Set_Audio_Track (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Texture2D.Texture2D'Class;
   procedure Get_Texture (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float);
   procedure Update (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Channels (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.VideoStreamPlayback.VideoStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Mix_Rate (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.VideoStreamPlayback;
