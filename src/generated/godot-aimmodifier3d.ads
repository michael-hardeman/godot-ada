--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BoneConstraint3D;
with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.AimModifier3D is

   type AimModifier3D is new Godot.BoneConstraint3D.BoneConstraint3D with null record;

   --  A new AimModifier3D, like AimModifier3D.new () in GDScript.
   function Create return AimModifier3D'Class;

   procedure Set_Forward_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.BoneAxis);

   function Get_Forward_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneAxis;

   procedure Set_Use_Euler
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Using_Euler (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean;

   procedure Set_Primary_Rotation_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer;
      Axis  : Godot.Vector3_Axis);

   function Get_Primary_Rotation_Axis
     (Self  : Godot.AimModifier3D.AimModifier3D;
      Index : Integer) return Godot.Vector3_Axis;

   procedure Set_Use_Secondary_Rotation
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Using_Secondary_Rotation (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean;

   procedure Set_Relative
     (Self    : Godot.AimModifier3D.AimModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Relative (Self : Godot.AimModifier3D.AimModifier3D; Index : Integer) return Boolean;

   --  Make Extended, an Ada type derived from AimModifier3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.AimModifier3D.AimModifier3D with private;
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

end Godot.AimModifier3D;
