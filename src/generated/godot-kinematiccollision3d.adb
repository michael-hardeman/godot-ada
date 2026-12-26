--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Runtime;
with System;

package body Godot.KinematicCollision3D is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.KinematicCollision3D.KinematicCollision3D do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return KinematicCollision3D'Class is
   begin
      return KinematicCollision3D'Class (Runtime.Construct_Object ("KinematicCollision3D", KinematicCollision3D'Tag));
   end Create;

   Get_Travel_Bind : Runtime.Method_Cache;

   function Get_Travel (Self : Godot.KinematicCollision3D.KinematicCollision3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Travel_Bind, "KinematicCollision3D", "get_travel", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Travel;

   Get_Remainder_Bind : Runtime.Method_Cache;

   function Get_Remainder (Self : Godot.KinematicCollision3D.KinematicCollision3D) return Godot.Vector3 is
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Remainder_Bind, "KinematicCollision3D", "get_remainder", 3360562783,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Remainder;

   Get_Depth_Bind : Runtime.Method_Cache;

   function Get_Depth (Self : Godot.KinematicCollision3D.KinematicCollision3D) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Depth_Bind, "KinematicCollision3D", "get_depth", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Depth;

   Get_Collision_Count_Bind : Runtime.Method_Cache;

   function Get_Collision_Count (Self : Godot.KinematicCollision3D.KinematicCollision3D) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collision_Count_Bind, "KinematicCollision3D", "get_collision_count", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Collision_Count;

   Get_Position_Bind : Runtime.Method_Cache;

   function Get_Position
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Vector3 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Position_Bind, "KinematicCollision3D", "get_position", 1914908202,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Position;

   Get_Normal_Bind : Runtime.Method_Cache;

   function Get_Normal
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Vector3 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Normal_Bind, "KinematicCollision3D", "get_normal", 1914908202,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Normal;

   Get_Angle_Bind : Runtime.Method_Cache;

   function Get_Angle
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0;
      Up_Direction    : Godot.Vector3 := Godot.Vector3'(0.0, 1.0, 0.0)) return Float is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Up_Direction_Argument : aliased constant Godot.Vector3 := Up_Direction;
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Angle_Bind, "KinematicCollision3D", "get_angle", 1242741860,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address, Up_Direction_Argument'Address],
         Result'Address);
      return Float (Result);
   end Get_Angle;

   Get_Local_Shape_Bind : Runtime.Method_Cache;

   function Get_Local_Shape
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Object.Object'Class is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Local_Shape_Bind, "KinematicCollision3D", "get_local_shape", 2639523548,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Local_Shape;

   Get_Collider_Bind : Runtime.Method_Cache;

   function Get_Collider
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Object.Object'Class is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Collider_Bind, "KinematicCollision3D", "get_collider", 2639523548,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Collider;

   Get_Collider_Id_Bind : Runtime.Method_Cache;

   function Get_Collider_Id
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Interfaces.Unsigned_64 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Id_Bind, "KinematicCollision3D", "get_collider_id", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Runtime.To_Unsigned_64 (Result);
   end Get_Collider_Id;

   Get_Collider_Rid_Bind : Runtime.Method_Cache;

   function Get_Collider_Rid
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.RID is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.RID;
   begin
      Runtime.Call (Get_Collider_Rid_Bind, "KinematicCollision3D", "get_collider_rid", 1231817359,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Result;
   end Get_Collider_Rid;

   Get_Collider_Shape_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Object.Object'Class is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Collider_Shape_Bind, "KinematicCollision3D", "get_collider_shape", 2639523548,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Godot.Object.Object'Class (Runtime.Wrap (Result, Godot.Object.Object'Tag, Owned => False));
   end Get_Collider_Shape;

   Get_Collider_Shape_Index_Bind : Runtime.Method_Cache;

   function Get_Collider_Shape_Index
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Integer is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Collider_Shape_Index_Bind, "KinematicCollision3D", "get_collider_shape_index", 1591665591,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Collider_Shape_Index;

   Get_Collider_Velocity_Bind : Runtime.Method_Cache;

   function Get_Collider_Velocity
     (Self            : Godot.KinematicCollision3D.KinematicCollision3D;
      Collision_Index : Integer := 0) return Godot.Vector3 is
      Collision_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Collision_Index);
      Result : aliased Godot.Vector3;
   begin
      Runtime.Call (Get_Collider_Velocity_Bind, "KinematicCollision3D", "get_collider_velocity", 1914908202,
         Runtime.Not_Null (Godot.Handle (Self)), [Collision_Index_Argument'Address], Result'Address);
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
      Runtime.Register_Class ("KinematicCollision3D", Godot.KinematicCollision3D.KinematicCollision3D'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.KinematicCollision3D;
