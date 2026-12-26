--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.RigidBody2D;
limited with Godot.InputEvent;
limited with Godot.Joint2D;
limited with Godot.PhysicsDirectBodyState2D;
limited with Godot.Viewport;

package Godot.PhysicalBone2D is

   type PhysicalBone2D is new Godot.RigidBody2D.RigidBody2D with null record;

   --  A new PhysicalBone2D, like PhysicalBone2D.new () in GDScript.
   function Create return PhysicalBone2D'Class;

   function Get_Joint (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Godot.Joint2D.Joint2D'Class;

   function Get_Auto_Configure_Joint (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Boolean;

   procedure Set_Auto_Configure_Joint (Self : Godot.PhysicalBone2D.PhysicalBone2D; Auto_Configure_Joint : Boolean);

   procedure Set_Simulate_Physics (Self : Godot.PhysicalBone2D.PhysicalBone2D; Simulate_Physics : Boolean);

   function Get_Simulate_Physics (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Boolean;

   function Is_Simulating_Physics (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Boolean;

   procedure Set_Bone_2d_Nodepath (Self : Godot.PhysicalBone2D.PhysicalBone2D; Nodepath_Value : Godot.NodePath);

   function Get_Bone_2d_Nodepath (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Godot.NodePath;

   procedure Set_Bone_2d_Index (Self : Godot.PhysicalBone2D.PhysicalBone2D; Bone_Index : Integer);

   function Get_Bone_2d_Index (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Integer;

   procedure Set_Follow_Bone_When_Simulating (Self : Godot.PhysicalBone2D.PhysicalBone2D; Follow_Bone : Boolean);

   function Get_Follow_Bone_When_Simulating (Self : Godot.PhysicalBone2D.PhysicalBone2D) return Boolean;

   --  Make Extended, an Ada type derived from PhysicalBone2D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.PhysicalBone2D.PhysicalBone2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Integrate_Forces :
        access procedure
          (Self  : in out Extended;
           State : Godot.PhysicsDirectBodyState2D.PhysicsDirectBodyState2D'Class) := null;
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

end Godot.PhysicalBone2D;
