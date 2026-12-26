--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Node2D;
limited with Godot.Bone2D;
limited with Godot.InputEvent;
limited with Godot.SkeletonModificationStack2D;

package Godot.Skeleton2D is

   type Skeleton2D is new Godot.Node2D.Node2D with null record;

   --  A new Skeleton2D, like Skeleton2D.new () in GDScript.
   function Create return Skeleton2D'Class;

   function Get_Bone_Count (Self : Godot.Skeleton2D.Skeleton2D) return Integer;

   function Get_Bone (Self : Godot.Skeleton2D.Skeleton2D; Idx : Integer) return Godot.Bone2D.Bone2D'Class;

   function Get_Skeleton (Self : Godot.Skeleton2D.Skeleton2D) return Godot.RID;

   procedure Set_Modification_Stack
     (Self               : Godot.Skeleton2D.Skeleton2D;
      Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class);

   function Get_Modification_Stack
     (Self : Godot.Skeleton2D.Skeleton2D) return Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class;

   procedure Execute_Modifications
     (Self           : Godot.Skeleton2D.Skeleton2D;
      Delta_Value    : Float;
      Execution_Mode : Integer);

   procedure Set_Bone_Local_Pose_Override
     (Self          : Godot.Skeleton2D.Skeleton2D;
      Bone_Idx      : Integer;
      Override_Pose : Godot.Transform2D;
      Strength      : Float;
      Persistent    : Boolean);

   function Get_Bone_Local_Pose_Override
     (Self     : Godot.Skeleton2D.Skeleton2D;
      Bone_Idx : Integer) return Godot.Transform2D;

   --  Make Extended, an Ada type derived from Skeleton2D, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.Skeleton2D.Skeleton2D with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Draw :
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

end Godot.Skeleton2D;
