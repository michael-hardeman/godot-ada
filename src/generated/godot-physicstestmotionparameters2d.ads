--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RefCounted;

package Godot.PhysicsTestMotionParameters2D is

   type PhysicsTestMotionParameters2D is new Godot.RefCounted.RefCounted with null record;

   --  A new PhysicsTestMotionParameters2D, like PhysicsTestMotionParameters2D.new () in GDScript.
   function Create return PhysicsTestMotionParameters2D'Class;

   function Get_From
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.Transform2D;

   procedure Set_From
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      From : Godot.Transform2D);

   function Get_Motion
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.Vector2;

   procedure Set_Motion
     (Self   : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Motion : Godot.Vector2);

   function Get_Margin (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Float;

   procedure Set_Margin (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D; Margin : Float);

   function Is_Collide_Separation_Ray_Enabled
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Boolean;

   procedure Set_Collide_Separation_Ray_Enabled
     (Self    : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Enabled : Boolean);

   function Get_Exclude_Bodies
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.GArray;

   procedure Set_Exclude_Bodies
     (Self         : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Exclude_List : Godot.GArray);

   function Get_Exclude_Objects
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Godot.GArray;

   procedure Set_Exclude_Objects
     (Self         : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Exclude_List : Godot.GArray);

   function Is_Recovery_As_Collision_Enabled
     (Self : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D) return Boolean;

   procedure Set_Recovery_As_Collision_Enabled
     (Self    : Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D;
      Enabled : Boolean);

   --  Make Extended, an Ada type derived from PhysicsTestMotionParameters2D, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsTestMotionParameters2D.PhysicsTestMotionParameters2D with private;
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

end Godot.PhysicsTestMotionParameters2D;
