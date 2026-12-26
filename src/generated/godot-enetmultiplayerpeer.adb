--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.ENetConnection;
with Godot.ENetPacketPeer;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.ENetMultiplayerPeer is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return ENetMultiplayerPeer'Class is
   begin
      return ENetMultiplayerPeer'Class (Runtime.Construct_Object ("ENetMultiplayerPeer", ENetMultiplayerPeer'Tag));
   end Create;

   Create_Server_Bind : Runtime.Method_Cache;

   function Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Max_Clients_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Clients);
      Max_Channels_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Channels);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Server_Bind, "ENetMultiplayerPeer", "create_server", 2917761309,
         Runtime.Not_Null (Godot.Handle (Self)), [Port_Argument'Address, Max_Clients_Argument'Address,
         Max_Channels_Argument'Address, In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Server;

   procedure Create_Server
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Port          : Integer;
      Max_Clients   : Integer := 32;
      Max_Channels  : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Server (Self => Self, Port => Port,
        Max_Clients => Max_Clients, Max_Channels => Max_Channels, In_Bandwidth => In_Bandwidth,
        Out_Bandwidth => Out_Bandwidth);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetMultiplayerPeer.create_server: " & Status_Of_Call'Image;
      end if;
   end Create_Server;

   Create_Client_Bind : Runtime.Method_Cache;

   function Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0) return Godot.Global_Scope.Error is
      Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Port);
      Channel_Count_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Channel_Count);
      In_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (In_Bandwidth);
      Out_Bandwidth_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Out_Bandwidth);
      Local_Port_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Local_Port);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Client_Bind, "ENetMultiplayerPeer", "create_client", 2327163476,
         Runtime.Not_Null (Godot.Handle (Self)), [Address.Value.Native'Address, Port_Argument'Address,
         Channel_Count_Argument'Address, In_Bandwidth_Argument'Address, Out_Bandwidth_Argument'Address,
         Local_Port_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Client;

   procedure Create_Client
     (Self          : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Address       : Godot.GString;
      Port          : Integer;
      Channel_Count : Integer := 0;
      In_Bandwidth  : Integer := 0;
      Out_Bandwidth : Integer := 0;
      Local_Port    : Integer := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Client (Self => Self, Address => Address,
        Port => Port, Channel_Count => Channel_Count, In_Bandwidth => In_Bandwidth, Out_Bandwidth => Out_Bandwidth,
        Local_Port => Local_Port);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetMultiplayerPeer.create_client: " & Status_Of_Call'Image;
      end if;
   end Create_Client;

   Create_Mesh_Bind : Runtime.Method_Cache;

   function Create_Mesh
     (Self      : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Unique_Id : Integer) return Godot.Global_Scope.Error is
      Unique_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Unique_Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Create_Mesh_Bind, "ENetMultiplayerPeer", "create_mesh", 844576869,
         Runtime.Not_Null (Godot.Handle (Self)), [Unique_Id_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Create_Mesh;

   procedure Create_Mesh (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Unique_Id : Integer) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Create_Mesh (Self => Self, Unique_Id => Unique_Id);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetMultiplayerPeer.create_mesh: " & Status_Of_Call'Image;
      end if;
   end Create_Mesh;

   Add_Mesh_Peer_Bind : Runtime.Method_Cache;

   function Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class) return Godot.Global_Scope.Error is
      Peer_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer_Id);
      Host_Argument : aliased constant System.Address := Godot.Handle (Host);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Add_Mesh_Peer_Bind, "ENetMultiplayerPeer", "add_mesh_peer", 1293458335,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Id_Argument'Address, Host_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Add_Mesh_Peer;

   procedure Add_Mesh_Peer
     (Self    : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Peer_Id : Integer;
      Host    : Godot.ENetConnection.ENetConnection'Class) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Add_Mesh_Peer (Self => Self, Peer_Id => Peer_Id,
        Host => Host);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "ENetMultiplayerPeer.add_mesh_peer: " & Status_Of_Call'Image;
      end if;
   end Add_Mesh_Peer;

   Set_Bind_Ip_Bind : Runtime.Method_Cache;

   procedure Set_Bind_Ip (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer; Ip : Godot.GString) is
   begin
      Runtime.Call (Set_Bind_Ip_Bind, "ENetMultiplayerPeer", "set_bind_ip", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Ip.Value.Native'Address], System.Null_Address);
   end Set_Bind_Ip;

   Get_Host_Bind : Runtime.Method_Cache;

   function Get_Host
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer) return Godot.ENetConnection.ENetConnection'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Host_Bind, "ENetMultiplayerPeer", "get_host", 4103238886,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.ENetConnection.ENetConnection'Class (Runtime.Wrap (Result, Godot.ENetConnection.ENetConnection'Tag,
         Owned => True));
   end Get_Host;

   Get_Peer_Bind : Runtime.Method_Cache;

   function Get_Peer
     (Self : Godot.ENetMultiplayerPeer.ENetMultiplayerPeer;
      Id   : Integer) return Godot.ENetPacketPeer.ENetPacketPeer'Class is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Peer_Bind, "ENetMultiplayerPeer", "get_peer", 3793311544,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.ENetPacketPeer.ENetPacketPeer'Class (Runtime.Wrap (Result, Godot.ENetPacketPeer.ENetPacketPeer'Tag,
         Owned => True));
   end Get_Peer;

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
         Class := Registry.New_Class (Name, "ENetMultiplayerPeer", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("ENetMultiplayerPeer", Godot.ENetMultiplayerPeer.ENetMultiplayerPeer'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.ENetMultiplayerPeer;
