--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Shape3D;

package Godot.SpringArm3D is

   type SpringArm3D is new Godot.Node3D.Node3D with null record;

   --  A new SpringArm3D, like SpringArm3D.new () in GDScript.
   function Create return SpringArm3D'Class;

   function Get_Hit_Length (Self : Godot.SpringArm3D.SpringArm3D) return Float;

   procedure Set_Length (Self : Godot.SpringArm3D.SpringArm3D; Length : Float);

   function Get_Length (Self : Godot.SpringArm3D.SpringArm3D) return Float;

   procedure Set_Shape (Self : Godot.SpringArm3D.SpringArm3D; Shape : Godot.Shape3D.Shape3D'Class);

   function Get_Shape (Self : Godot.SpringArm3D.SpringArm3D) return Godot.Shape3D.Shape3D'Class;

   procedure Add_Excluded_Object (Self : Godot.SpringArm3D.SpringArm3D; RID_Value : Godot.RID);

   function Remove_Excluded_Object (Self : Godot.SpringArm3D.SpringArm3D; RID_Value : Godot.RID) return Boolean;

   procedure Clear_Excluded_Objects (Self : Godot.SpringArm3D.SpringArm3D);

   procedure Set_Collision_Mask (Self : Godot.SpringArm3D.SpringArm3D; Mask : Interfaces.Unsigned_32);

   function Get_Collision_Mask (Self : Godot.SpringArm3D.SpringArm3D) return Interfaces.Unsigned_32;

   procedure Set_Margin (Self : Godot.SpringArm3D.SpringArm3D; Margin : Float);

   function Get_Margin (Self : Godot.SpringArm3D.SpringArm3D) return Float;

   --  Make Extended, an Ada type derived from SpringArm3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpringArm3D.SpringArm3D with private;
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

end Godot.SpringArm3D;
