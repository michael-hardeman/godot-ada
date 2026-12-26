--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with Interfaces;
with System;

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
      return TriangleMesh'Class (Runtime.Construct_Object ("TriangleMesh", TriangleMesh'Tag));
   end Create;

   Create_From_Faces_Bind : Runtime.Method_Cache;

   function Create_From_Faces
     (Self  : Godot.TriangleMesh.TriangleMesh;
      Faces : Godot.PackedVector3Array) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Create_From_Faces_Bind, "TriangleMesh", "create_from_faces", 2637816732,
         Runtime.Not_Null (Godot.Handle (Self)), [Faces.Value.Native'Address], Result'Address);
      return Result /= 0;
   end Create_From_Faces;

   Get_Faces_Bind : Runtime.Method_Cache;

   function Get_Faces (Self : Godot.TriangleMesh.TriangleMesh) return Godot.PackedVector3Array is
      Result : aliased Godot.PackedVector3Array;
   begin
      Runtime.Call (Get_Faces_Bind, "TriangleMesh", "get_faces", 497664490, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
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
      Runtime.Call (Intersect_Segment_Bind, "TriangleMesh", "intersect_segment", 3648293151,
         Runtime.Not_Null (Godot.Handle (Self)), [Begin_Value_Argument'Address, End_Value_Argument'Address],
         Result.Value.Native'Address);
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
      Runtime.Call (Intersect_Ray_Bind, "TriangleMesh", "intersect_ray", 3648293151,
         Runtime.Not_Null (Godot.Handle (Self)), [Begin_Value_Argument'Address, Dir_Argument'Address],
         Result.Value.Native'Address);
      return Result;
   end Intersect_Ray;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("TriangleMesh", Godot.TriangleMesh.TriangleMesh'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.TriangleMesh;
