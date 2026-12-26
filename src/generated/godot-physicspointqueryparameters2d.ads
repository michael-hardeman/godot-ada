--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;
with Interfaces;

package Godot.PhysicsPointQueryParameters2D is

   type PhysicsPointQueryParameters2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsPointQueryParameters2D, like PhysicsPointQueryParameters2D.new () in GDScript.
   function Create return PhysicsPointQueryParameters2D'Class;

   procedure Set_Position
     (Self     : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Position : Godot.Vector2);

   function Get_Position
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Godot.Vector2;

   procedure Set_Canvas_Instance_Id
     (Self               : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Canvas_Instance_Id : Interfaces.Unsigned_64);

   function Get_Canvas_Instance_Id
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Interfaces.Unsigned_64;

   procedure Set_Collision_Mask
     (Self           : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Collision_Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Interfaces.Unsigned_32;

   procedure Set_Exclude
     (Self    : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Exclude : Godot.GArray);

   function Get_Exclude
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Godot.GArray;

   procedure Set_Collide_With_Bodies
     (Self   : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Enable : Boolean);

   function Is_Collide_With_Bodies_Enabled
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Boolean;

   procedure Set_Collide_With_Areas
     (Self   : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D;
      Enable : Boolean);

   function Is_Collide_With_Areas_Enabled
     (Self : Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicsPointQueryParameters2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsPointQueryParameters2D.PhysicsPointQueryParameters2D with private;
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

end Godot.PhysicsPointQueryParameters2D;
