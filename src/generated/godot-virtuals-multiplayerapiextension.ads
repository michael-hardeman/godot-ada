--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Global_Scope;
with Godot.MultiplayerAPIExtension;
with Godot.MultiplayerPeer;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of MultiplayerAPIExtension.
package Godot.Virtuals.MultiplayerAPIExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error;
   procedure Poll (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access procedure
          (Self             : in out Extended;
           Multiplayer_Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class);
   procedure Set_Multiplayer_Peer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.MultiplayerPeer'Class;
   procedure Get_Multiplayer_Peer (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Unique_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array;
   procedure Get_Peer_Ids (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           Peer         : Integer;
           Object_Value : Godot.Object.Object'Class;
           Method       : Godot.StringName;
           Args         : Godot.GArray)
          return Godot.Global_Scope.Error;
   procedure Rpc (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Integer;
   procedure Get_Remote_Sender_Id (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error;
   procedure Object_Configuration_Add (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.MultiplayerAPIExtension.MultiplayerAPIExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error;
   procedure Object_Configuration_Remove (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.MultiplayerAPIExtension;
