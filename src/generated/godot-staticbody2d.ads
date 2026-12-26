--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.PhysicsBody2D;
limited with Godot.InputEvent;
limited with Godot.PhysicsMaterial;
limited with Godot.Viewport;

package Godot.StaticBody2D is

   type StaticBody2D is new Godot.PhysicsBody2D.PhysicsBody2D with null record;

   --  A new StaticBody2D, like StaticBody2D.new () in GDScript.
   function Create return StaticBody2D'Class;

   procedure Set_Constant_Linear_Velocity (Self : Godot.StaticBody2D.StaticBody2D; Vel : Godot.Vector2);

   procedure Set_Constant_Angular_Velocity (Self : Godot.StaticBody2D.StaticBody2D; Vel : Float);

   function Get_Constant_Linear_Velocity (Self : Godot.StaticBody2D.StaticBody2D) return Godot.Vector2;

   function Get_Constant_Angular_Velocity (Self : Godot.StaticBody2D.StaticBody2D) return Float;

   procedure Set_Physics_Material_Override
     (Self                      : Godot.StaticBody2D.StaticBody2D;
      Physics_Material_Override : Godot.PhysicsMaterial.PhysicsMaterial'Class);

   function Get_Physics_Material_Override
     (Self : Godot.StaticBody2D.StaticBody2D) return Godot.PhysicsMaterial.PhysicsMaterial'Class;

   --  Make Extended, an Ada type derived from StaticBody2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.StaticBody2D.StaticBody2D with private;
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

end Godot.StaticBody2D;
