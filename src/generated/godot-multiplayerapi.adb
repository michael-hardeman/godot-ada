--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerPeer;
with Godot.Runtime;
with Interfaces;
with System;

package body Godot.MultiplayerAPI is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerAPI.MultiplayerAPI do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Has_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   function Has_Multiplayer_Peer (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Multiplayer_Peer_Bind, "MultiplayerAPI", "has_multiplayer_peer", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Multiplayer_Peer;

   Get_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   function Get_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.MultiplayerPeer.MultiplayerPeer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Multiplayer_Peer_Bind, "MultiplayerAPI", "get_multiplayer_peer", 3223692825,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerPeer.MultiplayerPeer'Class (Runtime.Wrap (Result,
         Godot.MultiplayerPeer.MultiplayerPeer'Tag, Owned => True));
   end Get_Multiplayer_Peer;

   Set_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   procedure Set_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class) is
      Peer_Argument : aliased constant System.Address := Godot.Handle (Peer);
   begin
      Runtime.Call (Set_Multiplayer_Peer_Bind, "MultiplayerAPI", "set_multiplayer_peer", 3694835298,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Argument'Address], System.Null_Address);
   end Set_Multiplayer_Peer;

   Get_Unique_Id_Bind : Runtime.Method_Cache;

   function Get_Unique_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unique_Id_Bind, "MultiplayerAPI", "get_unique_id", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Unique_Id;

   Is_Server_Bind : Runtime.Method_Cache;

   function Is_Server (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Bind, "MultiplayerAPI", "is_server", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Server;

   Get_Remote_Sender_Id_Bind : Runtime.Method_Cache;

   function Get_Remote_Sender_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Remote_Sender_Id_Bind, "MultiplayerAPI", "get_remote_sender_id", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Remote_Sender_Id;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "MultiplayerAPI", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Rpc_Bind : Runtime.Method_Cache;

   function Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error is
      Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer);
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rpc_Bind, "MultiplayerAPI", "rpc", 2077486355, Runtime.Not_Null (Godot.Handle (Self)),
         [Peer_Argument'Address, Object_Value_Argument'Address, Method.Value.Native'Address,
         Arguments.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rpc;

   procedure Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rpc (Self => Self, Peer => Peer,
        Object_Value => Object_Value, Method => Method, Arguments => Arguments);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.rpc: " & Status_Of_Call'Image;
      end if;
   end Rpc;

   Object_Configuration_Add_Bind : Runtime.Method_Cache;

   function Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Object_Configuration_Add_Bind, "MultiplayerAPI", "object_configuration_add", 1171879464,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Configuration.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Object_Configuration_Add;

   procedure Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Object_Configuration_Add (Self => Self,
        Object_Value => Object_Value, Configuration => Configuration);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.object_configuration_add: " & Status_Of_Call'Image;
      end if;
   end Object_Configuration_Add;

   Object_Configuration_Remove_Bind : Runtime.Method_Cache;

   function Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Object_Configuration_Remove_Bind, "MultiplayerAPI", "object_configuration_remove", 1171879464,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Configuration.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Object_Configuration_Remove;

   procedure Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Object_Configuration_Remove (Self => Self,
        Object_Value => Object_Value, Configuration => Configuration);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.object_configuration_remove: " & Status_Of_Call'Image;
      end if;
   end Object_Configuration_Remove;

   Get_Peers_Bind : Runtime.Method_Cache;

   function Get_Peers (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Peers_Bind, "MultiplayerAPI", "get_peers", 969006518, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Peers;

   Set_Default_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Default_Interface (Interface_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Default_Interface_Bind, "MultiplayerAPI", "set_default_interface", 3304788590,
         System.Null_Address, [Interface_Name.Value.Native'Address], System.Null_Address);
   end Set_Default_Interface;

   Get_Default_Interface_Bind : Runtime.Method_Cache;

   function Get_Default_Interface return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Default_Interface_Bind, "MultiplayerAPI", "get_default_interface", 2737447660,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Default_Interface;

   Create_Default_Interface_Bind : Runtime.Method_Cache;

   function Create_Default_Interface return Godot.MultiplayerAPI.MultiplayerAPI'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Default_Interface_Bind, "MultiplayerAPI", "create_default_interface", 3294156723,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerAPI.MultiplayerAPI'Class (Runtime.Wrap (Result, Godot.MultiplayerAPI.MultiplayerAPI'Tag,
         Owned => True));
   end Create_Default_Interface;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiplayerAPI", Godot.MultiplayerAPI.MultiplayerAPI'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MultiplayerAPI;
