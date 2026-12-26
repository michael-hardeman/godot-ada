--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsGetRestInfoResult2D is

   type PhysicsGetRestInfoResult2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsGetRestInfoResult2D, like PhysicsGetRestInfoResult2D.new () in GDScript.
   function Create return PhysicsGetRestInfoResult2D'Class;

   function Get_Point (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2;

   function Get_Normal (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2;

   function Get_Collider_Rid (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.RID;

   function Get_Collider_Id
     (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Interfaces.Unsigned_64;

   function Get_Collider_Shape (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Integer;

   function Get_Collider_Velocity
     (Self : Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D) return Godot.Vector2;

   --  Make Extended, an Ada type derived from PhysicsGetRestInfoResult2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsGetRestInfoResult2D.PhysicsGetRestInfoResult2D with private;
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

end Godot.PhysicsGetRestInfoResult2D;
