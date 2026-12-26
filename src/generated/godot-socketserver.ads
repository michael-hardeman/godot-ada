--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
limited with Godot.StreamPeerSocket;

package Godot.SocketServer is

   type SocketServer is new Godot.RefCounted.RefCounted with null record;

   function Is_Connection_Available (Self : Godot.SocketServer.SocketServer) return Boolean;

   function Is_Listening (Self : Godot.SocketServer.SocketServer) return Boolean;

   procedure Stop (Self : Godot.SocketServer.SocketServer);

   function Take_Socket_Connection
     (Self : Godot.SocketServer.SocketServer) return Godot.StreamPeerSocket.StreamPeerSocket'Class;

   --  Make Extended, an Ada type derived from SocketServer, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SocketServer.SocketServer with private;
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

end Godot.SocketServer;
