--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.InputEvent;

package Godot.PathFollow2D is

   type PathFollow2D is new Godot.Node2D.Node2D with null record;

   --  A new PathFollow2D, like PathFollow2D.new () in GDScript.
   function Create return PathFollow2D'Class;

   procedure Set_Progress (Self : Godot.PathFollow2D.PathFollow2D; Progress : Float);

   function Get_Progress (Self : Godot.PathFollow2D.PathFollow2D) return Float;

   procedure Set_H_Offset (Self : Godot.PathFollow2D.PathFollow2D; H_Offset : Float);

   function Get_H_Offset (Self : Godot.PathFollow2D.PathFollow2D) return Float;

   procedure Set_V_Offset (Self : Godot.PathFollow2D.PathFollow2D; V_Offset : Float);

   function Get_V_Offset (Self : Godot.PathFollow2D.PathFollow2D) return Float;

   procedure Set_Progress_Ratio (Self : Godot.PathFollow2D.PathFollow2D; Ratio : Float);

   function Get_Progress_Ratio (Self : Godot.PathFollow2D.PathFollow2D) return Float;

   procedure Set_Rotates (Self : Godot.PathFollow2D.PathFollow2D; Enabled : Boolean);

   function Is_Rotating (Self : Godot.PathFollow2D.PathFollow2D) return Boolean;

   procedure Set_Cubic_Interpolation (Self : Godot.PathFollow2D.PathFollow2D; Enabled : Boolean);

   function Get_Cubic_Interpolation (Self : Godot.PathFollow2D.PathFollow2D) return Boolean;

   procedure Set_Loop (Self : Godot.PathFollow2D.PathFollow2D; Loop_Value : Boolean);

   function Has_Loop (Self : Godot.PathFollow2D.PathFollow2D) return Boolean;

   --  Make Extended, an Ada type derived from PathFollow2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PathFollow2D.PathFollow2D with private;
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

end Godot.PathFollow2D;
