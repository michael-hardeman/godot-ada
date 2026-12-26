--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.SocketServer;
with Interfaces;
limited with Godot.StreamPeerTCP;

package Godot.TCPServer is

   type TCPServer is new Godot.SocketServer.SocketServer with null record;

   --  A new TCPServer, like TCPServer.new () in GDScript.
   function Create return TCPServer'Class;

   function Listen
     (Self         : Godot.TCPServer.TCPServer;
      Port         : Interfaces.Unsigned_16;
      Bind_Address : Godot.GString := +"*") return Godot.Global_Scope.Error;

   function Get_Local_Port (Self : Godot.TCPServer.TCPServer) return Integer;

   function Take_Connection (Self : Godot.TCPServer.TCPServer) return Godot.StreamPeerTCP.StreamPeerTCP'Class;

   --  Make Extended, an Ada type derived from TCPServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.TCPServer.TCPServer with private;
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

end Godot.TCPServer;
