--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

package body Godot.WebRTCDataChannel is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebRTCDataChannel.WebRTCDataChannel do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "WebRTCDataChannel", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebRTCDataChannel.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) is
   begin
      Runtime.Call (Close_Bind, "WebRTCDataChannel", "close", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   Was_String_Packet_Bind : Runtime.Method_Cache;

   function Was_String_Packet (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Was_String_Packet_Bind, "WebRTCDataChannel", "was_string_packet", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Was_String_Packet;

   Set_Write_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Write_Mode
     (Self       : Godot.WebRTCDataChannel.WebRTCDataChannel;
      Write_Mode : Godot.WebRTCDataChannel.WriteMode) is
      Write_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.WebRTCDataChannel.WriteMode'Enum_Rep (Write_Mode);
   begin
      Runtime.Call (Set_Write_Mode_Bind, "WebRTCDataChannel", "set_write_mode", 1999768052,
         Runtime.Not_Null (Godot.Handle (Self)), [Write_Mode_Argument'Address], System.Null_Address);
   end Set_Write_Mode;

   Get_Write_Mode_Bind : Runtime.Method_Cache;

   function Get_Write_Mode
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.WriteMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Write_Mode_Bind, "WebRTCDataChannel", "get_write_mode", 2848495172,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCDataChannel.WriteMode'Enum_Val (Result);
   end Get_Write_Mode;

   Get_Ready_State_Bind : Runtime.Method_Cache;

   function Get_Ready_State
     (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.WebRTCDataChannel.ChannelState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ready_State_Bind, "WebRTCDataChannel", "get_ready_state", 3501143017,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebRTCDataChannel.ChannelState'Enum_Val (Result);
   end Get_Ready_State;

   Get_Label_Bind : Runtime.Method_Cache;

   function Get_Label (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Label_Bind, "WebRTCDataChannel", "get_label", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Label;

   Is_Ordered_Bind : Runtime.Method_Cache;

   function Is_Ordered (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Ordered_Bind, "WebRTCDataChannel", "is_ordered", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Ordered;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Id_Bind, "WebRTCDataChannel", "get_id", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Id;

   Get_Max_Packet_Life_Time_Bind : Runtime.Method_Cache;

   function Get_Max_Packet_Life_Time (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Packet_Life_Time_Bind, "WebRTCDataChannel", "get_max_packet_life_time", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Packet_Life_Time;

   Get_Max_Retransmits_Bind : Runtime.Method_Cache;

   function Get_Max_Retransmits (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Retransmits_Bind, "WebRTCDataChannel", "get_max_retransmits", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Retransmits;

   Get_Protocol_Bind : Runtime.Method_Cache;

   function Get_Protocol (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Protocol_Bind, "WebRTCDataChannel", "get_protocol", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Protocol;

   Is_Negotiated_Bind : Runtime.Method_Cache;

   function Is_Negotiated (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Negotiated_Bind, "WebRTCDataChannel", "is_negotiated", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Negotiated;

   Get_Buffered_Amount_Bind : Runtime.Method_Cache;

   function Get_Buffered_Amount (Self : Godot.WebRTCDataChannel.WebRTCDataChannel) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Buffered_Amount_Bind, "WebRTCDataChannel", "get_buffered_amount", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Buffered_Amount;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebRTCDataChannel", Godot.WebRTCDataChannel.WebRTCDataChannel'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.WebRTCDataChannel;
