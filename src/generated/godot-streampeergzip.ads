--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeer;

package Godot.StreamPeerGZIP is

   type StreamPeerGZIP is new Godot.StreamPeer.StreamPeer with null record;

   --  A new StreamPeerGZIP, like StreamPeerGZIP.new () in GDScript.
   function Create return StreamPeerGZIP'Class;

   function Start_Compression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) return Godot.Global_Scope.Error;

   function Start_Decompression
     (Self        : Godot.StreamPeerGZIP.StreamPeerGZIP;
      Use_Deflate : Boolean := False;
      Buffer_Size : Integer := 65535) return Godot.Global_Scope.Error;

   function Finish (Self : Godot.StreamPeerGZIP.StreamPeerGZIP) return Godot.Global_Scope.Error;

   procedure Clear (Self : Godot.StreamPeerGZIP.StreamPeerGZIP);

   --  Make Extended, an Ada type derived from StreamPeerGZIP, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerGZIP.StreamPeerGZIP with private;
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

end Godot.StreamPeerGZIP;
