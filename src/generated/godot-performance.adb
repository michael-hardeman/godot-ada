--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Performance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Performance.Performance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Performance is
   begin
      return Performance (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Performance"), Performance'Tag,
        Owned => False));
   end Singleton;

   function Create return Performance'Class is
   begin
      return Performance'Class (Runtime.Construct_Object ("Performance", Performance'Tag));
   end Create;

   Get_Monitor_Bind : Runtime.Method_Cache;

   function Get_Monitor
     (Self          : Godot.Performance.Performance;
      Monitor_Value : Godot.Performance.Monitor) return Long_Float is
      Monitor_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Performance.Monitor'Enum_Rep (Monitor_Value);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Monitor_Bind, "Performance", "get_monitor", 1943275655,
         Runtime.Not_Null (Godot.Handle (Self)), [Monitor_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Monitor;

   Add_Custom_Monitor_Bind : Runtime.Method_Cache;

   procedure Add_Custom_Monitor
     (Self           : Godot.Performance.Performance;
      Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY) is
      Type_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.Performance.MonitorType'Enum_Rep (Type_Value);
   begin
      Runtime.Call (Add_Custom_Monitor_Bind, "Performance", "add_custom_monitor", 3655788610,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address, Callable_Value.Value.Native'Address,
         Arguments.Value.Native'Address, Type_Value_Argument'Address], System.Null_Address);
   end Add_Custom_Monitor;

   Remove_Custom_Monitor_Bind : Runtime.Method_Cache;

   procedure Remove_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) is
   begin
      Runtime.Call (Remove_Custom_Monitor_Bind, "Performance", "remove_custom_monitor", 3304788590,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], System.Null_Address);
   end Remove_Custom_Monitor;

   Has_Custom_Monitor_Bind : Runtime.Method_Cache;

   function Has_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Has_Custom_Monitor_Bind, "Performance", "has_custom_monitor", 2041966384,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Has_Custom_Monitor;

   Get_Custom_Monitor_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor (Self : Godot.Performance.Performance; Id : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Custom_Monitor_Bind, "Performance", "get_custom_monitor", 2138907829,
         Runtime.Not_Null (Godot.Handle (Self)), [Id.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor;

   Get_Monitor_Modification_Time_Bind : Runtime.Method_Cache;

   function Get_Monitor_Modification_Time (Self : Godot.Performance.Performance) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Monitor_Modification_Time_Bind, "Performance", "get_monitor_modification_time", 2455072627,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Monitor_Modification_Time;

   Get_Custom_Monitor_Names_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor_Names (Self : Godot.Performance.Performance) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Custom_Monitor_Names_Bind, "Performance", "get_custom_monitor_names", 2915620761,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor_Names;

   Get_Custom_Monitor_Types_Bind : Runtime.Method_Cache;

   function Get_Custom_Monitor_Types (Self : Godot.Performance.Performance) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Custom_Monitor_Types_Bind, "Performance", "get_custom_monitor_types", 969006518,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Custom_Monitor_Types;

   function Get_Monitor (Monitor_Value : Godot.Performance.Monitor) return Long_Float is
   begin
      return Get_Monitor (Singleton, Monitor_Value => Monitor_Value);
   end Get_Monitor;

   procedure Add_Custom_Monitor
     (Id             : Godot.StringName;
      Callable_Value : Godot.Callable;
      Arguments      : Godot.GArray := Godot.Empty;
      Type_Value     : Godot.Performance.MonitorType := Godot.Performance.MONITOR_TYPE_QUANTITY) is
   begin
      Add_Custom_Monitor (Singleton, Id => Id, Callable_Value => Callable_Value, Arguments => Arguments,
        Type_Value => Type_Value);
   end Add_Custom_Monitor;

   procedure Remove_Custom_Monitor (Id : Godot.StringName) is
   begin
      Remove_Custom_Monitor (Singleton, Id => Id);
   end Remove_Custom_Monitor;

   function Has_Custom_Monitor (Id : Godot.StringName) return Boolean is
   begin
      return Has_Custom_Monitor (Singleton, Id => Id);
   end Has_Custom_Monitor;

   function Get_Custom_Monitor (Id : Godot.StringName) return Godot.Variant is
   begin
      return Get_Custom_Monitor (Singleton, Id => Id);
   end Get_Custom_Monitor;

   function Get_Monitor_Modification_Time return Interfaces.Unsigned_64 is
   begin
      return Get_Monitor_Modification_Time (Singleton);
   end Get_Monitor_Modification_Time;

   function Get_Custom_Monitor_Names return Godot.GArray is
   begin
      return Get_Custom_Monitor_Names (Singleton);
   end Get_Custom_Monitor_Names;

   function Get_Custom_Monitor_Types return Godot.PackedInt32Array is
   begin
      return Get_Custom_Monitor_Types (Singleton);
   end Get_Custom_Monitor_Types;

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
         Class := Registry.New_Class (Name, "Performance", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Performance", Godot.Performance.Performance'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Performance;
