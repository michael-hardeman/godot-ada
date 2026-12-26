--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ENetPacketPeer;
with Godot.Runtime;
with Godot.TLSOptions;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetConnection is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetConnection.ENetConnection do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ENetConnection'Class is
   begin
      return ENetConnection'Class (Runtime.Construct_Object ("ENetConnection", ENetConnection'Tag));
   end Create;

   Create_Host_Bound_Bind : Runtime.Method_Cache;

   function Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Bind_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Bind_Port);
      Max_Peers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Peers);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Host_Bound_Bind, "ENetConnection", "create_host_bound", 1515002313,
         Runtime.Not_Null (Godot.Handle (Self)), [Bind_Address.Value.Native'Address, Bind_Port_Argument'Address,
         Max_Peers_Argument'Address, Max_Channels_Argument'Address, In_Bandwidth_Argument'Address,
         Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Host_Bound;

   procedure Create_Host_Bound
     (Self          : Godot.ENetConnection.ENetConnection;
      Bind_Address  : Godot.GString;
      Bind_Port     : Integer;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Host_Bound (Self => Self,
        Bind_Address => Bind_Address, Bind_Port => Bind_Port, Max_Peers => Max_Peers, Max_Channels => Max_Channels,
        In_Bandwidth => In_Bandwidth, Out_Bandwidth => Out_Bandwidth);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetConnection.create_host_bound: " & Status_Of_Call'Image;
      end if;
   end Create_Host_Bound;

   Create_Host_Bind : Runtime.Method_Cache;

   function Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Max_Peers_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Peers);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Host_Bind, "ENetConnection", "create_host", 117198950,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Peers_Argument'Address, Max_Channels_Argument'Address,
         In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Host;

   procedure Create_Host
     (Self          : Godot.ENetConnection.ENetConnection;
      Max_Peers     : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Host (Self => Self, Max_Peers => Max_Peers,
        Max_Channels => Max_Channels, In_Bandwidth => In_Bandwidth, Out_Bandwidth => Out_Bandwidth);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetConnection.create_host: " & Status_Of_Call'Image;
      end if;
   end Create_Host;

   Destroy_Bind : Runtime.Method_Cache;

   procedure Destroy (Self : Godot.ENetConnection.ENetConnection) is
   begin
      Runtime.Call (Destroy_Bind, "ENetConnection", "destroy", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Destroy;

   Connect_To_Host_Bind : Runtime.Method_Cache;

   function Connect_To_Host
     (Self     : Godot.ENetConnection.ENetConnection;
      Address  : Godot.GString;
      Port     : Integer;
      Channels : Integer := 0;
      Data     : Integer := 0) return Godot.ENetPacketPeer.ENetPacketPeer'Class is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channels);
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Connect_To_Host_Bind, "ENetConnection", "connect_to_host", 2171300490,
         Runtime.Not_Null (Godot.Handle (Self)), [Address.Value.Native'Address, Port_Argument'Address,
         Channels_Argument'Address, Data_Argument'Address], Result'Address);
      return Godot.ENetPacketPeer.ENetPacketPeer'Class (Runtime.Wrap (Result, Godot.ENetPacketPeer.ENetPacketPeer'Tag,
         Owned => True));
   end Connect_To_Host;

   Service_Bind : Runtime.Method_Cache;

   function Service (Self : Godot.ENetConnection.ENetConnection; Timeout : Integer := 0) return Godot.GArray is
      Timeout_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Service_Bind, "ENetConnection", "service", 2402345344, Runtime.Not_Null (Godot.Handle (Self)),
         [Timeout_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Service;

   Flush_Bind : Runtime.Method_Cache;

   procedure Flush (Self : Godot.ENetConnection.ENetConnection) is
   begin
      Runtime.Call (Flush_Bind, "ENetConnection", "flush", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Flush;

   Bandwidth_Limit_Bind : Runtime.Method_Cache;

   procedure Bandwidth_Limit
     (Self          : Godot.ENetConnection.ENetConnection;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) is
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
   begin
      Runtime.Call (Bandwidth_Limit_Bind, "ENetConnection", "bandwidth_limit", 2302169788,
         Runtime.Not_Null (Godot.Handle (Self)), [In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address],
         System.Null_Address);
   end Bandwidth_Limit;

   Channel_Limit_Bind : Runtime.Method_Cache;

   procedure Channel_Limit (Self : Godot.ENetConnection.ENetConnection; Limit : Integer) is
      Limit_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Limit);
   begin
      Runtime.Call (Channel_Limit_Bind, "ENetConnection", "channel_limit", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Limit_Argument'Address], System.Null_Address);
   end Channel_Limit;

   Broadcast_Bind : Runtime.Method_Cache;

   procedure Broadcast
     (Self    : Godot.ENetConnection.ENetConnection;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
   begin
      Runtime.Call (Broadcast_Bind, "ENetConnection", "broadcast", 2772371345, Runtime.Not_Null (Godot.Handle (Self)),
         [Channel_Argument'Address, Packet.Value.Native'Address, Flags_Argument'Address], System.Null_Address);
   end Broadcast;

   Compress_Bind : Runtime.Method_Cache;

   procedure Compress (Self : Godot.ENetConnection.ENetConnection; Mode : Godot.ENetConnection.CompressionMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.ENetConnection.CompressionMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Compress_Bind, "ENetConnection", "compress", 2660215187, Runtime.Not_Null (Godot.Handle (Self)),
         [Mode_Argument'Address], System.Null_Address);
   end Compress;

   Dtls_Server_Setup_Bind : Runtime.Method_Cache;

   function Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Server_Options_Argument : aliased constant System.Address := Godot.Handle (Server_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dtls_Server_Setup_Bind, "ENetConnection", "dtls_server_setup", 1262296096,
         Runtime.Not_Null (Godot.Handle (Self)), [Server_Options_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dtls_Server_Setup;

   procedure Dtls_Server_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Server_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Dtls_Server_Setup (Self => Self,
        Server_Options => Server_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetConnection.dtls_server_setup: " & Status_Of_Call'Image;
      end if;
   end Dtls_Server_Setup;

   Dtls_Client_Setup_Bind : Runtime.Method_Cache;

   function Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) return Godot.Global_Scope.Error is
      Client_Options_Argument : aliased constant System.Address := Godot.Handle (Client_Options);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dtls_Client_Setup_Bind, "ENetConnection", "dtls_client_setup", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Hostname.Value.Native'Address, Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dtls_Client_Setup;

   procedure Dtls_Client_Setup
     (Self           : Godot.ENetConnection.ENetConnection;
      Hostname       : Godot.GString;
      Client_Options : Godot.TLSOptions.TLSOptions'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Dtls_Client_Setup (Self => Self, Hostname => Hostname,
        Client_Options => Client_Options);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetConnection.dtls_client_setup: " & Status_Of_Call'Image;
      end if;
   end Dtls_Client_Setup;

   function Dtls_Client_Setup
     (Self     : Godot.ENetConnection.ENetConnection;
      Hostname : Godot.GString) return Godot.Global_Scope.Error is
      Client_Options_Argument : aliased constant System.Address := System.Null_Address;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Dtls_Client_Setup_Bind, "ENetConnection", "dtls_client_setup", 1966198364,
         Runtime.Not_Null (Godot.Handle (Self)), [Hostname.Value.Native'Address, Client_Options_Argument'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Dtls_Client_Setup;

   procedure Dtls_Client_Setup (Self : Godot.ENetConnection.ENetConnection; Hostname : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Dtls_Client_Setup (Self => Self, Hostname => Hostname);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetConnection.dtls_client_setup: " & Status_Of_Call'Image;
      end if;
   end Dtls_Client_Setup;

   Refuse_New_Connections_Bind : Runtime.Method_Cache;

   procedure Refuse_New_Connections (Self : Godot.ENetConnection.ENetConnection; Refuse : Boolean) is
      Refuse_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Refuse);
   begin
      Runtime.Call (Refuse_New_Connections_Bind, "ENetConnection", "refuse_new_connections", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Refuse_Argument'Address], System.Null_Address);
   end Refuse_New_Connections;

   Pop_Statistic_Bind : Runtime.Method_Cache;

   function Pop_Statistic
     (Self      : Godot.ENetConnection.ENetConnection;
      Statistic : Godot.ENetConnection.HostStatistic) return Long_Float is
      Statistic_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ENetConnection.HostStatistic'Enum_Rep (Statistic);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Pop_Statistic_Bind, "ENetConnection", "pop_statistic", 2166904170,
         Runtime.Not_Null (Godot.Handle (Self)), [Statistic_Argument'Address], Result'Address);
      return Result;
   end Pop_Statistic;

   Get_Max_Channels_Bind : Runtime.Method_Cache;

   function Get_Max_Channels (Self : Godot.ENetConnection.ENetConnection) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Channels_Bind, "ENetConnection", "get_max_channels", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Channels;

   Get_Local_Port_Bind : Runtime.Method_Cache;

   function Get_Local_Port (Self : Godot.ENetConnection.ENetConnection) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Local_Port_Bind, "ENetConnection", "get_local_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Local_Port;

   Get_Peers_Bind : Runtime.Method_Cache;

   function Get_Peers (Self : Godot.ENetConnection.ENetConnection) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Peers_Bind, "ENetConnection", "get_peers", 2915620761, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Peers;

   Socket_Send_Bind : Runtime.Method_Cache;

   procedure Socket_Send
     (Self                : Godot.ENetConnection.ENetConnection;
      Destination_Address : Godot.GString;
      Destination_Port    : Integer;
      Packet              : Godot.PackedByteArray) is
      Destination_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Destination_Port);
   begin
      Runtime.Call (Socket_Send_Bind, "ENetConnection", "socket_send", 1100646812,
         Runtime.Not_Null (Godot.Handle (Self)), [Destination_Address.Value.Native'Address,
         Destination_Port_Argument'Address, Packet.Value.Native'Address], System.Null_Address);
   end Socket_Send;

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
         Class := Registry.New_Class (Name, "ENetConnection", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ENetConnection", Godot.ENetConnection.ENetConnection'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ENetConnection;
