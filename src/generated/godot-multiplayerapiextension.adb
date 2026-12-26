--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerPeer;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.MultiplayerAPIExtension;

package body Godot.MultiplayerAPIExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerAPIExtension.MultiplayerAPIExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MultiplayerAPIExtension'Class is
   begin
      return MultiplayerAPIExtension'Class (Runtime.Construct_Object ("MultiplayerAPIExtension",
        MultiplayerAPIExtension'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Poll_Callback :
        access function
          (Self : in out Extended)
          return Godot.Global_Scope.Error := Poll;
      procedure Poll_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Poll
          (Extended, Poll_Callback);
      Set_Multiplayer_Peer_Callback :
        access procedure
          (Self             : in out Extended;
           Multiplayer_Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class) := Set_Multiplayer_Peer;
      procedure Set_Multiplayer_Peer_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Set_Multiplayer_Peer
          (Extended, Set_Multiplayer_Peer_Callback);
      Get_Multiplayer_Peer_Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.MultiplayerPeer'Class := Get_Multiplayer_Peer;
      procedure Get_Multiplayer_Peer_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Get_Multiplayer_Peer
          (Extended, Get_Multiplayer_Peer_Callback);
      Get_Unique_Id_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Unique_Id;
      procedure Get_Unique_Id_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Get_Unique_Id
          (Extended, Get_Unique_Id_Callback);
      Get_Peer_Ids_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedInt32Array := Get_Peer_Ids;
      procedure Get_Peer_Ids_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Get_Peer_Ids
          (Extended, Get_Peer_Ids_Callback);
      Rpc_Callback :
        access function
          (Self         : in out Extended;
           Peer         : Integer;
           Object_Value : Godot.Object.Object'Class;
           Method       : Godot.StringName;
           Args         : Godot.GArray)
          return Godot.Global_Scope.Error := Rpc;
      procedure Rpc_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Rpc
          (Extended, Rpc_Callback);
      Get_Remote_Sender_Id_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Remote_Sender_Id;
      procedure Get_Remote_Sender_Id_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Get_Remote_Sender_Id
          (Extended, Get_Remote_Sender_Id_Callback);
      Object_Configuration_Add_Callback :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := Object_Configuration_Add;
      procedure Object_Configuration_Add_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Object_Configuration_Add
          (Extended, Object_Configuration_Add_Callback);
      Object_Configuration_Remove_Callback :
        access function
          (Self          : in out Extended;
           Object_Value  : Godot.Object.Object'Class;
           Configuration : Godot.Variant)
          return Godot.Global_Scope.Error := Object_Configuration_Remove;
      procedure Object_Configuration_Remove_Thunk
        is new Godot.Virtuals.MultiplayerAPIExtension.Object_Configuration_Remove
          (Extended, Object_Configuration_Remove_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Poll /= null then
            Shared.Add_Virtual ("_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Set_Multiplayer_Peer /= null then
            Shared.Add_Virtual ("_set_multiplayer_peer", Set_Multiplayer_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Multiplayer_Peer /= null then
            Shared.Add_Virtual ("_get_multiplayer_peer", Get_Multiplayer_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Unique_Id /= null then
            Shared.Add_Virtual ("_get_unique_id", Get_Unique_Id_Thunk'Unrestricted_Access);
         end if;
         if Get_Peer_Ids /= null then
            Shared.Add_Virtual ("_get_peer_ids", Get_Peer_Ids_Thunk'Unrestricted_Access);
         end if;
         if Rpc /= null then
            Shared.Add_Virtual ("_rpc", Rpc_Thunk'Unrestricted_Access);
         end if;
         if Get_Remote_Sender_Id /= null then
            Shared.Add_Virtual ("_get_remote_sender_id", Get_Remote_Sender_Id_Thunk'Unrestricted_Access);
         end if;
         if Object_Configuration_Add /= null then
            Shared.Add_Virtual ("_object_configuration_add", Object_Configuration_Add_Thunk'Unrestricted_Access);
         end if;
         if Object_Configuration_Remove /= null then
            Shared.Add_Virtual ("_object_configuration_remove", Object_Configuration_Remove_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiplayerAPIExtension", Godot.MultiplayerAPIExtension.MultiplayerAPIExtension'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MultiplayerAPIExtension;
