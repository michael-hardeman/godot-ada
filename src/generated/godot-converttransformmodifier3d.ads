--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BoneConstraint3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.ConvertTransformModifier3D is

   type ConvertTransformModifier3D is new Godot.BoneConstraint3D.BoneConstraint3D with null record;

   type TransformMode is
     (TRANSFORM_MODE_POSITION,
      TRANSFORM_MODE_ROTATION,
      TRANSFORM_MODE_SCALE);
   for TransformMode use
     (TRANSFORM_MODE_POSITION => 0,
      TRANSFORM_MODE_ROTATION => 1,
      TRANSFORM_MODE_SCALE => 2);
   for TransformMode'Size use 64;

   --  A new ConvertTransformModifier3D, like ConvertTransformModifier3D.new () in GDScript.
   function Create return ConvertTransformModifier3D'Class;

   procedure Set_Apply_Transform_Mode
     (Self           : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index          : Integer;
      Transform_Mode : Godot.ConvertTransformModifier3D.TransformMode);

   function Get_Apply_Transform_Mode
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Godot.ConvertTransformModifier3D.TransformMode;

   procedure Set_Apply_Axis
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer;
      Axis  : Godot.Vector3_Axis);

   function Get_Apply_Axis
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Godot.Vector3_Axis;

   procedure Set_Apply_Range_Min
     (Self      : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index     : Integer;
      Range_Min : Float);

   function Get_Apply_Range_Min
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Float;

   procedure Set_Apply_Range_Max
     (Self      : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index     : Integer;
      Range_Max : Float);

   function Get_Apply_Range_Max
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Float;

   procedure Set_Reference_Transform_Mode
     (Self           : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index          : Integer;
      Transform_Mode : Godot.ConvertTransformModifier3D.TransformMode);

   function Get_Reference_Transform_Mode
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Godot.ConvertTransformModifier3D.TransformMode;

   procedure Set_Reference_Axis
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer;
      Axis  : Godot.Vector3_Axis);

   function Get_Reference_Axis
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Godot.Vector3_Axis;

   procedure Set_Reference_Range_Min
     (Self      : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index     : Integer;
      Range_Min : Float);

   function Get_Reference_Range_Min
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Float;

   procedure Set_Reference_Range_Max
     (Self      : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index     : Integer;
      Range_Max : Float);

   function Get_Reference_Range_Max
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Float;

   procedure Set_Global
     (Self    : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Global
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Relative
     (Self    : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Relative
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Additive
     (Self    : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Additive
     (Self  : Godot.ConvertTransformModifier3D.ConvertTransformModifier3D;
      Index : Integer) return Boolean;

   --  Make Extended, an Ada type derived from ConvertTransformModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.ConvertTransformModifier3D.ConvertTransformModifier3D with private;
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

end Godot.ConvertTransformModifier3D;
