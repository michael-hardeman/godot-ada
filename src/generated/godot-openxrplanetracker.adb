--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Mesh;
with Godot.OpenXRSpatialComponentPlaneAlignmentList;
with Godot.Runtime;
with Godot.Shape3D;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.OpenXRPlaneTracker is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return OpenXRPlaneTracker'Class is
   begin
      return OpenXRPlaneTracker'Class (Runtime.Construct_Object ("OpenXRPlaneTracker", OpenXRPlaneTracker'Tag));
   end Create;

   Set_Bounds_Size_Bind : Runtime.Method_Cache;

   procedure Set_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Bounds_Size : Godot.Vector2) is
      Bounds_Size_Argument : aliased constant Godot.Vector2 := Bounds_Size;
   begin
      Runtime.Call (Set_Bounds_Size_Bind, "OpenXRPlaneTracker", "set_bounds_size", 743155724,
         Runtime.Not_Null (Godot.Handle (Self)), [Bounds_Size_Argument'Address], System.Null_Address);
   end Set_Bounds_Size;

   Get_Bounds_Size_Bind : Runtime.Method_Cache;

   function Get_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Bounds_Size_Bind, "OpenXRPlaneTracker", "get_bounds_size", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bounds_Size;

   Set_Plane_Alignment_Bind : Runtime.Method_Cache;

   procedure Set_Plane_Alignment
     (Self            : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Plane_Alignment : Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment) is
      Plane_Alignment_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment'Enum_Rep (Plane_Alignment);
   begin
      Runtime.Call (Set_Plane_Alignment_Bind, "OpenXRPlaneTracker", "set_plane_alignment", 1214382230,
         Runtime.Not_Null (Godot.Handle (Self)), [Plane_Alignment_Argument'Address], System.Null_Address);
   end Set_Plane_Alignment;

   Get_Plane_Alignment_Bind : Runtime.Method_Cache;

   function Get_Plane_Alignment
     (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker)
     return Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Plane_Alignment_Bind, "OpenXRPlaneTracker", "get_plane_alignment", 845541441,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment'Enum_Val (Result);
   end Get_Plane_Alignment;

   Set_Plane_Label_Bind : Runtime.Method_Cache;

   procedure Set_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Plane_Label : Godot.GString) is
   begin
      Runtime.Call (Set_Plane_Label_Bind, "OpenXRPlaneTracker", "set_plane_label", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Plane_Label.Value.Native'Address], System.Null_Address);
   end Set_Plane_Label;

   Get_Plane_Label_Bind : Runtime.Method_Cache;

   function Get_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plane_Label_Bind, "OpenXRPlaneTracker", "get_plane_label", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Plane_Label;

   Set_Mesh_Data_Bind : Runtime.Method_Cache;

   procedure Set_Mesh_Data
     (Self     : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Origin   : Godot.Transform3D;
      Vertices : Godot.PackedVector2Array;
      Indices  : Godot.PackedInt32Array := Godot.Empty) is
      Origin_Argument : aliased constant Godot.Transform3D := Origin;
   begin
      Runtime.Call (Set_Mesh_Data_Bind, "OpenXRPlaneTracker", "set_mesh_data", 1877193149,
         Runtime.Not_Null (Godot.Handle (Self)), [Origin_Argument'Address, Vertices.Value.Native'Address,
         Indices.Value.Native'Address], System.Null_Address);
   end Set_Mesh_Data;

   Clear_Mesh_Data_Bind : Runtime.Method_Cache;

   procedure Clear_Mesh_Data (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) is
   begin
      Runtime.Call (Clear_Mesh_Data_Bind, "OpenXRPlaneTracker", "clear_mesh_data", 3218959716,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Mesh_Data;

   Get_Mesh_Offset_Bind : Runtime.Method_Cache;

   function Get_Mesh_Offset (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Mesh_Offset_Bind, "OpenXRPlaneTracker", "get_mesh_offset", 3229777777,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Mesh_Offset;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "OpenXRPlaneTracker", "get_vertices", 2961356807,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Indices_Bind, "OpenXRPlaneTracker", "get_indices", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Indices;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "OpenXRPlaneTracker", "get_mesh", 4081188045,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Owned => True));
   end Get_Mesh;

   Get_Shape_Bind : Runtime.Method_Cache;

   function Get_Shape
     (Self      : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Thickness : Float := 0.01) return Godot.Shape3D.Shape3D'Class is
      Thickness_Argument : aliased constant Long_Float := Long_Float (Thickness);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shape_Bind, "OpenXRPlaneTracker", "get_shape", 3358509884,
         Runtime.Not_Null (Godot.Handle (Self)), [Thickness_Argument'Address], Result'Address);
      return Godot.Shape3D.Shape3D'Class (Runtime.Wrap (Result, Godot.Shape3D.Shape3D'Tag, Owned => True));
   end Get_Shape;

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
         Class := Registry.New_Class (Name, "OpenXRPlaneTracker", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("OpenXRPlaneTracker", Godot.OpenXRPlaneTracker.OpenXRPlaneTracker'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.OpenXRPlaneTracker;
