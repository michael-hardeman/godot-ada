--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;
limited with Godot.Shape2D;

package Godot.CollisionShape2D is

   type CollisionShape2D is new Godot.Node2D.Node2D with null record;

   --  A new CollisionShape2D, like CollisionShape2D.new () in GDScript.
   function Create return CollisionShape2D'Class;

   procedure Set_Shape (Self : Godot.CollisionShape2D.CollisionShape2D; Shape : Godot.Shape2D.Shape2D'Class);

   function Get_Shape (Self : Godot.CollisionShape2D.CollisionShape2D) return Godot.Shape2D.Shape2D'Class;

   procedure Set_Disabled (Self : Godot.CollisionShape2D.CollisionShape2D; Disabled : Boolean);

   function Is_Disabled (Self : Godot.CollisionShape2D.CollisionShape2D) return Boolean;

   procedure Set_One_Way_Collision (Self : Godot.CollisionShape2D.CollisionShape2D; Enabled : Boolean);

   function Is_One_Way_Collision_Enabled (Self : Godot.CollisionShape2D.CollisionShape2D) return Boolean;

   procedure Set_One_Way_Collision_Margin (Self : Godot.CollisionShape2D.CollisionShape2D; Margin : Float);

   function Get_One_Way_Collision_Margin (Self : Godot.CollisionShape2D.CollisionShape2D) return Float;

   procedure Set_One_Way_Collision_Direction
     (Self      : Godot.CollisionShape2D.CollisionShape2D;
      Direction : Godot.Vector2);

   function Get_One_Way_Collision_Direction (Self : Godot.CollisionShape2D.CollisionShape2D) return Godot.Vector2;

   procedure Set_Debug_Color (Self : Godot.CollisionShape2D.CollisionShape2D; Color_Value : Godot.Color);

   function Get_Debug_Color (Self : Godot.CollisionShape2D.CollisionShape2D) return Godot.Color;

   --  Make Extended, an Ada type derived from CollisionShape2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionShape2D.CollisionShape2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.CollisionShape2D;
