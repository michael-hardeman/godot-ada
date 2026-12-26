--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsRayQueryParameters2D is

   type PhysicsRayQueryParameters2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsRayQueryParameters2D, like PhysicsRayQueryParameters2D.new () in GDScript.
   function Create return PhysicsRayQueryParameters2D'Class;

   function Create
     (From           : Godot.Vector2;
      To             : Godot.Vector2;
      Collision_Mask : Interfaces.Unsigned_32 := 4294967295;
      Exclude        : Godot.GArray) return Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D'Class;

   procedure Set_From (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D; From : Godot.Vector2);

   function Get_From (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Godot.Vector2;

   procedure Set_To (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D; To : Godot.Vector2);

   function Get_To (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Godot.Vector2;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D;
      Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Interfaces.Unsigned_32;

   procedure Set_Exclude
     (Self    : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D;
      Exclude : Godot.GArray);

   function Get_Exclude (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Godot.GArray;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D;
      Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Boolean;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D;
      Enable : Boolean);

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Boolean;

   procedure Set_Hit_From_Inside
     (Self   : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D;
      Enable : Boolean);

   function Is_Hit_From_Inside_Enabled
     (Self : Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsRayQueryParameters2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsRayQueryParameters2D.PhysicsRayQueryParameters2D with private;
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

end Godot.PhysicsRayQueryParameters2D;
