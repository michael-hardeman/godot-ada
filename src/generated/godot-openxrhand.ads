--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node3D;
limited with Godot.InputEvent;

package Godot.OpenXRHand is

   type OpenXRHand is new Godot.Node3D.Node3D with null record;

   type Hands is
     (HAND_LEFT,
      HAND_RIGHT,
      HAND_MAX);
   for Hands use
     (HAND_LEFT => 0,
      HAND_RIGHT => 1,
      HAND_MAX => 2);
   for Hands'Size use 64;

   type MotionRange is
     (MOTION_RANGE_UNOBSTRUCTED,
      MOTION_RANGE_CONFORM_TO_CONTROLLER,
      MOTION_RANGE_MAX);
   for MotionRange use
     (MOTION_RANGE_UNOBSTRUCTED => 0,
      MOTION_RANGE_CONFORM_TO_CONTROLLER => 1,
      MOTION_RANGE_MAX => 2);
   for MotionRange'Size use 64;

   type SkeletonRig is
     (SKELETON_RIG_OPENXR,
      SKELETON_RIG_HUMANOID,
      SKELETON_RIG_MAX);
   for SkeletonRig use
     (SKELETON_RIG_OPENXR => 0,
      SKELETON_RIG_HUMANOID => 1,
      SKELETON_RIG_MAX => 2);
   for SkeletonRig'Size use 64;

   type BoneUpdate is
     (BONE_UPDATE_FULL,
      BONE_UPDATE_ROTATION_ONLY,
      BONE_UPDATE_MAX);
   for BoneUpdate use
     (BONE_UPDATE_FULL => 0,
      BONE_UPDATE_ROTATION_ONLY => 1,
      BONE_UPDATE_MAX => 2);
   for BoneUpdate'Size use 64;

   --  A new OpenXRHand, like OpenXRHand.new () in GDScript.
   function Create return OpenXRHand'Class;

   procedure Set_Hand (Self : Godot.OpenXRHand.OpenXRHand; Hand : Godot.OpenXRHand.Hands);

   function Get_Hand (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.Hands;

   procedure Set_Hand_Skeleton (Self : Godot.OpenXRHand.OpenXRHand; Hand_Skeleton : Godot.NodePath);

   function Get_Hand_Skeleton (Self : Godot.OpenXRHand.OpenXRHand) return Godot.NodePath;

   procedure Set_Motion_Range (Self : Godot.OpenXRHand.OpenXRHand; Motion_Range : Godot.OpenXRHand.MotionRange);

   function Get_Motion_Range (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.MotionRange;

   procedure Set_Skeleton_Rig (Self : Godot.OpenXRHand.OpenXRHand; Skeleton_Rig : Godot.OpenXRHand.SkeletonRig);

   function Get_Skeleton_Rig (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.SkeletonRig;

   procedure Set_Bone_Update (Self : Godot.OpenXRHand.OpenXRHand; Bone_Update : Godot.OpenXRHand.BoneUpdate);

   function Get_Bone_Update (Self : Godot.OpenXRHand.OpenXRHand) return Godot.OpenXRHand.BoneUpdate;

   --  Make Extended, an Ada type derived from OpenXRHand, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.OpenXRHand.OpenXRHand with private;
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

end Godot.OpenXRHand;
