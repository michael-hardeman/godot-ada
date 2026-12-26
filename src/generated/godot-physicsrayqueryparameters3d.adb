--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;

package body Godot.PhysicsRayQueryParameters3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsRayQueryParameters3D'Class is
   begin
      return PhysicsRayQueryParameters3D'Class (Runtime.Construct_Object ("PhysicsRayQueryParameters3D",
        PhysicsRayQueryParameters3D'Tag, Counted => True));
   end Create;

   Create_Bind : Runtime.Method_Cache;

   function Create
     (From           : Godot.Vector3;
      To             : Godot.Vector3;
      Collision_Mask : Interfaces.Unsigned_32 := 4294967295;
      Exclude        : Godot.GArray) return Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class is
      From_Argument : aliased constant Godot.Vector3 := From;
      To_Argument : aliased constant Godot.Vector3 := To;
      Collision_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Mask);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Create_Bind, "PhysicsRayQueryParameters3D", "create", 3110599579, System.Null_Address,
         [From_Argument'Address, To_Argument'Address, Collision_Mask_Argument'Address, Exclude.Value.Native'Address],
         Result'Address);
      return Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Class (Runtime.Wrap (Result,
         Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Tag, Counted => True, Owned => True));
   end Create;

   Set_From_Bind : Runtime.Method_Cache;

   procedure Set_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; From : Godot.Vector3) is
      From_Argument : aliased constant Godot.Vector3 := From;
   begin
      Runtime.Call (Set_From_Bind, "PhysicsRayQueryParameters3D", "set_from", 3460891852, Godot.Handle (Self),
         [From_Argument'Address], System.Null_Address);
   end Set_From;

   Get_From_Bind : Runtime.Method_Cache;

   function Get_From (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_From_Bind, "PhysicsRayQueryParameters3D", "get_from", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_From;

   Set_To_Bind : Runtime.Method_Cache;

   procedure Set_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D; To : Godot.Vector3) is
      To_Argument : aliased constant Godot.Vector3 := To;
   begin
      Runtime.Call (Set_To_Bind, "PhysicsRayQueryParameters3D", "set_to", 3460891852, Godot.Handle (Self),
         [To_Argument'Address], System.Null_Address);
   end Set_To;

   Get_To_Bind : Runtime.Method_Cache;

   function Get_To (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_To_Bind, "PhysicsRayQueryParameters3D", "get_to", 3360562783, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_To;

   Set_Collision_Mask_Bind : Runtime.Method_Cache;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Collision_Mask : Interfaces.Unsigned_32) is
      Collision_Mask_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Mask);
   begin
      Runtime.Call (Set_Collision_Mask_Bind, "PhysicsRayQueryParameters3D", "set_collision_mask", 1286410249,
         Godot.Handle (Self), [Collision_Mask_Argument'Address], System.Null_Address);
   end Set_Collision_Mask;

   Get_Collision_Mask_Bind : Runtime.Method_Cache;

   function Get_Collision_Mask
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Interfaces.Unsigned_32 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Mask_Bind, "PhysicsRayQueryParameters3D", "get_collision_mask", 3905245786,
         Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Interfaces.Unsigned_32 (Result);
   end Get_Collision_Mask;

   Set_Exclude_Bind : Runtime.Method_Cache;

   procedure Set_Exclude
     (Self    : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Exclude : Godot.GArray) is
   begin
      Runtime.Call (Set_Exclude_Bind, "PhysicsRayQueryParameters3D", "set_exclude", 381264803, Godot.Handle (Self),
         [Exclude.Value.Native'Address], System.Null_Address);
   end Set_Exclude;

   Get_Exclude_Bind : Runtime.Method_Cache;

   function Get_Exclude (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Exclude_Bind, "PhysicsRayQueryParameters3D", "get_exclude", 3995934104, Godot.Handle (Self),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Exclude;

   Set_Collide_With_Bodies_Bind : Runtime.Method_Cache;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collide_With_Bodies_Bind, "PhysicsRayQueryParameters3D", "set_collide_with_bodies",
         2586408642, Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Collide_With_Bodies;

   Is_Collide_With_Bodies_Enabled_Bind : Runtime.Method_Cache;

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collide_With_Bodies_Enabled_Bind, "PhysicsRayQueryParameters3D",
         "is_collide_with_bodies_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collide_With_Bodies_Enabled;

   Set_Collide_With_Areas_Bind : Runtime.Method_Cache;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Collide_With_Areas_Bind, "PhysicsRayQueryParameters3D", "set_collide_with_areas", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Collide_With_Areas;

   Is_Collide_With_Areas_Enabled_Bind : Runtime.Method_Cache;

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Collide_With_Areas_Enabled_Bind, "PhysicsRayQueryParameters3D",
         "is_collide_with_areas_enabled", 36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Collide_With_Areas_Enabled;

   Set_Hit_From_Inside_Bind : Runtime.Method_Cache;

   procedure Set_Hit_From_Inside
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hit_From_Inside_Bind, "PhysicsRayQueryParameters3D", "set_hit_from_inside", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Hit_From_Inside;

   Is_Hit_From_Inside_Enabled_Bind : Runtime.Method_Cache;

   function Is_Hit_From_Inside_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hit_From_Inside_Enabled_Bind, "PhysicsRayQueryParameters3D", "is_hit_from_inside_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hit_From_Inside_Enabled;

   Set_Hit_Back_Faces_Bind : Runtime.Method_Cache;

   procedure Set_Hit_Back_Faces
     (Self   : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D;
      Enable : Boolean) is
      Enable_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Enable);
   begin
      Runtime.Call (Set_Hit_Back_Faces_Bind, "PhysicsRayQueryParameters3D", "set_hit_back_faces", 2586408642,
         Godot.Handle (Self), [Enable_Argument'Address], System.Null_Address);
   end Set_Hit_Back_Faces;

   Is_Hit_Back_Faces_Enabled_Bind : Runtime.Method_Cache;

   function Is_Hit_Back_Faces_Enabled
     (Self : Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Is_Hit_Back_Faces_Enabled_Bind, "PhysicsRayQueryParameters3D", "is_hit_back_faces_enabled",
         36873697, Godot.Handle (Self), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Is_Hit_Back_Faces_Enabled;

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
         Class := Registry.New_Class (Name, "PhysicsRayQueryParameters3D", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
         Registry.Register (Class);
      end Register;

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsRayQueryParameters3D",
        Godot.PhysicsRayQueryParameters3D.PhysicsRayQueryParameters3D'Tag, Make'Access);
   end Register;

begin
   Register;
end Godot.PhysicsRayQueryParameters3D;
