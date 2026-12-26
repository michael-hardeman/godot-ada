--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.PacketPeer;
with System;

package Godot.PacketPeerExtension is

   type PacketPeerExtension is new Godot.PacketPeer.PacketPeer with null record;

   --  A new PacketPeerExtension, like PacketPeerExtension.new () in GDScript.
   function Create return PacketPeerExtension'Class;

   --  Make Extended, an Ada type derived from PacketPeerExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PacketPeerExtension.PacketPeerExtension with private;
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
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PacketPeerExtension;
