--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.XRHandTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.XRHandTracker.XRHandTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return XRHandTracker'Class is
   begin
      return XRHandTracker'Class (Runtime.Construct_Object ("XRHandTracker", XRHandTracker'Tag));
   end Create;

   Set_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   procedure Set_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker; Has_Data : Boolean) is
      Has_Data_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Has_Data);
   begin
      Runtime.Call (Set_Has_Tracking_Data_Bind, "XRHandTracker", "set_has_tracking_data", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Has_Data_Argument'Address], System.Null_Address);
   end Set_Has_Tracking_Data;

   Get_Has_Tracking_Data_Bind : Runtime.Method_Cache;

   function Get_Has_Tracking_Data (Self : Godot.XRHandTracker.XRHandTracker) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Has_Tracking_Data_Bind, "XRHandTracker", "get_has_tracking_data", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Has_Tracking_Data;

   Set_Hand_Tracking_Source_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Tracking_Source
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Source : Godot.XRHandTracker.HandTrackingSource) is
      Source_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.XRHandTracker.HandTrackingSource'Enum_Rep (Source);
   begin
      Runtime.Call (Set_Hand_Tracking_Source_Bind, "XRHandTracker", "set_hand_tracking_source", 2958308861,
         Runtime.Not_Null (Godot.Handle (Self)), [Source_Argument'Address], System.Null_Address);
   end Set_Hand_Tracking_Source;

   Get_Hand_Tracking_Source_Bind : Runtime.Method_Cache;

   function Get_Hand_Tracking_Source
     (Self : Godot.XRHandTracker.XRHandTracker) return Godot.XRHandTracker.HandTrackingSource is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Tracking_Source_Bind, "XRHandTracker", "get_hand_tracking_source", 2475045250,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.XRHandTracker.HandTrackingSource'Enum_Val (Result);
   end Get_Hand_Tracking_Source;

   Set_Hand_Joint_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint;
      Flags : Godot.XRHandTracker.HandJointFlags) is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Runtime.To_Integer_64 (Interfaces.Unsigned_64 (Flags));
   begin
      Runtime.Call (Set_Hand_Joint_Flags_Bind, "XRHandTracker", "set_hand_joint_flags", 3028437365,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Flags_Argument'Address], System.Null_Address);
   end Set_Hand_Joint_Flags;

   Get_Hand_Joint_Flags_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Flags
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.XRHandTracker.HandJointFlags is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hand_Joint_Flags_Bind, "XRHandTracker", "get_hand_joint_flags", 1730972401,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Godot.XRHandTracker.HandJointFlags (Runtime.To_Unsigned_64 (Result));
   end Get_Hand_Joint_Flags;

   Set_Hand_Joint_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Joint_Transform
     (Self      : Godot.XRHandTracker.XRHandTracker;
      Joint     : Godot.XRHandTracker.HandJoint;
      Transform : Godot.Transform3D) is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Hand_Joint_Transform_Bind, "XRHandTracker", "set_hand_joint_transform", 2529959613,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Transform_Argument'Address],
         System.Null_Address);
   end Set_Hand_Joint_Transform;

   Get_Hand_Joint_Transform_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Transform
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Transform3D is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Hand_Joint_Transform_Bind, "XRHandTracker", "get_hand_joint_transform", 1090840196,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Hand_Joint_Transform;

   Set_Hand_Joint_Radius_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Joint_Radius
     (Self   : Godot.XRHandTracker.XRHandTracker;
      Joint  : Godot.XRHandTracker.HandJoint;
      Radius : Float) is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Radius_Argument : aliased constant Long_Float := Long_Float (Radius);
   begin
      Runtime.Call (Set_Hand_Joint_Radius_Bind, "XRHandTracker", "set_hand_joint_radius", 2723659615,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address, Radius_Argument'Address],
         System.Null_Address);
   end Set_Hand_Joint_Radius;

   Get_Hand_Joint_Radius_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Radius
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Float is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Hand_Joint_Radius_Bind, "XRHandTracker", "get_hand_joint_radius", 3400025734,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Float (Result);
   end Get_Hand_Joint_Radius;

   Set_Hand_Joint_Linear_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Joint_Linear_Velocity
     (Self            : Godot.XRHandTracker.XRHandTracker;
      Joint           : Godot.XRHandTracker.HandJoint;
      Linear_Velocity : Godot.Vector3) is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Linear_Velocity_Argument : aliased constant Godot.Vector3 := Linear_Velocity;
   begin
      Runtime.Call (Set_Hand_Joint_Linear_Velocity_Bind, "XRHandTracker", "set_hand_joint_linear_velocity",
         1978646737, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address,
         Linear_Velocity_Argument'Address], System.Null_Address);
   end Set_Hand_Joint_Linear_Velocity;

   Get_Hand_Joint_Linear_Velocity_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Linear_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3 is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Hand_Joint_Linear_Velocity_Bind, "XRHandTracker", "get_hand_joint_linear_velocity", 547240792,
         Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Hand_Joint_Linear_Velocity;

   Set_Hand_Joint_Angular_Velocity_Bind : Runtime.Method_Cache;

   procedure Set_Hand_Joint_Angular_Velocity
     (Self             : Godot.XRHandTracker.XRHandTracker;
      Joint            : Godot.XRHandTracker.HandJoint;
      Angular_Velocity : Godot.Vector3) is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Angular_Velocity_Argument : aliased constant Godot.Vector3 := Angular_Velocity;
   begin
      Runtime.Call (Set_Hand_Joint_Angular_Velocity_Bind, "XRHandTracker", "set_hand_joint_angular_velocity",
         1978646737, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address,
         Angular_Velocity_Argument'Address], System.Null_Address);
   end Set_Hand_Joint_Angular_Velocity;

   Get_Hand_Joint_Angular_Velocity_Bind : Runtime.Method_Cache;

   function Get_Hand_Joint_Angular_Velocity
     (Self  : Godot.XRHandTracker.XRHandTracker;
      Joint : Godot.XRHandTracker.HandJoint) return Godot.Vector3 is
      Joint_Argument : aliased constant Interfaces.Integer_64 := Godot.XRHandTracker.HandJoint'Enum_Rep (Joint);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Hand_Joint_Angular_Velocity_Bind, "XRHandTracker", "get_hand_joint_angular_velocity",
         547240792, Runtime.Not_Null (Godot.Handle (Self)), [Joint_Argument'Address], Result'Address);
      return Result;
   end Get_Hand_Joint_Angular_Velocity;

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
         Class := Registry.New_Class (Name, "XRHandTracker", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("XRHandTracker", Godot.XRHandTracker.XRHandTracker'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.XRHandTracker;
