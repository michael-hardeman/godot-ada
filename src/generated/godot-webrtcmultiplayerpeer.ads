--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerPeer;
limited with Godot.WebRTCPeerConnection;

package Godot.WebRTCMultiplayerPeer is

   type WebRTCMultiplayerPeer is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new WebRTCMultiplayerPeer, like WebRTCMultiplayerPeer.new () in GDScript.
   function Create return WebRTCMultiplayerPeer'Class;

   function Create_Server
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Create_Client
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Create_Mesh
     (Self            : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id         : Integer;
      Channels_Config : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Add_Peer
     (Self                : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer                : Godot.WebRTCPeerConnection.WebRTCPeerConnection'Class;
      Peer_Id             : Integer;
      Unreliable_Lifetime : Integer := 1) return Godot.Global_Scope.Error;

   procedure Remove_Peer (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer; Peer_Id : Integer);

   function Has_Peer (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer; Peer_Id : Integer) return Boolean;

   function Get_Peer
     (Self    : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer;
      Peer_Id : Integer) return Godot.Dictionary;

   function Get_Peers (Self : Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer) return Godot.Dictionary;

   --  Make Extended, an Ada type derived from WebRTCMultiplayerPeer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCMultiplayerPeer.WebRTCMultiplayerPeer with private;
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

end Godot.WebRTCMultiplayerPeer;
