--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;
limited with Godot.WebRTCDataChannel;

package Godot.WebRTCPeerConnection is

   type WebRTCPeerConnection is new Godot.RefCounted.RefCounted with null record;

   type ConnectionState is
     (STATE_NEW,
      STATE_CONNECTING,
      STATE_CONNECTED,
      STATE_DISCONNECTED,
      STATE_FAILED,
      STATE_CLOSED);
   for ConnectionState use
     (STATE_NEW => 0,
      STATE_CONNECTING => 1,
      STATE_CONNECTED => 2,
      STATE_DISCONNECTED => 3,
      STATE_FAILED => 4,
      STATE_CLOSED => 5);
   for ConnectionState'Size use 64;

   type GatheringState is
     (GATHERING_STATE_NEW,
      GATHERING_STATE_GATHERING,
      GATHERING_STATE_COMPLETE);
   for GatheringState use
     (GATHERING_STATE_NEW => 0,
      GATHERING_STATE_GATHERING => 1,
      GATHERING_STATE_COMPLETE => 2);
   for GatheringState'Size use 64;

   type SignalingState is
     (SIGNALING_STATE_STABLE,
      SIGNALING_STATE_HAVE_LOCAL_OFFER,
      SIGNALING_STATE_HAVE_REMOTE_OFFER,
      SIGNALING_STATE_HAVE_LOCAL_PRANSWER,
      SIGNALING_STATE_HAVE_REMOTE_PRANSWER,
      SIGNALING_STATE_CLOSED);
   for SignalingState use
     (SIGNALING_STATE_STABLE => 0,
      SIGNALING_STATE_HAVE_LOCAL_OFFER => 1,
      SIGNALING_STATE_HAVE_REMOTE_OFFER => 2,
      SIGNALING_STATE_HAVE_LOCAL_PRANSWER => 3,
      SIGNALING_STATE_HAVE_REMOTE_PRANSWER => 4,
      SIGNALING_STATE_CLOSED => 5);
   for SignalingState'Size use 64;

   --  A new WebRTCPeerConnection, like WebRTCPeerConnection.new () in GDScript.
   function Create return WebRTCPeerConnection'Class;

   procedure Set_Default_Extension (Extension_Class : Godot.StringName);

   function Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty) return Godot.Global_Scope.Error;

   function Create_Data_Channel
     (Self    : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Label   : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.WebRTCDataChannel.WebRTCDataChannel'Class;

   function Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   function Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   function Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   function Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString) return Godot.Global_Scope.Error;

   function Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   procedure Close (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   function Get_Connection_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.ConnectionState;

   function Get_Gathering_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.GatheringState;

   function Get_Signaling_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.SignalingState;

   --  Make Extended, an Ada type derived from WebRTCPeerConnection, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCPeerConnection.WebRTCPeerConnection with private;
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

end Godot.WebRTCPeerConnection;
