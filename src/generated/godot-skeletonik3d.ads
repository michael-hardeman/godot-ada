--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModifier3D;
limited with Godot.InputEvent;
limited with Godot.Skeleton3D;

package Godot.SkeletonIK3D is

   type SkeletonIK3D is new Godot.SkeletonModifier3D.SkeletonModifier3D with null record;

   --  A new SkeletonIK3D, like SkeletonIK3D.new () in GDScript.
   function Create return SkeletonIK3D'Class;

   procedure Set_Root_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D; Root_Bone : Godot.StringName);

   function Get_Root_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.StringName;

   procedure Set_Tip_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D; Tip_Bone : Godot.StringName);

   function Get_Tip_Bone (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.StringName;

   procedure Set_Target_Transform (Self : Godot.SkeletonIK3D.SkeletonIK3D; Target : Godot.Transform3D);

   function Get_Target_Transform (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Transform3D;

   procedure Set_Target_Node (Self : Godot.SkeletonIK3D.SkeletonIK3D; Node : Godot.NodePath);

   function Get_Target_Node (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.NodePath;

   procedure Set_Override_Tip_Basis (Self : Godot.SkeletonIK3D.SkeletonIK3D; Override : Boolean);

   function Is_Override_Tip_Basis (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   procedure Set_Use_Magnet (Self : Godot.SkeletonIK3D.SkeletonIK3D; Use_Value : Boolean);

   function Is_Using_Magnet (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   procedure Set_Magnet_Position (Self : Godot.SkeletonIK3D.SkeletonIK3D; Local_Position : Godot.Vector3);

   function Get_Magnet_Position (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Vector3;

   function Get_Parent_Skeleton (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Godot.Skeleton3D.Skeleton3D'Class;

   function Is_Running (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Boolean;

   procedure Set_Min_Distance (Self : Godot.SkeletonIK3D.SkeletonIK3D; Min_Distance : Float);

   function Get_Min_Distance (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Float;

   procedure Set_Max_Iterations (Self : Godot.SkeletonIK3D.SkeletonIK3D; Iterations : Integer);

   function Get_Max_Iterations (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Integer;

   procedure Start (Self : Godot.SkeletonIK3D.SkeletonIK3D; One_Time : Boolean := False);

   procedure Stop (Self : Godot.SkeletonIK3D.SkeletonIK3D);

   procedure Set_Interpolation (Self : Godot.SkeletonIK3D.SkeletonIK3D; Interpolation : Float);

   function Get_Interpolation (Self : Godot.SkeletonIK3D.SkeletonIK3D) return Float;

   --  Make Extended, an Ada type derived from SkeletonIK3D, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonIK3D.SkeletonIK3D with private;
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

end Godot.SkeletonIK3D;
