--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MultiplayerAPI;
with Godot.Properties;
with Godot.Signals;
limited with Godot.MultiplayerPeer;

package Godot.SceneMultiplayer is

   --  High-level multiplayer API implementation.
   --
   --  This class is the default implementation of MultiplayerAPI, used to provide multiplayer functionalities in
   --  Godot Engine.
   --  This implementation supports RPCs via Node.Rpc and Node.Rpc_Id and requires MultiplayerAPI.Rpc to be
   --  passed a Node (it will fail for other object types).
   --  This implementation additionally provide SceneTree replication via the MultiplayerSpawner and
   --  MultiplayerSynchronizer nodes, and the SceneReplicationConfig resource.
   --  Note: The high-level multiplayer API protocol is an implementation detail and isn't meant to be used by
   --  non-Godot servers. It may change without notice.
   --  Note: When exporting to Android, make sure to enable the INTERNET permission in the Android export preset
   --  before exporting the project or using remote deploy. Otherwise, network communication of any kind will be
   --  blocked by Android.
   type SceneMultiplayer is new Godot.MultiplayerAPI.MultiplayerAPI with null record;

   --  A new SceneMultiplayer, like SceneMultiplayer.new () in GDScript.
   function Create return SceneMultiplayer'Class;

   --  The root path to use for RPCs and replication. Instead of an absolute path, a relative path will be used
   --  to find the node upon which the RPC should be executed.
   --  This effectively allows to have different branches of the scene tree to be managed by different
   --  MultiplayerAPI, allowing for example to run both client and server in the same scene.
   procedure Set_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer; Path : Godot.NodePath);

   --  The root path to use for RPCs and replication. Instead of an absolute path, a relative path will be used
   --  to find the node upon which the RPC should be executed.
   --  This effectively allows to have different branches of the scene tree to be managed by different
   --  MultiplayerAPI, allowing for example to run both client and server in the same scene.
   function Get_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.NodePath;

   --  Clears the current SceneMultiplayer network state (you shouldn't call this unless you know what you are
   --  doing).
   procedure Clear (Self : Godot.SceneMultiplayer.SceneMultiplayer);

   --  Disconnects the peer identified by Id, removing it from the list of connected peers, and closing the
   --  underlying connection with it.
   procedure Disconnect_Peer (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer);

   --  Returns the IDs of the peers currently trying to authenticate with this MultiplayerAPI.
   function Get_Authenticating_Peers (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.PackedInt32Array;

   --  Sends the specified Data to the remote peer identified by Id as part of an authentication message. This
   --  can be used to authenticate peers, and control when MultiplayerAPI.peer_connected is emitted (and the
   --  remote peer accepted as one of the connected peers).
   function Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   --  Send_Auth, raising Godot_Error unless the result is OK.
   procedure Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray);

   --  Mark the authentication step as completed for the remote peer identified by Id. The
   --  MultiplayerAPI.peer_connected signal will be emitted for this peer once the remote side also completes the
   --  authentication. No further authentication messages are expected to be received from this peer.
   --  If a peer disconnects before completing authentication, either due to a network issue, the auth_timeout
   --  expiring, or manually calling Disconnect_Peer, the peer_authentication_failed signal will be emitted
   --  instead of MultiplayerAPI.peer_disconnected.
   function Complete_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer) return Godot.Global_Scope.Error;

   --  Complete_Auth, raising Godot_Error unless the result is OK.
   procedure Complete_Auth (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer);

   --  The callback to execute when receiving authentication data sent via Send_Auth. If the Callable is empty
   --  (default), peers will be automatically accepted as soon as they connect.
   procedure Set_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer; Callback : Godot.Callable);

   --  The callback to execute when receiving authentication data sent via Send_Auth. If the Callable is empty
   --  (default), peers will be automatically accepted as soon as they connect.
   function Get_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.Callable;

   --  If set to a value greater than 0.0, the maximum duration in seconds peers can stay in the authenticating
   --  state, after which the authentication will automatically fail. See the peer_authenticating and
   --  peer_authentication_failed signals.
   procedure Set_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer; Timeout : Long_Float);

   --  If set to a value greater than 0.0, the maximum duration in seconds peers can stay in the authenticating
   --  state, after which the authentication will automatically fail. See the peer_authenticating and
   --  peer_authentication_failed signals.
   function Get_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Long_Float;

   --  If true, the MultiplayerAPI's MultiplayerAPI.multiplayer_peer refuses new incoming connections.
   procedure Set_Refuse_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer; Refuse : Boolean);

   --  If true, the MultiplayerAPI's MultiplayerAPI.multiplayer_peer refuses new incoming connections.
   function Is_Refusing_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   --  If true, the MultiplayerAPI will allow encoding and decoding of object during RPCs.
   --  Warning: Deserialized objects can contain code which gets executed. Do not use this option if the
   --  serialized object comes from untrusted sources to avoid potential security threat such as remote code
   --  execution.
   procedure Set_Allow_Object_Decoding (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enable : Boolean);

   --  If true, the MultiplayerAPI will allow encoding and decoding of object during RPCs.
   --  Warning: Deserialized objects can contain code which gets executed. Do not use this option if the
   --  serialized object comes from untrusted sources to avoid potential security threat such as remote code
   --  execution.
   function Is_Object_Decoding_Allowed (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   --  Enable or disable the server feature that notifies clients of other peers' connection/disconnection, and
   --  relays messages between them. When this option is false, clients won't be automatically notified of other
   --  peers and won't be able to send them packets through the server.
   --  Note: Changing this option while other peers are connected may lead to unexpected behaviors.
   --  Note: Support for this feature may depend on the current MultiplayerPeer configuration. See
   --  MultiplayerPeer.Is_Server_Relay_Supported.
   procedure Set_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enabled : Boolean);

   --  Enable or disable the server feature that notifies clients of other peers' connection/disconnection, and
   --  relays messages between them. When this option is false, clients won't be automatically notified of other
   --  peers and won't be able to send them packets through the server.
   --  Note: Changing this option while other peers are connected may lead to unexpected behaviors.
   --  Note: Support for this feature may depend on the current MultiplayerPeer configuration. See
   --  MultiplayerPeer.Is_Server_Relay_Supported.
   function Is_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   --  Sends the given raw Bytes to a specific peer identified by Id (see MultiplayerPeer.Set_Target_Peer).
   --  Default ID is 0, i.e. broadcast to all peers.
   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) return Godot.Global_Scope.Error;

   --  Send_Bytes, raising Godot_Error unless the result is OK.
   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0);

   --  Send_Bytes with Mode at its default.
   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) return Godot.Global_Scope.Error;

   --  Send_Bytes, raising Godot_Error unless the result is OK.
   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0);

   --  Maximum size of each synchronization packet. Higher values increase the chance of receiving full updates
   --  in a single frame, but also the chance of packet loss. See MultiplayerSynchronizer.
   function Get_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   --  Maximum size of each synchronization packet. Higher values increase the chance of receiving full updates
   --  in a single frame, but also the chance of packet loss. See MultiplayerSynchronizer.
   procedure Set_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   --  Maximum size of each delta packet. Higher values increase the chance of receiving full updates in a single
   --  frame, but also the chance of causing networking congestion (higher latency, disconnections). See
   --  MultiplayerSynchronizer.
   function Get_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   --  Maximum size of each delta packet. Higher values increase the chance of receiving full updates in a single
   --  frame, but also the chance of causing networking congestion (higher latency, disconnections). See
   --  MultiplayerSynchronizer.
   procedure Set_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   --  Make Extended, an Ada type derived from SceneMultiplayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneMultiplayer.SceneMultiplayer with private;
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
        (Extended, Name, "SceneMultiplayer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.SceneMultiplayer;
