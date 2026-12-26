--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerPeer;
limited with Godot.ENetConnection;
limited with Godot.ENetPacketPeer;

package Godot.ENetMultiplayerPeer is

   type ENetMultiplayerPeer is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new ENetMultiplayerPeer, like ENetMultiplayerPeer.new () in GDScript.
   function Create return ENetMultiplayerPeer'Class;

   function Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error;

   function Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0) return Godot.Global_Scope.Error;

   function Create_Mesh
     (Self      : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Unique_Id : Integer) return Godot.Global_Scope.Error;

   function Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class) return Godot.Global_Scope.Error;

   procedure Set_Bind_Ip (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Ip : Godot.GString);

   function Get_Host
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer) return Godot.ENetConnection.ENetConnection'Class;

   function Get_Peer
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Id   : Integer) return Godot.ENetPacketPeer.ENetPacketPeer'Class;

   --  Make Extended, an Ada type derived from ENetMultiplayerPeer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ENetMultiplayerPeer.ENetMultiplayerPeer with private;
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

end Godot.ENetMultiplayerPeer;
