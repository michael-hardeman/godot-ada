--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;
limited with Godot.SkeletonProfile;

package Godot.RetargetModifier3D is

   type RetargetModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type TransformFlag is new Interfaces.Unsigned_64;
   TRANSFORM_FLAG_POSITION : constant TransformFlag := 1;
   TRANSFORM_FLAG_ROTATION : constant TransformFlag := 2;
   TRANSFORM_FLAG_SCALE    : constant TransformFlag := 4;
   TRANSFORM_FLAG_ALL      : constant TransformFlag := 7;

   --  A new RetargetModifier3D, like RetargetModifier3D.new () in GDScript.
   function Create return RetargetModifier3D'Class;

   procedure Set_Profile
     (Self    : Godot.RetargetModifier3D.RetargetModifier3D;
      Profile : Godot.SkeletonProfile.SkeletonProfile'Class);

   function Get_Profile
     (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Godot.SkeletonProfile.SkeletonProfile'Class;

   procedure Set_Copy_Bone_Skin_Scale (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   function Is_Copying_Bone_Skin_Scale (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   procedure Set_Use_Global_Pose (Self : Godot.RetargetModifier3D.RetargetModifier3D; Use_Global_Pose : Boolean);

   function Is_Using_Global_Pose (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   procedure Set_Enable_Flags
     (Self         : Godot.RetargetModifier3D.RetargetModifier3D;
      Enable_Flags : Godot.RetargetModifier3D.TransformFlag);

   function Get_Enable_Flags
     (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Godot.RetargetModifier3D.TransformFlag;

   procedure Set_Position_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   function Is_Position_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   procedure Set_Rotation_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   function Is_Rotation_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   procedure Set_Scale_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D; Enabled : Boolean);

   function Is_Scale_Enabled (Self : Godot.RetargetModifier3D.RetargetModifier3D) return Boolean;

   --  Make Extended, an Ada type derived from RetargetModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.RetargetModifier3D.RetargetModifier3D with private;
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

end Godot.RetargetModifier3D;
