--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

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
      Runtime.Call (Get_Var_Bind, "PacketPeer", "get_var", 3442865206, Godot.Handle (Self),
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
      Runtime.Call (Put_Var_Bind, "PacketPeer", "put_var", 2436251611, Godot.Handle (Self), [Var.Value.Native'Address,
         Full_Objects_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Put_Var;

   Get_Packet_Bind : Runtime.Method_Cache;

   function Get_Packet (Self : Godot.PacketPeer.PacketPeer) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Packet_Bind, "PacketPeer", "get_packet", 2115431945, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Packet;

   Put_Packet_Bind : Runtime.Method_Cache;

   function Put_Packet
     (Self   : Godot.PacketPeer.PacketPeer;
      Buffer : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Put_Packet_Bind, "PacketPeer", "put_packet", 680677267, Godot.Handle (Self),
         [Buffer.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Put_Packet;

   Get_Packet_Error_Bind : Runtime.Method_Cache;

   function Get_Packet_Error (Self : Godot.PacketPeer.PacketPeer) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Error_Bind, "PacketPeer", "get_packet_error", 3185525595, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Get_Packet_Error;

   Get_Available_Packet_Count_Bind : Runtime.Method_Cache;

   function Get_Available_Packet_Count (Self : Godot.PacketPeer.PacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Available_Packet_Count_Bind, "PacketPeer", "get_available_packet_count", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Available_Packet_Count;

   Get_Encode_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   function Get_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Encode_Buffer_Max_Size_Bind, "PacketPeer", "get_encode_buffer_max_size", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Encode_Buffer_Max_Size;

   Set_Encode_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   procedure Set_Encode_Buffer_Max_Size (Self : Godot.PacketPeer.PacketPeer; Max_Size : Integer) is
      Max_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Size);
   begin
      Runtime.Call (Set_Encode_Buffer_Max_Size_Bind, "PacketPeer", "set_encode_buffer_max_size", 1286410249,
         Godot.Handle (Self), [Max_Size_Argument'Address], System.Null_Address);
   end Set_Encode_Buffer_Max_Size;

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


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "PacketPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeer", Godot.PacketPeer.PacketPeer'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PacketPeer;
