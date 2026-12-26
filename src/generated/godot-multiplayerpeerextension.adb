--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.MultiplayerPeerExtension;

package body Godot.MultiplayerPeerExtension is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerPeerExtension.MultiplayerPeerExtension do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MultiplayerPeerExtension'Class is
   begin
      return MultiplayerPeerExtension'Class (Runtime.Construct_Object ("MultiplayerPeerExtension",
        MultiplayerPeerExtension'Tag));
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

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Get_Packet_Callback :
        access function
          (Self          : in out Extended;
           R_Buffer      : System.Address;
           R_Buffer_Size : System.Address)
          return Godot.Global_Scope.Error := Get_Packet;
      procedure Get_Packet_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Packet
          (Extended, Get_Packet_Callback);
      Put_Packet_Callback :
        access function
          (Self        : in out Extended;
           Buffer      : System.Address;
           Buffer_Size : Integer)
          return Godot.Global_Scope.Error := Put_Packet;
      procedure Put_Packet_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Put_Packet
          (Extended, Put_Packet_Callback);
      Get_Available_Packet_Count_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Available_Packet_Count;
      procedure Get_Available_Packet_Count_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Available_Packet_Count
          (Extended, Get_Available_Packet_Count_Callback);
      Get_Max_Packet_Size_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Max_Packet_Size;
      procedure Get_Max_Packet_Size_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Max_Packet_Size
          (Extended, Get_Max_Packet_Size_Callback);
      Get_Packet_Script_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedByteArray := Get_Packet_Script;
      procedure Get_Packet_Script_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Packet_Script
          (Extended, Get_Packet_Script_Callback);
      Put_Packet_Script_Callback :
        access function
          (Self   : in out Extended;
           Buffer : Godot.PackedByteArray)
          return Godot.Global_Scope.Error := Put_Packet_Script;
      procedure Put_Packet_Script_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Put_Packet_Script
          (Extended, Put_Packet_Script_Callback);
      Get_Packet_Channel_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Packet_Channel;
      procedure Get_Packet_Channel_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Packet_Channel
          (Extended, Get_Packet_Channel_Callback);
      Get_Packet_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := Get_Packet_Mode;
      procedure Get_Packet_Mode_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Packet_Mode
          (Extended, Get_Packet_Mode_Callback);
      Set_Transfer_Channel_Callback :
        access procedure
          (Self    : in out Extended;
           Channel : Integer) := Set_Transfer_Channel;
      procedure Set_Transfer_Channel_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Set_Transfer_Channel
          (Extended, Set_Transfer_Channel_Callback);
      Get_Transfer_Channel_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Transfer_Channel;
      procedure Get_Transfer_Channel_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Transfer_Channel
          (Extended, Get_Transfer_Channel_Callback);
      Set_Transfer_Mode_Callback :
        access procedure
          (Self : in out Extended;
           Mode : Godot.MultiplayerPeer.TransferMode) := Set_Transfer_Mode;
      procedure Set_Transfer_Mode_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Set_Transfer_Mode
          (Extended, Set_Transfer_Mode_Callback);
      Get_Transfer_Mode_Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.TransferMode := Get_Transfer_Mode;
      procedure Get_Transfer_Mode_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Transfer_Mode
          (Extended, Get_Transfer_Mode_Callback);
      Set_Target_Peer_Callback :
        access procedure
          (Self : in out Extended;
           Peer : Integer) := Set_Target_Peer;
      procedure Set_Target_Peer_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Set_Target_Peer
          (Extended, Set_Target_Peer_Callback);
      Get_Packet_Peer_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Packet_Peer;
      procedure Get_Packet_Peer_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Packet_Peer
          (Extended, Get_Packet_Peer_Callback);
      Is_Server_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Server;
      procedure Is_Server_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Is_Server
          (Extended, Is_Server_Callback);
      Poll_Callback :
        access procedure
          (Self : in out Extended) := Poll;
      procedure Poll_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Poll
          (Extended, Poll_Callback);
      Close_Callback :
        access procedure
          (Self : in out Extended) := Close;
      procedure Close_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Close
          (Extended, Close_Callback);
      Disconnect_Peer_Callback :
        access procedure
          (Self  : in out Extended;
           Peer  : Integer;
           Force : Boolean) := Disconnect_Peer;
      procedure Disconnect_Peer_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Disconnect_Peer
          (Extended, Disconnect_Peer_Callback);
      Get_Unique_Id_Callback :
        access function
          (Self : in out Extended)
          return Integer := Get_Unique_Id;
      procedure Get_Unique_Id_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Unique_Id
          (Extended, Get_Unique_Id_Callback);
      Set_Refuse_New_Connections_Callback :
        access procedure
          (Self   : in out Extended;
           Enable : Boolean) := Set_Refuse_New_Connections;
      procedure Set_Refuse_New_Connections_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Set_Refuse_New_Connections
          (Extended, Set_Refuse_New_Connections_Callback);
      Is_Refusing_New_Connections_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Refusing_New_Connections;
      procedure Is_Refusing_New_Connections_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Is_Refusing_New_Connections
          (Extended, Is_Refusing_New_Connections_Callback);
      Is_Server_Relay_Supported_Callback :
        access function
          (Self : in out Extended)
          return Boolean := Is_Server_Relay_Supported;
      procedure Is_Server_Relay_Supported_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Is_Server_Relay_Supported
          (Extended, Is_Server_Relay_Supported_Callback);
      Get_Connection_Status_Callback :
        access function
          (Self : in out Extended)
          return Godot.MultiplayerPeer.ConnectionStatus := Get_Connection_Status;
      procedure Get_Connection_Status_Thunk
        is new Godot.Virtuals.MultiplayerPeerExtension.Get_Connection_Status
          (Extended, Get_Connection_Status_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Class := Registry.New_Class (Name, "MultiplayerPeerExtension", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Get_Packet /= null then
            Registry.Add_Virtual (Class, "_get_packet", Get_Packet_Thunk'Unrestricted_Access);
         end if;
         if Put_Packet /= null then
            Registry.Add_Virtual (Class, "_put_packet", Put_Packet_Thunk'Unrestricted_Access);
         end if;
         if Get_Available_Packet_Count /= null then
            Registry.Add_Virtual (Class, "_get_available_packet_count",
              Get_Available_Packet_Count_Thunk'Unrestricted_Access);
         end if;
         if Get_Max_Packet_Size /= null then
            Registry.Add_Virtual (Class, "_get_max_packet_size", Get_Max_Packet_Size_Thunk'Unrestricted_Access);
         end if;
         if Get_Packet_Script /= null then
            Registry.Add_Virtual (Class, "_get_packet_script", Get_Packet_Script_Thunk'Unrestricted_Access);
         end if;
         if Put_Packet_Script /= null then
            Registry.Add_Virtual (Class, "_put_packet_script", Put_Packet_Script_Thunk'Unrestricted_Access);
         end if;
         if Get_Packet_Channel /= null then
            Registry.Add_Virtual (Class, "_get_packet_channel", Get_Packet_Channel_Thunk'Unrestricted_Access);
         end if;
         if Get_Packet_Mode /= null then
            Registry.Add_Virtual (Class, "_get_packet_mode", Get_Packet_Mode_Thunk'Unrestricted_Access);
         end if;
         if Set_Transfer_Channel /= null then
            Registry.Add_Virtual (Class, "_set_transfer_channel", Set_Transfer_Channel_Thunk'Unrestricted_Access);
         end if;
         if Get_Transfer_Channel /= null then
            Registry.Add_Virtual (Class, "_get_transfer_channel", Get_Transfer_Channel_Thunk'Unrestricted_Access);
         end if;
         if Set_Transfer_Mode /= null then
            Registry.Add_Virtual (Class, "_set_transfer_mode", Set_Transfer_Mode_Thunk'Unrestricted_Access);
         end if;
         if Get_Transfer_Mode /= null then
            Registry.Add_Virtual (Class, "_get_transfer_mode", Get_Transfer_Mode_Thunk'Unrestricted_Access);
         end if;
         if Set_Target_Peer /= null then
            Registry.Add_Virtual (Class, "_set_target_peer", Set_Target_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Packet_Peer /= null then
            Registry.Add_Virtual (Class, "_get_packet_peer", Get_Packet_Peer_Thunk'Unrestricted_Access);
         end if;
         if Is_Server /= null then
            Registry.Add_Virtual (Class, "_is_server", Is_Server_Thunk'Unrestricted_Access);
         end if;
         if Poll /= null then
            Registry.Add_Virtual (Class, "_poll", Poll_Thunk'Unrestricted_Access);
         end if;
         if Close /= null then
            Registry.Add_Virtual (Class, "_close", Close_Thunk'Unrestricted_Access);
         end if;
         if Disconnect_Peer /= null then
            Registry.Add_Virtual (Class, "_disconnect_peer", Disconnect_Peer_Thunk'Unrestricted_Access);
         end if;
         if Get_Unique_Id /= null then
            Registry.Add_Virtual (Class, "_get_unique_id", Get_Unique_Id_Thunk'Unrestricted_Access);
         end if;
         if Set_Refuse_New_Connections /= null then
            Registry.Add_Virtual (Class, "_set_refuse_new_connections",
              Set_Refuse_New_Connections_Thunk'Unrestricted_Access);
         end if;
         if Is_Refusing_New_Connections /= null then
            Registry.Add_Virtual (Class, "_is_refusing_new_connections",
              Is_Refusing_New_Connections_Thunk'Unrestricted_Access);
         end if;
         if Is_Server_Relay_Supported /= null then
            Registry.Add_Virtual (Class, "_is_server_relay_supported",
              Is_Server_Relay_Supported_Thunk'Unrestricted_Access);
         end if;
         if Get_Connection_Status /= null then
            Registry.Add_Virtual (Class, "_get_connection_status", Get_Connection_Status_Thunk'Unrestricted_Access);
         end if;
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
      Runtime.Register_Class ("MultiplayerPeerExtension", Godot.MultiplayerPeerExtension.MultiplayerPeerExtension'Tag,
        Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MultiplayerPeerExtension;
