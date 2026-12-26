--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.TriangleMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.TriangleMesh.TriangleMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return TriangleMesh'Class is
   begin
      return TriangleMesh'Class (Runtime.Construct_Object ("TriangleMesh", TriangleMesh'Tag, Counted => True));
   end Create;

   Create_From_Faces_Bind : Runtime.Method_Cache;

   function Create_From_Faces
     (Self  : Godot.TriangleMesh.TriangleMesh;
      Faces : Godot.PackedVector3Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Create_From_Faces_Bind, "TriangleMesh", "create_from_faces", 2637816732, Godot.Handle (Self),
         [Faces.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Create_From_Faces;

   Get_Faces_Bind : Runtime.Method_Cache;

   function Get_Faces (Self : Godot.TriangleMesh.TriangleMesh) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Faces_Bind, "TriangleMesh", "get_faces", 497664490, Godot.Handle (Self), Runtime.NO_ARGUMENTS,
         Result.Value.Native'Address);
      return Result;
   end Get_Faces;

   Intersect_Segment_Bind : Runtime.Method_Cache;

   function Intersect_Segment
     (Self        : Godot.TriangleMesh.TriangleMesh;
      Begin_Value : Godot.Vector3;
      End_Value   : Godot.Vector3) return Godot.Dictionary is
      Begin_Value_Argument : aliased constant Godot.Vector3 := Begin_Value;
      End_Value_Argument : aliased constant Godot.Vector3 := End_Value;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Intersect_Segment_Bind, "TriangleMesh", "intersect_segment", 3648293151, Godot.Handle (Self),
         [Begin_Value_Argument'Address, End_Value_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Segment;

   Intersect_Ray_Bind : Runtime.Method_Cache;

   function Intersect_Ray
     (Self        : Godot.TriangleMesh.TriangleMesh;
      Begin_Value : Godot.Vector3;
      Dir         : Godot.Vector3) return Godot.Dictionary is
      Begin_Value_Argument : aliased constant Godot.Vector3 := Begin_Value;
      Dir_Argument : aliased constant Godot.Vector3 := Dir;
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Intersect_Ray_Bind, "TriangleMesh", "intersect_ray", 3648293151, Godot.Handle (Self),
         [Begin_Value_Argument'Address, Dir_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Intersect_Ray;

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
         Class := Registry.New_Class (Name, "TriangleMesh", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TriangleMesh", Godot.TriangleMesh.TriangleMesh'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.TriangleMesh;
