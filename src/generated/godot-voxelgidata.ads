--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;

package Godot.VoxelGIData is

   type VoxelGIData is new Godot.Resource.Resource with null record;

   --  A new VoxelGIData, like VoxelGIData.new () in GDScript.
   function Create return VoxelGIData'Class;

   procedure Allocate
     (Self           : Godot.VoxelGIData.VoxelGIData;
      To_Cell_Xform  : Godot.Transform3D;
      Aabb_Value     : Godot.AABB;
      Octree_Size    : Godot.Vector3;
      Octree_Cells   : Godot.PackedByteArray;
      Data_Cells     : Godot.PackedByteArray;
      Distance_Field : Godot.PackedByteArray;
      Level_Counts   : Godot.PackedInt32Array);

   function Get_Bounds (Self : Godot.VoxelGIData.VoxelGIData) return Godot.AABB;

   function Get_Octree_Size (Self : Godot.VoxelGIData.VoxelGIData) return Godot.Vector3;

   function Get_To_Cell_Xform (Self : Godot.VoxelGIData.VoxelGIData) return Godot.Transform3D;

   function Get_Octree_Cells (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedByteArray;

   function Get_Data_Cells (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedByteArray;

   function Get_Level_Counts (Self : Godot.VoxelGIData.VoxelGIData) return Godot.PackedInt32Array;

   procedure Set_Dynamic_Range (Self : Godot.VoxelGIData.VoxelGIData; Dynamic_Range : Float);

   function Get_Dynamic_Range (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   procedure Set_Energy (Self : Godot.VoxelGIData.VoxelGIData; Energy : Float);

   function Get_Energy (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   procedure Set_Bias (Self : Godot.VoxelGIData.VoxelGIData; Bias : Float);

   function Get_Bias (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   procedure Set_Normal_Bias (Self : Godot.VoxelGIData.VoxelGIData; Bias : Float);

   function Get_Normal_Bias (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   procedure Set_Propagation (Self : Godot.VoxelGIData.VoxelGIData; Propagation : Float);

   function Get_Propagation (Self : Godot.VoxelGIData.VoxelGIData) return Float;

   procedure Set_Interior (Self : Godot.VoxelGIData.VoxelGIData; Interior : Boolean);

   function Is_Interior (Self : Godot.VoxelGIData.VoxelGIData) return Boolean;

   procedure Set_Use_Two_Bounces (Self : Godot.VoxelGIData.VoxelGIData; Enable : Boolean);

   function Is_Using_Two_Bounces (Self : Godot.VoxelGIData.VoxelGIData) return Boolean;

   --  Make Extended, an Ada type derived from VoxelGIData, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.VoxelGIData.VoxelGIData with private;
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

end Godot.VoxelGIData;
