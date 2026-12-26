--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.StreamPeer;
with Godot.TLSOptions;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.WebSocketPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.WebSocketPeer.WebSocketPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return WebSocketPeer'Class is
   begin
      return WebSocketPeer'Class (Runtime.Construct_Object ("WebSocketPeer", WebSocketPeer'Tag));
   end Create;

   Connect_To_Url_Bind : Runtime.Method_Cache;

   function Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Tls_Client_Options_Argument : aliased constant System.Address := Godot.Handle (Tls_Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Url_Bind, "WebSocketPeer", "connect_to_url", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Url.Value.Native'Address, Tls_Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Url;

   procedure Connect_To_Url
     (Self               : Godot.WebSocketPeer.WebSocketPeer;
      Url                : Godot.GString;
      Tls_Client_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Url (Self => Self, Url => Url,
        Tls_Client_Options => Tls_Client_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketPeer.connect_to_url: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Url;

   function Connect_To_Url
     (Self : Godot.WebSocketPeer.WebSocketPeer;
      Url  : Godot.GString) return Godot.Global_Scope.Error is
      Tls_Client_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Connect_To_Url_Bind, "WebSocketPeer", "connect_to_url", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Url.Value.Native'Address, Tls_Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Connect_To_Url;

   procedure Connect_To_Url (Self : Godot.WebSocketPeer.WebSocketPeer; Url : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Connect_To_Url (Self => Self, Url => Url);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketPeer.connect_to_url: " & Status_Of_Call'Image;
      end if;
   end Connect_To_Url;

   Accept_Stream_Bind : Runtime.Method_Cache;

   function Accept_Stream
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Stream : Godot.StreamPeer.StreamPeer'Class) return Godot.Global_Scope.Error is
      Stream_Argument : aliased constant System.Address := Godot.Handle (Stream);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Accept_Stream_Bind, "WebSocketPeer", "accept_stream", 255125695,
         Runtime.Not_Null (Godot.Handle (Self)), [Stream_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Accept_Stream;

   procedure Accept_Stream (Self : Godot.WebSocketPeer.WebSocketPeer; Stream : Godot.StreamPeer.StreamPeer'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Accept_Stream (Self => Self, Stream => Stream);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketPeer.accept_stream: " & Status_Of_Call'Image;
      end if;
   end Accept_Stream;

   Send_Bind : Runtime.Method_Cache;

   function Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY)
     return Godot.Global_Scope.Error is
      Write_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.WebSocketPeer.WriteMode'Enum_Rep (Write_Mode);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bind, "WebSocketPeer", "send", 2780360567, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address, Write_Mode_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send;

   procedure Send
     (Self       : Godot.WebSocketPeer.WebSocketPeer;
      Message    : Godot.PackedByteArray;
      Write_Mode : Godot.WebSocketPeer.WriteMode := Godot.WebSocketPeer.WRITE_MODE_BINARY) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send (Self => Self, Message => Message,
        Write_Mode => Write_Mode);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketPeer.send: " & Status_Of_Call'Image;
      end if;
   end Send;

   Send_Text_Bind : Runtime.Method_Cache;

   function Send_Text
     (Self    : Godot.WebSocketPeer.WebSocketPeer;
      Message : Godot.GString) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Text_Bind, "WebSocketPeer", "send_text", 166001499, Runtime.Not_Null (Godot.Handle (Self)),
         [Message.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Text;

   procedure Send_Text (Self : Godot.WebSocketPeer.WebSocketPeer; Message : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Text (Self => Self, Message => Message);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "WebSocketPeer.send_text: " & Status_Of_Call'Image;
      end if;
   end Send_Text;

   Was_String_Packet_Bind : Runtime.Method_Cache;

   function Was_String_Packet (Self : Godot.WebSocketPeer.WebSocketPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Was_String_Packet_Bind, "WebSocketPeer", "was_string_packet", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Was_String_Packet;

   Poll_Bind : Runtime.Method_Cache;

   procedure Poll (Self : Godot.WebSocketPeer.WebSocketPeer) is
   begin
      Runtime.Call (Poll_Bind, "WebSocketPeer", "poll", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Poll;

   Close_Bind : Runtime.Method_Cache;

   procedure Close
     (Self   : Godot.WebSocketPeer.WebSocketPeer;
      Code   : Integer := 1000;
      Reason : Godot.GString := "") is
      Code_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Code);
   begin
      Runtime.Call (Close_Bind, "WebSocketPeer", "close", 1047156615, Runtime.Not_Null (Godot.Handle (Self)),
         [Code_Argument'Address, Reason.Value.Native'Address], System.Null_Address);
   end Close;

   Get_Connected_Host_Bind : Runtime.Method_Cache;

   function Get_Connected_Host (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Connected_Host_Bind, "WebSocketPeer", "get_connected_host", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Connected_Host;

   Get_Connected_Port_Bind : Runtime.Method_Cache;

   function Get_Connected_Port (Self : Godot.WebSocketPeer.WebSocketPeer) return Interfaces.Unsigned_16 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connected_Port_Bind, "WebSocketPeer", "get_connected_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_16 (Result);
   end Get_Connected_Port;

   Get_Selected_Protocol_Bind : Runtime.Method_Cache;

   function Get_Selected_Protocol (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Selected_Protocol_Bind, "WebSocketPeer", "get_selected_protocol", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Selected_Protocol;

   Get_Requested_Url_Bind : Runtime.Method_Cache;

   function Get_Requested_Url (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Requested_Url_Bind, "WebSocketPeer", "get_requested_url", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Requested_Url;

   Set_No_Delay_Bind : Runtime.Method_Cache;

   procedure Set_No_Delay (Self : Godot.WebSocketPeer.WebSocketPeer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_No_Delay_Bind, "WebSocketPeer", "set_no_delay", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_No_Delay;

   Get_Current_Outbound_Buffered_Amount_Bind : Runtime.Method_Cache;

   function Get_Current_Outbound_Buffered_Amount (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Current_Outbound_Buffered_Amount_Bind, "WebSocketPeer",
         "get_current_outbound_buffered_amount", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Current_Outbound_Buffered_Amount;

   Get_Ready_State_Bind : Runtime.Method_Cache;

   function Get_Ready_State (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.WebSocketPeer.State is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Ready_State_Bind, "WebSocketPeer", "get_ready_state", 346482985,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.WebSocketPeer.State'Enum_Val (Result);
   end Get_Ready_State;

   Get_Close_Code_Bind : Runtime.Method_Cache;

   function Get_Close_Code (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Close_Code_Bind, "WebSocketPeer", "get_close_code", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Close_Code;

   Get_Close_Reason_Bind : Runtime.Method_Cache;

   function Get_Close_Reason (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Close_Reason_Bind, "WebSocketPeer", "get_close_reason", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Close_Reason;

   Get_Supported_Protocols_Bind : Runtime.Method_Cache;

   function Get_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Supported_Protocols_Bind, "WebSocketPeer", "get_supported_protocols", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Protocols;

   Set_Supported_Protocols_Bind : Runtime.Method_Cache;

   procedure Set_Supported_Protocols (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Supported_Protocols_Bind, "WebSocketPeer", "set_supported_protocols", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Protocols.Value.Native'Address], System.Null_Address);
   end Set_Supported_Protocols;

   Get_Handshake_Headers_Bind : Runtime.Method_Cache;

   function Get_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Handshake_Headers_Bind, "WebSocketPeer", "get_handshake_headers", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Handshake_Headers;

   Set_Handshake_Headers_Bind : Runtime.Method_Cache;

   procedure Set_Handshake_Headers (Self : Godot.WebSocketPeer.WebSocketPeer; Protocols : Godot.PackedStringArray) is
   begin
      Runtime.Call (Set_Handshake_Headers_Bind, "WebSocketPeer", "set_handshake_headers", 4015028928,
         Runtime.Not_Null (Godot.Handle (Self)), [Protocols.Value.Native'Address], System.Null_Address);
   end Set_Handshake_Headers;

   Get_Inbound_Buffer_Size_Bind : Runtime.Method_Cache;

   function Get_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Inbound_Buffer_Size_Bind, "WebSocketPeer", "get_inbound_buffer_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Inbound_Buffer_Size;

   Set_Inbound_Buffer_Size_Bind : Runtime.Method_Cache;

   procedure Set_Inbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer) is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
   begin
      Runtime.Call (Set_Inbound_Buffer_Size_Bind, "WebSocketPeer", "set_inbound_buffer_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], System.Null_Address);
   end Set_Inbound_Buffer_Size;

   Get_Outbound_Buffer_Size_Bind : Runtime.Method_Cache;

   function Get_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Outbound_Buffer_Size_Bind, "WebSocketPeer", "get_outbound_buffer_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Outbound_Buffer_Size;

   Set_Outbound_Buffer_Size_Bind : Runtime.Method_Cache;

   procedure Set_Outbound_Buffer_Size (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer) is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
   begin
      Runtime.Call (Set_Outbound_Buffer_Size_Bind, "WebSocketPeer", "set_outbound_buffer_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], System.Null_Address);
   end Set_Outbound_Buffer_Size;

   Set_Max_Queued_Packets_Bind : Runtime.Method_Cache;

   procedure Set_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer; Buffer_Size : Integer) is
      Buffer_Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Buffer_Size);
   begin
      Runtime.Call (Set_Max_Queued_Packets_Bind, "WebSocketPeer", "set_max_queued_packets", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Size_Argument'Address], System.Null_Address);
   end Set_Max_Queued_Packets;

   Get_Max_Queued_Packets_Bind : Runtime.Method_Cache;

   function Get_Max_Queued_Packets (Self : Godot.WebSocketPeer.WebSocketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Queued_Packets_Bind, "WebSocketPeer", "get_max_queued_packets", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Queued_Packets;

   Set_Heartbeat_Interval_Bind : Runtime.Method_Cache;

   procedure Set_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer; Interval : Long_Float) is
      Interval_Argument : aliased constant Long_Float := Interval;
   begin
      Runtime.Call (Set_Heartbeat_Interval_Bind, "WebSocketPeer", "set_heartbeat_interval", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Interval_Argument'Address], System.Null_Address);
   end Set_Heartbeat_Interval;

   Get_Heartbeat_Interval_Bind : Runtime.Method_Cache;

   function Get_Heartbeat_Interval (Self : Godot.WebSocketPeer.WebSocketPeer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Heartbeat_Interval_Bind, "WebSocketPeer", "get_heartbeat_interval", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Heartbeat_Interval;

   package body Extension is

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;


      procedure Register is
      begin
         Class := Registry.New_Class (Name, "WebSocketPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("WebSocketPeer", Godot.WebSocketPeer.WebSocketPeer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.WebSocketPeer;
