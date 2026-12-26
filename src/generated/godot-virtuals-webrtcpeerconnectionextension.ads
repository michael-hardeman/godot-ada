--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.WebRTCDataChannel;
with Godot.WebRTCPeerConnection;
with Godot.WebRTCPeerConnectionExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of WebRTCPeerConnectionExtension.
package Godot.Virtuals.WebRTCPeerConnectionExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.ConnectionState;
   procedure Get_Connection_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.GatheringState;
   procedure Get_Gathering_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.WebRTCPeerConnection.SignalingState;
   procedure Get_Signaling_State (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Config : Godot.Dictionary)
          return Godot.Global_Scope.Error;
   procedure Initialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Label  : Godot.GString;
           Config : Godot.Dictionary)
          return Godot.WebRTCDataChannel.WebRTCDataChannel'Class;
   procedure Create_Data_Channel (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error;
   procedure Create_Offer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error;
   procedure Set_Remote_Description (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           Type_Value : Godot.GString;
           Sdp        : Godot.GString)
          return Godot.Global_Scope.Error;
   procedure Set_Local_Description (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self            : in out Extended;
           Sdp_Mid_Name    : Godot.GString;
           Sdp_Mline_Index : Integer;
           Sdp_Name        : Godot.GString)
          return Godot.Global_Scope.Error;
   procedure Add_Ice_Candidate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error;
   procedure Poll (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.WebRTCPeerConnectionExtension.WebRTCPeerConnectionExtension with private;
      Callback :
        access procedure
          (Self : in out Extended);
   procedure Close (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.WebRTCPeerConnectionExtension;
