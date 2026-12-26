--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.PhysicsCastMotionResult2D is

   type PhysicsCastMotionResult2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsCastMotionResult2D, like PhysicsCastMotionResult2D.new () in GDScript.
   function Create return PhysicsCastMotionResult2D'Class;

   function Get_Safe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float;

   function Get_Unsafe_Fraction (Self : Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D) return Float;

   --  Make Extended, an Ada type derived from PhysicsCastMotionResult2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsCastMotionResult2D.PhysicsCastMotionResult2D with private;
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

end Godot.PhysicsCastMotionResult2D;
