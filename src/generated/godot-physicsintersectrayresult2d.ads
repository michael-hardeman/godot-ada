--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsIntersectRayResult2D is

   type PhysicsIntersectRayResult2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsIntersectRayResult2D, like PhysicsIntersectRayResult2D.new () in GDScript.
   function Create return PhysicsIntersectRayResult2D'Class;

   function Get_Position (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Godot.Vector2;

   function Get_Normal (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Godot.Vector2;

   function Get_Collider_Rid (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Godot.RID;

   function Get_Collider_Id
     (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Interfaces.Unsigned_64;

   function Get_Collider
     (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Godot.Object.Object'Class;

   function Get_Collider_Shape (Self : Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D) return Integer;

   --  Make Extended, an Ada type derived from PhysicsIntersectRayResult2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsIntersectRayResult2D.PhysicsIntersectRayResult2D with private;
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

end Godot.PhysicsIntersectRayResult2D;
