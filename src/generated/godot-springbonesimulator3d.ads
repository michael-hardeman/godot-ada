--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.Curve;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SpringBoneSimulator3D is

   type SpringBoneSimulator3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type CenterFrom is
     (CENTER_FROM_WORLD_ORIGIN,
      CENTER_FROM_NODE,
      CENTER_FROM_BONE);
   for CenterFrom use
     (CENTER_FROM_WORLD_ORIGIN => 0,
      CENTER_FROM_NODE => 1,
      CENTER_FROM_BONE => 2);
   for CenterFrom'Size use 64;

   --  A new SpringBoneSimulator3D, like SpringBoneSimulator3D.new () in GDScript.
   function Create return SpringBoneSimulator3D'Class;

   procedure Set_Root_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Root_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_Root_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Root_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   procedure Set_End_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_End_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_End_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_End_Bone (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Integer;

   procedure Set_Extend_End_Bone
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_End_Bone_Extended
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   procedure Set_End_Bone_Direction
     (Self           : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index          : Integer;
      Bone_Direction : Godot.SkeletonModifier3D.BoneDirection);

   function Get_End_Bone_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.BoneDirection;

   procedure Set_End_Bone_Length
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Length : Float);

   function Get_End_Bone_Length
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Float;

   procedure Set_Center_From
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Center_From : Godot.SpringBoneSimulator3D.CenterFrom);

   function Get_Center_From
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SpringBoneSimulator3D.CenterFrom;

   procedure Set_Center_Node
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Node_Path : Godot.NodePath);

   function Get_Center_Node
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.NodePath;

   procedure Set_Center_Bone_Name
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Center_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.GString;

   procedure Set_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Center_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Set_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Radius : Float);

   function Get_Radius (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   function Get_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   procedure Set_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Vector : Godot.Vector3);

   function Get_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   procedure Set_Radius_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Radius_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Stiffness : Float);

   function Get_Stiffness (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Stiffness_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Stiffness_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Drag  : Float);

   function Get_Drag (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Drag_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Drag_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Gravity : Float);

   function Get_Gravity (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer) return Float;

   procedure Set_Gravity_Damping_Curve
     (Self        : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index       : Integer;
      Curve_Value : Godot.Curve.Curve'Class);

   function Get_Gravity_Damping_Curve
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Curve.Curve'Class;

   procedure Set_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Gravity_Direction : Godot.Vector3);

   function Get_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Godot.Vector3;

   procedure Set_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Count : Integer);

   function Get_Setting_Count (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Integer;

   procedure Clear_Settings (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   procedure Set_Individual_Config
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Config_Individual
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   function Get_Joint_Bone_Name
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.GString;

   function Get_Joint_Bone
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Integer;

   procedure Set_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Axis  : Godot.SkeletonModifier3D.RotationAxis);

   function Get_Joint_Rotation_Axis
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.SkeletonModifier3D.RotationAxis;

   procedure Set_Joint_Rotation_Axis_Vector
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Vector : Godot.Vector3);

   function Get_Joint_Rotation_Axis_Vector
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   procedure Set_Joint_Radius
     (Self   : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index  : Integer;
      Joint  : Integer;
      Radius : Float);

   function Get_Joint_Radius
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Stiffness
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Joint     : Integer;
      Stiffness : Float);

   function Get_Joint_Stiffness
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer;
      Drag  : Float);

   function Get_Joint_Drag
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Gravity
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Joint   : Integer;
      Gravity : Float);

   function Get_Joint_Gravity
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Float;

   procedure Set_Joint_Gravity_Direction
     (Self              : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index             : Integer;
      Joint             : Integer;
      Gravity_Direction : Godot.Vector3);

   function Get_Joint_Gravity_Direction
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Joint : Integer) return Godot.Vector3;

   function Get_Joint_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Set_Enable_All_Child_Collisions
     (Self    : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index   : Integer;
      Enabled : Boolean);

   function Are_All_Child_Collisions_Enabled
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Boolean;

   procedure Set_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   function Get_Exclude_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   procedure Set_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   function Get_Exclude_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Clear_Exclude_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   procedure Set_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer;
      Node_Path : Godot.NodePath);

   function Get_Collision_Path
     (Self      : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index     : Integer;
      Collision : Integer) return Godot.NodePath;

   procedure Set_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer;
      Count : Integer);

   function Get_Collision_Count
     (Self  : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D;
      Index : Integer) return Integer;

   procedure Clear_Collisions (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Index : Integer);

   procedure Set_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Force : Godot.Vector3);

   function Get_External_Force (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Godot.Vector3;

   procedure Set_Mutable_Bone_Axes (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D; Enabled : Boolean);

   function Are_Bone_Axes_Mutable (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D) return Boolean;

   procedure Reset (Self : Godot.SpringBoneSimulator3D.SpringBoneSimulator3D);

   --  Make Extended, an Ada type derived from SpringBoneSimulator3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SpringBoneSimulator3D.SpringBoneSimulator3D with private;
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

end Godot.SpringBoneSimulator3D;
