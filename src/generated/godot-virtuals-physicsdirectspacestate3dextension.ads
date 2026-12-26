--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState3DExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsDirectSpaceState3DExtension.
package Godot.Virtuals.PhysicsDirectSpaceState3DExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           From                : Godot.Vector3;
           To                  : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           Hit_From_Inside     : Boolean;
           Hit_Back_Faces      : Boolean;
           Pick_Ray            : Boolean;
           R_Result            : System.Address)
          return Boolean;
   procedure Intersect_Ray (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector3;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer)
          return Integer;
   procedure Intersect_Point (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Result_Count      : System.Address;
           Max_Results         : Integer)
          return Integer;
   procedure Intersect_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Closest_Safe      : System.Address;
           R_Closest_Unsafe    : System.Address;
           R_Info              : System.Address)
          return Boolean;
   procedure Cast_Motion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer;
           R_Result_Count      : System.Address)
          return Boolean;
   procedure Collide_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Rest_Info         : System.Address)
          return Boolean;
   procedure Rest_Info (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Callback :
        access function
          (Self   : in out Extended;
           Object : Godot.RID;
           Point  : Godot.Vector3)
          return Godot.Vector3;
   procedure Get_Closest_Point_To_Object_Volume (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsDirectSpaceState3DExtension;
