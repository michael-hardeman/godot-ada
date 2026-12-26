--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeerSocket;

package Godot.StreamPeerUDS is

   type StreamPeerUDS is new Godot.StreamPeerSocket.StreamPeerSocket with null record;

   --  A new StreamPeerUDS, like StreamPeerUDS.new () in GDScript.
   function Create return StreamPeerUDS'Class;

   function Bind (Self : Godot.StreamPeerUDS.StreamPeerUDS; Path : Godot.GString) return Godot.Global_Scope.Error;

   function Connect_To_Host
     (Self : Godot.StreamPeerUDS.StreamPeerUDS;
      Path : Godot.GString) return Godot.Global_Scope.Error;

   function Get_Connected_Path (Self : Godot.StreamPeerUDS.StreamPeerUDS) return Godot.GString;

   --  Make Extended, an Ada type derived from StreamPeerUDS, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerUDS.StreamPeerUDS with private;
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

end Godot.StreamPeerUDS;
