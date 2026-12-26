--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.StreamPeer;
with System;

package Godot.StreamPeerExtension is

   type StreamPeerExtension is new Godot.StreamPeer.StreamPeer with null record;

   --  A new StreamPeerExtension, like StreamPeerExtension.new () in GDScript.
   function Create return StreamPeerExtension'Class;

   --  Make Extended, an Ada type derived from StreamPeerExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StreamPeerExtension.StreamPeerExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Get_Data :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error := null;
      Get_Partial_Data :
        access function
          (Self       : in out Extended;
           R_Buffer   : System.Address;
           R_Bytes    : Integer;
           R_Received : System.Address)
          return Godot.Global_Scope.Error := null;
      Put_Data :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error := null;
      Put_Partial_Data :
        access function
          (Self   : in out Extended;
           Data   : System.Address;
           Bytes  : Integer;
           R_Sent : System.Address)
          return Godot.Global_Scope.Error := null;
      Get_Available_Bytes :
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

end Godot.StreamPeerExtension;
