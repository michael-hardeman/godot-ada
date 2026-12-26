--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Joint3D;
limited with Godot.InputEvent;

package Godot.PinJoint3D is

   type PinJoint3D is new Godot.Joint3D.Joint3D with null record;

   type Param is
     (PARAM_BIAS,
      PARAM_DAMPING,
      PARAM_IMPULSE_CLAMP);
   for Param use
     (PARAM_BIAS => 0,
      PARAM_DAMPING => 1,
      PARAM_IMPULSE_CLAMP => 2);
   for Param'Size use 64;

   --  A new PinJoint3D, like PinJoint3D.new () in GDScript.
   function Create return PinJoint3D'Class;

   procedure Set_Param
     (Self        : Godot.PinJoint3D.PinJoint3D;
      Param_Value : Godot.PinJoint3D.Param;
      Value       : Float);

   function Get_Param (Self : Godot.PinJoint3D.PinJoint3D; Param_Value : Godot.PinJoint3D.Param) return Float;

   --  Make Extended, an Ada type derived from PinJoint3D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PinJoint3D.PinJoint3D with private;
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

end Godot.PinJoint3D;
