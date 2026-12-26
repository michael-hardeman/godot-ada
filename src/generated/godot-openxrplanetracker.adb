--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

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
      return OpenXRPlaneTracker'Class (Runtime.Construct_Object ("OpenXRPlaneTracker", OpenXRPlaneTracker'Tag,
        Counted => True));
   end Create;

   Set_Bounds_Size_Bind : Runtime.Method_Cache;

   procedure Set_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Bounds_Size : Godot.Vector2) is
      Bounds_Size_Argument : aliased constant Godot.Vector2 := Bounds_Size;
   begin
      Runtime.Call (Set_Bounds_Size_Bind, "OpenXRPlaneTracker", "set_bounds_size", 743155724, Godot.Handle (Self),
         [Bounds_Size_Argument'Address], System.Null_Address);
   end Set_Bounds_Size;

   Get_Bounds_Size_Bind : Runtime.Method_Cache;

   function Get_Bounds_Size (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Bounds_Size_Bind, "OpenXRPlaneTracker", "get_bounds_size", 3341600327, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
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
         Godot.Handle (Self), [Plane_Alignment_Argument'Address], System.Null_Address);
   end Set_Plane_Alignment;

   Get_Plane_Alignment_Bind : Runtime.Method_Cache;

   function Get_Plane_Alignment
     (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker)
     return Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Plane_Alignment_Bind, "OpenXRPlaneTracker", "get_plane_alignment", 845541441,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.OpenXRSpatialComponentPlaneAlignmentList.PlaneAlignment'Enum_Val (Result);
   end Get_Plane_Alignment;

   Set_Plane_Label_Bind : Runtime.Method_Cache;

   procedure Set_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker; Plane_Label : Godot.GString) is
   begin
      Runtime.Call (Set_Plane_Label_Bind, "OpenXRPlaneTracker", "set_plane_label", 83702148, Godot.Handle (Self),
         [Plane_Label.Value.Native'Address], System.Null_Address);
   end Set_Plane_Label;

   Get_Plane_Label_Bind : Runtime.Method_Cache;

   function Get_Plane_Label (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Plane_Label_Bind, "OpenXRPlaneTracker", "get_plane_label", 201670096, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Set_Mesh_Data_Bind, "OpenXRPlaneTracker", "set_mesh_data", 1877193149, Godot.Handle (Self),
         [Origin_Argument'Address, Vertices.Value.Native'Address, Indices.Value.Native'Address], System.Null_Address);
   end Set_Mesh_Data;

   Clear_Mesh_Data_Bind : Runtime.Method_Cache;

   procedure Clear_Mesh_Data (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) is
   begin
      Runtime.Call (Clear_Mesh_Data_Bind, "OpenXRPlaneTracker", "clear_mesh_data", 3218959716, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, System.Null_Address);
   end Clear_Mesh_Data;

   Get_Mesh_Offset_Bind : Runtime.Method_Cache;

   function Get_Mesh_Offset (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Mesh_Offset_Bind, "OpenXRPlaneTracker", "get_mesh_offset", 3229777777, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Mesh_Offset;

   Get_Vertices_Bind : Runtime.Method_Cache;

   function Get_Vertices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedVector2Array is
      Result : aliased Godot.PackedVector2Array;
   begin
      Runtime.Call (Get_Vertices_Bind, "OpenXRPlaneTracker", "get_vertices", 2961356807, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Vertices;

   Get_Indices_Bind : Runtime.Method_Cache;

   function Get_Indices (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Indices_Bind, "OpenXRPlaneTracker", "get_indices", 1930428628, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Indices;

   Get_Mesh_Bind : Runtime.Method_Cache;

   function Get_Mesh (Self : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker) return Godot.Mesh.Mesh'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Mesh_Bind, "OpenXRPlaneTracker", "get_mesh", 4081188045, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Mesh.Mesh'Class (Runtime.Wrap (Result, Godot.Mesh.Mesh'Tag, Counted => True, Owned => True));
   end Get_Mesh;

   Get_Shape_Bind : Runtime.Method_Cache;

   function Get_Shape
     (Self      : Godot.OpenXRPlaneTracker.OpenXRPlaneTracker;
      Thickness : Float := 0.01) return Godot.Shape3D.Shape3D'Class is
      Thickness_Argument : aliased constant Long_Float := Long_Float (Thickness);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shape_Bind, "OpenXRPlaneTracker", "get_shape", 3358509884, Godot.Handle (Self),
         [Thickness_Argument'Address], Result'Address);
      return Godot.Shape3D.Shape3D'Class (Runtime.Wrap (Result, Godot.Shape3D.Shape3D'Tag, Counted => True,
         Owned => True));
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
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("OpenXRPlaneTracker", Godot.OpenXRPlaneTracker.OpenXRPlaneTracker'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.OpenXRPlaneTracker;
