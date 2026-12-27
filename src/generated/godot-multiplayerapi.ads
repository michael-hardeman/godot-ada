--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.RefCounted;
with Godot.Signals;
limited with Godot.MultiplayerPeer;

package Godot.MultiplayerAPI is

   --  High-level multiplayer API interface.
   --
   --  Base class for high-level multiplayer API implementations. See also MultiplayerPeer.
   --  By default, SceneTree has a reference to an implementation of this class and uses it to provide
   --  multiplayer capabilities (i.e. RPCs) across the whole scene.
   --  It is possible to override the MultiplayerAPI instance used by specific tree branches by calling the
   --  SceneTree.Set_Multiplayer method, effectively allowing to run both client and server in the same scene.
   --  It is also possible to extend or replace the default implementation via scripting or native extensions.
   --  See MultiplayerAPIExtension for details about extensions, SceneMultiplayer for the details about the
   --  default implementation.
   type MultiplayerAPI is new Godot.RefCounted.RefCounted with null record;

   type RPCMode is
      --  Used with Node.Rpc_Config to disable a method or property for all RPC calls, making it unavailable.
      --  Default for all methods.
     (RPC_MODE_DISABLED,
      --  Used with Node.Rpc_Config to set a method to be callable remotely by any peer. Analogous to the
      --  @rpc("any_peer") annotation. Calls are accepted from all remote peers, no matter if they are node's
      --  authority or not.
      RPC_MODE_ANY_PEER,
      --  Used with Node.Rpc_Config to set a method to be callable remotely only by the current multiplayer
      --  authority (which is the server by default). Analogous to the @rpc("authority") annotation. See
      --  Node.Set_Multiplayer_Authority.
      RPC_MODE_AUTHORITY);
   for RPCMode use
     (RPC_MODE_DISABLED => 0,
      RPC_MODE_ANY_PEER => 1,
      RPC_MODE_AUTHORITY => 2);
   for RPCMode'Size use 64;

   --  Returns true if there is a multiplayer_peer set.
   function Has_Multiplayer_Peer (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean;

   --  The peer object to handle the RPC system (effectively enabling networking when set). Depending on the peer
   --  itself, the MultiplayerAPI will become a network server (check with Is_Server) and will set root node's
   --  network mode to authority, or it will become a regular client peer. All child nodes are set to inherit the
   --  network mode by default. Handling of networking-related events (connection, disconnection, new clients) is
   --  done by connecting to MultiplayerAPI's signals.
   function Get_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.MultiplayerPeer.MultiplayerPeer'Class;

   --  The peer object to handle the RPC system (effectively enabling networking when set). Depending on the peer
   --  itself, the MultiplayerAPI will become a network server (check with Is_Server) and will set root node's
   --  network mode to authority, or it will become a regular client peer. All child nodes are set to inherit the
   --  network mode by default. Handling of networking-related events (connection, disconnection, new clients) is
   --  done by connecting to MultiplayerAPI's signals.
   procedure Set_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class);

   --  Returns the unique peer ID of this MultiplayerAPI's multiplayer_peer.
   function Get_Unique_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer;

   --  Returns true if this MultiplayerAPI's multiplayer_peer is valid and in server mode (listening for
   --  connections).
   function Is_Server (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean;

   --  Returns the sender's peer ID for the RPC currently being executed.
   --  Note: This method returns 0 when called outside of an RPC. As such, the original peer ID may be lost when
   --  code execution is delayed (such as with GDScript's await keyword).
   function Get_Remote_Sender_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer;

   --  Method used for polling the MultiplayerAPI. You only need to worry about this if you set
   --  SceneTree.multiplayer_poll to false. By default, SceneTree will poll its MultiplayerAPI(s) for you.
   --  Note: This method results in RPCs being called, so they will be executed in the same context of this
   --  function (e.g. _process, physics, Thread).
   function Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.Global_Scope.Error;

   --  Poll, raising Godot_Error unless the result is OK.
   procedure Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI);

   --  Sends an RPC to the target Peer. The given Method will be called on the remote Object with the provided
   --  Arguments. The RPC may also be called locally depending on the implementation and RPC configuration. See
   --  Node.Rpc and Node.Rpc_Config.
   --  Note: Prefer using Node.Rpc, Node.Rpc_Id, or my_method.rpc(peer, arg1, arg2, ...) (in GDScript), since
   --  they are faster. This method is mostly useful in conjunction with MultiplayerAPIExtension when extending
   --  or replacing the multiplayer capabilities.
   function Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error;

   --  Rpc, raising Godot_Error unless the result is OK.
   procedure Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty);

   --  Notifies the MultiplayerAPI of a new Configuration for the given Object. This method is used internally by
   --  SceneTree to configure the root path for this MultiplayerAPI (passing null and a valid NodePath as
   --  Configuration). This method can be further used by MultiplayerAPI implementations to provide additional
   --  features, refer to specific implementation (e.g. SceneMultiplayer) for details on how they use it.
   --  Note: This method is mostly relevant when extending or overriding the MultiplayerAPI behavior via
   --  MultiplayerAPIExtension.
   function Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error;

   --  Object_Configuration_Add, raising Godot_Error unless the result is OK.
   procedure Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant);

   --  Notifies the MultiplayerAPI to remove a Configuration for the given Object. This method is used internally
   --  by SceneTree to configure the root path for this MultiplayerAPI (passing null and an empty NodePath as
   --  Configuration). This method can be further used by MultiplayerAPI implementations to provide additional
   --  features, refer to specific implementation (e.g. SceneMultiplayer) for details on how they use it.
   --  Note: This method is mostly relevant when extending or overriding the MultiplayerAPI behavior via
   --  MultiplayerAPIExtension.
   function Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error;

   --  Object_Configuration_Remove, raising Godot_Error unless the result is OK.
   procedure Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant);

   --  Returns the peer IDs of all connected peers of this MultiplayerAPI's multiplayer_peer.
   function Get_Peers (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.PackedInt32Array;

   --  Sets the default MultiplayerAPI implementation class. This method can be used by modules and extensions to
   --  configure which implementation will be used by SceneTree when the engine starts.
   procedure Set_Default_Interface (Interface_Name : Godot.StringName);

   --  Returns the default MultiplayerAPI implementation class name. This is usually "SceneMultiplayer" when
   --  SceneMultiplayer is available. See Set_Default_Interface.
   function Get_Default_Interface return Godot.StringName;

   --  Returns a new instance of the default MultiplayerAPI.
   function Create_Default_Interface return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   --  Make Extended, an Ada type derived from MultiplayerAPI, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerAPI.MultiplayerAPI with private;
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
        (Extended, Name, "MultiplayerAPI", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MultiplayerAPI;
