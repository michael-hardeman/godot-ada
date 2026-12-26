--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Godot.TextServer;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TextServerManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TextServerManager.TextServerManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return TextServerManager is
   begin
      return TextServerManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "TextServerManager"),
        TextServerManager'Tag, Owned => False));
   end Singleton;

   function Create return TextServerManager'Class is
   begin
      return TextServerManager'Class (Runtime.Construct_Object ("TextServerManager", TextServerManager'Tag));
   end Create;

   Add_Interface_Bind : Runtime.Method_Cache;

   procedure Add_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Add_Interface_Bind, "TextServerManager", "add_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Add_Interface;

   Get_Interface_Count_Bind : Runtime.Method_Cache;

   function Get_Interface_Count (Self : Godot.TextServerManager.TextServerManager) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Interface_Count_Bind, "TextServerManager", "get_interface_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Interface_Count;

   Remove_Interface_Bind : Runtime.Method_Cache;

   procedure Remove_Interface
     (Self            : Godot.TextServerManager.TextServerManager;
      Interface_Value : Godot.TextServer.TextServer'Class) is
      Interface_Value_Argument : aliased constant System.Address := Godot.Handle (Interface_Value);
   begin
      Runtime.Call (Remove_Interface_Bind, "TextServerManager", "remove_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Interface_Value_Argument'Address], System.Null_Address);
   end Remove_Interface;

   Get_Interface_Bind : Runtime.Method_Cache;

   function Get_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Idx  : Integer) return Godot.TextServer.TextServer'Class is
      Idx_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Idx);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Interface_Bind, "TextServerManager", "get_interface", 1672475555,
         Runtime.Not_Null (Godot.Handle (Self)), [Idx_Argument'Address], Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Get_Interface;

   Get_Interfaces_Bind : Runtime.Method_Cache;

   function Get_Interfaces (Self : Godot.TextServerManager.TextServerManager) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Interfaces_Bind, "TextServerManager", "get_interfaces", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Interfaces;

   Find_Interface_Bind : Runtime.Method_Cache;

   function Find_Interface
     (Self : Godot.TextServerManager.TextServerManager;
      Name : Godot.GString) return Godot.TextServer.TextServer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Find_Interface_Bind, "TextServerManager", "find_interface", 2240905781,
         Runtime.Not_Null (Godot.Handle (Self)), [Name.Value.Native'Address], Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Find_Interface;

   Set_Primary_Interface_Bind : Runtime.Method_Cache;

   procedure Set_Primary_Interface
     (Self  : Godot.TextServerManager.TextServerManager;
      Index : Godot.TextServer.TextServer'Class) is
      Index_Argument : aliased constant System.Address := Godot.Handle (Index);
   begin
      Runtime.Call (Set_Primary_Interface_Bind, "TextServerManager", "set_primary_interface", 1799689403,
         Runtime.Not_Null (Godot.Handle (Self)), [Index_Argument'Address], System.Null_Address);
   end Set_Primary_Interface;

   Get_Primary_Interface_Bind : Runtime.Method_Cache;

   function Get_Primary_Interface
     (Self : Godot.TextServerManager.TextServerManager) return Godot.TextServer.TextServer'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Primary_Interface_Bind, "TextServerManager", "get_primary_interface", 905850878,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.TextServer.TextServer'Class (Runtime.Wrap (Result, Godot.TextServer.TextServer'Tag, Owned => True));
   end Get_Primary_Interface;

   procedure Add_Interface (Interface_Value : Godot.TextServer.TextServer'Class) is
   begin
      Add_Interface (Singleton, Interface_Value => Interface_Value);
   end Add_Interface;

   function Get_Interface_Count return Integer is
   begin
      return Get_Interface_Count (Singleton);
   end Get_Interface_Count;

   procedure Remove_Interface (Interface_Value : Godot.TextServer.TextServer'Class) is
   begin
      Remove_Interface (Singleton, Interface_Value => Interface_Value);
   end Remove_Interface;

   function Get_Interface (Idx : Integer) return Godot.TextServer.TextServer'Class is
   begin
      return Get_Interface (Singleton, Idx => Idx);
   end Get_Interface;

   function Get_Interfaces return Godot.GArray is
   begin
      return Get_Interfaces (Singleton);
   end Get_Interfaces;

   function Find_Interface (Name : Godot.GString) return Godot.TextServer.TextServer'Class is
   begin
      return Find_Interface (Singleton, Name => Name);
   end Find_Interface;

   procedure Set_Primary_Interface (Index : Godot.TextServer.TextServer'Class) is
   begin
      Set_Primary_Interface (Singleton, Index => Index);
   end Set_Primary_Interface;

   function Get_Primary_Interface return Godot.TextServer.TextServer'Class is
   begin
      return Get_Primary_Interface (Singleton);
   end Get_Primary_Interface;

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
         Class := Registry.New_Class (Name, "TextServerManager", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("TextServerManager", Godot.TextServerManager.TextServerManager'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.TextServerManager;
