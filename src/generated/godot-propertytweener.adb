--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with Godot.Tween;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PropertyTweener is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PropertyTweener.PropertyTweener do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PropertyTweener'Class is
   begin
      return PropertyTweener'Class (Runtime.Construct_Object ("PropertyTweener", PropertyTweener'Tag));
   end Create;

   From_Bind : Runtime.Method_Cache;

   function From
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Value : Godot.Variant) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Bind, "PropertyTweener", "from", 4190193059, Runtime.Not_Null (Godot.Handle (Self)),
         [Value.Value.Native'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end From;

   From_Current_Bind : Runtime.Method_Cache;

   function From_Current
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (From_Current_Bind, "PropertyTweener", "from_current", 4279177709,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end From_Current;

   As_Relative_Bind : Runtime.Method_Cache;

   function As_Relative
     (Self : Godot.PropertyTweener.PropertyTweener) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (As_Relative_Bind, "PropertyTweener", "as_relative", 4279177709,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end As_Relative;

   Set_Trans_Bind : Runtime.Method_Cache;

   function Set_Trans
     (Self  : Godot.PropertyTweener.PropertyTweener;
      Trans : Godot.Tween.TransitionType) return Godot.PropertyTweener.PropertyTweener'Class is
      Trans_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.TransitionType'Enum_Rep (Trans);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Trans_Bind, "PropertyTweener", "set_trans", 1899107404,
         Runtime.Not_Null (Godot.Handle (Self)), [Trans_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Trans;

   Set_Ease_Bind : Runtime.Method_Cache;

   function Set_Ease
     (Self : Godot.PropertyTweener.PropertyTweener;
      Ease : Godot.Tween.EaseType) return Godot.PropertyTweener.PropertyTweener'Class is
      Ease_Argument : aliased constant Interfaces.Integer_64 := Godot.Tween.EaseType'Enum_Rep (Ease);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Ease_Bind, "PropertyTweener", "set_ease", 1080455622, Runtime.Not_Null (Godot.Handle (Self)),
         [Ease_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Ease;

   Set_Custom_Interpolator_Bind : Runtime.Method_Cache;

   function Set_Custom_Interpolator
     (Self                : Godot.PropertyTweener.PropertyTweener;
      Interpolator_Method : Godot.Callable) return Godot.PropertyTweener.PropertyTweener'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Custom_Interpolator_Bind, "PropertyTweener", "set_custom_interpolator", 3174170268,
         Runtime.Not_Null (Godot.Handle (Self)), [Interpolator_Method.Value.Native'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Custom_Interpolator;

   Set_Delay_Bind : Runtime.Method_Cache;

   function Set_Delay
     (Self        : Godot.PropertyTweener.PropertyTweener;
      Delay_Value : Long_Float) return Godot.PropertyTweener.PropertyTweener'Class is
      Delay_Value_Argument : aliased constant Long_Float := Delay_Value;
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Set_Delay_Bind, "PropertyTweener", "set_delay", 2171559331,
         Runtime.Not_Null (Godot.Handle (Self)), [Delay_Value_Argument'Address], Result'Address);
      return Godot.PropertyTweener.PropertyTweener'Class (Runtime.Wrap (Result,
         Godot.PropertyTweener.PropertyTweener'Tag, Owned => True));
   end Set_Delay;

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
         Class := Registry.New_Class (Name, "PropertyTweener", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("PropertyTweener", Godot.PropertyTweener.PropertyTweener'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.PropertyTweener;
