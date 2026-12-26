--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsCastMotionResult2D;
with Godot.PhysicsCollideShapeResult2D;
with Godot.PhysicsGetRestInfoResult2D;
with Godot.PhysicsIntersectPointResult2D;
with Godot.PhysicsIntersectRayResult2D;
with Godot.PhysicsIntersectShapeResult2D;
with Godot.PhysicsPointQueryParameters2D;
with Godot.PhysicsRayQueryParameters2D;
with Godot.PhysicsShapeQueryParameters2D;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsDirectSpaceState2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Intersect_Ray_Bind : Runtime.Method_Cache;

   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Intersect_Ray_Bind, "PhysicsDirectSpaceState2D", "intersect_ray", 1590275562,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Ray;

   Intersect_Point_Bind : Runtime.Method_Cache;

   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Point_Bind, "PhysicsDirectSpaceState2D", "intersect_point", 2118456068,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Point;

   Intersect_Shape_Bind : Runtime.Method_Cache;

   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Intersect_Shape_Bind, "PhysicsDirectSpaceState2D", "intersect_shape", 2488867228,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Shape;

   Cast_Motion_Bind : Runtime.Method_Cache;

   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class)
     return Godot.PackedFloat32Array is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.PackedFloat32Array;
   begin
      Runtime.Call (Cast_Motion_Bind, "PhysicsDirectSpaceState2D", "cast_motion", 711275086,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Cast_Motion;

   Collide_Shape_Bind : Runtime.Method_Cache;

   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Max_Results_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Results);
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Collide_Shape_Bind, "PhysicsDirectSpaceState2D", "collide_shape", 2488867228,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Max_Results_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Collide_Shape;

   Get_Rest_Info_Bind : Runtime.Method_Cache;

   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class) return Godot.Dictionary is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Rest_Info_Bind, "PhysicsDirectSpaceState2D", "get_rest_info", 2803666496,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Get_Rest_Info;

   Intersect_Ray_Into_Bind : Runtime.Method_Cache;

   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Ray_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_ray_into", 2480877099,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Ray_Into;

   Intersect_Point_Into_Bind : Runtime.Method_Cache;

   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult2D.PhysicsIntersectPointResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Point_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_point_into", 2338147429,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Point_Into;

   Intersect_Shape_Into_Bind : Runtime.Method_Cache;

   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Intersect_Shape_Into_Bind, "PhysicsDirectSpaceState2D", "intersect_shape_into", 1052395953,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Intersect_Shape_Into;

   Cast_Motion_Into_Bind : Runtime.Method_Cache;

   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Cast_Motion_Into_Bind, "PhysicsDirectSpaceState2D", "cast_motion_into", 1136743640,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Cast_Motion_Into;

   Collide_Shape_Into_Bind : Runtime.Method_Cache;

   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Collide_Shape_Into_Bind, "PhysicsDirectSpaceState2D", "collide_shape_into", 2406737026,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Collide_Shape_Into;

   Get_Rest_Info_Into_Bind : Runtime.Method_Cache;

   function Get_Rest_Info_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D'Class) return Boolean is
      Parameters_Argument : aliased constant System.Address := Godot.Handle (Parameters);
      Result_Value_Argument : aliased constant System.Address := Godot.Handle (Result_Value);
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Rest_Info_Into_Bind, "PhysicsDirectSpaceState2D", "get_rest_info_into", 328042613,
         Runtime.Not_Null (Godot.Handle (Self)), [Parameters_Argument'Address, Result_Value_Argument'Address],
         Result'Address);
      return Result /= 0;
   end Get_Rest_Info_Into;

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
         Class := Registry.New_Class (Name, "PhysicsDirectSpaceState2D", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("PhysicsDirectSpaceState2D",
        Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D'Tag, Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.PhysicsDirectSpaceState2D;
