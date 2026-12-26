--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeer;

package Godot.StreamPeerSocket is

   type StreamPeerSocket is new Godot.StreamPeer.StreamPeer with null record;

   type Status is
     (STATUS_NONE,
      STATUS_CONNECTING,
      STATUS_CONNECTED,
      STATUS_ERROR);
   for Status use
     (STATUS_NONE => 0,
      STATUS_CONNECTING => 1,
      STATUS_CONNECTED => 2,
      STATUS_ERROR => 3);
   for Status'Size use 64;

   function Poll (Self : Godot.StreamPeerSocket.StreamPeerSocket) return Godot.Global_Scope.Error;

   function Get_Status (Self : Godot.StreamPeerSocket.StreamPeerSocket) return Godot.StreamPeerSocket.Status;

   procedure Disconnect_From_Host (Self : Godot.StreamPeerSocket.StreamPeerSocket);

   --  Make Extended, an Ada type derived from StreamPeerSocket, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerSocket.StreamPeerSocket with private;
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

end Godot.StreamPeerSocket;
