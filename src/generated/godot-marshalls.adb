--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.Marshalls is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.Marshalls.Marshalls do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return Marshalls is
   begin
      return Marshalls (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "Marshalls"), Marshalls'Tag,
        Owned => False));
   end Singleton;

   function Create return Marshalls'Class is
   begin
      return Marshalls'Class (Runtime.Construct_Object ("Marshalls", Marshalls'Tag));
   end Create;

   Variant_To_Base_64_Bind : Runtime.Method_Cache;

   function Variant_To_Base_64
     (Self          : Godot.Marshalls.Marshalls;
      Variant_Value : Godot.Variant;
      Full_Objects  : Boolean := False) return Godot.GString is
      Full_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Full_Objects);
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Variant_To_Base_64_Bind, "Marshalls", "variant_to_base64", 3876248563,
         Runtime.Not_Null (Godot.Handle (Self)), [Variant_Value.Value.Native'Address, Full_Objects_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Variant_To_Base_64;

   Base_64_To_Variant_Bind : Runtime.Method_Cache;

   function Base_64_To_Variant
     (Self          : Godot.Marshalls.Marshalls;
      Base_64_Str   : Godot.GString;
      Allow_Objects : Boolean := False) return Godot.Variant is
      Allow_Objects_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Allow_Objects);
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Base_64_To_Variant_Bind, "Marshalls", "base64_to_variant", 218087648,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address, Allow_Objects_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Base_64_To_Variant;

   Raw_To_Base_64_Bind : Runtime.Method_Cache;

   function Raw_To_Base_64
     (Self        : Godot.Marshalls.Marshalls;
      Array_Value : Godot.PackedByteArray) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Raw_To_Base_64_Bind, "Marshalls", "raw_to_base64", 3999417757,
         Runtime.Not_Null (Godot.Handle (Self)), [Array_Value.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Raw_To_Base_64;

   Base_64_To_Raw_Bind : Runtime.Method_Cache;

   function Base_64_To_Raw
     (Self        : Godot.Marshalls.Marshalls;
      Base_64_Str : Godot.GString) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Base_64_To_Raw_Bind, "Marshalls", "base64_to_raw", 659035735,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Raw;

   Utf_8_To_Base_64_Bind : Runtime.Method_Cache;

   function Utf_8_To_Base_64 (Self : Godot.Marshalls.Marshalls; Utf_8_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Utf_8_To_Base_64_Bind, "Marshalls", "utf8_to_base64", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Utf_8_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Utf_8_To_Base_64;

   Base_64_To_Utf_8_Bind : Runtime.Method_Cache;

   function Base_64_To_Utf_8 (Self : Godot.Marshalls.Marshalls; Base_64_Str : Godot.GString) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Base_64_To_Utf_8_Bind, "Marshalls", "base64_to_utf8", 1703090593,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_64_Str.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Base_64_To_Utf_8;

   function Variant_To_Base_64 (Variant_Value : Godot.Variant; Full_Objects : Boolean := False) return Godot.GString is
   begin
      return Variant_To_Base_64 (Singleton, Variant_Value => Variant_Value, Full_Objects => Full_Objects);
   end Variant_To_Base_64;

   function Base_64_To_Variant (Base_64_Str : Godot.GString; Allow_Objects : Boolean := False) return Godot.Variant is
   begin
      return Base_64_To_Variant (Singleton, Base_64_Str => Base_64_Str, Allow_Objects => Allow_Objects);
   end Base_64_To_Variant;

   function Raw_To_Base_64 (Array_Value : Godot.PackedByteArray) return Godot.GString is
   begin
      return Raw_To_Base_64 (Singleton, Array_Value => Array_Value);
   end Raw_To_Base_64;

   function Base_64_To_Raw (Base_64_Str : Godot.GString) return Godot.PackedByteArray is
   begin
      return Base_64_To_Raw (Singleton, Base_64_Str => Base_64_Str);
   end Base_64_To_Raw;

   function Utf_8_To_Base_64 (Utf_8_Str : Godot.GString) return Godot.GString is
   begin
      return Utf_8_To_Base_64 (Singleton, Utf_8_Str => Utf_8_Str);
   end Utf_8_To_Base_64;

   function Base_64_To_Utf_8 (Base_64_Str : Godot.GString) return Godot.GString is
   begin
      return Base_64_To_Utf_8 (Singleton, Base_64_Str => Base_64_Str);
   end Base_64_To_Utf_8;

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
         Class := Registry.New_Class (Name, "Marshalls", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("Marshalls", Godot.Marshalls.Marshalls'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.Marshalls;
