--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Node3D;
with Godot.Signals;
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
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PathFollow3D.PathFollow3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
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

      package Shared is new Godot.Classes (Extended, Name, "PathFollow3D", Runs_In_Editor, Notification);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.PathFollow3D;
