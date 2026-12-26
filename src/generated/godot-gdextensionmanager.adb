--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.GDExtension;
with Godot.Runtime;
with Interfaces;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.GDExtensionManager is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GDExtensionManager.GDExtensionManager do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return GDExtensionManager is
   begin
      return GDExtensionManager (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "GDExtensionManager"),
        GDExtensionManager'Tag, Owned => False));
   end Singleton;

   Load_Extension_Bind : Runtime.Method_Cache;

   function Load_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Extension_Bind, "GDExtensionManager", "load_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Load_Extension;

   Load_Extension_From_Function_Bind : Runtime.Method_Cache;

   function Load_Extension_From_Function
     (Self      : Godot.GDExtensionManager.GDExtensionManager;
      Path      : Godot.GString;
      Init_Func : System.Address) return Godot.GDExtensionManager.LoadStatus is
      Init_Func_Argument : aliased constant System.Address := Init_Func;
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Load_Extension_From_Function_Bind, "GDExtensionManager", "load_extension_from_function",
         1565094761, Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, Init_Func_Argument'Address],
         Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Load_Extension_From_Function;

   Reload_Extension_Bind : Runtime.Method_Cache;

   function Reload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Reload_Extension_Bind, "GDExtensionManager", "reload_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Reload_Extension;

   Unload_Extension_Bind : Runtime.Method_Cache;

   function Unload_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Unload_Extension_Bind, "GDExtensionManager", "unload_extension", 4024158731,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtensionManager.LoadStatus'Enum_Val (Result);
   end Unload_Extension;

   Is_Extension_Loaded_Bind : Runtime.Method_Cache;

   function Is_Extension_Loaded
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Extension_Loaded_Bind, "GDExtensionManager", "is_extension_loaded", 3927539163,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Is_Extension_Loaded;

   Get_Loaded_Extensions_Bind : Runtime.Method_Cache;

   function Get_Loaded_Extensions (Self : Godot.GDExtensionManager.GDExtensionManager) return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Loaded_Extensions_Bind, "GDExtensionManager", "get_loaded_extensions", 1139954409,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Loaded_Extensions;

   Get_Extension_Bind : Runtime.Method_Cache;

   function Get_Extension
     (Self : Godot.GDExtensionManager.GDExtensionManager;
      Path : Godot.GString) return Godot.GDExtension.GDExtension'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Extension_Bind, "GDExtensionManager", "get_extension", 49743343,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address], Result'Address);
      return Godot.GDExtension.GDExtension'Class (Runtime.Wrap (Result, Godot.GDExtension.GDExtension'Tag,
         Owned => True));
   end Get_Extension;

   function Load_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Load_Extension (Singleton, Path => Path);
   end Load_Extension;

   function Load_Extension_From_Function
     (Path      : Godot.GString;
      Init_Func : System.Address) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Load_Extension_From_Function (Singleton, Path => Path, Init_Func => Init_Func);
   end Load_Extension_From_Function;

   function Reload_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Reload_Extension (Singleton, Path => Path);
   end Reload_Extension;

   function Unload_Extension (Path : Godot.GString) return Godot.GDExtensionManager.LoadStatus is
   begin
      return Unload_Extension (Singleton, Path => Path);
   end Unload_Extension;

   function Is_Extension_Loaded (Path : Godot.GString) return Boolean is
   begin
      return Is_Extension_Loaded (Singleton, Path => Path);
   end Is_Extension_Loaded;

   function Get_Loaded_Extensions return Godot.PackedStringArray is
   begin
      return Get_Loaded_Extensions (Singleton);
   end Get_Loaded_Extensions;

   function Get_Extension (Path : Godot.GString) return Godot.GDExtension.GDExtension'Class is
   begin
      return Get_Extension (Singleton, Path => Path);
   end Get_Extension;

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
         Class := Registry.New_Class (Name, "GDExtensionManager", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("GDExtensionManager", Godot.GDExtensionManager.GDExtensionManager'Tag, Make'Access,
        Counted => False);
   end Register;

begin
   Register;
end Godot.GDExtensionManager;
