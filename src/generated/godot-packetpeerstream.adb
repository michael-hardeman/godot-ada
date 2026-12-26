--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeer;
with Interfaces;
with System;

package body Godot.PacketPeerStream is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PacketPeerStream.PacketPeerStream do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PacketPeerStream'Class is
   begin
      return PacketPeerStream'Class (Runtime.Construct_Object ("PacketPeerStream", PacketPeerStream'Tag));
   end Create;

   Set_Stream_Peer_Bind : Runtime.Method_Cache;

   procedure Set_Stream_Peer
     (Self : Godot.PacketPeerStream.PacketPeerStream;
      Peer : Godot.StreamPeer.StreamPeer'Class) is
      Peer_Argument : aliased constant System.Address := Godot.Handle (Peer);
   begin
      Runtime.Call (Set_Stream_Peer_Bind, "PacketPeerStream", "set_stream_peer", 3281897016,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Argument'Address], System.Null_Address);
   end Set_Stream_Peer;

   Get_Stream_Peer_Bind : Runtime.Method_Cache;

   function Get_Stream_Peer (Self : Godot.PacketPeerStream.PacketPeerStream) return Godot.StreamPeer.StreamPeer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Stream_Peer_Bind, "PacketPeerStream", "get_stream_peer", 2741655269,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.StreamPeer.StreamPeer'Class (Runtime.Wrap (Result, Godot.StreamPeer.StreamPeer'Tag, Owned => True));
   end Get_Stream_Peer;

   Set_Input_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   procedure Set_Input_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream; Max_Size_Bytes : Integer) is
      Max_Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Size_Bytes);
   begin
      Runtime.Call (Set_Input_Buffer_Max_Size_Bind, "PacketPeerStream", "set_input_buffer_max_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Size_Bytes_Argument'Address], System.Null_Address);
   end Set_Input_Buffer_Max_Size;

   Set_Output_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   procedure Set_Output_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream; Max_Size_Bytes : Integer) is
      Max_Size_Bytes_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Size_Bytes);
   begin
      Runtime.Call (Set_Output_Buffer_Max_Size_Bind, "PacketPeerStream", "set_output_buffer_max_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Size_Bytes_Argument'Address], System.Null_Address);
   end Set_Output_Buffer_Max_Size;

   Get_Input_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   function Get_Input_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Input_Buffer_Max_Size_Bind, "PacketPeerStream", "get_input_buffer_max_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Input_Buffer_Max_Size;

   Get_Output_Buffer_Max_Size_Bind : Runtime.Method_Cache;

   function Get_Output_Buffer_Max_Size (Self : Godot.PacketPeerStream.PacketPeerStream) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Output_Buffer_Max_Size_Bind, "PacketPeerStream", "get_output_buffer_max_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Output_Buffer_Max_Size;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PacketPeerStream", Godot.PacketPeerStream.PacketPeerStream'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.PacketPeerStream;
