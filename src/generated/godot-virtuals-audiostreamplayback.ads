--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlayback;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AudioStreamPlayback.
package Godot.Virtuals.AudioStreamPlayback is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           From_Pos : Long_Float);
   procedure Start (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Stop (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Playing (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Loop_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Get_Playback_Position (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access procedure
          (Self     : in out Extended;
           Position : Long_Float);
   procedure Seek (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access function
          (Self       : in out Extended;
           Buffer     : System.Address;
           Rate_Scale : Float;
           Frames     : Integer)
          return Integer;
   procedure Mix (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Tag_Used_Streams (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Name  : Godot.StringName;
           Value : Godot.Variant);
   procedure Set_Parameter (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlayback.AudioStreamPlayback with private;
      Callback :
        access function
          (Self : in out Extended;
           Name : Godot.StringName)
          return Godot.Variant;
   procedure Get_Parameter (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AudioStreamPlayback;
