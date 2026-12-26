--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.StaticBody2D;
limited with Godot.InputEvent;
limited with Godot.Viewport;

package Godot.AnimatableBody2D is

   type AnimatableBody2D is new Godot.StaticBody2D.StaticBody2D with null record;

   --  A new AnimatableBody2D, like AnimatableBody2D.new () in GDScript.
   function Create return AnimatableBody2D'Class;

   procedure Set_Sync_To_Physics (Self : Godot.AnimatableBody2D.AnimatableBody2D; Enable : Boolean);

   function Is_Sync_To_Physics_Enabled (Self : Godot.AnimatableBody2D.AnimatableBody2D) return Boolean;

   --  Make Extended, an Ada type derived from AnimatableBody2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AnimatableBody2D.AnimatableBody2D with private;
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

end Godot.AnimatableBody2D;
