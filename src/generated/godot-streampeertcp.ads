--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeerSocket;

package Godot.StreamPeerTCP is

   type StreamPeerTCP is new Godot.StreamPeerSocket.StreamPeerSocket with null record;

   --  A new StreamPeerTCP, like StreamPeerTCP.new () in GDScript.
   function Create return StreamPeerTCP'Class;

   function Bind
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Port : Integer;
      Host : Godot.GString := +"*") return Godot.Global_Scope.Error;

   function Connect_To_Host
     (Self : Godot.StreamPeerTCP.StreamPeerTCP;
      Host : Godot.GString;
      Port : Integer) return Godot.Global_Scope.Error;

   function Get_Connected_Host (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Godot.GString;

   function Get_Connected_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer;

   function Get_Local_Port (Self : Godot.StreamPeerTCP.StreamPeerTCP) return Integer;

   procedure Set_No_Delay (Self : Godot.StreamPeerTCP.StreamPeerTCP; Enabled : Boolean);

   --  Make Extended, an Ada type derived from StreamPeerTCP, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerTCP.StreamPeerTCP with private;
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

end Godot.StreamPeerTCP;
