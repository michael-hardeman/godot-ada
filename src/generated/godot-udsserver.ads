--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.SocketServer;
limited with Godot.StreamPeerUDS;

package Godot.UDSServer is

   type UDSServer is new Godot.SocketServer.SocketServer with null record;

   --  A new UDSServer, like UDSServer.new () in GDScript.
   function Create return UDSServer'Class;

   function Listen (Self : Godot.UDSServer.UDSServer; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Take_Connection (Self : Godot.UDSServer.UDSServer) return Godot.StreamPeerUDS.StreamPeerUDS'Class;

   --  Make Extended, an Ada type derived from UDSServer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.UDSServer.UDSServer with private;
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

end Godot.UDSServer;
