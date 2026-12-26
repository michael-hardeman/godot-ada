--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.PacketPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PacketPeer.PacketPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Get_Var_Bind : Runtime.Method_Cache;

   function Get_Var (Self : Godot.PacketPeer.PacketPeer; Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Var_Bind, "PacketPeer", "get_var", 3442865206, Runtime.Not_Null (Godot.Handle (Self)),
         [Allow_Objects_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Var;

   Put_Var_Bind : Runtime.Method_Cache;

   function Put_Var
     (Self         : Godot.PacketPeer.PacketPeer;
      Var          : Godot.Variant;
      Full_Objects : Boolean := False) return Godot.Global_Scope.Error is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Put_Var_Bind, "PacketPeer", "put_var", 2436251611, Runtime.Not_Null (Godot.Handle (Self)),
         [Var.Value.Native'Address, Full_Objects_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Put_Var;

   procedure Put_Var
     (Self         : Godot.PacketPeer.PacketPeer;
      Var          : Godot.Variant;
      Full_Objects : Boolean := False) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Put_Var (Self => Self, Var => Var,
        Full_Objects => Full_Objects);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PacketPeer.put_var: " & Status_Of_Call'Image;
      end if;
   end Put_Var;

   Get_Packet_Bind : Runtime.Method_Cache;

   function Get_Packet (Self : Godot.PacketPeer.PacketPeer) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Packet_Bind, "PacketPeer", "get_packet", 2115431945, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Packet;

   Put_Packet_Bind : Runtime.Method_Cache;

   function Put_Packet
     (Self   : Godot.PacketPeer.PacketPeer;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Put_Packet_Bind, "PacketPeer", "put_packet", 680677267, Runtime.Not_Null (Godot.Handle (Self)),
         [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Put_Packet;

   procedure Put_Packet (Self : Godot.PacketPeer.PacketPeer; Buffer : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Put_Packet (Self => Self, Buffer => Buffer);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PacketPeer.put_packet: " & Status_Of_Call'Image;
      end if;
   end Put_Packet;

   Get_Packet_Error_Bind : Runtime.Method_Cache;

   function Get_Packet_Error (Self : Godot.PacketPeer.PacketPeer) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Error_Bind, "PacketPeer", "get_packet_error", 3185525595,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Packet_Error;

   procedure Get_Packet_Error (Self : Godot.PacketPeer.PacketPeer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Get_Packet_Error (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "PacketPeer.get_packet_error: " & Status_Of_Call'Image;
      end if;
   end Get_Packet_Error;

   Get_Available_Packet_Count_Bind : Runtime.Method_Cache;

   function Get_Available_Packet_Count (Self : Godot.PacketPeer.PacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Available_Packet_Count_Bind, "PacketPeer", "get_available_packet_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Available_Packet_Count;

   Get_Encode_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   function Get_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Encode_Buffer_Max_Size_Bind, "PacketPeer", "get_encode_buffer_max_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Encode_Buffer_Max_Size;

   Set_Encode_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   procedure Set_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer; Max_Size : Integer) is
      Max_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Size);
   begin
      Runtime.Call (Set_Encode_Buffer_Max_Size_Bind, "PacketPeer", "set_encode_buffer_max_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Size_Argument'Address], System.Null_Address);
   end Set_Encode_Buffer_Max_Size;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeer", Godot.PacketPeer.PacketPeer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PacketPeer;
