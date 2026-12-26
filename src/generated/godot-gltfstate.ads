--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Resource;
limited with Godot.AnimationPlayer;
limited with Godot.GLTFNode;
limited with Godot.Node;

package Godot.GLTFState is

   type GLTFState is new Godot.Resource.Resource with null record;

   HANDLE_BINARY_DISCARD_TEXTURES : constant := 0;
   HANDLE_BINARY_EXTRACT_TEXTURES : constant := 1;
   HANDLE_BINARY_EMBED_AS_BASISU : constant := 2;
   HANDLE_BINARY_EMBED_AS_UNCOMPRESSED : constant := 3;

   type HandleBinaryImageMode is
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES,
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED);
   for HandleBinaryImageMode use
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES => 0,
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES => 1,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU => 2,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED => 3);
   for HandleBinaryImageMode'Size use 64;

   --  A new GLTFState, like GLTFState.new () in GDScript.
   function Create return GLTFState'Class;

   procedure Add_Used_Extension
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.GString;
      Required       : Boolean);

   function Append_Data_To_Buffers
     (Self          : Godot.GLTFState.GLTFState;
      Data          : Godot.PackedByteArray;
      Deduplication : Boolean) return Integer;

   function Append_Gltf_Node
     (Self              : Godot.GLTFState.GLTFState;
      Gltf_Node         : Godot.GLTFNode.GLTFNode'Class;
      Godot_Scene_Node  : Godot.Node.Node'Class;
      Parent_Node_Index : Integer) return Integer;

   function Get_Json (Self : Godot.GLTFState.GLTFState) return Godot.Dictionary;

   procedure Set_Json (Self : Godot.GLTFState.GLTFState; Json : Godot.Dictionary);

   function Get_Major_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Major_Version (Self : Godot.GLTFState.GLTFState; Major_Version : Integer);

   function Get_Minor_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Minor_Version (Self : Godot.GLTFState.GLTFState; Minor_Version : Integer);

   function Get_Copyright (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Copyright (Self : Godot.GLTFState.GLTFState; Copyright : Godot.GString);

   function Get_Glb_Data (Self : Godot.GLTFState.GLTFState) return Godot.PackedByteArray;

   procedure Set_Glb_Data (Self : Godot.GLTFState.GLTFState; Glb_Data : Godot.PackedByteArray);

   function Get_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState; Use_Named_Skin_Binds : Boolean);

   function Get_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Nodes (Self : Godot.GLTFState.GLTFState; Nodes : Godot.GArray);

   function Get_Buffers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Buffers (Self : Godot.GLTFState.GLTFState; Buffers : Godot.GArray);

   function Get_Buffer_Views (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Buffer_Views (Self : Godot.GLTFState.GLTFState; Buffer_Views : Godot.GArray);

   function Get_Accessors (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Accessors (Self : Godot.GLTFState.GLTFState; Accessors : Godot.GArray);

   function Get_Meshes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Meshes (Self : Godot.GLTFState.GLTFState; Meshes : Godot.GArray);

   function Get_Animation_Players_Count
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Integer;

   function Get_Animation_Player
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Godot.AnimationPlayer.AnimationPlayer'Class;

   function Get_Materials (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Materials (Self : Godot.GLTFState.GLTFState; Materials : Godot.GArray);

   function Get_Scene_Name (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Scene_Name (Self : Godot.GLTFState.GLTFState; Scene_Name : Godot.GString);

   function Get_Base_Path (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Base_Path (Self : Godot.GLTFState.GLTFState; Base_Path : Godot.GString);

   function Get_Filename (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   procedure Set_Filename (Self : Godot.GLTFState.GLTFState; Filename : Godot.GString);

   function Get_Root_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.PackedInt32Array;

   procedure Set_Root_Nodes (Self : Godot.GLTFState.GLTFState; Root_Nodes : Godot.PackedInt32Array);

   function Get_Textures (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Textures (Self : Godot.GLTFState.GLTFState; Textures : Godot.GArray);

   function Get_Texture_Samplers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Texture_Samplers (Self : Godot.GLTFState.GLTFState; Texture_Samplers : Godot.GArray);

   function Get_Images (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Images (Self : Godot.GLTFState.GLTFState; Images : Godot.GArray);

   function Get_Skins (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Skins (Self : Godot.GLTFState.GLTFState; Skins : Godot.GArray);

   function Get_Cameras (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Cameras (Self : Godot.GLTFState.GLTFState; Cameras : Godot.GArray);

   function Get_Lights (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Lights (Self : Godot.GLTFState.GLTFState; Lights : Godot.GArray);

   function Get_Unique_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Unique_Names (Self : Godot.GLTFState.GLTFState; Unique_Names : Godot.GArray);

   function Get_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState; Unique_Animation_Names : Godot.GArray);

   function Get_Skeletons (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Skeletons (Self : Godot.GLTFState.GLTFState; Skeletons : Godot.GArray);

   function Get_Create_Animations (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Create_Animations (Self : Godot.GLTFState.GLTFState; Create_Animations : Boolean);

   function Get_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState; Import_As_Skeleton_Bones : Boolean);

   function Get_Animations (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   procedure Set_Animations (Self : Godot.GLTFState.GLTFState; Animations : Godot.GArray);

   function Get_Scene_Node (Self : Godot.GLTFState.GLTFState; Gltf_Node_Index : Integer) return Godot.Node.Node'Class;

   function Get_Node_Index (Self : Godot.GLTFState.GLTFState; Scene_Node : Godot.Node.Node'Class) return Integer;

   function Get_Additional_Data
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.StringName) return Godot.Variant;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFState.GLTFState;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   function Get_Handle_Binary_Image_Mode
     (Self : Godot.GLTFState.GLTFState) return Godot.GLTFState.HandleBinaryImageMode;

   procedure Set_Handle_Binary_Image_Mode
     (Self   : Godot.GLTFState.GLTFState;
      Method : Godot.GLTFState.HandleBinaryImageMode);

   procedure Set_Bake_Fps (Self : Godot.GLTFState.GLTFState; Value : Long_Float);

   function Get_Bake_Fps (Self : Godot.GLTFState.GLTFState) return Long_Float;

   function Get_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState; Method : Integer);

   --  Make Extended, an Ada type derived from GLTFState, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level.
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFState.GLTFState with private;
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

end Godot.GLTFState;
