--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ENetConnection;
with Godot.ENetPacketPeer;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetMultiplayerPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ENetMultiplayerPeer'Class is
   begin
      return ENetMultiplayerPeer'Class (Runtime.Construct_Object ("ENetMultiplayerPeer", ENetMultiplayerPeer'Tag,
        Counted => True));
   end Create;

   Create_Server_Bind : Runtime.Method_Cache;

   function Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Max_Clients_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Clients);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Server_Bind, "ENetMultiplayerPeer", "create_server", 2917761309, Godot.Handle (Self),
         [Port_Argument'Address, Max_Clients_Argument'Address, Max_Channels_Argument'Address,
         In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Server;

   Create_Client_Bind : Runtime.Method_Cache;

   function Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Channel_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel_Count);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Local_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Local_Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Client_Bind, "ENetMultiplayerPeer", "create_client", 2327163476, Godot.Handle (Self),
         [Address.Value.Native'Address, Port_Argument'Address, Channel_Count_Argument'Address,
         In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address, Local_Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Client;

   Create_Mesh_Bind : Runtime.Method_Cache;

   function Create_Mesh
     (Self      : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Unique_Id : Integer) return Godot.Global_Scope.Error is
      Unique_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unique_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Mesh_Bind, "ENetMultiplayerPeer", "create_mesh", 844576869, Godot.Handle (Self),
         [Unique_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Mesh;

   Add_Mesh_Peer_Bind : Runtime.Method_Cache;

   function Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class) return Godot.Global_Scope.Error is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Host_Argument : aliased constant System.Address := Godot.Handle (Host);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Mesh_Peer_Bind, "ENetMultiplayerPeer", "add_mesh_peer", 1293458335, Godot.Handle (Self),
         [Peer_Id_Argument'Address, Host_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Mesh_Peer;

   Set_Bind_Ip_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Ip (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Ip : Godot.GString) is
   begin
      Runtime.Call (Set_Bind_Ip_Bind, "ENetMultiplayerPeer", "set_bind_ip", 83702148, Godot.Handle (Self),
         [Ip.Value.Native'Address], System.Null_Address);
   end Set_Bind_Ip;

   Get_Host_Bind : Runtime.Method_Cache;

   function Get_Host
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer) return Godot.ENetConnection.ENetConnection'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Host_Bind, "ENetMultiplayerPeer", "get_host", 4103238886, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ENetConnection.ENetConnection'Class (Runtime.Wrap (Result, Godot.ENetConnection.ENetConnection'Tag,
         Counted => True, Owned => True));
   end Get_Host;

   Get_Peer_Bind : Runtime.Method_Cache;

   function Get_Peer
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Id   : Integer) return Godot.ENetPacketPeer.ENetPacketPeer'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Peer_Bind, "ENetMultiplayerPeer", "get_peer", 3793311544, Godot.Handle (Self),
         [Id_Argument'Address], Result'Address);
      return Godot.ENetPacketPeer.ENetPacketPeer'Class (Runtime.Wrap (Result, Godot.ENetPacketPeer.ENetPacketPeer'Tag,
         Counted => True, Owned => True));
   end Get_Peer;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "ENetMultiplayerPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ENetMultiplayerPeer", Godot.ENetMultiplayerPeer.ENetMultiplayerPeer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.ENetMultiplayerPeer;
