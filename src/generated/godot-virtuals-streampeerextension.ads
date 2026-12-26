--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeerExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of StreamPeerExtension.
package Godot.Virtuals.StreamPeerExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error;
   procedure Get_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error;
   procedure Get_Partial_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error;
   procedure Put_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error;
   procedure Put_Partial_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Available_Bytes (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.StreamPeerExtension;
