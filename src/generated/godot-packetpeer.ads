--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.RefCounted;

package Godot.PacketPeer is

   type PacketPeer is new Godot.RefCounted.RefCounted with null record;

   function Get_Var (Self : Godot.PacketPeer.PacketPeer; Allow_Objects : Boolean := False) return Godot.Variant;

   function Put_Var
     (Self         : Godot.PacketPeer.PacketPeer;
      Var          : Godot.Variant;
      Full_Objects : Boolean := False) return Godot.Global_Scope.Error;

   function Get_Packet (Self : Godot.PacketPeer.PacketPeer) return Godot.PackedByteArray;

   function Put_Packet
     (Self   : Godot.PacketPeer.PacketPeer;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error;

   function Get_Packet_Error (Self : Godot.PacketPeer.PacketPeer) return Godot.Global_Scope.Error;

   function Get_Available_Packet_Count (Self : Godot.PacketPeer.PacketPeer) return Integer;

   function Get_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer) return Integer;

   procedure Set_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer; Max_Size : Integer);

   --  Make Extended, an Ada type derived from PacketPeer, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeer.PacketPeer with private;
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

end Godot.PacketPeer;
