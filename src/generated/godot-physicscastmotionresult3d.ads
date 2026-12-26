--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.PhysicsCastMotionResult3D is

   type PhysicsCastMotionResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsCastMotionResult3D, like PhysicsCastMotionResult3D.new () in GDScript.
   function Create return PhysicsCastMotionResult3D'Class;

   function Get_Safe_Fraction (Self : Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D) return Float;

   function Get_Unsafe_Fraction (Self : Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D) return Float;

   --  Make Extended, an Ada type derived from PhysicsCastMotionResult3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsCastMotionResult3D.PhysicsCastMotionResult3D with private;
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

end Godot.PhysicsCastMotionResult3D;
