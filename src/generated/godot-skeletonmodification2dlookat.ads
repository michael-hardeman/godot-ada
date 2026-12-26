--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DLookAt is

   type SkeletonModification2DLookAt is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DLookAt, like SkeletonModification2DLookAt.new () in GDScript.
   function Create return SkeletonModification2DLookAt'Class;

   procedure Set_Bone_2d_Node
     (Self             : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Bone_2d_Nodepath : Godot.NodePath);

   function Get_Bone_2d_Node
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Godot.NodePath;

   procedure Set_Bone_Index
     (Self     : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Bone_Idx : Integer);

   function Get_Bone_Index (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Integer;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Target_Nodepath : Godot.NodePath);

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Godot.NodePath;

   procedure Set_Additional_Rotation
     (Self     : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Rotation : Float);

   function Get_Additional_Rotation
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Float;

   procedure Set_Enable_Constraint
     (Self              : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Enable_Constraint : Boolean);

   function Get_Enable_Constraint
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Boolean;

   procedure Set_Constraint_Angle_Min
     (Self      : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Angle_Min : Float);

   function Get_Constraint_Angle_Min
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Float;

   procedure Set_Constraint_Angle_Max
     (Self      : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Angle_Max : Float);

   function Get_Constraint_Angle_Max
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Float;

   procedure Set_Constraint_Angle_Invert
     (Self   : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt;
      Invert : Boolean);

   function Get_Constraint_Angle_Invert
     (Self : Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt) return Boolean;

   --  Make Extended, an Ada type derived from SkeletonModification2DLookAt, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DLookAt.SkeletonModification2DLookAt with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      Execute :
        access procedure
          (Self        : in out Extended;
           Delta_Value : Long_Float) := null;
      Setup_Modification :
        access procedure
          (Self               : in out Extended;
           Modification_Stack : Godot.SkeletonModificationStack2D.SkeletonModificationStack2D'Class) := null;
      Draw_Editor_Gizmo :
        access procedure
          (Self : in out Extended) := null;
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      procedure Register;

      --  The Ada object of Item, or null if Item is not an instance of this class.
      function Get (Item : Godot.Wrapper'Class) return access Extended;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.SkeletonModification2DLookAt;
