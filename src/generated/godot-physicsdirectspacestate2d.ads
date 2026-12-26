--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
limited with Godot.PhysicsCastMotionResult2D;
limited with Godot.PhysicsCollideShapeResult2D;
limited with Godot.PhysicsGetRestInfoResult2D;
limited with Godot.PhysicsIntersectPointResult2D;
limited with Godot.PhysicsIntersectRayResult2D;
limited with Godot.PhysicsIntersectShapeResult2D;
limited with Godot.PhysicsPointQueryParameters2D;
limited with Godot.PhysicsRayQueryParameters2D;
limited with Godot.PhysicsShapeQueryParameters2D;

package Godot.PhysicsDirectSpaceState2D is

   type PhysicsDirectSpaceState2D is new Godot.Object.Object with null record;

   function Intersect_Ray
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class) return Godot.Dictionary;

   function Intersect_Point
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   function Intersect_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   function Cast_Motion
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class)
     return Godot.PackedFloat32Array;

   function Collide_Shape
     (Self        : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters  : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Max_Results : Integer := 32) return Godot.GArray;

   function Get_Rest_Info
     (Self       : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class) return Godot.Dictionary;

   function Intersect_Ray_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D'Class) return Boolean;

   function Intersect_Point_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectPointResult2D.PhysicsIntersectPointResult2D'Class) return Boolean;

   function Intersect_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsIntersectShapeResult2D.PhysicsIntersectShapeResult2D'Class) return Boolean;

   function Cast_Motion_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D'Class) return Boolean;

   function Collide_Shape_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsCollideShapeResult2D.PhysicsCollideShapeResult2D'Class) return Boolean;

   function Get_Rest_Info_Into
     (Self         : Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D;
      Parameters   : Godot.PhysicsShapeQueryParameters2D.PhysicsShapeQueryParameters2D'Class;
      Result_Value : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D'Class) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsDirectSpaceState2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsDirectSpaceState2D.PhysicsDirectSpaceState2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsDirectSpaceState2D;
