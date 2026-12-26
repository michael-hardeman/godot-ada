--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.BoneSpaceAdjuster3D is

   type BoneSpaceAdjuster3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   --  A new BoneSpaceAdjuster3D, like BoneSpaceAdjuster3D.new () in GDScript.
   function Create return BoneSpaceAdjuster3D'Class;

   procedure Set_Use_Bone_Skin_Scale_For_All_Bones
     (Self    : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Enabled : Boolean);

   function Are_All_Bones_Using_Bone_Skin_Scale (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D) return Boolean;

   procedure Set_Bone_Name
     (Self      : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index     : Integer;
      Bone_Name : Godot.StringName);

   function Get_Bone_Name
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Godot.StringName;

   procedure Set_Bone
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Bone (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D; Index : Integer) return Integer;

   procedure Set_Use_Bone_Skin_Scale
     (Self    : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Using_Bone_Skin_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Boolean;

   procedure Set_Bone_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer;
      Scale : Godot.Vector3);

   function Get_Bone_Scale
     (Self  : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D;
      Index : Integer) return Godot.Vector3;

   procedure Set_Setting_Size (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D; Size : Integer);

   function Get_Setting_Size (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D) return Integer;

   procedure Clear_Setting (Self : Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D);

   --  Make Extended, an Ada type derived from BoneSpaceAdjuster3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BoneSpaceAdjuster3D.BoneSpaceAdjuster3D with private;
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

end Godot.BoneSpaceAdjuster3D;
