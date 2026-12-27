--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.MultiplayerAPI;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.MultiplayerPeer;

package Godot.MultiplayerAPIExtension is

   --  Base class used for extending the MultiplayerAPI.
   --
   --  This class can be used to extend or replace the default MultiplayerAPI implementation via script or
   --  extensions.
   --  The following example extend the default implementation (SceneMultiplayer) by logging every RPC being
   --  made, and every object being configured for replication.
   --
   --    extends MultiplayerAPIExtension
   --    class_name LogMultiplayer
   --
   --    # We want to extend the default SceneMultiplayer.
   --    var base_multiplayer = SceneMultiplayer.new()
   --
   --    func _init():
   --        # Just passthrough base signals (copied to var to avoid cyclic reference)
   --        var cts = connected_to_server
   --        var cf = connection_failed
   --        var sd = server_disconnected
   --        var pc = peer_connected
   --        var pd = peer_disconnected
   --        base_multiplayer.connected_to_server.connect(func(): cts.emit())
   --        base_multiplayer.connection_failed.connect(func(): cf.emit())
   --        base_multiplayer.server_disconnected.connect(func(): sd.emit())
   --        base_multiplayer.peer_connected.connect(func(id): pc.emit(id))
   --        base_multiplayer.peer_disconnected.connect(func(id): pd.emit(id))
   --
   --    func _poll():
   --        return base_multiplayer.poll()
   --
   --    # Log RPC being made and forward it to the default multiplayer.
   --    func _rpc(peer: int, object: Object, method: StringName, args: Array) -> Error:
   --        print("Got RPC for %d: %s::%s(%s)" % [peer, object, method, args])
   --        return base_multiplayer.rpc(peer, object, method, args)
   --
   --    # Log configuration add. E.g. root path (nullptr, NodePath), replication (Node, Spawner|Synchronizer), custom.
   --    func _object_configuration_add(object, config: Variant) -> Error:
   --        if config is MultiplayerSynchronizer:
   --            print("Adding synchronization configuration for %s. Synchronizer: %s" % [object, config])
   --        elif config is MultiplayerSpawner:
   --            print("Adding node %s to the spawn list. Spawner: %s" % [object, config])
   --        return base_multiplayer.object_configuration_add(object, config)
   --
   --    # Log configuration remove. E.g. root path (nullptr, NodePath), replication (Node, Spawner|Synchronizer), custo
   --  m.
   --    func _object_configuration_remove(object, config: Variant) -> Error:
   --        if config is MultiplayerSynchronizer:
   --            print("Removing synchronization configuration for %s. Synchronizer: %s" % [object, config])
   --        elif config is MultiplayerSpawner:
   --            print("Removing node %s from the spawn list. Spawner: %s" % [object, config])
   --        return base_multiplayer.object_configuration_remove(object, config)
   --
   --    # These can be optional, but in our case we want to extend SceneMultiplayer, so forward everything.
   --    func _set_multiplayer_peer(p_peer: MultiplayerPeer):
   --        base_multiplayer.multiplayer_peer = p_peer
   --
   --    func _get_multiplayer_peer() -> MultiplayerPeer:
   --        return base_multiplayer.multiplayer_peer
   --
   --    func _get_unique_id() -> int:
   --        return base_multiplayer.get_unique_id()
   --
   --    func _get_remote_sender_id() -> int:
   --        return base_multiplayer.get_remote_sender_id()
   --
   --    func _get_peer_ids() -> PackedInt32Array:
   --        return base_multiplayer.get_peers()
   --
   --  Then in your main scene or in an autoload call SceneTree.Set_Multiplayer to start using your custom
   --  MultiplayerAPI:
   --
   --    # autoload.gd
   --    func _enter_tree():
   --        # Sets our custom multiplayer as the main one in SceneTree.
   --        get_tree().set_multiplayer(LogMultiplayer.new())
   --
   --  Native extensions can alternatively use the MultiplayerAPI.Set_Default_Interface method during
   --  initialization to configure themselves as the default implementation.
   type MultiplayerAPIExtension is new Godot.MultiplayerAPI.MultiplayerAPI with null record;

   --  A new MultiplayerAPIExtension, like MultiplayerAPIExtension.new () in GDScript.
   function Create return MultiplayerAPIExtension'Class;

   --  Make Extended, an Ada type derived from MultiplayerAPIExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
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
      --  Callback for MultiplayerAPI.Poll.
      Poll :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := null;
      --  Called when the MultiplayerAPI.multiplayer_peer is set.
      Set_Multiplayer_Peer :
        access procedure
          (Self             : in out Extended;
           Multiplayer_Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class) := null;
      --  Called when the MultiplayerAPI.multiplayer_peer is retrieved.
      Get_Multiplayer_Peer :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.MultiplayerPeer'Class := null;
      --  Callback for MultiplayerAPI.Get_Unique_Id.
      Get_Unique_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Callback for MultiplayerAPI.Get_Peers.
      Get_Peer_Ids :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      --  Callback for MultiplayerAPI.Rpc.
      Rpc :
        access function
          (Self         : in out Extended;
           Peer         : Integer;
           Object_Value : Godot.Object.Object'Class;
           Method       : Godot.StringName;
           Args         : Godot.GArray)
          return Godot.Global_Scope.Error := null;
      --  Callback for MultiplayerAPI.Get_Remote_Sender_Id.
      Get_Remote_Sender_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      --  Callback for MultiplayerAPI.Object_Configuration_Add.
      Object_Configuration_Add :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := null;
      --  Callback for MultiplayerAPI.Object_Configuration_Remove.
      Object_Configuration_Remove :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "MultiplayerAPIExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.MultiplayerAPIExtension;
