--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState2D;
with Interfaces;
with System;

package Godot.PhysicsDirectSpaceState2DExtension is

   type PhysicsDirectSpaceState2DExtension is new Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D
     with null record;

   --  A new PhysicsDirectSpaceState2DExtension, like PhysicsDirectSpaceState2DExtension.new () in GDScript.
   function Create return PhysicsDirectSpaceState2DExtension'Class;

   function Is_Body_Excluded_From_Query
     (Self       : Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension;
      Body_Value : Godot.RID) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState2DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState2DExtension.PhysicsDirectSpaceState2DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Intersect_Ray :
        access function
          (Self                : in out Extended;
           From                : Godot.Vector2;
           To                  : Godot.Vector2;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           Hit_From_Inside     : Boolean;
           R_Result            : System.Address)
          return Boolean := null;
      Intersect_Point :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector2;
           Canvas_Instance_Id  : Interfaces.Unsigned_64;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Results           : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Intersect_Shape :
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
          return Integer := null;
      Cast_Motion :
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
          return Boolean := null;
      Collide_Shape :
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
          return Boolean := null;
      Rest_Info :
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
          return Boolean := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectSpaceState2DExtension;
