--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;

package Godot.PacketPeerUDP is

   type PacketPeerUDP is new Godot.PacketPeer.PacketPeer with null record;

   --  A new PacketPeerUDP, like PacketPeerUDP.new () in GDScript.
   function Create return PacketPeerUDP'Class;

   function Bind
     (Self          : Godot.PacketPeerUDP.PacketPeerUDP;
      Port          : Integer;
      Bind_Address  : Godot.GString := +"*";
      Recv_Buf_Size : Integer := 65536) return Godot.Global_Scope.Error;

   procedure Close (Self : Godot.PacketPeerUDP.PacketPeerUDP);

   function Wait (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.Global_Scope.Error;

   function Is_Bound (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   function Connect_To_Host
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   function Is_Socket_Connected (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Boolean;

   function Get_Packet_Ip (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Godot.GString;

   function Get_Packet_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   function Get_Local_Port (Self : Godot.PacketPeerUDP.PacketPeerUDP) return Integer;

   function Set_Dest_Address
     (Self : Godot.PacketPeerUDP.PacketPeerUDP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   procedure Set_Broadcast_Enabled (Self : Godot.PacketPeerUDP.PacketPeerUDP; Enabled : Boolean);

   function Join_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   function Leave_Multicast_Group
     (Self              : Godot.PacketPeerUDP.PacketPeerUDP;
      Multicast_Address : Godot.GString;
      Interface_Name    : Godot.GString) return Godot.Global_Scope.Error;

   --  Make Extended, an Ada type derived from PacketPeerUDP, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerUDP.PacketPeerUDP with private;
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

end Godot.PacketPeerUDP;
