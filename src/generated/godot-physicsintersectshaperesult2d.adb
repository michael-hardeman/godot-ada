--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsIntersectShapeResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsIntersectShapeResult2D'Class is
   begin
      return PhysicsIntersectShapeResult2D'Class (Runtime.Construct_Object ("PhysicsIntersectShapeResult2D",
        PhysicsIntersectShapeResult2D'Tag, Counted => True));
   end Create;

   Get_Max_Intersections_Bind : Runtime.Method_Cache;

   function Get_Max_Intersections
     (Self : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Max_Intersections_Bind, "PhysicsIntersectShapeResult2D", "get_max_intersections", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Max_Intersections;

   Set_Max_Intersections_Bind : Runtime.Method_Cache;

   procedure Set_Max_Intersections
     (Self              : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D;
      Max_Intersections : Integer) is
      Max_Intersections_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Max_Intersections);
   begin
      Runtime.Call (Set_Max_Intersections_Bind, "PhysicsIntersectShapeResult2D", "set_max_intersections", 1286410249,
         Godot.Handle (Self), [Max_Intersections_Argument'Address], System.Null_Address);
   end Set_Max_Intersections;

   Get_Intersection_Count_Bind : Runtime.Method_Cache;

   function Get_Intersection_Count
     (Self : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Intersection_Count_Bind, "PhysicsIntersectShapeResult2D", "get_intersection_count",
         3905245786, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Intersection_Count;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self               : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D;
      Intersection_Index : Integer) return Interfaces.Unsigned_64 is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "PhysicsIntersectShapeResult2D", "get_collider_id", 923996154,
         Godot.Handle (Self), [Intersection_Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid
     (Self               : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D;
      Intersection_Index : Integer) return Godot.RID is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "PhysicsIntersectShapeResult2D", "get_collider_rid", 495598643,
         Godot.Handle (Self), [Intersection_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Bind : Runtime.Method_Cache;

   function Get_Collider
     (Self               : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D;
      Intersection_Index : Integer) return Godot.Object.Object'Class is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Collider_Bind, "PhysicsIntersectShapeResult2D", "get_collider", 3332903315,
         Godot.Handle (Self), [Intersection_Index_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Counted => False,
         Owned => True));
   end Get_Collider;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape
     (Self               : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D;
      Intersection_Index : Integer) return Integer is
      Intersection_Index_Argument : aliased constant Interfaces.Integer_64 :=
        Interfaces.Integer_64 (Intersection_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "PhysicsIntersectShapeResult2D", "get_collider_shape", 923996154,
         Godot.Handle (Self), [Intersection_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Collider_Shape;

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
         Class := Registry.New_Class (Name, "PhysicsIntersectShapeResult2D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsIntersectShapeResult2D",
        Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsIntersectShapeResult2D;
