--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.Object;
with Godot.RefCounted;
limited with Godot.MultiplayerPeer;

package Godot.MultiplayerAPI is

   type MultiplayerAPI is new Godot.RefCounted.RefCounted with null record;

   type RPCMode is
     (RPC_MODE_DISABLED,
      RPC_MODE_ANY_PEER,
      RPC_MODE_AUTHORITY);
   for RPCMode use
     (RPC_MODE_DISABLED => 0,
      RPC_MODE_ANY_PEER => 1,
      RPC_MODE_AUTHORITY => 2);
   for RPCMode'Size use 64;

   function Has_Multiplayer_Peer (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean;

   function Get_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.MultiplayerPeer.MultiplayerPeer'Class;

   procedure Set_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class);

   function Get_Unique_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer;

   function Is_Server (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean;

   function Get_Remote_Sender_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer;

   function Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.Global_Scope.Error;

   function Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error;

   function Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error;

   function Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error;

   function Get_Peers (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.PackedInt32Array;

   procedure Set_Default_Interface (Interface_Name : Godot.StringName);

   function Get_Default_Interface return Godot.StringName;

   function Create_Default_Interface return Godot.MultiplayerAPI.MultiplayerAPI'Class;

   --  Make Extended, an Ada type derived from MultiplayerAPI, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerAPI.MultiplayerAPI with private;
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

end Godot.MultiplayerAPI;
