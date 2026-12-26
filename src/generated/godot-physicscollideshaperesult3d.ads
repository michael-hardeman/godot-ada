--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.PhysicsCollideShapeResult3D is

   type PhysicsCollideShapeResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsCollideShapeResult3D, like PhysicsCollideShapeResult3D.new () in GDScript.
   function Create return PhysicsCollideShapeResult3D'Class;

   function Get_Max_Collisions (Self : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D) return Integer;

   procedure Set_Max_Collisions
     (Self           : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D;
      Max_Collisions : Integer);

   function Get_Collision_Count (Self : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D) return Integer;

   function Get_Point_On_Queried_Shape
     (Self            : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D;
      Collision_Index : Integer) return Godot.Vector3;

   function Get_Point_On_Colliding_Shape
     (Self            : Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D;
      Collision_Index : Integer) return Godot.Vector3;

   --  Make Extended, an Ada type derived from PhysicsCollideShapeResult3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsCollideShapeResult3D.PhysicsCollideShapeResult3D with private;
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

end Godot.PhysicsCollideShapeResult3D;
