--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioStream;
with Godot.AudioStreamPlayback;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of AudioStream.
package Godot.Virtuals.AudioStream is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioStreamPlayback.AudioStreamPlayback'Class;
   procedure Instantiate_Playback (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Stream_Name (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Get_Length (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Monophonic (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Long_Float;
   procedure Get_Bpm (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Beat_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Dictionary;
   procedure Get_Tags (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GArray;
   procedure Get_Parameter_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Has_Loop (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.AudioStream.AudioStream with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Bar_Beats (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.AudioStream;
