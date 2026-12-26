--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStreamPlaybackResampled;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AudioStreamPlaybackResampled.
package Godot.Virtuals.AudioStreamPlaybackResampled is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AudioStreamPlaybackResampled.AudioStreamPlaybackResampled with private;
      Callback :
        access function
          (Self        : in out Extended;
           Dst_Buffer  : System.Address;
           Frame_Count : Integer)
          return Integer;
   procedure Mix_Resampled (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStreamPlaybackResampled.AudioStreamPlaybackResampled with private;
      Callback :
        access function
          (Self : in out Extended)
          return Float;
   procedure Get_Stream_Sampling_Rate (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AudioStreamPlaybackResampled;
