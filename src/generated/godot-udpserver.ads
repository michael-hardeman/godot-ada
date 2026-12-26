--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
with Interfaces;
limited with Godot.PacketPeerUDP;

package Godot.UDPServer is

   type UDPServer is new Godot.RefCounted.RefCounted with null record;

   --  A new UDPServer, like UDPServer.new () in GDScript.
   function Create return UDPServer'Class;

   function Listen
     (Self         : Godot.UDPServer.UDPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := +"*") return Godot.Global_Scope.Error;

   function Poll (Self : Godot.UDPServer.UDPServer) return Godot.Global_Scope.Error;

   function Is_Connection_Available (Self : Godot.UDPServer.UDPServer) return Boolean;

   function Get_Local_Port (Self : Godot.UDPServer.UDPServer) return Integer;

   function Is_Listening (Self : Godot.UDPServer.UDPServer) return Boolean;

   function Take_Connection (Self : Godot.UDPServer.UDPServer) return Godot.PacketPeerUDP.PacketPeerUDP'Class;

   procedure Stop (Self : Godot.UDPServer.UDPServer);

   procedure Set_Max_Pending_Connections (Self : Godot.UDPServer.UDPServer; Max_Pending_Connections : Integer);

   function Get_Max_Pending_Connections (Self : Godot.UDPServer.UDPServer) return Integer;

   --  Make Extended, an Ada type derived from UDPServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UDPServer.UDPServer with private;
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

end Godot.UDPServer;
