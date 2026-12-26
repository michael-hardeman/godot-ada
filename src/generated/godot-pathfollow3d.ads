--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.PathFollow3D is

   type PathFollow3D is new Godot.Node3D.Node3D with null record;

   type RotationMode is
     (ROTATION_NONE,
      ROTATION_Y,
      ROTATION_XY,
      ROTATION_XYZ,
      ROTATION_ORIENTED);
   for RotationMode use
     (ROTATION_NONE => 0,
      ROTATION_Y => 1,
      ROTATION_XY => 2,
      ROTATION_XYZ => 3,
      ROTATION_ORIENTED => 4);
   for RotationMode'Size use 64;

   --  A new PathFollow3D, like PathFollow3D.new () in GDScript.
   function Create return PathFollow3D'Class;

   procedure Set_Progress (Self : Godot.PathFollow3D.PathFollow3D; Progress : Float);

   function Get_Progress (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   procedure Set_H_Offset (Self : Godot.PathFollow3D.PathFollow3D; H_Offset : Float);

   function Get_H_Offset (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   procedure Set_V_Offset (Self : Godot.PathFollow3D.PathFollow3D; V_Offset : Float);

   function Get_V_Offset (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   procedure Set_Progress_Ratio (Self : Godot.PathFollow3D.PathFollow3D; Ratio : Float);

   function Get_Progress_Ratio (Self : Godot.PathFollow3D.PathFollow3D) return Float;

   procedure Set_Rotation_Mode
     (Self          : Godot.PathFollow3D.PathFollow3D;
      Rotation_Mode : Godot.PathFollow3D.RotationMode);

   function Get_Rotation_Mode (Self : Godot.PathFollow3D.PathFollow3D) return Godot.PathFollow3D.RotationMode;

   procedure Set_Cubic_Interpolation (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   function Get_Cubic_Interpolation (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   procedure Set_Use_Model_Front (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   function Is_Using_Model_Front (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   procedure Set_Loop (Self : Godot.PathFollow3D.PathFollow3D; Loop_Value : Boolean);

   function Has_Loop (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   procedure Set_Tilt_Enabled (Self : Godot.PathFollow3D.PathFollow3D; Enabled : Boolean);

   function Is_Tilt_Enabled (Self : Godot.PathFollow3D.PathFollow3D) return Boolean;

   function Correct_Posture
     (Transform     : Godot.Transform3D;
      Rotation_Mode : Godot.PathFollow3D.RotationMode) return Godot.Transform3D;

   --  Make Extended, an Ada type derived from PathFollow3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PathFollow3D.PathFollow3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.PathFollow3D;
