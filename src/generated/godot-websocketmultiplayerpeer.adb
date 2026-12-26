--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.TLSOptions;
with Godot.WebSocketPeer;
with Interfaces;
with System;

package body Godot.WebSocketMultiplayerPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebSocketMultiplayerPeer'Class is
   begin
      return WebSocketMultiplayerPeer'Class (Runtime.Construct_Object ("WebSocketMultiplayerPeer",
        WebSocketMultiplayerPeer'Tag));
   end Create;

   Create_Client_Bind : Runtime.Method_Cache;

   function Create_Client
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Tls_Client_Options_Argument : aliased constant System.Address := Godot.Handle (Tls_Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Client_Bind, "WebSocketMultiplayerPeer", "create_client", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Url.Value.Native'Address, Tls_Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Client;

   procedure Create_Client
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Client (Self => Self, Url => Url,
        Tls_Client_Options => Tls_Client_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketMultiplayerPeer.create_client: " & Status_Of_Call'Image;
      end if;
   end Create_Client;

   function Create_Client
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url  : Godot.GString) return Godot.Global_Scope.Error is
      Tls_Client_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Client_Bind, "WebSocketMultiplayerPeer", "create_client", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Url.Value.Native'Address, Tls_Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Client;

   procedure Create_Client (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer; Url : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Client (Self => Self, Url => Url);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketMultiplayerPeer.create_client: " & Status_Of_Call'Image;
      end if;
   end Create_Client;

   Create_Server_Bind : Runtime.Method_Cache;

   function Create_Server
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port               : Integer;
      Bind_Address       : Godot.GString := "*";
      Tls_Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Tls_Server_Options_Argument : aliased constant System.Address := Godot.Handle (Tls_Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Server_Bind, "WebSocketMultiplayerPeer", "create_server", 2400822951,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address, Bind_Address.Value.Native'Address,
         Tls_Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Server;

   procedure Create_Server
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port               : Integer;
      Bind_Address       : Godot.GString := "*";
      Tls_Server_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Server (Self => Self, Port => Port,
        Bind_Address => Bind_Address, Tls_Server_Options => Tls_Server_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketMultiplayerPeer.create_server: " & Status_Of_Call'Image;
      end if;
   end Create_Server;

   function Create_Server
     (Self         : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port         : Integer;
      Bind_Address : Godot.GString := "*") return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Tls_Server_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Server_Bind, "WebSocketMultiplayerPeer", "create_server", 2400822951,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address, Bind_Address.Value.Native'Address,
         Tls_Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Server;

   procedure Create_Server
     (Self         : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port         : Integer;
      Bind_Address : Godot.GString := "*") is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Server (Self => Self, Port => Port,
        Bind_Address => Bind_Address);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketMultiplayerPeer.create_server: " & Status_Of_Call'Image;
      end if;
   end Create_Server;

   Get_Peer_Bind : Runtime.Method_Cache;

   function Get_Peer
     (Self    : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Peer_Id : Integer) return Godot.WebSocketPeer.WebSocketPeer'Class is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Peer_Bind, "WebSocketMultiplayerPeer", "get_peer", 1381378851,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address], Result'Address);
      return Godot.WebSocketPeer.WebSocketPeer'Class (Runtime.Wrap (Result, Godot.WebSocketPeer.WebSocketPeer'Tag,
         Owned => True));
   end Get_Peer;

   Get_Peer_Address_Bind : Runtime.Method_Cache;

   function Get_Peer_Address
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Peer_Address_Bind, "WebSocketMultiplayerPeer", "get_peer_address", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Peer_Address;

   Get_Peer_Port_Bind : Runtime.Method_Cache;

   function Get_Peer_Port
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Integer is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Peer_Port_Bind, "WebSocketMultiplayerPeer", "get_peer_port", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Peer_Port;

   Get_Supported_Protocols_Bind : Runtime.Method_Cache;

   function Get_Supported_Protocols
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Supported_Protocols_Bind, "WebSocketMultiplayerPeer", "get_supported_protocols", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Protocols;

   Set_Supported_Protocols_Bind : Runtime.Method_Cache;

   procedure Set_Supported_Protocols
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Supported_Protocols_Bind, "WebSocketMultiplayerPeer", "set_supported_protocols", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Protocols.Value.Native'Address], System.Null_Address);
   end Set_Supported_Protocols;

   Get_Handshake_Headers_Bind : Runtime.Method_Cache;

   function Get_Handshake_Headers
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Handshake_Headers_Bind, "WebSocketMultiplayerPeer", "get_handshake_headers", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Handshake_Headers;

   Set_Handshake_Headers_Bind : Runtime.Method_Cache;

   procedure Set_Handshake_Headers
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Handshake_Headers_Bind, "WebSocketMultiplayerPeer", "set_handshake_headers", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Protocols.Value.Native'Address], System.Null_Address);
   end Set_Handshake_Headers;

   Get_Inbound_Buffer_Size_Bind : Runtime.Method_Cache;

   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Inbound_Buffer_Size_Bind, "WebSocketMultiplayerPeer", "get_inbound_buffer_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Inbound_Buffer_Size;

   Set_Inbound_Buffer_Size_Bind : Runtime.Method_Cache;

   procedure Set_Inbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer) is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
   begin
      Runtime.Call (Set_Inbound_Buffer_Size_Bind, "WebSocketMultiplayerPeer", "set_inbound_buffer_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], System.Null_Address);
   end Set_Inbound_Buffer_Size;

   Get_Outbound_Buffer_Size_Bind : Runtime.Method_Cache;

   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outbound_Buffer_Size_Bind, "WebSocketMultiplayerPeer", "get_outbound_buffer_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outbound_Buffer_Size;

   Set_Outbound_Buffer_Size_Bind : Runtime.Method_Cache;

   procedure Set_Outbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer) is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
   begin
      Runtime.Call (Set_Outbound_Buffer_Size_Bind, "WebSocketMultiplayerPeer", "set_outbound_buffer_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], System.Null_Address);
   end Set_Outbound_Buffer_Size;

   Get_Handshake_Timeout_Bind : Runtime.Method_Cache;

   function Get_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Handshake_Timeout_Bind, "WebSocketMultiplayerPeer", "get_handshake_timeout", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Handshake_Timeout;

   Set_Handshake_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer; Timeout : Float) is
      Timeout_Argument : aliased constant Long_Float := Long_Float (Timeout);
   begin
      Runtime.Call (Set_Handshake_Timeout_Bind, "WebSocketMultiplayerPeer", "set_handshake_timeout", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Timeout_Argument'Address], System.Null_Address);
   end Set_Handshake_Timeout;

   Set_Max_Queued_Packets_Bind : Runtime.Method_Cache;

   procedure Set_Max_Queued_Packets
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Max_Queued_Packets : Integer) is
      Max_Queued_Packets_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Max_Queued_Packets);
   begin
      Runtime.Call (Set_Max_Queued_Packets_Bind, "WebSocketMultiplayerPeer", "set_max_queued_packets", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Queued_Packets_Argument'Address], System.Null_Address);
   end Set_Max_Queued_Packets;

   Get_Max_Queued_Packets_Bind : Runtime.Method_Cache;

   function Get_Max_Queued_Packets (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Queued_Packets_Bind, "WebSocketMultiplayerPeer", "get_max_queued_packets", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Queued_Packets;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebSocketMultiplayerPeer", Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WebSocketMultiplayerPeer;
