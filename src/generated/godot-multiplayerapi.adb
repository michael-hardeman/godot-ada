--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.MultiplayerPeer;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.MultiplayerAPI is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MultiplayerAPI.MultiplayerAPI do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Has_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   function Has_Multiplayer_Peer (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Multiplayer_Peer_Bind, "MultiplayerAPI", "has_multiplayer_peer", 2240911060,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Has_Multiplayer_Peer;

   Get_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   function Get_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.MultiplayerPeer.MultiplayerPeer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Multiplayer_Peer_Bind, "MultiplayerAPI", "get_multiplayer_peer", 3223692825,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerPeer.MultiplayerPeer'Class (Runtime.Wrap (Result,
         Godot.MultiplayerPeer.MultiplayerPeer'Tag, Owned => True));
   end Get_Multiplayer_Peer;

   Set_Multiplayer_Peer_Bind : Runtime.Method_Cache;

   procedure Set_Multiplayer_Peer
     (Self : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer : Godot.MultiplayerPeer.MultiplayerPeer'Class) is
      Peer_Argument : aliased constant System.Address := Godot.Handle (Peer);
   begin
      Runtime.Call (Set_Multiplayer_Peer_Bind, "MultiplayerAPI", "set_multiplayer_peer", 3694835298,
         Runtime.Not_Null (Godot.Handle (Self)), [Peer_Argument'Address], System.Null_Address);
   end Set_Multiplayer_Peer;

   Get_Unique_Id_Bind : Runtime.Method_Cache;

   function Get_Unique_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Unique_Id_Bind, "MultiplayerAPI", "get_unique_id", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Unique_Id;

   Is_Server_Bind : Runtime.Method_Cache;

   function Is_Server (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Server_Bind, "MultiplayerAPI", "is_server", 2240911060, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Server;

   Get_Remote_Sender_Id_Bind : Runtime.Method_Cache;

   function Get_Remote_Sender_Id (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Remote_Sender_Id_Bind, "MultiplayerAPI", "get_remote_sender_id", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Remote_Sender_Id;

   Poll_Bind : Runtime.Method_Cache;

   function Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.Global_Scope.Error is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Poll_Bind, "MultiplayerAPI", "poll", 166280745, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Poll;

   procedure Poll (Self : Godot.MultiplayerAPI.MultiplayerAPI) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Poll (Self => Self);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.poll: " & Status_Of_Call'Image;
      end if;
   end Poll;

   Rpc_Bind : Runtime.Method_Cache;

   function Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) return Godot.Global_Scope.Error is
      Peer_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Peer);
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Rpc_Bind, "MultiplayerAPI", "rpc", 2077486355, Runtime.Not_Null (Godot.Handle (Self)),
         [Peer_Argument'Address, Object_Value_Argument'Address, Method.Value.Native'Address,
         Arguments.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Rpc;

   procedure Rpc
     (Self         : Godot.MultiplayerAPI.MultiplayerAPI;
      Peer         : Integer;
      Object_Value : Godot.Object.Object'Class;
      Method       : Godot.StringName;
      Arguments    : Godot.GArray := Godot.Empty) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Rpc (Self => Self, Peer => Peer,
        Object_Value => Object_Value, Method => Method, Arguments => Arguments);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.rpc: " & Status_Of_Call'Image;
      end if;
   end Rpc;

   Object_Configuration_Add_Bind : Runtime.Method_Cache;

   function Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Object_Configuration_Add_Bind, "MultiplayerAPI", "object_configuration_add", 1171879464,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Configuration.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Object_Configuration_Add;

   procedure Object_Configuration_Add
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Object_Configuration_Add (Self => Self,
        Object_Value => Object_Value, Configuration => Configuration);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.object_configuration_add: " & Status_Of_Call'Image;
      end if;
   end Object_Configuration_Add;

   Object_Configuration_Remove_Bind : Runtime.Method_Cache;

   function Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) return Godot.Global_Scope.Error is
      Object_Value_Argument : aliased constant System.Address := Godot.Handle (Object_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Object_Configuration_Remove_Bind, "MultiplayerAPI", "object_configuration_remove", 1171879464,
         Runtime.Not_Null (Godot.Handle (Self)), [Object_Value_Argument'Address, Configuration.Value.Native'Address],
         Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Object_Configuration_Remove;

   procedure Object_Configuration_Remove
     (Self          : Godot.MultiplayerAPI.MultiplayerAPI;
      Object_Value  : Godot.Object.Object'Class;
      Configuration : Godot.Variant) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Object_Configuration_Remove (Self => Self,
        Object_Value => Object_Value, Configuration => Configuration);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "MultiplayerAPI.object_configuration_remove: " & Status_Of_Call'Image;
      end if;
   end Object_Configuration_Remove;

   Get_Peers_Bind : Runtime.Method_Cache;

   function Get_Peers (Self : Godot.MultiplayerAPI.MultiplayerAPI) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Peers_Bind, "MultiplayerAPI", "get_peers", 969006518, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Peers;

   Set_Default_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Default_Interface (Interface_Name : Godot.StringName) is
   begin
      Runtime.Call (Set_Default_Interface_Bind, "MultiplayerAPI", "set_default_interface", 3304788590,
         System.Null_Address, [Interface_Name.Value.Native'Address], System.Null_Address);
   end Set_Default_Interface;

   Get_Default_Interface_Bind : Runtime.Method_Cache;

   function Get_Default_Interface return Godot.StringName is
      Result : aliased Godot.StringName;
   begin
      Runtime.Call (Get_Default_Interface_Bind, "MultiplayerAPI", "get_default_interface", 2737447660,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Default_Interface;

   Create_Default_Interface_Bind : Runtime.Method_Cache;

   function Create_Default_Interface return Godot.MultiplayerAPI.MultiplayerAPI'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Default_Interface_Bind, "MultiplayerAPI", "create_default_interface", 3294156723,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MultiplayerAPI.MultiplayerAPI'Class (Runtime.Wrap (Result, Godot.MultiplayerAPI.MultiplayerAPI'Tag,
         Owned => True));
   end Create_Default_Interface;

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
         Class := Registry.New_Class (Name, "MultiplayerAPI", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("MultiplayerAPI", Godot.MultiplayerAPI.MultiplayerAPI'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MultiplayerAPI;
