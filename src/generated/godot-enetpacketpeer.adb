--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetPacketPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetPacketPeer.ENetPacketPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Peer_Disconnect_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Bind, "ENetPacketPeer", "peer_disconnect", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect;

   Peer_Disconnect_Later_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect_Later (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Later_Bind, "ENetPacketPeer", "peer_disconnect_later", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect_Later;

   Peer_Disconnect_Now_Bind : Runtime.Method_Cache;

   procedure Peer_Disconnect_Now (Self : Godot.ENetPacketPeer.ENetPacketPeer; Data : Integer := 0) is
      Data_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Data);
   begin
      Runtime.Call (Peer_Disconnect_Now_Bind, "ENetPacketPeer", "peer_disconnect_now", 1995695955,
         Runtime.Not_Null (Godot.Handle (Self)), [Data_Argument'Address], System.Null_Address);
   end Peer_Disconnect_Now;

   Ping_Bind : Runtime.Method_Cache;

   procedure Ping (Self : Godot.ENetPacketPeer.ENetPacketPeer) is
   begin
      Runtime.Call (Ping_Bind, "ENetPacketPeer", "ping", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Ping;

   Ping_Interval_Bind : Runtime.Method_Cache;

   procedure Ping_Interval (Self : Godot.ENetPacketPeer.ENetPacketPeer; Ping_Interval_Value : Integer) is
      Ping_Interval_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Ping_Interval_Value);
   begin
      Runtime.Call (Ping_Interval_Bind, "ENetPacketPeer", "ping_interval", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Ping_Interval_Value_Argument'Address], System.Null_Address);
   end Ping_Interval;

   Reset_Bind : Runtime.Method_Cache;

   procedure Reset (Self : Godot.ENetPacketPeer.ENetPacketPeer) is
   begin
      Runtime.Call (Reset_Bind, "ENetPacketPeer", "reset", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Reset;

   Send_Bind : Runtime.Method_Cache;

   function Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) return Godot.Global_Scope.Error is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bind, "ENetPacketPeer", "send", 120522849, Runtime.Not_Null (Godot.Handle (Self)),
         [Channel_Argument'Address, Packet.Value.Native'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send;

   procedure Send
     (Self    : Godot.ENetPacketPeer.ENetPacketPeer;
      Channel : Integer;
      Packet  : Godot.PackedByteArray;
      Flags   : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send (Self => Self, Channel => Channel, Packet => Packet,
        Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetPacketPeer.send: " & Status_Of_Call'Image;
      end if;
   end Send;

   Throttle_Configure_Bind : Runtime.Method_Cache;

   procedure Throttle_Configure
     (Self         : Godot.ENetPacketPeer.ENetPacketPeer;
      Interval     : Integer;
      Acceleration : Integer;
      Deceleration : Integer) is
      Interval_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Interval);
      Acceleration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Acceleration);
      Deceleration_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Deceleration);
   begin
      Runtime.Call (Throttle_Configure_Bind, "ENetPacketPeer", "throttle_configure", 1649997291,
         Runtime.Not_Null (Godot.Handle (Self)), [Interval_Argument'Address, Acceleration_Argument'Address,
         Deceleration_Argument'Address], System.Null_Address);
   end Throttle_Configure;

   Set_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Timeout
     (Self        : Godot.ENetPacketPeer.ENetPacketPeer;
      Timeout     : Integer;
      Timeout_Min : Integer;
      Timeout_Max : Integer) is
      Timeout_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout);
      Timeout_Min_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout_Min);
      Timeout_Max_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Timeout_Max);
   begin
      Runtime.Call (Set_Timeout_Bind, "ENetPacketPeer", "set_timeout", 1649997291,
         Runtime.Not_Null (Godot.Handle (Self)), [Timeout_Argument'Address, Timeout_Min_Argument'Address,
         Timeout_Max_Argument'Address], System.Null_Address);
   end Set_Timeout;

   Get_Packet_Flags_Bind : Runtime.Method_Cache;

   function Get_Packet_Flags (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Flags_Bind, "ENetPacketPeer", "get_packet_flags", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Packet_Flags;

   Get_Remote_Address_Bind : Runtime.Method_Cache;

   function Get_Remote_Address (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Remote_Address_Bind, "ENetPacketPeer", "get_remote_address", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Remote_Address;

   Get_Remote_Port_Bind : Runtime.Method_Cache;

   function Get_Remote_Port (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Remote_Port_Bind, "ENetPacketPeer", "get_remote_port", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Remote_Port;

   Get_Statistic_Bind : Runtime.Method_Cache;

   function Get_Statistic
     (Self      : Godot.ENetPacketPeer.ENetPacketPeer;
      Statistic : Godot.ENetPacketPeer.PeerStatistic) return Long_Float is
      Statistic_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.ENetPacketPeer.PeerStatistic'Enum_Rep (Statistic);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Statistic_Bind, "ENetPacketPeer", "get_statistic", 1642578323,
         Runtime.Not_Null (Godot.Handle (Self)), [Statistic_Argument'Address], Result'Address);
      return Result;
   end Get_Statistic;

   Get_State_Bind : Runtime.Method_Cache;

   function Get_State (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Godot.ENetPacketPeer.PeerState is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_State_Bind, "ENetPacketPeer", "get_state", 711068532, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ENetPacketPeer.PeerState'Enum_Val (Result);
   end Get_State;

   Get_Channels_Bind : Runtime.Method_Cache;

   function Get_Channels (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Channels_Bind, "ENetPacketPeer", "get_channels", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Channels;

   Is_Active_Bind : Runtime.Method_Cache;

   function Is_Active (Self : Godot.ENetPacketPeer.ENetPacketPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Active_Bind, "ENetPacketPeer", "is_active", 36873697, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Active;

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
         Class := Registry.New_Class (Name, "ENetPacketPeer", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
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

      package body Typed_Property is

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add
           (Property    : Standard.String;
            Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
            Hint_String : Standard.String := "";
            Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
         begin
            Add_Property
              (Property, Kind, Get_Thunk'Unrestricted_Access, Set_Thunk'Unrestricted_Access, Hint, Hint_String,
               Usage);
         end Add;

      end Typed_Property;

      package body Function_0 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Call (Self));
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS, Result => Result_Kind);
         end Add;

      end Function_0;

      package body Function_1 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)], Result => Result_Kind);
         end Add;

      end Function_1;

      package body Function_2 is

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1))));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)],
              Result => Result_Kind);
         end Add;

      end Function_2;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add (Method_Name : Standard.String) is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add;

      end Procedure_0;

      package body Procedure_1 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1)]);
         end Add;

      end Procedure_1;

      package body Procedure_2 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add (Method_Name : Standard.String; Name_1 : Standard.String := "arg_1"; Name_2 : Standard.String :=
           "arg_2") is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_1), (+Name_2, Kind_2)]);
         end Add;

      end Procedure_2;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("ENetPacketPeer", Godot.ENetPacketPeer.ENetPacketPeer'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.ENetPacketPeer;
