--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DTwoBoneIK is

   type SkeletonModification2DTwoBoneIK is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DTwoBoneIK, like SkeletonModification2DTwoBoneIK.new () in GDScript.
   function Create return SkeletonModification2DTwoBoneIK'Class;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Target_Nodepath : Godot.NodePath);

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   procedure Set_Target_Minimum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Minimum_Distance : Float);

   function Get_Target_Minimum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float;

   procedure Set_Target_Maximum_Distance
     (Self             : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Maximum_Distance : Float);

   function Get_Target_Maximum_Distance
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Float;

   procedure Set_Flip_Bend_Direction
     (Self           : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Flip_Direction : Boolean);

   function Get_Flip_Bend_Direction
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Boolean;

   procedure Set_Joint_One_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath);

   function Get_Joint_One_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   procedure Set_Joint_One_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer);

   function Get_Joint_One_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer;

   procedure Set_Joint_Two_Bone_2d_Node
     (Self         : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_2d_Node : Godot.NodePath);

   function Get_Joint_Two_Bone_2d_Node
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Godot.NodePath;

   procedure Set_Joint_Two_Bone_Idx
     (Self     : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK;
      Bone_Idx : Integer);

   function Get_Joint_Two_Bone_Idx
     (Self : Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK) return Integer;

   --  Make Extended, an Ada type derived from SkeletonModification2DTwoBoneIK, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DTwoBoneIK.SkeletonModification2DTwoBoneIK with private;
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

end Godot.SkeletonModification2DTwoBoneIK;
