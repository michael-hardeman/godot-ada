--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerAPI;
with Godot.Object;
limited with Godot.MultiplayerPeer;

package Godot.MultiplayerAPIExtension is

   type MultiplayerAPIExtension is new Godot.MultiplayerAPI.MultiplayerAPI with null record;

   --  A new MultiplayerAPIExtension, like MultiplayerAPIExtension.new () in GDScript.
   function Create return MultiplayerAPIExtension'Class;

   --  Make Extended, an Ada type derived from MultiplayerAPIExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Poll :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := null;
      Set_Multiplayer_Peer :
        access procedure
          (Self             : in out Extended;
           Multiplayer_Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class) := null;
      Get_Multiplayer_Peer :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.MultiplayerPeer'Class := null;
      Get_Unique_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Get_Peer_Ids :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := null;
      Rpc :
        access function
          (Self         : in out Extended;
           Peer         : Integer;
           Object_Value : Godot.Object.Object'Class;
           Method       : Godot.StringName;
           Args         : Godot.GArray)
          return Godot.Global_Scope.Error := null;
      Get_Remote_Sender_Id :
        access function
          (Self : in out Extended)
          return Integer := null;
      Object_Configuration_Add :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := null;
      Object_Configuration_Remove :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.MultiplayerAPIExtension;
