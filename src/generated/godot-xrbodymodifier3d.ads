--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.XRBodyModifier3D is

   type XRBodyModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type BodyUpdate is new Interfaces.Unsigned_64;
   BODY_UPDATE_UPPER_BODY : constant BodyUpdate := 1;
   BODY_UPDATE_LOWER_BODY : constant BodyUpdate := 2;
   BODY_UPDATE_HANDS      : constant BodyUpdate := 4;

   type BoneUpdate is
     (BONE_UPDATE_FULL,
      BONE_UPDATE_ROTATION_ONLY,
      BONE_UPDATE_MAX);
   for BoneUpdate use
     (BONE_UPDATE_FULL => 0,
      BONE_UPDATE_ROTATION_ONLY => 1,
      BONE_UPDATE_MAX => 2);
   for BoneUpdate'Size use 64;

   --  A new XRBodyModifier3D, like XRBodyModifier3D.new () in GDScript.
   function Create return XRBodyModifier3D'Class;

   procedure Set_Body_Tracker (Self : Godot.XRBodyModifier3D.XRBodyModifier3D; Tracker_Name : Godot.StringName);

   function Get_Body_Tracker (Self : Godot.XRBodyModifier3D.XRBodyModifier3D) return Godot.StringName;

   procedure Set_Body_Update
     (Self        : Godot.XRBodyModifier3D.XRBodyModifier3D;
      Body_Update : Godot.XRBodyModifier3D.BodyUpdate);

   function Get_Body_Update (Self : Godot.XRBodyModifier3D.XRBodyModifier3D) return Godot.XRBodyModifier3D.BodyUpdate;

   procedure Set_Bone_Update
     (Self        : Godot.XRBodyModifier3D.XRBodyModifier3D;
      Bone_Update : Godot.XRBodyModifier3D.BoneUpdate);

   function Get_Bone_Update (Self : Godot.XRBodyModifier3D.XRBodyModifier3D) return Godot.XRBodyModifier3D.BoneUpdate;

   --  Make Extended, an Ada type derived from XRBodyModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.XRBodyModifier3D.XRBodyModifier3D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Process_Modification_With_Delta :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Process_Modification :
        access procedure
          (Self : in out Extended) := null;
      Skeleton_Changed :
        access procedure
          (Self         : in out Extended;
           Old_Skeleton : Godot.Skeleton3D.Skeleton3D'Class;
           New_Skeleton : Godot.Skeleton3D.Skeleton3D'Class) := null;
      Validate_Bone_Names :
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

end Godot.XRBodyModifier3D;
