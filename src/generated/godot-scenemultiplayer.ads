--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerAPI;
limited with Godot.MultiplayerPeer;

package Godot.SceneMultiplayer is

   type SceneMultiplayer is new Godot.MultiplayerAPI.MultiplayerAPI with null record;

   --  A new SceneMultiplayer, like SceneMultiplayer.new () in GDScript.
   function Create return SceneMultiplayer'Class;

   procedure Set_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer; Path : Godot.NodePath);

   function Get_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.NodePath;

   procedure Clear (Self : Godot.SceneMultiplayer.SceneMultiplayer);

   procedure Disconnect_Peer (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer);

   function Get_Authenticating_Peers (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.PackedInt32Array;

   function Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Complete_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer) return Godot.Global_Scope.Error;

   procedure Set_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer; Callback : Godot.Callable);

   function Get_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.Callable;

   procedure Set_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer; Timeout : Long_Float);

   function Get_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Long_Float;

   procedure Set_Refuse_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer; Refuse : Boolean);

   function Is_Refusing_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   procedure Set_Allow_Object_Decoding (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enable : Boolean);

   function Is_Object_Decoding_Allowed (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   procedure Set_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enabled : Boolean);

   function Is_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) return Godot.Global_Scope.Error;

   function Get_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   procedure Set_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   function Get_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer;

   procedure Set_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer);

   --  Make Extended, an Ada type derived from SceneMultiplayer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SceneMultiplayer.SceneMultiplayer with private;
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

end Godot.SceneMultiplayer;
