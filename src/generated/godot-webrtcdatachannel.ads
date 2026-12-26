--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;

package Godot.WebRTCDataChannel is

   type WebRTCDataChannel is new Godot.PacketPeer.PacketPeer with null record;

   type WriteMode is
     (WRITE_MODE_TEXT,
      WRITE_MODE_BINARY);
   for WriteMode use
     (WRITE_MODE_TEXT => 0,
      WRITE_MODE_BINARY => 1);
   for WriteMode'Size use 64;

   type ChannelState is
     (STATE_CONNECTING,
      STATE_OPEN,
      STATE_CLOSING,
      STATE_CLOSED);
   for ChannelState use
     (STATE_CONNECTING => 0,
      STATE_OPEN => 1,
      STATE_CLOSING => 2,
      STATE_CLOSED => 3);
   for ChannelState'Size use 64;

   function Poll (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.Global_Scope.Error;

   procedure Close (Self : Godot.WebRTCDataChannel.WebRTCDataChannel);

   function Was_String_Packet (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   procedure Set_Write_Mode
     (Self       : Godot.WebRTCDataChannel.WebRTCDataChannel;
      Write_Mode : Godot.WebRTCDataChannel.WriteMode);

   function Get_Write_Mode
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.WriteMode;

   function Get_Ready_State
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.ChannelState;

   function Get_Label (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString;

   function Is_Ordered (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   function Get_Id (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   function Get_Max_Packet_Life_Time (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   function Get_Max_Retransmits (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   function Get_Protocol (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString;

   function Is_Negotiated (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean;

   function Get_Buffered_Amount (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer;

   --  Make Extended, an Ada type derived from WebRTCDataChannel, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.WebRTCDataChannel.WebRTCDataChannel with private;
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

end Godot.WebRTCDataChannel;
