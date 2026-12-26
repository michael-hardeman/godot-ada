--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.MultiplayerPeer;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.SceneMultiplayer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.SceneMultiplayer.SceneMultiplayer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return SceneMultiplayer'Class is
   begin
      return SceneMultiplayer'Class (Runtime.Construct_Object ("SceneMultiplayer", SceneMultiplayer'Tag));
   end Create;

   Set_Root_Path_Bind : Runtime.Method_Cache;

   procedure Set_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer; Path : Godot.NodePath) is
   begin
      Runtime.Call (Set_Root_Path_Bind, "SceneMultiplayer", "set_root_path", 1348162250,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], System.Null_Address);
   end Set_Root_Path;

   Get_Root_Path_Bind : Runtime.Method_Cache;

   function Get_Root_Path (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.NodePath is
      Result : aliased Godot.NodePath;
   begin
      Runtime.Call (Get_Root_Path_Bind, "SceneMultiplayer", "get_root_path", 4075236667,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Path;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear (Self : Godot.SceneMultiplayer.SceneMultiplayer) is
   begin
      Runtime.Call (Clear_Bind, "SceneMultiplayer", "clear", 3218959716, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear;

   Disconnect_Peer_Bind : Runtime.Method_Cache;

   procedure Disconnect_Peer (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Disconnect_Peer_Bind, "SceneMultiplayer", "disconnect_peer", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Disconnect_Peer;

   Get_Authenticating_Peers_Bind : Runtime.Method_Cache;

   function Get_Authenticating_Peers (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Authenticating_Peers_Bind, "SceneMultiplayer", "get_authenticating_peers", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Authenticating_Peers;

   Send_Auth_Bind : Runtime.Method_Cache;

   function Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Auth_Bind, "SceneMultiplayer", "send_auth", 506032537,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address, Data.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Auth;

   procedure Send_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer;
      Data : Godot.PackedByteArray) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Auth (Self => Self, Id => Id, Data => Data);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_auth: " & Status_Of_Call'Image;
      end if;
   end Send_Auth;

   Complete_Auth_Bind : Runtime.Method_Cache;

   function Complete_Auth
     (Self : Godot.SceneMultiplayer.SceneMultiplayer;
      Id   : Integer) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Complete_Auth_Bind, "SceneMultiplayer", "complete_auth", 844576869,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Complete_Auth;

   procedure Complete_Auth (Self : Godot.SceneMultiplayer.SceneMultiplayer; Id : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Complete_Auth (Self => Self, Id => Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.complete_auth: " & Status_Of_Call'Image;
      end if;
   end Complete_Auth;

   Set_Auth_Callback_Bind : Runtime.Method_Cache;

   procedure Set_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer; Callback : Godot.Callable) is
   begin
      Runtime.Call (Set_Auth_Callback_Bind, "SceneMultiplayer", "set_auth_callback", 1611583062,
         Runtime.Not_Null (Godot.Handle (Self)), [Callback.Value.Native'Address], System.Null_Address);
   end Set_Auth_Callback;

   Get_Auth_Callback_Bind : Runtime.Method_Cache;

   function Get_Auth_Callback (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Godot.Callable is
      Result : aliased Godot.Callable;
   begin
      Runtime.Call (Get_Auth_Callback_Bind, "SceneMultiplayer", "get_auth_callback", 1307783378,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Auth_Callback;

   Set_Auth_Timeout_Bind : Runtime.Method_Cache;

   procedure Set_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer; Timeout : Long_Float) is
      Timeout_Argument : aliased constant Long_Float := Timeout;
   begin
      Runtime.Call (Set_Auth_Timeout_Bind, "SceneMultiplayer", "set_auth_timeout", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Timeout_Argument'Address], System.Null_Address);
   end Set_Auth_Timeout;

   Get_Auth_Timeout_Bind : Runtime.Method_Cache;

   function Get_Auth_Timeout (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Auth_Timeout_Bind, "SceneMultiplayer", "get_auth_timeout", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Auth_Timeout;

   Set_Refuse_New_Connections_Bind : Runtime.Method_Cache;

   procedure Set_Refuse_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer; Refuse : Boolean) is
      Refuse_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Refuse);
   begin
      Runtime.Call (Set_Refuse_New_Connections_Bind, "SceneMultiplayer", "set_refuse_new_connections", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Refuse_Argument'Address], System.Null_Address);
   end Set_Refuse_New_Connections;

   Is_Refusing_New_Connections_Bind : Runtime.Method_Cache;

   function Is_Refusing_New_Connections (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Refusing_New_Connections_Bind, "SceneMultiplayer", "is_refusing_new_connections", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Refusing_New_Connections;

   Set_Allow_Object_Decoding_Bind : Runtime.Method_Cache;

   procedure Set_Allow_Object_Decoding (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Allow_Object_Decoding_Bind, "SceneMultiplayer", "set_allow_object_decoding", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enable_Argument'Address], System.Null_Address);
   end Set_Allow_Object_Decoding;

   Is_Object_Decoding_Allowed_Bind : Runtime.Method_Cache;

   function Is_Object_Decoding_Allowed (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Object_Decoding_Allowed_Bind, "SceneMultiplayer", "is_object_decoding_allowed", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Object_Decoding_Allowed;

   Set_Server_Relay_Enabled_Bind : Runtime.Method_Cache;

   procedure Set_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer; Enabled : Boolean) is
      Enabled_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enabled);
   begin
      Runtime.Call (Set_Server_Relay_Enabled_Bind, "SceneMultiplayer", "set_server_relay_enabled", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Enabled_Argument'Address], System.Null_Address);
   end Set_Server_Relay_Enabled;

   Is_Server_Relay_Enabled_Bind : Runtime.Method_Cache;

   function Is_Server_Relay_Enabled (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Relay_Enabled_Bind, "SceneMultiplayer", "is_server_relay_enabled", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Server_Relay_Enabled;

   Send_Bytes_Bind : Runtime.Method_Cache;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mode_Argument : aliased constant Interfaces.Integer_64 := Godot.MultiplayerPeer.TransferMode'Enum_Rep (Mode);
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bytes_Bind, "SceneMultiplayer", "send_bytes", 1307428718,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes.Value.Native'Address, Id_Argument'Address,
         Mode_Argument'Address, Channel_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Bytes;

   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Mode    : Godot.MultiplayerPeer.TransferMode;
      Channel : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Bytes (Self => Self, Bytes => Bytes, Id => Id,
        Mode => Mode, Channel => Channel);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_bytes: " & Status_Of_Call'Image;
      end if;
   end Send_Bytes;

   function Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) return Godot.Global_Scope.Error is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Mode_Argument : aliased constant Interfaces.Integer_64 := 2;
      Channel_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Send_Bytes_Bind, "SceneMultiplayer", "send_bytes", 1307428718,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes.Value.Native'Address, Id_Argument'Address,
         Mode_Argument'Address, Channel_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Send_Bytes;

   procedure Send_Bytes
     (Self    : Godot.SceneMultiplayer.SceneMultiplayer;
      Bytes   : Godot.PackedByteArray;
      Id      : Integer := 0;
      Channel : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Send_Bytes (Self => Self, Bytes => Bytes, Id => Id,
        Channel => Channel);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "SceneMultiplayer.send_bytes: " & Status_Of_Call'Image;
      end if;
   end Send_Bytes;

   Get_Max_Sync_Packet_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Sync_Packet_Size_Bind, "SceneMultiplayer", "get_max_sync_packet_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Sync_Packet_Size;

   Set_Max_Sync_Packet_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Sync_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Max_Sync_Packet_Size_Bind, "SceneMultiplayer", "set_max_sync_packet_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Max_Sync_Packet_Size;

   Get_Max_Delta_Packet_Size_Bind : Runtime.Method_Cache;

   function Get_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Delta_Packet_Size_Bind, "SceneMultiplayer", "get_max_delta_packet_size", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Delta_Packet_Size;

   Set_Max_Delta_Packet_Size_Bind : Runtime.Method_Cache;

   procedure Set_Max_Delta_Packet_Size (Self : Godot.SceneMultiplayer.SceneMultiplayer; Size : Integer) is
      Size_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Size);
   begin
      Runtime.Call (Set_Max_Delta_Packet_Size_Bind, "SceneMultiplayer", "set_max_delta_packet_size", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Size_Argument'Address], System.Null_Address);
   end Set_Max_Delta_Packet_Size;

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
         Class := Registry.New_Class (Name, "SceneMultiplayer", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("SceneMultiplayer", Godot.SceneMultiplayer.SceneMultiplayer'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.SceneMultiplayer;
