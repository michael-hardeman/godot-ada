--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerPeer;
with Godot.MultiplayerPeerExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of MultiplayerPeerExtension.
package Godot.Virtuals.MultiplayerPeerExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error;
   procedure Get_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error;
   procedure Put_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Available_Packet_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Max_Packet_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray;
   procedure Get_Packet_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Buffer : Godot.PackedByteArray)
          return Godot.Global_Scope.Error;
   procedure Put_Packet_Script (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Packet_Channel (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode;
   procedure Get_Packet_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self    : in out Extended;
           Channel : Integer);
   procedure Set_Transfer_Channel (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Transfer_Channel (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Mode : Godot.MultiplayerPeer.TransferMode);
   procedure Set_Transfer_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode;
   procedure Get_Transfer_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended;
           Peer : Integer);
   procedure Set_Target_Peer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Packet_Peer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Server (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Poll (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Close (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self  : in out Extended;
           Peer  : Integer;
           Force : Boolean);
   procedure Disconnect_Peer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Unique_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean);
   procedure Set_Refuse_New_Connections (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Refusing_New_Connections (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Server_Relay_Supported (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.ConnectionStatus;
   procedure Get_Connection_Status (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.MultiplayerPeerExtension;
