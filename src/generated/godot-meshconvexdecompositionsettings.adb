--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.MeshConvexDecompositionSettings is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return MeshConvexDecompositionSettings'Class is
   begin
      return MeshConvexDecompositionSettings'Class (Runtime.Construct_Object ("MeshConvexDecompositionSettings",
        MeshConvexDecompositionSettings'Tag));
   end Create;

   Set_Max_Concavity_Bind : Runtime.Method_Cache;

   procedure Set_Max_Concavity
     (Self          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Concavity : Float) is
      Max_Concavity_Argument : aliased constant Long_Float := Long_Float (Max_Concavity);
   begin
      Runtime.Call (Set_Max_Concavity_Bind, "MeshConvexDecompositionSettings", "set_max_concavity", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Concavity_Argument'Address], System.Null_Address);
   end Set_Max_Concavity;

   Get_Max_Concavity_Bind : Runtime.Method_Cache;

   function Get_Max_Concavity
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Concavity_Bind, "MeshConvexDecompositionSettings", "get_max_concavity", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Max_Concavity;

   Set_Symmetry_Planes_Clipping_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Symmetry_Planes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Symmetry_Planes_Clipping_Bias : Float) is
      Symmetry_Planes_Clipping_Bias_Argument : aliased constant Long_Float :=
        Long_Float (Symmetry_Planes_Clipping_Bias);
   begin
      Runtime.Call (Set_Symmetry_Planes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "set_symmetry_planes_clipping_bias", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Symmetry_Planes_Clipping_Bias_Argument'Address], System.Null_Address);
   end Set_Symmetry_Planes_Clipping_Bias;

   Get_Symmetry_Planes_Clipping_Bias_Bind : Runtime.Method_Cache;

   function Get_Symmetry_Planes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Symmetry_Planes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "get_symmetry_planes_clipping_bias", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Symmetry_Planes_Clipping_Bias;

   Set_Revolution_Axes_Clipping_Bias_Bind : Runtime.Method_Cache;

   procedure Set_Revolution_Axes_Clipping_Bias
     (Self                          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Revolution_Axes_Clipping_Bias : Float) is
      Revolution_Axes_Clipping_Bias_Argument : aliased constant Long_Float :=
        Long_Float (Revolution_Axes_Clipping_Bias);
   begin
      Runtime.Call (Set_Revolution_Axes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "set_revolution_axes_clipping_bias", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Revolution_Axes_Clipping_Bias_Argument'Address], System.Null_Address);
   end Set_Revolution_Axes_Clipping_Bias;

   Get_Revolution_Axes_Clipping_Bias_Bind : Runtime.Method_Cache;

   function Get_Revolution_Axes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Revolution_Axes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "get_revolution_axes_clipping_bias", 1740695150, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Revolution_Axes_Clipping_Bias;

   Set_Min_Volume_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   procedure Set_Min_Volume_Per_Convex_Hull
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Float) is
      Min_Volume_Per_Convex_Hull_Argument : aliased constant Long_Float := Long_Float (Min_Volume_Per_Convex_Hull);
   begin
      Runtime.Call (Set_Min_Volume_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "set_min_volume_per_convex_hull", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Min_Volume_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Min_Volume_Per_Convex_Hull;

   Get_Min_Volume_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   function Get_Min_Volume_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Volume_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "get_min_volume_per_convex_hull", 1740695150, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Float (Result);
   end Get_Min_Volume_Per_Convex_Hull;

   Set_Resolution_Bind : Runtime.Method_Cache;

   procedure Set_Resolution
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Interfaces.Unsigned_32) is
      Min_Volume_Per_Convex_Hull_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Min_Volume_Per_Convex_Hull);
   begin
      Runtime.Call (Set_Resolution_Bind, "MeshConvexDecompositionSettings", "set_resolution", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Min_Volume_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Resolution;

   Get_Resolution_Bind : Runtime.Method_Cache;

   function Get_Resolution
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resolution_Bind, "MeshConvexDecompositionSettings", "get_resolution", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Resolution;

   Set_Max_Num_Vertices_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   procedure Set_Max_Num_Vertices_Per_Convex_Hull
     (Self                             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Num_Vertices_Per_Convex_Hull : Interfaces.Unsigned_32) is
      Max_Num_Vertices_Per_Convex_Hull_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Max_Num_Vertices_Per_Convex_Hull);
   begin
      Runtime.Call (Set_Max_Num_Vertices_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "set_max_num_vertices_per_convex_hull", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Max_Num_Vertices_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Max_Num_Vertices_Per_Convex_Hull;

   Get_Max_Num_Vertices_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   function Get_Max_Num_Vertices_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Num_Vertices_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "get_max_num_vertices_per_convex_hull", 3905245786, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Max_Num_Vertices_Per_Convex_Hull;

   Set_Plane_Downsampling_Bind : Runtime.Method_Cache;

   procedure Set_Plane_Downsampling
     (Self               : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Plane_Downsampling : Interfaces.Unsigned_32) is
      Plane_Downsampling_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Plane_Downsampling);
   begin
      Runtime.Call (Set_Plane_Downsampling_Bind, "MeshConvexDecompositionSettings", "set_plane_downsampling",
         1286410249, Runtime.Not_Null (Godot.Handle (Self)), [Plane_Downsampling_Argument'Address],
         System.Null_Address);
   end Set_Plane_Downsampling;

   Get_Plane_Downsampling_Bind : Runtime.Method_Cache;

   function Get_Plane_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Plane_Downsampling_Bind, "MeshConvexDecompositionSettings", "get_plane_downsampling",
         3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Plane_Downsampling;

   Set_Convex_Hull_Downsampling_Bind : Runtime.Method_Cache;

   procedure Set_Convex_Hull_Downsampling
     (Self                     : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Downsampling : Interfaces.Unsigned_32) is
      Convex_Hull_Downsampling_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Convex_Hull_Downsampling);
   begin
      Runtime.Call (Set_Convex_Hull_Downsampling_Bind, "MeshConvexDecompositionSettings",
         "set_convex_hull_downsampling", 1286410249, Runtime.Not_Null (Godot.Handle (Self)),
         [Convex_Hull_Downsampling_Argument'Address], System.Null_Address);
   end Set_Convex_Hull_Downsampling;

   Get_Convex_Hull_Downsampling_Bind : Runtime.Method_Cache;

   function Get_Convex_Hull_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Convex_Hull_Downsampling_Bind, "MeshConvexDecompositionSettings",
         "get_convex_hull_downsampling", 3905245786, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Convex_Hull_Downsampling;

   Set_Normalize_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Normalize_Mesh
     (Self           : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Normalize_Mesh : Boolean) is
      Normalize_Mesh_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize_Mesh);
   begin
      Runtime.Call (Set_Normalize_Mesh_Bind, "MeshConvexDecompositionSettings", "set_normalize_mesh", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Normalize_Mesh_Argument'Address], System.Null_Address);
   end Set_Normalize_Mesh;

   Get_Normalize_Mesh_Bind : Runtime.Method_Cache;

   function Get_Normalize_Mesh
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Normalize_Mesh_Bind, "MeshConvexDecompositionSettings", "get_normalize_mesh", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Normalize_Mesh;

   Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mode
     (Self       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Mode_Value : Godot.MeshConvexDecompositionSettings.Mode) is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.MeshConvexDecompositionSettings.Mode'Enum_Rep (Mode_Value);
   begin
      Runtime.Call (Set_Mode_Bind, "MeshConvexDecompositionSettings", "set_mode", 1668072869,
         Runtime.Not_Null (Godot.Handle (Self)), [Mode_Value_Argument'Address], System.Null_Address);
   end Set_Mode;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings)
     return Godot.MeshConvexDecompositionSettings.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "MeshConvexDecompositionSettings", "get_mode", 23479454,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.MeshConvexDecompositionSettings.Mode'Enum_Val (Result);
   end Get_Mode;

   Set_Convex_Hull_Approximation_Bind : Runtime.Method_Cache;

   procedure Set_Convex_Hull_Approximation
     (Self                      : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Convex_Hull_Approximation : Boolean) is
      Convex_Hull_Approximation_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Convex_Hull_Approximation);
   begin
      Runtime.Call (Set_Convex_Hull_Approximation_Bind, "MeshConvexDecompositionSettings",
         "set_convex_hull_approximation", 2586408642, Runtime.Not_Null (Godot.Handle (Self)),
         [Convex_Hull_Approximation_Argument'Address], System.Null_Address);
   end Set_Convex_Hull_Approximation;

   Get_Convex_Hull_Approximation_Bind : Runtime.Method_Cache;

   function Get_Convex_Hull_Approximation
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Convex_Hull_Approximation_Bind, "MeshConvexDecompositionSettings",
         "get_convex_hull_approximation", 36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS,
         Result'Address);
      return Result /= 0;
   end Get_Convex_Hull_Approximation;

   Set_Max_Convex_Hulls_Bind : Runtime.Method_Cache;

   procedure Set_Max_Convex_Hulls
     (Self             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Convex_Hulls : Interfaces.Unsigned_32) is
      Max_Convex_Hulls_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Convex_Hulls);
   begin
      Runtime.Call (Set_Max_Convex_Hulls_Bind, "MeshConvexDecompositionSettings", "set_max_convex_hulls", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Max_Convex_Hulls_Argument'Address], System.Null_Address);
   end Set_Max_Convex_Hulls;

   Get_Max_Convex_Hulls_Bind : Runtime.Method_Cache;

   function Get_Max_Convex_Hulls
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Convex_Hulls_Bind, "MeshConvexDecompositionSettings", "get_max_convex_hulls", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Max_Convex_Hulls;

   Set_Project_Hull_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Project_Hull_Vertices
     (Self                  : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Project_Hull_Vertices : Boolean) is
      Project_Hull_Vertices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Project_Hull_Vertices);
   begin
      Runtime.Call (Set_Project_Hull_Vertices_Bind, "MeshConvexDecompositionSettings", "set_project_hull_vertices",
         2586408642, Runtime.Not_Null (Godot.Handle (Self)), [Project_Hull_Vertices_Argument'Address],
         System.Null_Address);
   end Set_Project_Hull_Vertices;

   Get_Project_Hull_Vertices_Bind : Runtime.Method_Cache;

   function Get_Project_Hull_Vertices
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Project_Hull_Vertices_Bind, "MeshConvexDecompositionSettings", "get_project_hull_vertices",
         36873697, Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Project_Hull_Vertices;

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
         Class := Registry.New_Class (Name, "MeshConvexDecompositionSettings", New_Instance'Unrestricted_Access,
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
      Runtime.Register_Class ("MeshConvexDecompositionSettings",
        Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.MeshConvexDecompositionSettings;
