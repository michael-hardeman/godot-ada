--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RenderingDevice;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.RDAccelerationStructureInstance is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return RDAccelerationStructureInstance'Class is
   begin
      return RDAccelerationStructureInstance'Class (Runtime.Construct_Object ("RDAccelerationStructureInstance",
        RDAccelerationStructureInstance'Tag));
   end Create;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.Transform3D) is
      P_Member_Argument : aliased constant Godot.Transform3D := P_Member;
   begin
      Runtime.Call (Set_Transform_Bind, "RDAccelerationStructureInstance", "set_transform", 2952846383,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "RDAccelerationStructureInstance", "get_transform", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Id_Bind : Runtime.Method_Cache;

   procedure Set_Id
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_32) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Id_Bind, "RDAccelerationStructureInstance", "set_id", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Id;

   Get_Id_Bind : Runtime.Method_Cache;

   function Get_Id
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Id_Bind, "RDAccelerationStructureInstance", "get_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Id;

   Set_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Mask
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Interfaces.Unsigned_8) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Mask_Bind, "RDAccelerationStructureInstance", "set_mask", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Mask;

   Get_Mask_Bind : Runtime.Method_Cache;

   function Get_Mask
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Interfaces.Unsigned_8 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mask_Bind, "RDAccelerationStructureInstance", "get_mask", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_8 (Result);
   end Get_Mask;

   Set_Hit_Sbt_Range_Bind : Runtime.Method_Cache;

   procedure Set_Hit_Sbt_Range
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Long_Long_Integer) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (P_Member);
   begin
      Runtime.Call (Set_Hit_Sbt_Range_Bind, "RDAccelerationStructureInstance", "set_hit_sbt_range", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Hit_Sbt_Range;

   Get_Hit_Sbt_Range_Bind : Runtime.Method_Cache;

   function Get_Hit_Sbt_Range
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Long_Long_Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Hit_Sbt_Range_Bind, "RDAccelerationStructureInstance", "get_hit_sbt_range", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Long_Long_Integer (Result);
   end Get_Hit_Sbt_Range;

   Set_Flags_Bind : Runtime.Method_Cache;

   procedure Set_Flags
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RenderingDevice.AccelerationStructureInstanceFlagBits) is
      P_Member_Argument : aliased constant Interfaces.Integer_64 :=
        Runtime.To_Integer_64 (Interfaces.Unsigned_64 (P_Member));
   begin
      Runtime.Call (Set_Flags_Bind, "RDAccelerationStructureInstance", "set_flags", 2971840141,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Flags;

   Get_Flags_Bind : Runtime.Method_Cache;

   function Get_Flags
     (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance)
     return Godot.RenderingDevice.AccelerationStructureInstanceFlagBits is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Flags_Bind, "RDAccelerationStructureInstance", "get_flags", 2410182637,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.RenderingDevice.AccelerationStructureInstanceFlagBits (Runtime.To_Unsigned_64 (Result));
   end Get_Flags;

   Set_Blas_Bind : Runtime.Method_Cache;

   procedure Set_Blas
     (Self     : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance;
      P_Member : Godot.RID) is
      P_Member_Argument : aliased constant Godot.RID := P_Member;
   begin
      Runtime.Call (Set_Blas_Bind, "RDAccelerationStructureInstance", "set_blas", 2722037293,
         Runtime.Not_Null (Godot.Handle (Self)), [P_Member_Argument'Address], System.Null_Address);
   end Set_Blas;

   Get_Blas_Bind : Runtime.Method_Cache;

   function Get_Blas (Self : Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Blas_Bind, "RDAccelerationStructureInstance", "get_blas", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Blas;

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
         Class := Registry.New_Class (Name, "RDAccelerationStructureInstance", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("RDAccelerationStructureInstance",
        Godot.RDAccelerationStructureInstance.RDAccelerationStructureInstance'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.RDAccelerationStructureInstance;
