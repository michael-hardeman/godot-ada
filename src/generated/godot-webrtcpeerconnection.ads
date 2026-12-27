--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.WebRTCDataChannel;

package Godot.WebRTCPeerConnection is

   --  Interface to a WebRTC peer connection.
   --
   --  A WebRTC connection between the local computer and a remote peer. Provides an interface to connect,
   --  maintain, and monitor the connection.
   --  Setting up a WebRTC connection between two peers may not seem a trivial task, but it can be broken down
   --  into 3 main steps:
   --  - The peer that wants to initiate the connection (A from now on) creates an offer and sends it to the
   --  other peer (B from now on).
   --  - B receives the offer, generates an answer, and sends it to A.
   --  - A and B then generate and exchange ICE candidates with each other.
   --  After these steps, the connection should be established. Refer to the linked tutorials for details.
   type WebRTCPeerConnection is new Godot.RefCounted.RefCounted with null record;

   type ConnectionState is
      --  The connection is new, data channels and an offer can be created in this state.
     (STATE_NEW,
      --  The peer is connecting, ICE is in progress, none of the transports has failed.
      STATE_CONNECTING,
      --  The peer is connected, all ICE transports are connected.
      STATE_CONNECTED,
      --  At least one ICE transport is disconnected.
      STATE_DISCONNECTED,
      --  One or more of the ICE transports failed.
      STATE_FAILED,
      --  The peer connection is closed (after calling Close for example).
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
      --  The peer connection was just created and hasn't done any networking yet.
     (GATHERING_STATE_NEW,
      --  The ICE agent is in the process of gathering candidates for the connection.
      GATHERING_STATE_GATHERING,
      --  The ICE agent has finished gathering candidates. If something happens that requires collecting new
      --  candidates, such as a new interface being added or the addition of a new ICE server, the state will
      --  revert to gathering to gather those candidates.
      GATHERING_STATE_COMPLETE);
   for GatheringState use
     (GATHERING_STATE_NEW => 0,
      GATHERING_STATE_GATHERING => 1,
      GATHERING_STATE_COMPLETE => 2);
   for GatheringState'Size use 64;

   type SignalingState is
      --  There is no ongoing exchange of offer and answer underway. This may mean that the
      --  WebRTCPeerConnection is new (STATE_NEW) or that negotiation is complete and a connection has been
      --  established (STATE_CONNECTED).
     (SIGNALING_STATE_STABLE,
      --  The local peer has called Set_Local_Description, passing in SDP representing an offer (usually
      --  created by calling Create_Offer), and the offer has been applied successfully.
      SIGNALING_STATE_HAVE_LOCAL_OFFER,
      --  The remote peer has created an offer and used the signaling server to deliver it to the local peer,
      --  which has set the offer as the remote description by calling Set_Remote_Description.
      SIGNALING_STATE_HAVE_REMOTE_OFFER,
      --  The offer sent by the remote peer has been applied and an answer has been created and applied by
      --  calling Set_Local_Description. This provisional answer describes the supported media formats and so
      --  forth, but may not have a complete set of ICE candidates included. Further candidates will be
      --  delivered separately later.
      SIGNALING_STATE_HAVE_LOCAL_PRANSWER,
      --  A provisional answer has been received and successfully applied in response to an offer previously
      --  sent and established by calling Set_Local_Description.
      SIGNALING_STATE_HAVE_REMOTE_PRANSWER,
      --  The WebRTCPeerConnection has been closed.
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

   --  Sets the Extension_Class as the default WebRTCPeerConnectionExtension returned when creating a new
   --  WebRTCPeerConnection.
   procedure Set_Default_Extension (Extension_Class : Godot.StringName);

   --  Re-initialize this peer connection, closing any previously active connection, and going back to state
   --  STATE_NEW. A dictionary of Configuration options can be passed to configure the peer connection.
   --  Valid Configuration options are:
   --
   --    {
   --        "iceServers": [
   --            {
   --                "urls": [ "stun:stun.example.com:3478" ], # One or more STUN servers.
   --            },
   --            {
   --                "urls": [ "turn:turn.example.com:3478" ], # One or more TURN servers.
   --                "username": "a_username", # Optional username for the TURN server.
   --                "credential": "a_password", # Optional password for the TURN server.
   --            }
   --        ]
   --    }
   function Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty) return Godot.Global_Scope.Error;

   --  Initialize, raising Godot_Error unless the result is OK.
   procedure Initialize
     (Self          : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Configuration : Godot.Dictionary := Godot.Empty);

   --  Returns a new WebRTCDataChannel (or null on failure) with given Label and optionally configured via the
   --  Options dictionary. This method can only be called when the connection is in state STATE_NEW.
   --  There are two ways to create a working data channel: either call Create_Data_Channel on only one of the
   --  peer and listen to data_channel_received on the other, or call Create_Data_Channel on both peers, with the
   --  same values, and the "negotiated" option set to true.
   --  Valid Options are:
   --
   --    {
   --        "negotiated": true, # When set to true (default off), means the channel is negotiated out of band. "id" mus
   --  t be set too. "data_channel_received" will not be called.
   --        "id": 1, # When "negotiated" is true this value must also be set to the same value on both peer.
   --
   --        # Only one of maxRetransmits and maxPacketLifeTime can be specified, not both. They make the channel unreli
   --  able (but also better at real time).
   --        "maxRetransmits": 1, # Specify the maximum number of attempt the peer will make to retransmits packets if t
   --  hey are not acknowledged.
   --        "maxPacketLifeTime": 100, # Specify the maximum amount of time before giving up retransmitions of unacknowl
   --  edged packets (in milliseconds).
   --        "ordered": true, # When in unreliable mode (i.e. either "maxRetransmits" or "maxPacketLifeTime" is set), "o
   --  rdered" (true by default) specify if packet ordering is to be enforced.
   --
   --        "protocol": "my-custom-protocol", # A custom sub-protocol string for this channel.
   --    }
   --
   --  Note: You must keep a reference to channels created this way, or it will be closed.
   function Create_Data_Channel
     (Self    : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Label   : Godot.GString;
      Options : Godot.Dictionary := Godot.Empty) return Godot.WebRTCDataChannel.WebRTCDataChannel'Class;

   --  Creates a new SDP offer to start a WebRTC connection with a remote peer. At least one WebRTCDataChannel
   --  must have been created before calling this method.
   --  If this functions returns OK, session_description_created will be called when the session is ready to be
   --  sent.
   function Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   --  Create_Offer, raising Godot_Error unless the result is OK.
   procedure Create_Offer (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   --  Sets the SDP description of the local peer. This should be called in response to
   --  session_description_created.
   --  After calling this function the peer will start emitting ice_candidate_created (unless an Error different
   --  from OK is returned).
   function Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Local_Description, raising Godot_Error unless the result is OK.
   procedure Set_Local_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString);

   --  Sets the SDP description of the remote peer. This should be called with the values generated by a remote
   --  peer and received over the signaling server.
   --  If Type_Value is "offer" the peer will emit session_description_created with the appropriate answer.
   --  If Type_Value is "answer" the peer will start emitting ice_candidate_created.
   function Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString) return Godot.Global_Scope.Error;

   --  Set_Remote_Description, raising Godot_Error unless the result is OK.
   procedure Set_Remote_Description
     (Self       : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Type_Value : Godot.GString;
      Sdp        : Godot.GString);

   --  Add an ice candidate generated by a remote peer (and received over the signaling server). See
   --  ice_candidate_created.
   function Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString) return Godot.Global_Scope.Error;

   --  Add_Ice_Candidate, raising Godot_Error unless the result is OK.
   procedure Add_Ice_Candidate
     (Self  : Godot.WebRTCPeerConnection.WebRTCPeerConnection;
      Media : Godot.GString;
      Index : Integer;
      Name  : Godot.GString);

   --  Call this method frequently (e.g. in Node.Process or Node.Physics_Process) to properly receive signals.
   function Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.Global_Scope.Error;

   --  Poll, raising Godot_Error unless the result is OK.
   procedure Poll (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   --  Close the peer connection and all data channels associated with it.
   --  Note: You cannot reuse this object for a new connection unless you call Initialize.
   procedure Close (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection);

   --  Returns the connection state.
   function Get_Connection_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.ConnectionState;

   --  Returns the ICE GatheringState of the connection. This lets you detect, for example, when collection of
   --  ICE candidates has finished.
   function Get_Gathering_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.GatheringState;

   --  Returns the signaling state on the local end of the connection while connecting or reconnecting to another
   --  peer.
   function Get_Signaling_State
     (Self : Godot.WebRTCPeerConnection.WebRTCPeerConnection) return Godot.WebRTCPeerConnection.SignalingState;

   --  Make Extended, an Ada type derived from WebRTCPeerConnection, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCPeerConnection.WebRTCPeerConnection with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "WebRTCPeerConnection", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.WebRTCPeerConnection;
