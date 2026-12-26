--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AudioServer;
with Godot.Global_Scope;
with Godot.Image;
with Godot.MovieWriter;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of MovieWriter.
package Godot.Virtuals.MovieWriter is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Interfaces.Unsigned_32;
   procedure Get_Audio_Mix_Rate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.AudioServer.SpeakerMode;
   procedure Get_Audio_Speaker_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self : in out Extended;
           Path : Godot.GString)
          return Boolean;
   procedure Handles_File (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Supported_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self       : in out Extended;
           Movie_Size : Godot.Vector2i;
           Fps        : Interfaces.Unsigned_32;
           Base_Path  : Godot.GString)
          return Godot.Global_Scope.Error;
   procedure Write_Begin (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access function
          (Self              : in out Extended;
           Frame_Image       : Godot.Image.Image'Class;
           Audio_Frame_Block : System.Address)
          return Godot.Global_Scope.Error;
   procedure Write_Frame (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MovieWriter.MovieWriter with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Write_End (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.MovieWriter;
