--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.SkeletonProfile;

package Godot.BoneMap is

   type BoneMap is new Godot.Resource.Resource with null record;

   --  A new BoneMap, like BoneMap.new () in GDScript.
   function Create return BoneMap'Class;

   function Get_Profile (Self : Godot.BoneMap.BoneMap) return Godot.SkeletonProfile.SkeletonProfile'Class;

   procedure Set_Profile (Self : Godot.BoneMap.BoneMap; Profile : Godot.SkeletonProfile.SkeletonProfile'Class);

   function Get_Skeleton_Bone_Name
     (Self              : Godot.BoneMap.BoneMap;
      Profile_Bone_Name : Godot.StringName) return Godot.StringName;

   procedure Set_Skeleton_Bone_Name
     (Self               : Godot.BoneMap.BoneMap;
      Profile_Bone_Name  : Godot.StringName;
      Skeleton_Bone_Name : Godot.StringName);

   function Find_Profile_Bone_Name
     (Self               : Godot.BoneMap.BoneMap;
      Skeleton_Bone_Name : Godot.StringName) return Godot.StringName;

   --  Make Extended, an Ada type derived from BoneMap, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.BoneMap.BoneMap with private;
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

end Godot.BoneMap;
