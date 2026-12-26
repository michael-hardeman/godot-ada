--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsGetRestInfoResult3D is

   type PhysicsGetRestInfoResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsGetRestInfoResult3D, like PhysicsGetRestInfoResult3D.new () in GDScript.
   function Create return PhysicsGetRestInfoResult3D'Class;

   function Get_Point (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3;

   function Get_Normal (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3;

   function Get_Collider_Rid (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.RID;

   function Get_Collider_Id
     (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Interfaces.Unsigned_64;

   function Get_Collider_Shape (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Integer;

   function Get_Collider_Velocity
     (Self : Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D) return Godot.Vector3;

   --  Make Extended, an Ada type derived from PhysicsGetRestInfoResult3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsGetRestInfoResult3D.PhysicsGetRestInfoResult3D with private;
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

end Godot.PhysicsGetRestInfoResult3D;
