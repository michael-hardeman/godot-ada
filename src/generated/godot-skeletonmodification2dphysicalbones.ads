--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DPhysicalBones is

   type SkeletonModification2DPhysicalBones is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DPhysicalBones, like SkeletonModification2DPhysicalBones.new () in GDScript.
   function Create return SkeletonModification2DPhysicalBones'Class;

   procedure Set_Physical_Bone_Chain_Length
     (Self   : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Length : Integer);

   function Get_Physical_Bone_Chain_Length
     (Self : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones) return Integer;

   procedure Set_Physical_Bone_Node
     (Self                 : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Joint_Idx            : Integer;
      Physicalbone_2d_Node : Godot.NodePath);

   function Get_Physical_Bone_Node
     (Self      : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Joint_Idx : Integer) return Godot.NodePath;

   procedure Fetch_Physical_Bones
     (Self : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones);

   procedure Start_Simulation
     (Self  : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Bones : Godot.GArray := Godot.Empty);

   procedure Stop_Simulation
     (Self  : Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones;
      Bones : Godot.GArray := Godot.Empty);

   --  Make Extended, an Ada type derived from SkeletonModification2DPhysicalBones, a new Godot class named Name.
   --  Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the
   --  others. Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DPhysicalBones.SkeletonModification2DPhysicalBones with private;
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

end Godot.SkeletonModification2DPhysicalBones;
