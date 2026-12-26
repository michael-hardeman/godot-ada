--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;
limited with Godot.PacketPeerUDP;
limited with Godot.TLSOptions;

package Godot.PacketPeerDTLS is

   type PacketPeerDTLS is new Godot.PacketPeer.PacketPeer with null record;

   type Status is
     (STATUS_DISCONNECTED,
      STATUS_HANDSHAKING,
      STATUS_CONNECTED,
      STATUS_ERROR,
      STATUS_ERROR_HOSTNAME_MISMATCH);
   for Status use
     (STATUS_DISCONNECTED => 0,
      STATUS_HANDSHAKING => 1,
      STATUS_CONNECTED => 2,
      STATUS_ERROR => 3,
      STATUS_ERROR_HOSTNAME_MISMATCH => 4);
   for Status'Size use 64;

   --  A new PacketPeerDTLS, like PacketPeerDTLS.new () in GDScript.
   function Create return PacketPeerDTLS'Class;

   procedure Poll (Self : Godot.PacketPeerDTLS.PacketPeerDTLS);

   function Connect_To_Peer
     (Self           : Godot.PacketPeerDTLS.PacketPeerDTLS;
      Packet_Peer    : Godot.PacketPeerUDP.PacketPeerUDP'Class;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Get_Status (Self : Godot.PacketPeerDTLS.PacketPeerDTLS) return Godot.PacketPeerDTLS.Status;

   procedure Disconnect_From_Peer (Self : Godot.PacketPeerDTLS.PacketPeerDTLS);

   --  Make Extended, an Ada type derived from PacketPeerDTLS, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerDTLS.PacketPeerDTLS with private;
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

end Godot.PacketPeerDTLS;
