--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.BoneConstraint3D is

   type BoneConstraint3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   type ReferenceType is
     (REFERENCE_TYPE_BONE,
      REFERENCE_TYPE_NODE);
   for ReferenceType use
     (REFERENCE_TYPE_BONE => 0,
      REFERENCE_TYPE_NODE => 1);
   for ReferenceType'Size use 64;

   --  A new BoneConstraint3D, like BoneConstraint3D.new () in GDScript.
   function Create return BoneConstraint3D'Class;

   procedure Set_Amount
     (Self   : Godot.BoneConstraint3D.BoneConstraint3D;
      Index  : Integer;
      Amount : Float);

   function Get_Amount (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Float;

   procedure Set_Apply_Bone_Name
     (Self      : Godot.BoneConstraint3D.BoneConstraint3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Apply_Bone_Name
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.GString;

   procedure Set_Apply_Bone
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Apply_Bone (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Integer;

   procedure Set_Reference_Type
     (Self       : Godot.BoneConstraint3D.BoneConstraint3D;
      Index      : Integer;
      Type_Value : Godot.BoneConstraint3D.ReferenceType);

   function Get_Reference_Type
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.BoneConstraint3D.ReferenceType;

   procedure Set_Reference_Bone_Name
     (Self      : Godot.BoneConstraint3D.BoneConstraint3D;
      Index     : Integer;
      Bone_Name : Godot.GString);

   function Get_Reference_Bone_Name
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.GString;

   procedure Set_Reference_Bone
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Bone  : Integer);

   function Get_Reference_Bone (Self : Godot.BoneConstraint3D.BoneConstraint3D; Index : Integer) return Integer;

   procedure Set_Reference_Node
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer;
      Node  : Godot.NodePath);

   function Get_Reference_Node
     (Self  : Godot.BoneConstraint3D.BoneConstraint3D;
      Index : Integer) return Godot.NodePath;

   procedure Set_Setting_Count (Self : Godot.BoneConstraint3D.BoneConstraint3D; Count : Integer);

   function Get_Setting_Count (Self : Godot.BoneConstraint3D.BoneConstraint3D) return Integer;

   procedure Clear_Setting (Self : Godot.BoneConstraint3D.BoneConstraint3D);

   --  Make Extended, an Ada type derived from BoneConstraint3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BoneConstraint3D.BoneConstraint3D with private;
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

end Godot.BoneConstraint3D;
