--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState2DExtension;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of PhysicsDirectSpaceState2DExtension.
package Godot.Virtuals.PhysicsDirectSpaceState2DExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           From                : Godot.Vector2;
           To                  : Godot.Vector2;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           Hit_From_Inside     : Boolean;
           R_Result            : System.Address)
          return Boolean;
   procedure Intersect_Ray (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector2;
           Canvas_Instance_Id  : Interfaces.Unsigned_64;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer)
          return Integer;
   procedure Intersect_Point (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform2D;
           Motion              : Godot.Vector2;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Result            : System.Address;
           Max_Results         : Integer)
          return Integer;
   procedure Intersect_Shape (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform2D;
           Motion              : Godot.Vector2;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Closest_Safe      : System.Address;
           R_Closest_Unsafe    : System.Address)
          return Boolean;
   procedure Cast_Motion (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform2D;
           Motion              : Godot.Vector2;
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
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Callback :
        access function
          (Self                : in out Extended;
           Shape_Rid           : Godot.RID;
           Transform           : Godot.Transform2D;
           Motion              : Godot.Vector2;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Rest_Info         : System.Address)
          return Boolean;
   procedure Rest_Info (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.PhysicsDirectSpaceState2DExtension;
