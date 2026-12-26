--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.BoneConstraint3D;
with Interfaces;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.CopyTransformModifier3D is

   type CopyTransformModifier3D is new Godot.BoneConstraint3D.BoneConstraint3D with null record;

   type TransformFlag is new Interfaces.Unsigned_64;
   TRANSFORM_FLAG_POSITION : constant TransformFlag := 1;
   TRANSFORM_FLAG_ROTATION : constant TransformFlag := 2;
   TRANSFORM_FLAG_SCALE    : constant TransformFlag := 4;
   TRANSFORM_FLAG_ALL      : constant TransformFlag := 7;

   type AxisFlag is new Interfaces.Unsigned_64;
   AXIS_FLAG_X   : constant AxisFlag := 1;
   AXIS_FLAG_Y   : constant AxisFlag := 2;
   AXIS_FLAG_Z   : constant AxisFlag := 4;
   AXIS_FLAG_ALL : constant AxisFlag := 7;

   --  A new CopyTransformModifier3D, like CopyTransformModifier3D.new () in GDScript.
   function Create return CopyTransformModifier3D'Class;

   procedure Set_Copy_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Copy_Flags : Godot.CopyTransformModifier3D.TransformFlag);

   function Get_Copy_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.TransformFlag;

   procedure Set_Axis_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag);

   function Get_Axis_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag;

   procedure Set_Invert_Flags
     (Self       : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index      : Integer;
      Axis_Flags : Godot.CopyTransformModifier3D.AxisFlag);

   function Get_Invert_Flags
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Godot.CopyTransformModifier3D.AxisFlag;

   procedure Set_Copy_Position
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Position_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Copy_Rotation
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Rotation_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Copy_Scale
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Scale_Copying
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_X_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_X_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_Y_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_Y_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_Z_Enabled
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_Z_Enabled
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_X_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_X_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_Y_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_Y_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Axis_Z_Inverted
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Axis_Z_Inverted
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Global
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Global (Self : Godot.CopyTransformModifier3D.CopyTransformModifier3D; Index : Integer) return Boolean;

   procedure Set_Relative
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Relative
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   procedure Set_Additive
     (Self    : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index   : Integer;
      Enabled : Boolean);

   function Is_Additive
     (Self  : Godot.CopyTransformModifier3D.CopyTransformModifier3D;
      Index : Integer) return Boolean;

   --  Make Extended, an Ada type derived from CopyTransformModifier3D, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.CopyTransformModifier3D.CopyTransformModifier3D with private;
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

end Godot.CopyTransformModifier3D;
