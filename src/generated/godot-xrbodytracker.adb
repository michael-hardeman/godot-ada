--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRBodyTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRBodyTracker.XRBodyTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRBodyTracker'Class is
   begin
      return XRBodyTracker'Class (Runtime.Construct_Object ("XRBodyTracker", XRBodyTracker'Tag));
   end Create;

   Set_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   procedure Set_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker; Has_Data : Boolean) is
      Has_Data_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Has_Data);
   begin
      Runtime.Call (Set_Has_Tracking_Data_Bind, "XRBodyTracker", "set_has_tracking_data", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Has_Data_Argument'Address], System.Null_Address);
   end Set_Has_Tracking_Data;

   Get_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   function Get_Has_Tracking_Data (Self : Godot.XRBodyTracker.XRBodyTracker) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Has_Tracking_Data_Bind, "XRBodyTracker", "get_has_tracking_data", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Has_Tracking_Data;

   Set_Body_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker; Flags : Godot.XRBodyTracker.BodyFlags) is
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Body_Flags_Bind, "XRBodyTracker", "set_body_flags", 2103235750,
         Runtime.Not_Null (Godot.Handle (Self)), [Flags_Argument'Address], System.Null_Address);
   end Set_Body_Flags;

   Get_Body_Flags_Bind : Runtime.Method_Cache;

   function Get_Body_Flags (Self : Godot.XRBodyTracker.XRBodyTracker) return Godot.XRBodyTracker.BodyFlags is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Body_Flags_Bind, "XRBodyTracker", "get_body_flags", 3543166366,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRBodyTracker.BodyFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Body_Flags;

   Set_Joint_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Flags       : Godot.XRBodyTracker.JointFlags) is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Joint_Flags_Bind, "XRBodyTracker", "set_joint_flags", 592144999,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Value_Argument'Address, Flags_Argument'Address],
         System.Null_Address);
   end Set_Joint_Flags;

   Get_Joint_Flags_Bind : Runtime.Method_Cache;

   function Get_Joint_Flags
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.XRBodyTracker.JointFlags is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Joint_Flags_Bind, "XRBodyTracker", "get_joint_flags", 1030162609,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Value_Argument'Address], Result'Address);
      return Godot.XRBodyTracker.JointFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Joint_Flags;

   Set_Joint_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint;
      Transform   : Godot.Transform3D) is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Joint_Transform_Bind, "XRBodyTracker", "set_joint_transform", 2635424328,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Value_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Set_Joint_Transform;

   Get_Joint_Transform_Bind : Runtime.Method_Cache;

   function Get_Joint_Transform
     (Self        : Godot.XRBodyTracker.XRBodyTracker;
      Joint_Value : Godot.XRBodyTracker.Joint) return Godot.Transform3D is
      Joint_Value_Argument : aliased constant Interfaces.Integer_64 := Godot.XRBodyTracker.Joint'Enum_Rep (Joint_Value);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Joint_Transform_Bind, "XRBodyTracker", "get_joint_transform", 3474811534,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Value_Argument'Address], Result'Address);
      return Result;
   end Get_Joint_Transform;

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
         Class := Registry.New_Class (Name, "XRBodyTracker", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("XRBodyTracker", Godot.XRBodyTracker.XRBodyTracker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.XRBodyTracker;
