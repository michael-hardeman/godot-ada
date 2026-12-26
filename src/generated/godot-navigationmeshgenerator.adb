--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.NavigationMesh;
with Godot.NavigationMeshSourceGeometryData3D;
with Godot.Node;
with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.NavigationMeshGenerator is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.NavigationMeshGenerator.NavigationMeshGenerator do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   Singleton_Object : Runtime.Singleton_Cache;

   function Singleton return NavigationMeshGenerator is
   begin
      return NavigationMeshGenerator (Runtime.Wrap (Runtime.Singleton (Singleton_Object, "NavigationMeshGenerator"),
        NavigationMeshGenerator'Tag, Owned => False));
   end Singleton;

   function Create return NavigationMeshGenerator'Class is
   begin
      return NavigationMeshGenerator'Class (Runtime.Construct_Object ("NavigationMeshGenerator",
        NavigationMeshGenerator'Tag));
   end Create;

   Bake_Bind : Runtime.Method_Cache;

   procedure Bake
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class;
      Root_Node       : Godot.Node.Node'Class) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Bake_Bind, "NavigationMeshGenerator", "bake", 1401173477, Runtime.Not_Null (Godot.Handle (Self)),
         [Navigation_Mesh_Argument'Address, Root_Node_Argument'Address], System.Null_Address);
   end Bake;

   Clear_Bind : Runtime.Method_Cache;

   procedure Clear
     (Self            : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
   begin
      Runtime.Call (Clear_Bind, "NavigationMeshGenerator", "clear", 2923361153,
         Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address], System.Null_Address);
   end Clear;

   Parse_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Parse_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
      Root_Node_Argument : aliased constant System.Address := Godot.Handle (Root_Node);
   begin
      Runtime.Call (Parse_Source_Geometry_Data_Bind, "NavigationMeshGenerator", "parse_source_geometry_data",
         3172802542, Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address,
         Source_Geometry_Data_Argument'Address, Root_Node_Argument'Address, Callback.Value.Native'Address],
         System.Null_Address);
   end Parse_Source_Geometry_Data;

   Bake_From_Source_Geometry_Data_Bind : Runtime.Method_Cache;

   procedure Bake_From_Source_Geometry_Data
     (Self                 : Godot.NavigationMeshGenerator.NavigationMeshGenerator;
      Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
      Navigation_Mesh_Argument : aliased constant System.Address := Godot.Handle (Navigation_Mesh);
      Source_Geometry_Data_Argument : aliased constant System.Address := Godot.Handle (Source_Geometry_Data);
   begin
      Runtime.Call (Bake_From_Source_Geometry_Data_Bind, "NavigationMeshGenerator", "bake_from_source_geometry_data",
         1286748856, Runtime.Not_Null (Godot.Handle (Self)), [Navigation_Mesh_Argument'Address,
         Source_Geometry_Data_Argument'Address, Callback.Value.Native'Address], System.Null_Address);
   end Bake_From_Source_Geometry_Data;

   procedure Bake (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class; Root_Node : Godot.Node.Node'Class) is
   begin
      Bake (Singleton, Navigation_Mesh => Navigation_Mesh, Root_Node => Root_Node);
   end Bake;

   procedure Clear (Navigation_Mesh : Godot.NavigationMesh.NavigationMesh'Class) is
   begin
      Clear (Singleton, Navigation_Mesh => Navigation_Mesh);
   end Clear;

   procedure Parse_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Root_Node            : Godot.Node.Node'Class;
      Callback             : Godot.Callable := Godot.Empty) is
   begin
      Parse_Source_Geometry_Data (Singleton, Navigation_Mesh => Navigation_Mesh,
        Source_Geometry_Data => Source_Geometry_Data, Root_Node => Root_Node, Callback => Callback);
   end Parse_Source_Geometry_Data;

   procedure Bake_From_Source_Geometry_Data
     (Navigation_Mesh      : Godot.NavigationMesh.NavigationMesh'Class;
      Source_Geometry_Data : Godot.NavigationMeshSourceGeometryData3D.NavigationMeshSourceGeometryData3D'Class;
      Callback             : Godot.Callable := Godot.Empty) is
   begin
      Bake_From_Source_Geometry_Data (Singleton, Navigation_Mesh => Navigation_Mesh,
        Source_Geometry_Data => Source_Geometry_Data, Callback => Callback);
   end Bake_From_Source_Geometry_Data;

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
         Class := Registry.New_Class (Name, "NavigationMeshGenerator", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("NavigationMeshGenerator", Godot.NavigationMeshGenerator.NavigationMeshGenerator'Tag,
        Make'Access, Counted => False);
   end Register;

begin
   Register;
end Godot.NavigationMeshGenerator;
