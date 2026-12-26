--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.OpenXRSpatialComponentMarkerList;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRMarkerTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRMarkerTracker'Class is
   begin
      return OpenXRMarkerTracker'Class (Runtime.Construct_Object ("OpenXRMarkerTracker", OpenXRMarkerTracker'Tag));
   end Create;

   Set_Bounds_Size_Bind : Runtime.Method_Cache;

   procedure Set_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Bounds_Size : Godot.Vector2) is
      Bounds_Size_Argument : aliased constant Godot.Vector2 := Bounds_Size;
   begin
      Runtime.Call (Set_Bounds_Size_Bind, "OpenXRMarkerTracker", "set_bounds_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounds_Size_Argument'Address], System.Null_Address);
   end Set_Bounds_Size;

   Get_Bounds_Size_Bind : Runtime.Method_Cache;

   function Get_Bounds_Size (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Bounds_Size_Bind, "OpenXRMarkerTracker", "get_bounds_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds_Size;

   Set_Marker_Type_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Type
     (Self        : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker;
      Marker_Type : Godot.OpenXRSpatialComponentMarkerList.MarkerType) is
      Marker_Type_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialComponentMarkerList.MarkerType'Enum_Rep (Marker_Type);
   begin
      Runtime.Call (Set_Marker_Type_Bind, "OpenXRMarkerTracker", "set_marker_type", 2156241362,
         Runtime.Not_Null (Godot.Handle (Self)), [Marker_Type_Argument'Address], System.Null_Address);
   end Set_Marker_Type;

   Get_Marker_Type_Bind : Runtime.Method_Cache;

   function Get_Marker_Type
     (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.OpenXRSpatialComponentMarkerList.MarkerType is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Type_Bind, "OpenXRMarkerTracker", "get_marker_type", 612702862,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialComponentMarkerList.MarkerType'Enum_Val (Result);
   end Get_Marker_Type;

   Set_Marker_Id_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Id : Interfaces.Unsigned_32) is
      Marker_Id_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Marker_Id);
   begin
      Runtime.Call (Set_Marker_Id_Bind, "OpenXRMarkerTracker", "set_marker_id", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Marker_Id_Argument'Address], System.Null_Address);
   end Set_Marker_Id;

   Get_Marker_Id_Bind : Runtime.Method_Cache;

   function Get_Marker_Id (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Marker_Id_Bind, "OpenXRMarkerTracker", "get_marker_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Marker_Id;

   Set_Marker_Data_Bind : Runtime.Method_Cache;

   procedure Set_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker; Marker_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Marker_Data_Bind, "OpenXRMarkerTracker", "set_marker_data", 1114965689,
         Runtime.Not_Null (Godot.Handle (Self)), [Marker_Data.Value.Native'Address], System.Null_Address);
   end Set_Marker_Data;

   Get_Marker_Data_Bind : Runtime.Method_Cache;

   function Get_Marker_Data (Self : Godot.OpenXRMarkerTracker.OpenXRMarkerTracker) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Marker_Data_Bind, "OpenXRMarkerTracker", "get_marker_data", 1214101251,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Marker_Data;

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
         Class := Registry.New_Class (Name, "OpenXRMarkerTracker", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRMarkerTracker", Godot.OpenXRMarkerTracker.OpenXRMarkerTracker'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRMarkerTracker;
