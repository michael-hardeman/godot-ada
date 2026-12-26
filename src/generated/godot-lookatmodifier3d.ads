--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;
limited with Godot.Tween;

package Godot.LookAtModifier3D is

   type LookAtModifier3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type OriginFrom is
     (ORIGIN_FROM_SELF,
      ORIGIN_FROM_SPECIFIC_BONE,
      ORIGIN_FROM_EXTERNAL_NODE);
   for OriginFrom use
     (ORIGIN_FROM_SELF => 0,
      ORIGIN_FROM_SPECIFIC_BONE => 1,
      ORIGIN_FROM_EXTERNAL_NODE => 2);
   for OriginFrom'Size use 64;

   --  A new LookAtModifier3D, like LookAtModifier3D.new () in GDScript.
   function Create return LookAtModifier3D'Class;

   procedure Set_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D; Target_Node : Godot.NodePath);

   function Get_Target_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   procedure Set_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   function Get_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   procedure Set_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   function Get_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   procedure Set_Forward_Axis
     (Self         : Godot.LookAtModifier3D.LookAtModifier3D;
      Forward_Axis : Godot.SkeletonModifier3D.BoneAxis);

   function Get_Forward_Axis
     (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.SkeletonModifier3D.BoneAxis;

   procedure Set_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D; Axis : Godot.Vector3_Axis);

   function Get_Primary_Rotation_Axis (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3_Axis;

   procedure Set_Use_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Secondary_Rotation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Relative (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D; Margin : Float);

   function Get_Origin_Safe_Margin (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Origin_From
     (Self        : Godot.LookAtModifier3D.LookAtModifier3D;
      Origin_From : Godot.LookAtModifier3D.OriginFrom);

   function Get_Origin_From (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.LookAtModifier3D.OriginFrom;

   procedure Set_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone_Name : Godot.GString);

   function Get_Origin_Bone_Name (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.GString;

   procedure Set_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D; Bone : Integer);

   function Get_Origin_Bone (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Integer;

   procedure Set_Origin_External_Node
     (Self          : Godot.LookAtModifier3D.LookAtModifier3D;
      External_Node : Godot.NodePath);

   function Get_Origin_External_Node (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.NodePath;

   procedure Set_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D; Offset : Godot.Vector3);

   function Get_Origin_Offset (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Vector3;

   procedure Set_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D; Duration : Float);

   function Get_Duration (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Transition_Type
     (Self            : Godot.LookAtModifier3D.LookAtModifier3D;
      Transition_Type : Godot.Tween.TransitionType);

   function Get_Transition_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.TransitionType;

   procedure Set_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D; Ease_Type : Godot.Tween.EaseType);

   function Get_Ease_Type (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Godot.Tween.EaseType;

   procedure Set_Use_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Angle_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Symmetry_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Limitation_Symmetry (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Use_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D; Enabled : Boolean);

   function Is_Using_Rest_For_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   procedure Set_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Primary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Primary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Positive_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Positive_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D; Angle : Float);

   function Get_Secondary_Negative_Limit_Angle (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   procedure Set_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D; Power : Float);

   function Get_Secondary_Negative_Damp_Threshold (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   function Get_Interpolation_Remaining (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Float;

   function Is_Interpolating (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   function Is_Target_Within_Limitation (Self : Godot.LookAtModifier3D.LookAtModifier3D) return Boolean;

   --  Make Extended, an Ada type derived from LookAtModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.LookAtModifier3D.LookAtModifier3D with private;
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

end Godot.LookAtModifier3D;
