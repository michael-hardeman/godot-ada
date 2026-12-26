--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerPeer;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.SceneMultiplayer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneMultiplayer.SceneMultiplayer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SceneMultiplayer'Class is
   begin
      return SceneMultiplayer'Class (Runtime.Construct_Object ("SceneMultiplayer", SceneMultiplayer'Tag));
   end Create;

   Set_Root_Path_Bind : Runtime.Method_Cache;

   procedure Set_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Path_Bind, "SceneMultiplayer", "set_root_path", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Root_Path;

   Get_Root_Path_Bind : Runtime.Method_Cache;

   function Get_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Path_Bind, "SceneMultiplayer", "get_root_path", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Path;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.SceneMultiplayer.SceneMultiplayer) is
   begin
      Runtime.Call (Clear_Bind, "SceneMultiplayer", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Disconnect_Peer_Bind : Runtime.Method_Cache;

   procedure Disconnect_Peer (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Disconnect_Peer_Bind, "SceneMultiplayer", "disconnect_peer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Disconnect_Peer;

   Get_Authenticating_Peers_Bind : Runtime.Method_Cache;

   function Get_Authenticating_Peers (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Authenticating_Peers_Bind, "SceneMultiplayer", "get_authenticating_peers", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Authenticating_Peers;

   Send_Auth_Bind : Runtime.Method_Cache;

   function Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Auth_Bind, "SceneMultiplayer", "send_auth", 506032537,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Auth;

   procedure Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Auth (Self => Self, Id => Id, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_auth: " & Status_Of_Call'Image;
      end if;
   end Send_Auth;

   Complete_Auth_Bind : Runtime.Method_Cache;

   function Complete_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Complete_Auth_Bind, "SceneMultiplayer", "complete_auth", 844576869,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Complete_Auth;

   procedure Complete_Auth (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Complete_Auth (Self => Self, Id => Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.complete_auth: " & Status_Of_Call'Image;
      end if;
   end Complete_Auth;

   Set_Auth_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer; Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Auth_Callback_Bind, "SceneMultiplayer", "set_auth_callback", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address], System.Null_Address);
   end Set_Auth_Callback;

   Get_Auth_Callback_Bind : Runtime.Method_Cache;

   function Get_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.Callable is
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Auth_Callback_Bind, "SceneMultiplayer", "get_auth_callback", 1307783378,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Auth_Callback;

   Set_Auth_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer; Timeout : Long_Float) is
      Timeout_Argument : aliased constant Long_Float := Timeout;
   begin
      Runtime.Call (Set_Auth_Timeout_Bind, "SceneMultiplayer", "set_auth_timeout", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Timeout_Argument'Address], System.Null_Address);
   end Set_Auth_Timeout;

   Get_Auth_Timeout_Bind : Runtime.Method_Cache;

   function Get_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auth_Timeout_Bind, "SceneMultiplayer", "get_auth_timeout", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Auth_Timeout;

   Set_Refuse_New_Connections_Bind : Runtime.Method_Cache;

   procedure Set_Refuse_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer; Refuse : Boolean) is
      Refuse_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Refuse);
   begin
      Runtime.Call (Set_Refuse_New_Connections_Bind, "SceneMultiplayer", "set_refuse_new_connections", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Refuse_Argument'Address], System.Null_Address);
   end Set_Refuse_New_Connections;

   Is_Refusing_New_Connections_Bind : Runtime.Method_Cache;

   function Is_Refusing_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Refusing_New_Connections_Bind, "SceneMultiplayer", "is_refusing_new_connections", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Refusing_New_Connections;

   Set_Allow_Object_Decoding_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Object_Decoding (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Allow_Object_Decoding_Bind, "SceneMultiplayer", "set_allow_object_decoding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Allow_Object_Decoding;

   Is_Object_Decoding_Allowed_Bind : Runtime.Method_Cache;

   function Is_Object_Decoding_Allowed (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Object_Decoding_Allowed_Bind, "SceneMultiplayer", "is_object_decoding_allowed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Object_Decoding_Allowed;

   Set_Server_Relay_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Server_Relay_Enabled_Bind, "SceneMultiplayer", "set_server_relay_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Server_Relay_Enabled;

   Is_Server_Relay_Enabled_Bind : Runtime.Method_Cache;

   function Is_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Relay_Enabled_Bind, "SceneMultiplayer", "is_server_relay_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Server_Relay_Enabled;

   Send_Bytes_Bind : Runtime.Method_Cache;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.MultiplayerPeer.TransferMode'Enum_Rep (Mode);
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bytes_Bind, "SceneMultiplayer", "send_bytes", 1307428718,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes.Value.Native'Address, Id_Argument'Address,
         Mode_Argument'Address, Channel_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Bytes;

   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Bytes (Self => Self, Bytes => Bytes, Id => Id,
        Mode => Mode, Channel => Channel);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_bytes: " & Status_Of_Call'Image;
      end if;
   end Send_Bytes;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mode_Argument : aliased constant Interfaces.Integer_64 := 2;
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bytes_Bind, "SceneMultiplayer", "send_bytes", 1307428718,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes.Value.Native'Address, Id_Argument'Address,
         Mode_Argument'Address, Channel_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Bytes;

   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Bytes (Self => Self, Bytes => Bytes, Id => Id,
        Channel => Channel);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_bytes: " & Status_Of_Call'Image;
      end if;
   end Send_Bytes;

   Get_Max_Sync_Packet_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Sync_Packet_Size_Bind, "SceneMultiplayer", "get_max_sync_packet_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Sync_Packet_Size;

   Set_Max_Sync_Packet_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Max_Sync_Packet_Size_Bind, "SceneMultiplayer", "set_max_sync_packet_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Max_Sync_Packet_Size;

   Get_Max_Delta_Packet_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Delta_Packet_Size_Bind, "SceneMultiplayer", "get_max_delta_packet_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Delta_Packet_Size;

   Set_Max_Delta_Packet_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Max_Delta_Packet_Size_Bind, "SceneMultiplayer", "set_max_delta_packet_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Max_Delta_Packet_Size;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("SceneMultiplayer", Godot.SceneMultiplayer.SceneMultiplayer'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.SceneMultiplayer;
