--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsShapeQueryParameters3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsShapeQueryParameters3D'Class is
   begin
      return PhysicsShapeQueryParameters3D'Class (Runtime.Construct_Object ("PhysicsShapeQueryParameters3D",
        PhysicsShapeQueryParameters3D'Tag, Counted => True));
   end Create;

   Set_Shape_Bind : Runtime.Method_Cache;

   procedure Set_Shape
     (Self  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Shape : Godot.Resource.Resource'Class) is
      Shape_Argument : aliased constant System.Address := Godot.Handle (Shape);
   begin
      Runtime.Call (Set_Shape_Bind, "PhysicsShapeQueryParameters3D", "set_shape", 968641751, Godot.Handle (Self),
         [Shape_Argument'Address], System.Null_Address);
   end Set_Shape;

   Get_Shape_Bind : Runtime.Method_Cache;

   function Get_Shape
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Resource.Resource'Class is
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Shape_Bind, "PhysicsShapeQueryParameters3D", "get_shape", 121922552, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.Resource.Resource'Class (Runtime.Wrap (Result, Godot.Resource.Resource'Tag, Counted => True,
         Owned => True));
   end Get_Shape;

   Set_Shape_Rid_Bind : Runtime.Method_Cache;

   procedure Set_Shape_Rid
     (Self  : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Shape : Godot.RID) is
      Shape_Argument : aliased constant Godot.RID := Shape;
   begin
      Runtime.Call (Set_Shape_Rid_Bind, "PhysicsShapeQueryParameters3D", "set_shape_rid", 2722037293,
         Godot.Handle (Self), [Shape_Argument'Address], System.Null_Address);
   end Set_Shape_Rid;

   Get_Shape_Rid_Bind : Runtime.Method_Cache;

   function Get_Shape_Rid (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Shape_Rid_Bind, "PhysicsShapeQueryParameters3D", "get_shape_rid", 2944877500,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Shape_Rid;

   Set_Transform_Bind : Runtime.Method_Cache;

   procedure Set_Transform
     (Self      : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Transform : Godot.Transform3D) is
      Transform_Argument : aliased constant Godot.Transform3D := Transform;
   begin
      Runtime.Call (Set_Transform_Bind, "PhysicsShapeQueryParameters3D", "set_transform", 2952846383,
         Godot.Handle (Self), [Transform_Argument'Address], System.Null_Address);
   end Set_Transform;

   Get_Transform_Bind : Runtime.Method_Cache;

   function Get_Transform
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Transform3D is
      Result : aliased Godot.Transform3D;
   begin
      Runtime.Call (Get_Transform_Bind, "PhysicsShapeQueryParameters3D", "get_transform", 3229777777,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Transform;

   Set_Motion_Bind : Runtime.Method_Cache;

   procedure Set_Motion
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Motion : Godot.Vector3) is
      Motion_Argument : aliased constant Godot.Vector3 := Motion;
   begin
      Runtime.Call (Set_Motion_Bind, "PhysicsShapeQueryParameters3D", "set_motion", 3460891852, Godot.Handle (Self),
         [Motion_Argument'Address], System.Null_Address);
   end Set_Motion;

   Get_Motion_Bind : Runtime.Method_Cache;

   function Get_Motion
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Motion_Bind, "PhysicsShapeQueryParameters3D", "get_motion", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Motion;

   Set_Margin_Bind : Runtime.Method_Cache;

   procedure Set_Margin (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D; Margin : Float) is
      Margin_Argument : aliased constant Long_Float := Long_Float (Margin);
   begin
      Runtime.Call (Set_Margin_Bind, "PhysicsShapeQueryParameters3D", "set_margin", 373806689, Godot.Handle (Self),
         [Margin_Argument'Address], System.Null_Address);
   end Set_Margin;

   Get_Margin_Bind : Runtime.Method_Cache;

   function Get_Margin (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Margin_Bind, "PhysicsShapeQueryParameters3D", "get_margin", 1740695150, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Margin;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32) is
      Collision_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "PhysicsShapeQueryParameters3D", "set_collision_mask", 1286410249,
         Godot.Handle (Self), [Collision_Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "PhysicsShapeQueryParameters3D", "get_collision_mask", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Exclude_Bind : Runtime.Method_Cache;

   procedure Set_Exclude
     (Self    : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Exclude : Godot.GArray) is
   begin
      Runtime.Call (Set_Exclude_Bind, "PhysicsShapeQueryParameters3D", "set_exclude", 381264803, Godot.Handle (Self),
         [Exclude.Value.Native'Address], System.Null_Address);
   end Set_Exclude;

   Get_Exclude_Bind : Runtime.Method_Cache;

   function Get_Exclude
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Exclude_Bind, "PhysicsShapeQueryParameters3D", "get_exclude", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Exclude;

   Set_Collide_With_Bodies_Bind : Runtime.Method_Cache;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collide_With_Bodies_Bind, "PhysicsShapeQueryParameters3D", "set_collide_with_bodies",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Collide_With_Bodies;

   Is_Collide_With_Bodies_Enabled_Bind : Runtime.Method_Cache;

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collide_With_Bodies_Enabled_Bind, "PhysicsShapeQueryParameters3D",
         "is_collide_with_bodies_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collide_With_Bodies_Enabled;

   Set_Collide_With_Areas_Bind : Runtime.Method_Cache;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collide_With_Areas_Bind, "PhysicsShapeQueryParameters3D", "set_collide_with_areas",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Collide_With_Areas;

   Is_Collide_With_Areas_Enabled_Bind : Runtime.Method_Cache;

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collide_With_Areas_Enabled_Bind, "PhysicsShapeQueryParameters3D",
         "is_collide_with_areas_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collide_With_Areas_Enabled;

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
         Class := Registry.New_Class (Name, "PhysicsShapeQueryParameters3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsShapeQueryParameters3D",
        Godot.PhysicsShapeQueryParameters3D.PhysicsShapeQueryParameters3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsShapeQueryParameters3D;
