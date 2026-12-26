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
        MeshConvexDecompositionSettings'Tag, Counted => True));
   end Create;

   Set_Max_Concavity_Bind : Runtime.Method_Cache;

   procedure Set_Max_Concavity
     (Self          : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Concavity : Float) is
      Max_Concavity_Argument : aliased constant Long_Float := Long_Float (Max_Concavity);
   begin
      Runtime.Call (Set_Max_Concavity_Bind, "MeshConvexDecompositionSettings", "set_max_concavity", 373806689,
         Godot.Handle (Self), [Max_Concavity_Argument'Address], System.Null_Address);
   end Set_Max_Concavity;

   Get_Max_Concavity_Bind : Runtime.Method_Cache;

   function Get_Max_Concavity
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Max_Concavity_Bind, "MeshConvexDecompositionSettings", "get_max_concavity", 1740695150,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         "set_symmetry_planes_clipping_bias", 373806689, Godot.Handle (Self),
         [Symmetry_Planes_Clipping_Bias_Argument'Address], System.Null_Address);
   end Set_Symmetry_Planes_Clipping_Bias;

   Get_Symmetry_Planes_Clipping_Bias_Bind : Runtime.Method_Cache;

   function Get_Symmetry_Planes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Symmetry_Planes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "get_symmetry_planes_clipping_bias", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         "set_revolution_axes_clipping_bias", 373806689, Godot.Handle (Self),
         [Revolution_Axes_Clipping_Bias_Argument'Address], System.Null_Address);
   end Set_Revolution_Axes_Clipping_Bias;

   Get_Revolution_Axes_Clipping_Bias_Bind : Runtime.Method_Cache;

   function Get_Revolution_Axes_Clipping_Bias
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Revolution_Axes_Clipping_Bias_Bind, "MeshConvexDecompositionSettings",
         "get_revolution_axes_clipping_bias", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Revolution_Axes_Clipping_Bias;

   Set_Min_Volume_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   procedure Set_Min_Volume_Per_Convex_Hull
     (Self                       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Min_Volume_Per_Convex_Hull : Float) is
      Min_Volume_Per_Convex_Hull_Argument : aliased constant Long_Float := Long_Float (Min_Volume_Per_Convex_Hull);
   begin
      Runtime.Call (Set_Min_Volume_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "set_min_volume_per_convex_hull", 373806689, Godot.Handle (Self),
         [Min_Volume_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Min_Volume_Per_Convex_Hull;

   Get_Min_Volume_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   function Get_Min_Volume_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Min_Volume_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "get_min_volume_per_convex_hull", 1740695150, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Min_Volume_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Resolution;

   Get_Resolution_Bind : Runtime.Method_Cache;

   function Get_Resolution
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Resolution_Bind, "MeshConvexDecompositionSettings", "get_resolution", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         "set_max_num_vertices_per_convex_hull", 1286410249, Godot.Handle (Self),
         [Max_Num_Vertices_Per_Convex_Hull_Argument'Address], System.Null_Address);
   end Set_Max_Num_Vertices_Per_Convex_Hull;

   Get_Max_Num_Vertices_Per_Convex_Hull_Bind : Runtime.Method_Cache;

   function Get_Max_Num_Vertices_Per_Convex_Hull
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Num_Vertices_Per_Convex_Hull_Bind, "MeshConvexDecompositionSettings",
         "get_max_num_vertices_per_convex_hull", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         1286410249, Godot.Handle (Self), [Plane_Downsampling_Argument'Address], System.Null_Address);
   end Set_Plane_Downsampling;

   Get_Plane_Downsampling_Bind : Runtime.Method_Cache;

   function Get_Plane_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Plane_Downsampling_Bind, "MeshConvexDecompositionSettings", "get_plane_downsampling",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         "set_convex_hull_downsampling", 1286410249, Godot.Handle (Self), [Convex_Hull_Downsampling_Argument'Address],
         System.Null_Address);
   end Set_Convex_Hull_Downsampling;

   Get_Convex_Hull_Downsampling_Bind : Runtime.Method_Cache;

   function Get_Convex_Hull_Downsampling
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Convex_Hull_Downsampling_Bind, "MeshConvexDecompositionSettings",
         "get_convex_hull_downsampling", 3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Convex_Hull_Downsampling;

   Set_Normalize_Mesh_Bind : Runtime.Method_Cache;

   procedure Set_Normalize_Mesh
     (Self           : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Normalize_Mesh : Boolean) is
      Normalize_Mesh_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Normalize_Mesh);
   begin
      Runtime.Call (Set_Normalize_Mesh_Bind, "MeshConvexDecompositionSettings", "set_normalize_mesh", 2586408642,
         Godot.Handle (Self), [Normalize_Mesh_Argument'Address], System.Null_Address);
   end Set_Normalize_Mesh;

   Get_Normalize_Mesh_Bind : Runtime.Method_Cache;

   function Get_Normalize_Mesh
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Normalize_Mesh_Bind, "MeshConvexDecompositionSettings", "get_normalize_mesh", 36873697,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Normalize_Mesh;

   Set_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Mode
     (Self       : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Mode_Value : Godot.MeshConvexDecompositionSettings.Mode) is
      Mode_Value_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.MeshConvexDecompositionSettings.Mode'Enum_Rep (Mode_Value);
   begin
      Runtime.Call (Set_Mode_Bind, "MeshConvexDecompositionSettings", "set_mode", 1668072869, Godot.Handle (Self),
         [Mode_Value_Argument'Address], System.Null_Address);
   end Set_Mode;

   Get_Mode_Bind : Runtime.Method_Cache;

   function Get_Mode
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings)
     return Godot.MeshConvexDecompositionSettings.Mode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Mode_Bind, "MeshConvexDecompositionSettings", "get_mode", 23479454, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
         "set_convex_hull_approximation", 2586408642, Godot.Handle (Self),
         [Convex_Hull_Approximation_Argument'Address], System.Null_Address);
   end Set_Convex_Hull_Approximation;

   Get_Convex_Hull_Approximation_Bind : Runtime.Method_Cache;

   function Get_Convex_Hull_Approximation
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Convex_Hull_Approximation_Bind, "MeshConvexDecompositionSettings",
         "get_convex_hull_approximation", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Convex_Hull_Approximation;

   Set_Max_Convex_Hulls_Bind : Runtime.Method_Cache;

   procedure Set_Max_Convex_Hulls
     (Self             : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Max_Convex_Hulls : Interfaces.Unsigned_32) is
      Max_Convex_Hulls_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Convex_Hulls);
   begin
      Runtime.Call (Set_Max_Convex_Hulls_Bind, "MeshConvexDecompositionSettings", "set_max_convex_hulls", 1286410249,
         Godot.Handle (Self), [Max_Convex_Hulls_Argument'Address], System.Null_Address);
   end Set_Max_Convex_Hulls;

   Get_Max_Convex_Hulls_Bind : Runtime.Method_Cache;

   function Get_Max_Convex_Hulls
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Convex_Hulls_Bind, "MeshConvexDecompositionSettings", "get_max_convex_hulls", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Max_Convex_Hulls;

   Set_Project_Hull_Vertices_Bind : Runtime.Method_Cache;

   procedure Set_Project_Hull_Vertices
     (Self                  : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings;
      Project_Hull_Vertices : Boolean) is
      Project_Hull_Vertices_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Project_Hull_Vertices);
   begin
      Runtime.Call (Set_Project_Hull_Vertices_Bind, "MeshConvexDecompositionSettings", "set_project_hull_vertices",
         2586408642, Godot.Handle (Self), [Project_Hull_Vertices_Argument'Address], System.Null_Address);
   end Set_Project_Hull_Vertices;

   Get_Project_Hull_Vertices_Bind : Runtime.Method_Cache;

   function Get_Project_Hull_Vertices
     (Self : Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Project_Hull_Vertices_Bind, "MeshConvexDecompositionSettings", "get_project_hull_vertices",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("MeshConvexDecompositionSettings",
        Godot.MeshConvexDecompositionSettings.MeshConvexDecompositionSettings'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.MeshConvexDecompositionSettings;
