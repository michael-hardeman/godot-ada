--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.BoneAttachment3D;
limited with Godot.Skeleton3D;

package Godot.GLTFSkeleton is

   type GLTFSkeleton is new Godot.Resource.Resource with null record;

   --  A new GLTFSkeleton, like GLTFSkeleton.new () in GDScript.
   function Create return GLTFSkeleton'Class;

   function Get_Joints (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.PackedInt32Array;

   procedure Set_Joints (Self : Godot.GLTFSkeleton.GLTFSkeleton; Joints : Godot.PackedInt32Array);

   function Get_Roots (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.PackedInt32Array;

   procedure Set_Roots (Self : Godot.GLTFSkeleton.GLTFSkeleton; Roots : Godot.PackedInt32Array);

   function Get_Godot_Skeleton (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.Skeleton3D.Skeleton3D'Class;

   function Get_Unique_Names (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.GArray;

   procedure Set_Unique_Names (Self : Godot.GLTFSkeleton.GLTFSkeleton; Unique_Names : Godot.GArray);

   function Get_Godot_Bone_Node (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Godot.Dictionary;

   procedure Set_Godot_Bone_Node (Self : Godot.GLTFSkeleton.GLTFSkeleton; Godot_Bone_Node : Godot.Dictionary);

   function Get_Bone_Attachment_Count (Self : Godot.GLTFSkeleton.GLTFSkeleton) return Integer;

   function Get_Bone_Attachment
     (Self : Godot.GLTFSkeleton.GLTFSkeleton;
      Idx  : Integer) return Godot.BoneAttachment3D.BoneAttachment3D'Class;

   --  Make Extended, an Ada type derived from GLTFSkeleton, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFSkeleton.GLTFSkeleton with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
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

end Godot.GLTFSkeleton;
