--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerPeer;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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
        MultiplayerAPIExtension'Tag, Counted => True));
   end Create;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "MultiplayerAPIExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Poll /= null then
            Registry.Add_Virtual (Class, "_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Set_Multiplayer_Peer /= null then
            Registry.Add_Virtual (Class, "_set_multiplayer_peer", Set_Multiplayer_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Multiplayer_Peer /= null then
            Registry.Add_Virtual (Class, "_get_multiplayer_peer", Get_Multiplayer_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Unique_Id /= null then
            Registry.Add_Virtual (Class, "_get_unique_id", Get_Unique_Id_Thunk'Unrestricted_Access);
         end if;
         if Get_Peer_Ids /= null then
            Registry.Add_Virtual (Class, "_get_peer_ids", Get_Peer_Ids_Thunk'Unrestricted_Access);
         end if;
         if Rpc /= null then
            Registry.Add_Virtual (Class, "_rpc", Rpc_Thunk'Unrestricted_Access);
         end if;
         if Get_Remote_Sender_Id /= null then
            Registry.Add_Virtual (Class, "_get_remote_sender_id", Get_Remote_Sender_Id_Thunk'Unrestricted_Access);
         end if;
         if Object_Configuration_Add /= null then
            Registry.Add_Virtual (Class, "_object_configuration_add",
              Object_Configuration_Add_Thunk'Unrestricted_Access);
         end if;
         if Object_Configuration_Remove /= null then
            Registry.Add_Virtual (Class, "_object_configuration_remove",
              Object_Configuration_Remove_Thunk'Unrestricted_Access);
         end if;
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiplayerAPIExtension", Godot.MultiplayerAPIExtension.MultiplayerAPIExtension'Tag,
        Make'Access);
   end Register;

begin
   Register;
end Godot.MultiplayerAPIExtension;
