--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.ENetPacketPeer;
limited with Godot.TLSOptions;

package Godot.ENetConnection is

   type ENetConnection is new Godot.RefCounted.RefCounted with null record;

   type CompressionMode is
     (COMPRESS_NONE,
      COMPRESS_RANGE_CODER,
      COMPRESS_FASTLZ,
      COMPRESS_ZLIB,
      COMPRESS_ZSTD);
   for CompressionMode use
     (COMPRESS_NONE => 0,
      COMPRESS_RANGE_CODER => 1,
      COMPRESS_FASTLZ => 2,
      COMPRESS_ZLIB => 3,
      COMPRESS_ZSTD => 4);
   for CompressionMode'Size use 64;

   type EventType is
     (EVENT_ERROR,
      EVENT_NONE,
      EVENT_CONNECT,
      EVENT_DISCONNECT,
      EVENT_RECEIVE);
   for EventType use
     (EVENT_ERROR => -1,
      EVENT_NONE => 0,
      EVENT_CONNECT => 1,
      EVENT_DISCONNECT => 2,
      EVENT_RECEIVE => 3);
   for EventType'Size use 64;

   type HostStatistic is
     (HOST_TOTAL_SENT_DATA,
      HOST_TOTAL_SENT_PACKETS,
      HOST_TOTAL_RECEIVED_DATA,
      HOST_TOTAL_RECEIVED_PACKETS);
   for HostStatistic use
     (HOST_TOTAL_SENT_DATA => 0,
      HOST_TOTAL_SENT_PACKETS => 1,
      HOST_TOTAL_RECEIVED_DATA => 2,
      HOST_TOTAL_RECEIVED_PACKETS => 3);
   for HostStatistic'Size use 64;

   --  A new ENetConnection, like ENetConnection.new () in GDScript.
   function Create return ENetConnection'Class;

   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   procedure Destroy (Self : Godot.ENetConnection.ENetConnection);

   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray;

   procedure Flush (Self : Godot.ENetConnection.ENetConnection);

   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer);

   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer);

   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode);

   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean);

   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float;

   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer;

   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer;

   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray;

   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray);

   --  Make Extended, an Ada type derived from ENetConnection, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetConnection.ENetConnection with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.ENetConnection;
