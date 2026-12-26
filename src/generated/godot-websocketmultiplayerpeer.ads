--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerPeer;
limited with Godot.TLSOptions;
limited with Godot.WebSocketPeer;

package Godot.WebSocketMultiplayerPeer is

   type WebSocketMultiplayerPeer is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new WebSocketMultiplayerPeer, like WebSocketMultiplayerPeer.new () in GDScript.
   function Create return WebSocketMultiplayerPeer'Class;

   function Create_Client
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Create_Server
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Port               : Integer;
      Bind_Address       : Godot.GString := +"*";
      Tls_Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error;

   function Get_Peer
     (Self    : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Peer_Id : Integer) return Godot.WebSocketPeer.WebSocketPeer'Class;

   function Get_Peer_Address
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Godot.GString;

   function Get_Peer_Port
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Id   : Integer) return Integer;

   function Get_Supported_Protocols
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray;

   procedure Set_Supported_Protocols
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray);

   function Get_Handshake_Headers
     (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Godot.PackedStringArray;

   procedure Set_Handshake_Headers
     (Self      : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Protocols : Godot.PackedStringArray);

   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   procedure Set_Inbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer);

   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   procedure Set_Outbound_Buffer_Size
     (Self        : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Buffer_Size : Integer);

   function Get_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Float;

   procedure Set_Handshake_Timeout (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer; Timeout : Float);

   procedure Set_Max_Queued_Packets
     (Self               : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer;
      Max_Queued_Packets : Integer);

   function Get_Max_Queued_Packets (Self : Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer) return Integer;

   --  Make Extended, an Ada type derived from WebSocketMultiplayerPeer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebSocketMultiplayerPeer.WebSocketMultiplayerPeer with private;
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

end Godot.WebSocketMultiplayerPeer;
