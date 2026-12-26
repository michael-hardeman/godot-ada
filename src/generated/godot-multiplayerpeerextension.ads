--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerPeer;
with System;

package Godot.MultiplayerPeerExtension is

   type MultiplayerPeerExtension is new Godot.MultiplayerPeer.MultiplayerPeer with null record;

   --  A new MultiplayerPeerExtension, like MultiplayerPeerExtension.new () in GDScript.
   function Create return MultiplayerPeerExtension'Class;

   --  Make Extended, an Ada type derived from MultiplayerPeerExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerPeerExtension.MultiplayerPeerExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Packet :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error := null;
      Put_Packet :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := null;
      Get_Available_Packet_Count :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Max_Packet_Size :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Packet_Script :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := null;
      Put_Packet_Script :
        access function
          (Self   : in out Extended;
           Buffer : Godot.PackedByteArray)
          return Godot.Global_Scope.Error := null;
      Get_Packet_Channel :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Packet_Mode :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := null;
      Set_Transfer_Channel :
        access procedure
          (Self    : in out Extended;
           Channel : Integer) := null;
      Get_Transfer_Channel :
        access function
          (Self : in out Extended)
          return Integer := null;
      Set_Transfer_Mode :
        access procedure
          (Self : in out Extended;
           Mode : Godot.MultiplayerPeer.TransferMode) := null;
      Get_Transfer_Mode :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := null;
      Set_Target_Peer :
        access procedure
          (Self : in out Extended;
           Peer : Integer) := null;
      Get_Packet_Peer :
        access function
          (Self : in out Extended)
          return Integer := null;
      Is_Server :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Poll :
        access procedure
          (Self : in out Extended) := null;
      Close :
        access procedure
          (Self : in out Extended) := null;
      Disconnect_Peer :
        access procedure
          (Self  : in out Extended;
           Peer  : Integer;
           Force : Boolean) := null;
      Get_Unique_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Set_Refuse_New_Connections :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean) := null;
      Is_Refusing_New_Connections :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Is_Server_Relay_Supported :
        access function
          (Self : in out Extended)
          return Boolean := null;
      Get_Connection_Status :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.ConnectionStatus := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MultiplayerPeerExtension;
