--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Object;
with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsTestMotionResult3D is

   type PhysicsTestMotionResult3D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsTestMotionResult3D, like PhysicsTestMotionResult3D.new () in GDScript.
   function Create return PhysicsTestMotionResult3D'Class;

   function Get_Travel (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Godot.Vector3;

   function Get_Remainder (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Godot.Vector3;

   function Get_Collision_Safe_Fraction
     (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Float;

   function Get_Collision_Unsafe_Fraction
     (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Float;

   function Get_Collision_Count (Self : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D) return Integer;

   function Get_Collision_Point
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   function Get_Collision_Normal
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   function Get_Collider_Velocity
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Vector3;

   function Get_Collider_Id
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Interfaces.Unsigned_64;

   function Get_Collider_Rid
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.RID;

   function Get_Collider
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Godot.Object.Object'Class;

   function Get_Collider_Shape
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Integer;

   function Get_Collision_Local_Shape
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Integer;

   function Get_Collision_Depth
     (Self            : Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D;
      Collision_Index : Integer := 0) return Float;

   --  Make Extended, an Ada type derived from PhysicsTestMotionResult3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsTestMotionResult3D.PhysicsTestMotionResult3D with private;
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

end Godot.PhysicsTestMotionResult3D;
