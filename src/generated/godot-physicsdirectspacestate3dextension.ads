--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsDirectSpaceState3D;
with Interfaces;
with System;

package Godot.PhysicsDirectSpaceState3DExtension is

   type PhysicsDirectSpaceState3DExtension is new Godot.PhysicsDirectSpaceState3D.PhysicsDirectSpaceState3D
     with null record;

   --  A new PhysicsDirectSpaceState3DExtension, like PhysicsDirectSpaceState3DExtension.new () in GDScript.
   function Create return PhysicsDirectSpaceState3DExtension'Class;

   function Is_Body_Excluded_From_Query
     (Self       : Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension;
      Body_Value : Godot.RID) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState3DExtension, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState3DExtension.PhysicsDirectSpaceState3DExtension with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Intersect_Ray :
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
          return Boolean := null;
      Intersect_Point :
        access function
          (Self                : in out Extended;
           Position            : Godot.Vector3;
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
           Transform           : Godot.Transform3D;
           Motion              : Godot.Vector3;
           Margin              : Float;
           Collision_Mask      : Interfaces.Unsigned_32;
           Collide_With_Bodies : Boolean;
           Collide_With_Areas  : Boolean;
           R_Result_Count      : System.Address;
           Max_Results         : Integer)
          return Integer := null;
      Cast_Motion :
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
          return Boolean := null;
      Collide_Shape :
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
          return Boolean := null;
      Rest_Info :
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
          return Boolean := null;
      Get_Closest_Point_To_Object_Volume :
        access function
          (Self   : in out Extended;
           Object : Godot.RID;
           Point  : Godot.Vector3)
          return Godot.Vector3 := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectSpaceState3DExtension;
