--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsIntersectPointResult3D is

   type PhysicsIntersectPointResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsIntersectPointResult3D, like PhysicsIntersectPointResult3D.new () in GDScript.
   function Create return PhysicsIntersectPointResult3D'Class;

   function Get_Max_Intersections
     (Self : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D) return Integer;

   procedure Set_Max_Intersections
     (Self              : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Max_Intersections : Integer);

   function Get_Intersection_Count
     (Self : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D) return Integer;

   function Get_Collider_Id
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Interfaces.Unsigned_64;

   function Get_Collider_Rid
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Godot.RID;

   function Get_Collider
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Godot.Object.Object'Class;

   function Get_Collider_Shape
     (Self               : Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D;
      Intersection_Index : Integer) return Integer;

   --  Make Extended, an Ada type derived from PhysicsIntersectPointResult3D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsIntersectPointResult3D.PhysicsIntersectPointResult3D with private;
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

end Godot.PhysicsIntersectPointResult3D;
