--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.PacketPeerDTLS;
limited with Godot.PacketPeerUDP;
limited with Godot.TLSOptions;

package Godot.DTLSServer is

   type DTLSServer is new Godot.RefCounted.RefCounted with null record;

   --  A new DTLSServer, like DTLSServer.new () in GDScript.
   function Create return DTLSServer'Class;

   function Setup
     (Self           : Godot.DTLSServer.DTLSServer;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Take_Connection
     (Self     : Godot.DTLSServer.DTLSServer;
      Udp_Peer : Godot.PacketPeerUDP.PacketPeerUDP'Class) return Godot.PacketPeerDTLS.PacketPeerDTLS'Class;

   --  Make Extended, an Ada type derived from DTLSServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.DTLSServer.DTLSServer with private;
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

end Godot.DTLSServer;
