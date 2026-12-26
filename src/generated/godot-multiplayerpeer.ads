--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeer;
with Interfaces;

package Godot.MultiplayerPeer is

   type MultiplayerPeer is new Godot.PacketPeer.PacketPeer with null record;

   TARGET_PEER_BROADCAST : constant := 0;
   TARGET_PEER_SERVER : constant := 1;

   type ConnectionStatus is
     (CONNECTION_DISCONNECTED,
      CONNECTION_CONNECTING,
      CONNECTION_CONNECTED);
   for ConnectionStatus use
     (CONNECTION_DISCONNECTED => 0,
      CONNECTION_CONNECTING => 1,
      CONNECTION_CONNECTED => 2);
   for ConnectionStatus'Size use 64;

   type TransferMode is
     (TRANSFER_MODE_UNRELIABLE,
      TRANSFER_MODE_UNRELIABLE_ORDERED,
      TRANSFER_MODE_RELIABLE);
   for TransferMode use
     (TRANSFER_MODE_UNRELIABLE => 0,
      TRANSFER_MODE_UNRELIABLE_ORDERED => 1,
      TRANSFER_MODE_RELIABLE => 2);
   for TransferMode'Size use 64;

   procedure Set_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer; Channel : Integer);

   function Get_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   procedure Set_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer;
      Mode : Godot.MultiplayerPeer.TransferMode);

   function Get_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   procedure Set_Target_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer; Id : Integer);

   function Get_Packet_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Get_Packet_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Get_Packet_Mode (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode;

   procedure Poll (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   procedure Close (Self : Godot.MultiplayerPeer.MultiplayerPeer);

   procedure Disconnect_Peer
     (Self  : Godot.MultiplayerPeer.MultiplayerPeer;
      Peer  : Integer;
      Force : Boolean := False);

   function Get_Connection_Status
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.ConnectionStatus;

   function Get_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer;

   function Generate_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Interfaces.Unsigned_32;

   procedure Set_Refuse_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer; Enable : Boolean);

   function Is_Refusing_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   function Is_Server_Relay_Supported (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean;

   --  Make Extended, an Ada type derived from MultiplayerPeer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerPeer.MultiplayerPeer with private;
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

end Godot.MultiplayerPeer;
