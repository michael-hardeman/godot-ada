--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.CollisionPolygon2D is

   type CollisionPolygon2D is new Godot.Node2D.Node2D with null record;

   type BuildMode is
     (BUILD_SOLIDS,
      BUILD_SEGMENTS);
   for BuildMode use
     (BUILD_SOLIDS => 0,
      BUILD_SEGMENTS => 1);
   for BuildMode'Size use 64;

   --  A new CollisionPolygon2D, like CollisionPolygon2D.new () in GDScript.
   function Create return CollisionPolygon2D'Class;

   procedure Set_Polygon (Self : Godot.CollisionPolygon2D.CollisionPolygon2D; Polygon : Godot.PackedVector2Array);

   function Get_Polygon (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Godot.PackedVector2Array;

   procedure Set_Build_Mode
     (Self       : Godot.CollisionPolygon2D.CollisionPolygon2D;
      Build_Mode : Godot.CollisionPolygon2D.BuildMode);

   function Get_Build_Mode
     (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Godot.CollisionPolygon2D.BuildMode;

   procedure Set_Disabled (Self : Godot.CollisionPolygon2D.CollisionPolygon2D; Disabled : Boolean);

   function Is_Disabled (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Boolean;

   procedure Set_One_Way_Collision (Self : Godot.CollisionPolygon2D.CollisionPolygon2D; Enabled : Boolean);

   function Is_One_Way_Collision_Enabled (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Boolean;

   procedure Set_One_Way_Collision_Margin (Self : Godot.CollisionPolygon2D.CollisionPolygon2D; Margin : Float);

   function Get_One_Way_Collision_Margin (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Float;

   procedure Set_One_Way_Collision_Direction
     (Self      : Godot.CollisionPolygon2D.CollisionPolygon2D;
      Direction : Godot.Vector2);

   function Get_One_Way_Collision_Direction (Self : Godot.CollisionPolygon2D.CollisionPolygon2D) return Godot.Vector2;

   --  Make Extended, an Ada type derived from CollisionPolygon2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CollisionPolygon2D.CollisionPolygon2D with private;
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

end Godot.CollisionPolygon2D;
