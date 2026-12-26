--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.IP is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.IP.IP do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return IP is
   begin
      return IP (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "IP"), IP'Tag, Owned => False));
   end Singleton;

   Resolve_Hostname_Bind : Runtime.Method_Cache;

   function Resolve_Hostname
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Resolve_Hostname_Bind, "IP", "resolve_hostname", 4283295457,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Resolve_Hostname;

   Resolve_Hostname_Addresses_Bind : Runtime.Method_Cache;

   function Resolve_Hostname_Addresses
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Resolve_Hostname_Addresses_Bind, "IP", "resolve_hostname_addresses", 773767525,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Resolve_Hostname_Addresses;

   Resolve_Hostname_Queue_Item_Bind : Runtime.Method_Cache;

   function Resolve_Hostname_Queue_Item
     (Self    : Godot.IP.IP;
      Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer is
      Ip_Type_Argument : aliased constant Interfaces.Integer_64 := Godot.IP.Type_Kind'Enum_Rep (Ip_Type);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Resolve_Hostname_Queue_Item_Bind, "IP", "resolve_hostname_queue_item", 1749894742,
         Runtime.Not_Null (Godot.Handle (Self)), [Host.Value.Native'Address, Ip_Type_Argument'Address], Result'Address);
      return Integer (Result);
   end Resolve_Hostname_Queue_Item;

   Get_Resolve_Item_Status_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Status (Self : Godot.IP.IP; Id : Integer) return Godot.IP.ResolverStatus is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resolve_Item_Status_Bind, "IP", "get_resolve_item_status", 3812250196,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result'Address);
      return Godot.IP.ResolverStatus'Enum_Val (Result);
   end Get_Resolve_Item_Status;

   Get_Resolve_Item_Address_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Address (Self : Godot.IP.IP; Id : Integer) return Godot.GString is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Resolve_Item_Address_Bind, "IP", "get_resolve_item_address", 844755477,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Address;

   Get_Resolve_Item_Addresses_Bind : Runtime.Method_Cache;

   function Get_Resolve_Item_Addresses (Self : Godot.IP.IP; Id : Integer) return Godot.GArray is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Resolve_Item_Addresses_Bind, "IP", "get_resolve_item_addresses", 663333327,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Resolve_Item_Addresses;

   Erase_Resolve_Item_Bind : Runtime.Method_Cache;

   procedure Erase_Resolve_Item (Self : Godot.IP.IP; Id : Integer) is
      Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Id);
   begin
      Runtime.Call (Erase_Resolve_Item_Bind, "IP", "erase_resolve_item", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Id_Argument'Address], System.Null_Address);
   end Erase_Resolve_Item;

   Get_Local_Addresses_Bind : Runtime.Method_Cache;

   function Get_Local_Addresses (Self : Godot.IP.IP) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Local_Addresses_Bind, "IP", "get_local_addresses", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Addresses;

   Get_Local_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Local_Interfaces (Self : Godot.IP.IP) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Local_Interfaces_Bind, "IP", "get_local_interfaces", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Local_Interfaces;

   Clear_Cache_Bind : Runtime.Method_Cache;

   procedure Clear_Cache (Self : Godot.IP.IP; Hostname : Godot.GString := "") is
   begin
      Runtime.Call (Clear_Cache_Bind, "IP", "clear_cache", 3005725572, Runtime.Not_Null (Godot.Handle (Self)),
         [Hostname.Value.Native'Address], System.Null_Address);
   end Clear_Cache;

   function Resolve_Hostname
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.GString is
   begin
      return Resolve_Hostname (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname;

   function Resolve_Hostname_Addresses
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Godot.PackedStringArray is
   begin
      return Resolve_Hostname_Addresses (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname_Addresses;

   function Resolve_Hostname_Queue_Item
     (Host    : Godot.GString;
      Ip_Type : Godot.IP.Type_Kind := Godot.IP.TYPE_ANY) return Integer is
   begin
      return Resolve_Hostname_Queue_Item (Singleton, Host => Host, Ip_Type => Ip_Type);
   end Resolve_Hostname_Queue_Item;

   function Get_Resolve_Item_Status (Id : Integer) return Godot.IP.ResolverStatus is
   begin
      return Get_Resolve_Item_Status (Singleton, Id => Id);
   end Get_Resolve_Item_Status;

   function Get_Resolve_Item_Address (Id : Integer) return Godot.GString is
   begin
      return Get_Resolve_Item_Address (Singleton, Id => Id);
   end Get_Resolve_Item_Address;

   function Get_Resolve_Item_Addresses (Id : Integer) return Godot.GArray is
   begin
      return Get_Resolve_Item_Addresses (Singleton, Id => Id);
   end Get_Resolve_Item_Addresses;

   procedure Erase_Resolve_Item (Id : Integer) is
   begin
      Erase_Resolve_Item (Singleton, Id => Id);
   end Erase_Resolve_Item;

   function Get_Local_Addresses return Godot.PackedStringArray is
   begin
      return Get_Local_Addresses (Singleton);
   end Get_Local_Addresses;

   function Get_Local_Interfaces return Godot.GArray is
   begin
      return Get_Local_Interfaces (Singleton);
   end Get_Local_Interfaces;

   procedure Clear_Cache (Hostname : Godot.GString := "") is
   begin
      Clear_Cache (Singleton, Hostname => Hostname);
   end Clear_Cache;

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
         Class := Registry.New_Class (Name, "IP", New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access,
           Runs_In_Editor);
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
      Runtime.Register_Class ("IP", Godot.IP.IP'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.IP;
