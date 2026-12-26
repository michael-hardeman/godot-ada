--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeer;
limited with Godot.TLSOptions;

package Godot.StreamPeerTLS is

   type StreamPeerTLS is new Godot.StreamPeer.StreamPeer with null record;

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

   --  A new StreamPeerTLS, like StreamPeerTLS.new () in GDScript.
   function Create return StreamPeerTLS'Class;

   procedure Poll (Self : Godot.StreamPeerTLS.StreamPeerTLS);

   function Accept_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Connect_To_Stream
     (Self           : Godot.StreamPeerTLS.StreamPeerTLS;
      Stream         : Godot.StreamPeer.StreamPeer'Class;
      Common_Name    : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Get_Status (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeerTLS.Status;

   function Get_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS) return Godot.StreamPeer.StreamPeer'Class;

   procedure Disconnect_From_Stream (Self : Godot.StreamPeerTLS.StreamPeerTLS);

   --  Make Extended, an Ada type derived from StreamPeerTLS, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerTLS.StreamPeerTLS with private;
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

end Godot.StreamPeerTLS;
