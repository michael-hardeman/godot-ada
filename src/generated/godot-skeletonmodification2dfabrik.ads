--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.SkeletonModification2D;
limited with Godot.SkeletonModificationStack2D;

package Godot.SkeletonModification2DFABRIK is

   type SkeletonModification2DFABRIK is new Godot.SkeletonModification2D.SkeletonModification2D with null record;

   --  A new SkeletonModification2DFABRIK, like SkeletonModification2DFABRIK.new () in GDScript.
   function Create return SkeletonModification2DFABRIK'Class;

   procedure Set_Target_Node
     (Self            : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Target_Nodepath : Godot.NodePath);

   function Get_Target_Node
     (Self : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK) return Godot.NodePath;

   procedure Set_Fabrik_Data_Chain_Length
     (Self   : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Length : Integer);

   function Get_Fabrik_Data_Chain_Length
     (Self : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK) return Integer;

   procedure Set_Fabrik_Joint_Bone_2d_Node
     (Self             : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx        : Integer;
      Bone_2d_Nodepath : Godot.NodePath);

   function Get_Fabrik_Joint_Bone_2d_Node
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Godot.NodePath;

   procedure Set_Fabrik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer;
      Bone_Idx  : Integer);

   function Get_Fabrik_Joint_Bone_Index
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Integer;

   procedure Set_Fabrik_Joint_Magnet_Position
     (Self            : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx       : Integer;
      Magnet_Position : Godot.Vector2);

   function Get_Fabrik_Joint_Magnet_Position
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Godot.Vector2;

   procedure Set_Fabrik_Joint_Use_Target_Rotation
     (Self                : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx           : Integer;
      Use_Target_Rotation : Boolean);

   function Get_Fabrik_Joint_Use_Target_Rotation
     (Self      : Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK;
      Joint_Idx : Integer) return Boolean;

   --  Make Extended, an Ada type derived from SkeletonModification2DFABRIK, a new Godot class named Name. Give
   --  the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonModification2DFABRIK.SkeletonModification2DFABRIK with private;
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

end Godot.SkeletonModification2DFABRIK;
