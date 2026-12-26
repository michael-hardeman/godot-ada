--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.Texture2D;

package Godot.SkeletonProfile is

   type SkeletonProfile is new Godot.Resource.Resource with null record;

   type TailDirection is
     (TAIL_DIRECTION_AVERAGE_CHILDREN,
      TAIL_DIRECTION_SPECIFIC_CHILD,
      TAIL_DIRECTION_END);
   for TailDirection use
     (TAIL_DIRECTION_AVERAGE_CHILDREN => 0,
      TAIL_DIRECTION_SPECIFIC_CHILD => 1,
      TAIL_DIRECTION_END => 2);
   for TailDirection'Size use 64;

   --  A new SkeletonProfile, like SkeletonProfile.new () in GDScript.
   function Create return SkeletonProfile'Class;

   procedure Set_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName);

   function Get_Root_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName;

   procedure Set_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName);

   function Get_Scale_Base_Bone (Self : Godot.SkeletonProfile.SkeletonProfile) return Godot.StringName;

   procedure Set_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer);

   function Get_Group_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer;

   function Get_Group_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.StringName;

   procedure Set_Group_Name
     (Self       : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx  : Integer;
      Group_Name : Godot.StringName);

   function Get_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer) return Godot.Texture2D.Texture2D'Class;

   procedure Set_Texture
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Group_Idx : Integer;
      Texture   : Godot.Texture2D.Texture2D'Class);

   procedure Set_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile; Size : Integer);

   function Get_Bone_Size (Self : Godot.SkeletonProfile.SkeletonProfile) return Integer;

   function Find_Bone (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Name : Godot.StringName) return Integer;

   function Get_Bone_Name (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Name
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.StringName);

   function Get_Bone_Parent
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Parent
     (Self        : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx    : Integer;
      Bone_Parent : Godot.StringName);

   function Get_Tail_Direction
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.SkeletonProfile.TailDirection;

   procedure Set_Tail_Direction
     (Self           : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx       : Integer;
      Tail_Direction : Godot.SkeletonProfile.TailDirection);

   function Get_Bone_Tail (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Bone_Tail
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Tail : Godot.StringName);

   function Get_Reference_Pose
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer) return Godot.Transform3D;

   procedure Set_Reference_Pose
     (Self      : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx  : Integer;
      Bone_Name : Godot.Transform3D);

   function Get_Handle_Offset (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.Vector2;

   procedure Set_Handle_Offset
     (Self          : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx      : Integer;
      Handle_Offset : Godot.Vector2);

   function Get_Group (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Godot.StringName;

   procedure Set_Group
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Group    : Godot.StringName);

   function Is_Required (Self : Godot.SkeletonProfile.SkeletonProfile; Bone_Idx : Integer) return Boolean;

   procedure Set_Required
     (Self     : Godot.SkeletonProfile.SkeletonProfile;
      Bone_Idx : Integer;
      Required : Boolean);

   --  Make Extended, an Ada type derived from SkeletonProfile, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.SkeletonProfile.SkeletonProfile with private;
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

end Godot.SkeletonProfile;
