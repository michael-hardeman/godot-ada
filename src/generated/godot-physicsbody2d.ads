--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.CollisionObject2D;
with Godot.Node;
limited with Godot.InputEvent;
limited with Godot.KinematicCollision2D;
limited with Godot.Viewport;

package Godot.PhysicsBody2D is

   type PhysicsBody2D is new Godot.CollisionObject2D.CollisionObject2D with null record;

   function Move_And_Collide
     (Self                  : Godot.PhysicsBody2D.PhysicsBody2D;
      Motion                : Godot.Vector2;
      Test_Only             : Boolean := False;
      Safe_Margin           : Float := 0.08;
      Recovery_As_Collision : Boolean := False) return Godot.KinematicCollision2D.KinematicCollision2D'Class;

   function Test_Move
     (Self                  : Godot.PhysicsBody2D.PhysicsBody2D;
      From                  : Godot.Transform2D;
      Motion                : Godot.Vector2;
      Collision             : Godot.KinematicCollision2D.KinematicCollision2D'Class;
      Safe_Margin           : Float := 0.08;
      Recovery_As_Collision : Boolean := False) return Boolean;

   function Get_Gravity (Self : Godot.PhysicsBody2D.PhysicsBody2D) return Godot.Vector2;

   function Get_Collision_Exceptions (Self : Godot.PhysicsBody2D.PhysicsBody2D) return Godot.GArray;

   procedure Add_Collision_Exception_With
     (Self       : Godot.PhysicsBody2D.PhysicsBody2D;
      Body_Value : Godot.Node.Node'Class);

   procedure Remove_Collision_Exception_With
     (Self       : Godot.PhysicsBody2D.PhysicsBody2D;
      Body_Value : Godot.Node.Node'Class);

   --  Make Extended, an Ada type derived from PhysicsBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicsBody2D.PhysicsBody2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Viewport_Value : Godot.Viewport.Viewport'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Shape_Enter :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Mouse_Shape_Exit :
        access procedure
          (Self      : in out Extended;
           Shape_Idx : Integer) := null;
      Draw :
        access procedure
          (Self : in out Extended) := null;
      Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Physics_Process :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Enter_Tree :
        access procedure
          (Self : in out Extended) := null;
      Exit_Tree :
        access procedure
          (Self : in out Extended) := null;
      Ready :
        access procedure
          (Self : in out Extended) := null;
      Get_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Get_Accessibility_Configuration_Warnings :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Shortcut_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Unhandled_Key_Input :
        access procedure
          (Self  : in out Extended;
           Event : Godot.InputEvent.InputEvent'Class) := null;
      Get_Focused_Accessibility_Element :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PhysicsBody2D;
