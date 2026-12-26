--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.PhysicsGetRestInfoResult2D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return PhysicsGetRestInfoResult2D'Class is
   begin
      return PhysicsGetRestInfoResult2D'Class (Runtime.Construct_Object ("PhysicsGetRestInfoResult2D",
        PhysicsGetRestInfoResult2D'Tag));
   end Create;

   Get_Point_Bind : Runtime.Method_Cache;

   function Get_Point (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Point_Bind, "PhysicsGetRestInfoResult2D", "get_point", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Point;

   Get_Normal_Bind : Runtime.Method_Cache;

   function Get_Normal (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Normal_Bind, "PhysicsGetRestInfoResult2D", "get_normal", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Normal;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.RID is
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "PhysicsGetRestInfoResult2D", "get_collider_rid", 2944877500,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Interfaces.Unsigned_64 is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "PhysicsGetRestInfoResult2D", "get_collider_id", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "PhysicsGetRestInfoResult2D", "get_collider_shape", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collider_Shape;

   Get_Collider_Velocity_Bind : Runtime.Method_Cache;

   function Get_Collider_Velocity
     (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2 is
      Result : aliased Godot.Vector2;
   begin
      Runtime.Call (Get_Collider_Velocity_Bind, "PhysicsGetRestInfoResult2D", "get_collider_velocity", 3341600327,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Collider_Velocity;

   package body Extension is


      procedure Register is
      begin
         Shared.Start_Class;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("PhysicsGetRestInfoResult2D",
        Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.PhysicsGetRestInfoResult2D;
