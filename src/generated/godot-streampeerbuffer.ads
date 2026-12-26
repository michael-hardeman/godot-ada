--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.StreamPeer;

package Godot.StreamPeerBuffer is

   type StreamPeerBuffer is new Godot.StreamPeer.StreamPeer with null record;

   --  A new StreamPeerBuffer, like StreamPeerBuffer.new () in GDScript.
   function Create return StreamPeerBuffer'Class;

   procedure Seek (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Position : Integer);

   function Get_Size (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer;

   function Get_Position (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Integer;

   procedure Resize (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Size : Integer);

   procedure Set_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer; Data : Godot.PackedByteArray);

   function Get_Data_Array (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.PackedByteArray;

   procedure Clear (Self : Godot.StreamPeerBuffer.StreamPeerBuffer);

   function Duplicate
     (Self : Godot.StreamPeerBuffer.StreamPeerBuffer) return Godot.StreamPeerBuffer.StreamPeerBuffer'Class;

   --  Make Extended, an Ada type derived from StreamPeerBuffer, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerBuffer.StreamPeerBuffer with private;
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

end Godot.StreamPeerBuffer;
