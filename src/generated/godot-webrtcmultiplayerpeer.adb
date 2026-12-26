--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.WebRTCPeerConnection;
with Interfaces;
with System;

package body Godot.WebRTCMultiplayerPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebRTCMultiplayerPeer'Class is
   begin
      return WebRTCMultiplayerPeer'Class (Runtime.Construct_Object ("WebRTCMultiplayerPeer",
        WebRTCMultiplayerPeer'Tag));
   end Create;

   Create_Server_Bind : Runtime.Method_Cache;

   function Create_Server
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Server_Bind, "WebRTCMultiplayerPeer", "create_server", 2865356025,
         Runtime.Not_Null (Godot.Handle (Self)), [Channels_Config.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Server;

   procedure Create_Server
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Channels_Config : Godot.GArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Server (Self => Self,
        Channels_Config => Channels_Config);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCMultiplayerPeer.create_server: " & Status_Of_Call'Image;
      end if;
   end Create_Server;

   Create_Client_Bind : Runtime.Method_Cache;

   function Create_Client
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Client_Bind, "WebRTCMultiplayerPeer", "create_client", 2641732907,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address, Channels_Config.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Client;

   procedure Create_Client
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Client (Self => Self, Peer_Id => Peer_Id,
        Channels_Config => Channels_Config);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCMultiplayerPeer.create_client: " & Status_Of_Call'Image;
      end if;
   end Create_Client;

   Create_Mesh_Bind : Runtime.Method_Cache;

   function Create_Mesh
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Mesh_Bind, "WebRTCMultiplayerPeer", "create_mesh", 2641732907,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address, Channels_Config.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Mesh;

   procedure Create_Mesh
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Mesh (Self => Self, Peer_Id => Peer_Id,
        Channels_Config => Channels_Config);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCMultiplayerPeer.create_mesh: " & Status_Of_Call'Image;
      end if;
   end Create_Mesh;

   Add_Peer_Bind : Runtime.Method_Cache;

   function Add_Peer
     (Self                : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer                : Godot.WebRTCPeerConnection.WebRTCPeerConnection'Class;
      Peer_Id             : Integer;
      Unreliable_Lifetime : Integer := 1) return Godot.Global_Scope.Error is
      Peer_Argument : aliased constant System.Address := Godot.Handle (Peer);
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Unreliable_Lifetime_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Unreliable_Lifetime);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Peer_Bind, "WebRTCMultiplayerPeer", "add_peer", 4078953270,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Argument'Address, Peer_Id_Argument'Address,
         Unreliable_Lifetime_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Peer;

   procedure Add_Peer
     (Self                : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer                : Godot.WebRTCPeerConnection.WebRTCPeerConnection'Class;
      Peer_Id             : Integer;
      Unreliable_Lifetime : Integer := 1) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Peer (Self => Self, Peer => Peer, Peer_Id => Peer_Id,
        Unreliable_Lifetime => Unreliable_Lifetime);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCMultiplayerPeer.add_peer: " & Status_Of_Call'Image;
      end if;
   end Add_Peer;

   Remove_Peer_Bind : Runtime.Method_Cache;

   procedure Remove_Peer (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer; Peer_Id : Integer) is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
   begin
      Runtime.Call (Remove_Peer_Bind, "WebRTCMultiplayerPeer", "remove_peer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address], System.Null_Address);
   end Remove_Peer;

   Has_Peer_Bind : Runtime.Method_Cache;

   function Has_Peer (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer; Peer_Id : Integer) return Boolean is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Peer_Bind, "WebRTCMultiplayerPeer", "has_peer", 3067735520,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address], Result'Address);
      return Result /= 0;
   end Has_Peer;

   Get_Peer_Bind : Runtime.Method_Cache;

   function Get_Peer
     (Self    : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id : Integer) return Godot.Dictionary is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Peer_Bind, "WebRTCMultiplayerPeer", "get_peer", 3554694381,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Peer;

   Get_Peers_Bind : Runtime.Method_Cache;

   function Get_Peers (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Peers_Bind, "WebRTCMultiplayerPeer", "get_peers", 2382534195,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Peers;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCMultiplayerPeer", Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WebRTCMultiplayerPeer;
