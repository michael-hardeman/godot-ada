--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint2D;
limited with Godot.InputEvent;

package Godot.PinJoint2D is

   type PinJoint2D is new Godot.Joint2D.Joint2D with null record;

   --  A new PinJoint2D, like PinJoint2D.new () in GDScript.
   function Create return PinJoint2D'Class;

   procedure Set_Softness (Self : Godot.PinJoint2D.PinJoint2D; Softness : Float);

   function Get_Softness (Self : Godot.PinJoint2D.PinJoint2D) return Float;

   procedure Set_Angular_Limit_Lower (Self : Godot.PinJoint2D.PinJoint2D; Angular_Limit_Lower : Float);

   function Get_Angular_Limit_Lower (Self : Godot.PinJoint2D.PinJoint2D) return Float;

   procedure Set_Angular_Limit_Upper (Self : Godot.PinJoint2D.PinJoint2D; Angular_Limit_Upper : Float);

   function Get_Angular_Limit_Upper (Self : Godot.PinJoint2D.PinJoint2D) return Float;

   procedure Set_Motor_Target_Velocity (Self : Godot.PinJoint2D.PinJoint2D; Motor_Target_Velocity : Float);

   function Get_Motor_Target_Velocity (Self : Godot.PinJoint2D.PinJoint2D) return Float;

   procedure Set_Motor_Enabled (Self : Godot.PinJoint2D.PinJoint2D; Enabled : Boolean);

   function Is_Motor_Enabled (Self : Godot.PinJoint2D.PinJoint2D) return Boolean;

   procedure Set_Angular_Limit_Enabled (Self : Godot.PinJoint2D.PinJoint2D; Enabled : Boolean);

   function Is_Angular_Limit_Enabled (Self : Godot.PinJoint2D.PinJoint2D) return Boolean;

   --  Make Extended, an Ada type derived from PinJoint2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PinJoint2D.PinJoint2D with private;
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

end Godot.PinJoint2D;
