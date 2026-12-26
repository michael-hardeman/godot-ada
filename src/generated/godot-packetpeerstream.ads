--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PacketPeer;
limited with Godot.StreamPeer;

package Godot.PacketPeerStream is

   type PacketPeerStream is new Godot.PacketPeer.PacketPeer with null record;

   --  A new PacketPeerStream, like PacketPeerStream.new () in GDScript.
   function Create return PacketPeerStream'Class;

   procedure Set_Stream_Peer
     (Self : Godot.PacketPeerStream.PacketPeerStream;
      Peer : Godot.StreamPeer.StreamPeer'Class);

   function Get_Stream_Peer (Self : Godot.PacketPeerStream.PacketPeerStream) return Godot.StreamPeer.StreamPeer'Class;

   procedure Set_Input_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream; Max_Size_Bytes : Integer);

   procedure Set_Output_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream; Max_Size_Bytes : Integer);

   function Get_Input_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream) return Integer;

   function Get_Output_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream) return Integer;

   --  Make Extended, an Ada type derived from PacketPeerStream, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerStream.PacketPeerStream with private;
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

end Godot.PacketPeerStream;
