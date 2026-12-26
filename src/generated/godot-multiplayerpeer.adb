--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.MultiplayerPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerPeer.MultiplayerPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Set_Transfer_Channel_Bind : Runtime.Method_Cache;

   procedure Set_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer; Channel : Integer) is
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
   begin
      Runtime.Call (Set_Transfer_Channel_Bind, "MultiplayerPeer", "set_transfer_channel", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Channel_Argument'Address], System.Null_Address);
   end Set_Transfer_Channel;

   Get_Transfer_Channel_Bind : Runtime.Method_Cache;

   function Get_Transfer_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transfer_Channel_Bind, "MultiplayerPeer", "get_transfer_channel", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Transfer_Channel;

   Set_Transfer_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer;
      Mode : Godot.MultiplayerPeer.TransferMode) is
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.MultiplayerPeer.TransferMode'Enum_Rep (Mode);
   begin
      Runtime.Call (Set_Transfer_Mode_Bind, "MultiplayerPeer", "set_transfer_mode", 950411049,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Argument'Address], System.Null_Address);
   end Set_Transfer_Mode;

   Get_Transfer_Mode_Bind : Runtime.Method_Cache;

   function Get_Transfer_Mode
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Transfer_Mode_Bind, "MultiplayerPeer", "get_transfer_mode", 3369852622,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerPeer.TransferMode'Enum_Val (Result);
   end Get_Transfer_Mode;

   Set_Target_Peer_Bind : Runtime.Method_Cache;

   procedure Set_Target_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Set_Target_Peer_Bind, "MultiplayerPeer", "set_target_peer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Set_Target_Peer;

   Get_Packet_Peer_Bind : Runtime.Method_Cache;

   function Get_Packet_Peer (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Peer_Bind, "MultiplayerPeer", "get_packet_peer", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Packet_Peer;

   Get_Packet_Channel_Bind : Runtime.Method_Cache;

   function Get_Packet_Channel (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Channel_Bind, "MultiplayerPeer", "get_packet_channel", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Packet_Channel;

   Get_Packet_Mode_Bind : Runtime.Method_Cache;

   function Get_Packet_Mode (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.TransferMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Packet_Mode_Bind, "MultiplayerPeer", "get_packet_mode", 3369852622,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerPeer.TransferMode'Enum_Val (Result);
   end Get_Packet_Mode;

   Poll_Bind : Runtime.Method_Cache;

   procedure Poll (Self : Godot.MultiplayerPeer.MultiplayerPeer) is
   begin
      Runtime.Call (Poll_Bind, "MultiplayerPeer", "poll", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Poll;

   Close_Bind : Runtime.Method_Cache;

   procedure Close (Self : Godot.MultiplayerPeer.MultiplayerPeer) is
   begin
      Runtime.Call (Close_Bind, "MultiplayerPeer", "close", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Close;

   Disconnect_Peer_Bind : Runtime.Method_Cache;

   procedure Disconnect_Peer
     (Self  : Godot.MultiplayerPeer.MultiplayerPeer;
      Peer  : Integer;
      Force : Boolean := False) is
      Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer);
      Force_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Force);
   begin
      Runtime.Call (Disconnect_Peer_Bind, "MultiplayerPeer", "disconnect_peer", 4023243586,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Argument'Address, Force_Argument'Address], System.Null_Address);
   end Disconnect_Peer;

   Get_Connection_Status_Bind : Runtime.Method_Cache;

   function Get_Connection_Status
     (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Godot.MultiplayerPeer.ConnectionStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Connection_Status_Bind, "MultiplayerPeer", "get_connection_status", 2147374275,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerPeer.ConnectionStatus'Enum_Val (Result);
   end Get_Connection_Status;

   Get_Unique_Id_Bind : Runtime.Method_Cache;

   function Get_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unique_Id_Bind, "MultiplayerPeer", "get_unique_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Unique_Id;

   Generate_Unique_Id_Bind : Runtime.Method_Cache;

   function Generate_Unique_Id (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Generate_Unique_Id_Bind, "MultiplayerPeer", "generate_unique_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Generate_Unique_Id;

   Set_Refuse_New_Connections_Bind : Runtime.Method_Cache;

   procedure Set_Refuse_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Refuse_New_Connections_Bind, "MultiplayerPeer", "set_refuse_new_connections", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Refuse_New_Connections;

   Is_Refusing_New_Connections_Bind : Runtime.Method_Cache;

   function Is_Refusing_New_Connections (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Refusing_New_Connections_Bind, "MultiplayerPeer", "is_refusing_new_connections", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Refusing_New_Connections;

   Is_Server_Relay_Supported_Bind : Runtime.Method_Cache;

   function Is_Server_Relay_Supported (Self : Godot.MultiplayerPeer.MultiplayerPeer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Relay_Supported_Bind, "MultiplayerPeer", "is_server_relay_supported", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Server_Relay_Supported;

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
         Class := Registry.New_Class (Name, "MultiplayerPeer", New_Instance'Unrestricted_Access,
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
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True, Result => Result);
      end Add_Method;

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

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MultiplayerPeer", Godot.MultiplayerPeer.MultiplayerPeer'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.MultiplayerPeer;
