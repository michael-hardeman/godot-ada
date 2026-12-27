--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MultiplayerPeer;
with Godot.Properties;
with Godot.Signals;
limited with Godot.ENetConnection;
limited with Godot.ENetPacketPeer;

package Godot.ENetMultiplayerPeer is

   --  A MultiplayerPeer implementation using the ENet (http://enet.bespin.org/index.html) library.
   --
   --  A MultiplayerPeer implementation that should be passed to MultiplayerAPI.multiplayer_peer after being
   --  initialized as either a client, server, or mesh. Events can then be handled by connecting to
   --  MultiplayerAPI signals. See ENetConnection for more information on the ENet library wrapper.
   --  Note: ENet only uses UDP, not TCP. When forwarding the server port to make your server accessible on the
   --  public Internet, you only need to forward the server port in UDP. You can use the UPNP class to try to
   --  forward the server port automatically when starting the server.
   type ENetMultiplayerPeer is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new ENetMultiplayerPeer, like ENetMultiplayerPeer.new () in GDScript.
   function Create return ENetMultiplayerPeer'Class;

   --  Create server that listens to connections via Port. The port needs to be an available, unused port between
   --  0 and 65535. Note that ports below 1024 are privileged and may require elevated permissions depending on
   --  the platform. To change the interface the server listens on, use Set_Bind_Ip. The default IP is the
   --  wildcard "*", which listens on all available interfaces. Max_Clients is the maximum number of clients that
   --  are allowed at once, any number up to 4095 may be used, although the achievable number of simultaneous
   --  clients may be far lower and depends on the application. For additional details on the bandwidth
   --  parameters, see Create_Client. Returns OK if a server was created, ERR_ALREADY_IN_USE if this
   --  ENetMultiplayerPeer instance already has an open connection (in which case you need to call
   --  MultiplayerPeer.Close first) or ERR_CANT_CREATE if the server could not be created.
   function Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Server, raising Godot_Error unless the result is OK.
   procedure Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0);

   --  Create client that connects to a server at Address using specified Port. The given address needs to be
   --  either a fully qualified domain name (e.g. "www.example.com") or an IP address in IPv4 or IPv6 format
   --  (e.g. "192.168.1.1"). The Port is the port the server is listening on. The Channel_Count parameter can be
   --  used to specify the number of ENet channels allocated for the connection. The In_Bandwidth and
   --  Out_Bandwidth parameters can be used to limit the incoming and outgoing bandwidth to the given number of
   --  bytes per second. The default of 0 means unlimited bandwidth. Note that ENet will strategically drop
   --  packets on specific sides of a connection between peers to ensure the peer's bandwidth is not overwhelmed.
   --  The bandwidth parameters also determine the window size of a connection which limits the amount of
   --  reliable packets that may be in transit at any given time. Returns OK if a client was created,
   --  ERR_ALREADY_IN_USE if this ENetMultiplayerPeer instance already has an open connection (in which case you
   --  need to call MultiplayerPeer.Close first) or ERR_CANT_CREATE if the client could not be created. If
   --  Local_Port is specified, the client will also listen to the given port; this is useful for some NAT
   --  traversal techniques.
   function Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0) return Godot.Global_Scope.Error;

   --  Create_Client, raising Godot_Error unless the result is OK.
   procedure Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0);

   --  Initialize this MultiplayerPeer in mesh mode. The provided Unique_Id will be used as the local peer
   --  network unique ID once assigned as the MultiplayerAPI.multiplayer_peer. In the mesh configuration you will
   --  need to set up each new peer manually using ENetConnection before calling Add_Mesh_Peer. While this
   --  technique is more advanced, it allows for better control over the connection process (e.g. when dealing
   --  with NAT punch-through) and for better distribution of the network load (which would otherwise be more
   --  taxing on the server).
   function Create_Mesh
     (Self      : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Unique_Id : Integer) return Godot.Global_Scope.Error;

   --  Create_Mesh, raising Godot_Error unless the result is OK.
   procedure Create_Mesh (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Unique_Id : Integer);

   --  Add a new remote peer with the given Peer_Id connected to the given Host.
   --  Note: The Host must have exactly one peer in the ENetPacketPeer.STATE_CONNECTED state.
   function Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class) return Godot.Global_Scope.Error;

   --  Add_Mesh_Peer, raising Godot_Error unless the result is OK.
   procedure Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class);

   --  The IP used when creating a server. This is set to the wildcard "*" by default, which binds to all
   --  available interfaces. The given IP needs to be in IPv4 or IPv6 address format, for example: "192.168.1.1".
   procedure Set_Bind_Ip (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Ip : Godot.GString);

   --  The underlying ENetConnection created after Create_Client and Create_Server.
   function Get_Host
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer) return Godot.ENetConnection.ENetConnection'Class;

   --  Returns the ENetPacketPeer associated to the given Id.
   function Get_Peer
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Id   : Integer) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   --  Make Extended, an Ada type derived from ENetMultiplayerPeer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetMultiplayerPeer.ENetMultiplayerPeer with private;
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
        (Extended, Name, "ENetMultiplayerPeer", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.ENetMultiplayerPeer;
