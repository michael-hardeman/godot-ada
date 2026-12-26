--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeerExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PacketPeerExtension.
package Godot.Virtuals.PacketPeerExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PacketPeerExtension.PacketPeerExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error;
   procedure Get_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PacketPeerExtension.PacketPeerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error;
   procedure Put_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PacketPeerExtension.PacketPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Available_Packet_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PacketPeerExtension.PacketPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Max_Packet_Size (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PacketPeerExtension;
