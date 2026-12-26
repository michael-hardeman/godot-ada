--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.WebRTCDataChannel;
with Godot.WebRTCDataChannelExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of WebRTCDataChannelExtension.
package Godot.Virtuals.WebRTCDataChannelExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error;
   procedure Get_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error;
   procedure Put_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Available_Packet_Count (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Max_Packet_Size (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error;
   procedure Poll (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Close (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           Write_Mode : Godot.WebRTCDataChannel.WriteMode);
   procedure Set_Write_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.WriteMode;
   procedure Get_Write_Mode (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Was_String_Packet (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCDataChannel.ChannelState;
   procedure Get_Ready_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Label (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Ordered (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Max_Packet_Life_Time (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Max_Retransmits (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Protocol (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Boolean;
   procedure Is_Negotiated (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCDataChannelExtension.WebRTCDataChannelExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Buffered_Amount (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.WebRTCDataChannelExtension;
