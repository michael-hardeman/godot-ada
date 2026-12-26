--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RigidBody3D;
limited with Godot.Camera3D;
limited with Godot.InputEvent;
limited with Godot.PhysicsDirectBodyState3D;

package Godot.VehicleBody3D is

   type VehicleBody3D is new Godot.RigidBody3D.RigidBody3D with null record;

   --  A new VehicleBody3D, like VehicleBody3D.new () in GDScript.
   function Create return VehicleBody3D'Class;

   procedure Set_Engine_Force (Self : Godot.VehicleBody3D.VehicleBody3D; Engine_Force : Float);

   function Get_Engine_Force (Self : Godot.VehicleBody3D.VehicleBody3D) return Float;

   procedure Set_Brake (Self : Godot.VehicleBody3D.VehicleBody3D; Brake : Float);

   function Get_Brake (Self : Godot.VehicleBody3D.VehicleBody3D) return Float;

   procedure Set_Steering (Self : Godot.VehicleBody3D.VehicleBody3D; Steering : Float);

   function Get_Steering (Self : Godot.VehicleBody3D.VehicleBody3D) return Float;

   --  Make Extended, an Ada type derived from VehicleBody3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VehicleBody3D.VehicleBody3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Integrate_Forces :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState3D.PhysicsDirectBodyState3D'Class) := null;
      Input_Event :
        access procedure
          (Self           : in out Extended;
           Camera         : Godot.Camera3D.Camera3D'Class;
           Event          : Godot.InputEvent.InputEvent'Class;
           Event_Position : Godot.Vector3;
           Normal         : Godot.Vector3;
           Shape_Idx      : Integer) := null;
      Mouse_Enter :
        access procedure
          (Self : in out Extended) := null;
      Mouse_Exit :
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

end Godot.VehicleBody3D;
