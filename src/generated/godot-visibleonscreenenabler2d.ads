--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.VisibleOnScreenNotifier2D;
limited with Godot.InputEvent;

package Godot.VisibleOnScreenEnabler2D is

   type VisibleOnScreenEnabler2D is new Godot.VisibleOnScreenNotifier2D.VisibleOnScreenNotifier2D with null record;

   type EnableMode is
     (ENABLE_MODE_INHERIT,
      ENABLE_MODE_ALWAYS,
      ENABLE_MODE_WHEN_PAUSED);
   for EnableMode use
     (ENABLE_MODE_INHERIT => 0,
      ENABLE_MODE_ALWAYS => 1,
      ENABLE_MODE_WHEN_PAUSED => 2);
   for EnableMode'Size use 64;

   --  A new VisibleOnScreenEnabler2D, like VisibleOnScreenEnabler2D.new () in GDScript.
   function Create return VisibleOnScreenEnabler2D'Class;

   procedure Set_Enable_Mode
     (Self : Godot.VisibleOnScreenEnabler2D.VisibleOnScreenEnabler2D;
      Mode : Godot.VisibleOnScreenEnabler2D.EnableMode);

   function Get_Enable_Mode
     (Self : Godot.VisibleOnScreenEnabler2D.VisibleOnScreenEnabler2D)
     return Godot.VisibleOnScreenEnabler2D.EnableMode;

   procedure Set_Enable_Node_Path
     (Self : Godot.VisibleOnScreenEnabler2D.VisibleOnScreenEnabler2D;
      Path : Godot.NodePath);

   function Get_Enable_Node_Path
     (Self : Godot.VisibleOnScreenEnabler2D.VisibleOnScreenEnabler2D) return Godot.NodePath;

   --  Make Extended, an Ada type derived from VisibleOnScreenEnabler2D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VisibleOnScreenEnabler2D.VisibleOnScreenEnabler2D with private;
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

end Godot.VisibleOnScreenEnabler2D;
