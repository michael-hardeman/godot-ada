--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.AnimationPlayer;
limited with Godot.GLTFNode;
limited with Godot.Node;

package Godot.GLTFState is

   --  Represents all data of a glTF file.
   --
   --  Contains all nodes and resources of a glTF file. This is used by GLTFDocument as data storage, which
   --  allows GLTFDocument and all GLTFDocumentExtension classes to remain stateless.
   --  GLTFState can be populated by GLTFDocument reading a file or by converting a Godot scene. Then the data
   --  can either be used to create a Godot scene or save to a glTF file. The code that converts to/from a Godot
   --  scene can be intercepted at arbitrary points by GLTFDocumentExtension classes. This allows for custom data
   --  to be stored in the glTF file or for custom data to be converted to/from Godot nodes.
   type GLTFState is new Godot.Resource.Resource with null record;

   --  Discards all embedded textures and uses untextured materials.
   HANDLE_BINARY_DISCARD_TEXTURES : constant := 0;
   --  Extracts embedded textures to be reimported and compressed. Editor only. Acts as uncompressed at runtime.
   HANDLE_BINARY_EXTRACT_TEXTURES : constant := 1;
   --  Embeds textures VRAM compressed with Basis Universal into the generated scene.
   HANDLE_BINARY_EMBED_AS_BASISU : constant := 2;
   --  Embeds textures compressed losslessly into the generated scene, matching old behavior.
   HANDLE_BINARY_EMBED_AS_UNCOMPRESSED : constant := 3;

   type HandleBinaryImageMode is
      --  When importing a glTF file with embedded binary images, discards all images and uses untextured
      --  materials in their place. Images stored as separate files in the res:// folder are not affected by
      --  this; those will be used as Godot imported them.
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES,
      --  When importing a glTF file with embedded binary images, extracts them and saves them to their own
      --  files. This allows the image to be imported by Godot's image importer, which can then have their
      --  import options customized by the user, including optionally compressing the image to VRAM texture
      --  formats.
      --  This will save the images' bytes exactly as-is, without recompression. For image formats supplied by
      --  glTF extensions, the file will have a filename ending with the file extension supplied by
      --  GLTFDocumentExtension.Get_Image_File_Extension of the extension class.
      --  Note: This option is editor-only. At runtime, this acts the same as
      --  HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED.
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES,
      --  When importing a glTF file with embedded binary images, embeds textures VRAM compressed with Basis
      --  Universal into the generated scene. Images stored as separate files in the res:// folder are not
      --  affected by this; those will be used as Godot imported them.
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU,
      --  When importing a glTF file with embedded binary images, embeds textures compressed losslessly into
      --  the generated scene. Images stored as separate files in the res:// folder are not affected by this;
      --  those will be used as Godot imported them.
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED);
   for HandleBinaryImageMode use
     (HANDLE_BINARY_IMAGE_MODE_DISCARD_TEXTURES => 0,
      HANDLE_BINARY_IMAGE_MODE_EXTRACT_TEXTURES => 1,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_BASISU => 2,
      HANDLE_BINARY_IMAGE_MODE_EMBED_AS_UNCOMPRESSED => 3);
   for HandleBinaryImageMode'Size use 64;

   --  A new GLTFState, like GLTFState.new () in GDScript.
   function Create return GLTFState'Class;

   --  Appends an extension to the list of extensions used by this glTF file during serialization. If Required is
   --  true, the extension will also be added to the list of required extensions. Do not run this in
   --  GLTFDocumentExtension.Export_Post, as that stage is too late to add extensions. The final list is sorted
   --  alphabetically.
   procedure Add_Used_Extension
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.GString;
      Required       : Boolean);

   --  Appends the given byte array Data to the buffers and creates a GLTFBufferView for it. The index of the
   --  destination GLTFBufferView is returned. If Deduplication is true, the buffers are first searched for
   --  duplicate data, otherwise new bytes are always appended.
   function Append_Data_To_Buffers
     (Self          : Godot.GLTFState.GLTFState;
      Data          : Godot.PackedByteArray;
      Deduplication : Boolean) return Integer;

   --  Appends the given GLTFNode to the state, and returns its new index. This can be used to export one Godot
   --  node as multiple glTF nodes, or inject new glTF nodes at import time. On import, this must be called
   --  before GLTFDocumentExtension.Generate_Scene_Node finishes for the parent node. On export, this must be
   --  called before GLTFDocumentExtension.Export_Node runs for the parent node.
   --  The Godot_Scene_Node parameter is the Godot scene node that corresponds to this glTF node. This is highly
   --  recommended to be set to a valid node, but may be null if there is no corresponding Godot scene node. One
   --  Godot scene node may be used for multiple glTF nodes, so if exporting multiple glTF nodes for one Godot
   --  scene node, use the same Godot scene node for each.
   --  The Parent_Node_Index parameter is the index of the parent GLTFNode in the state. If -1, the node will be
   --  a root node, otherwise the new node will be added to the parent's list of children. The index will also be
   --  written to the GLTFNode.parent property of the new node.
   function Append_Gltf_Node
     (Self              : Godot.GLTFState.GLTFState;
      Gltf_Node         : Godot.GLTFNode.GLTFNode'Class;
      Godot_Scene_Node  : Godot.Node.Node'Class;
      Parent_Node_Index : Integer) return Integer;

   --  The original raw JSON document corresponding to this GLTFState.
   function Get_Json (Self : Godot.GLTFState.GLTFState) return Godot.Dictionary;

   --  The original raw JSON document corresponding to this GLTFState.
   procedure Set_Json (Self : Godot.GLTFState.GLTFState; Json : Godot.Dictionary);

   function Get_Major_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Major_Version (Self : Godot.GLTFState.GLTFState; Major_Version : Integer);

   function Get_Minor_Version (Self : Godot.GLTFState.GLTFState) return Integer;

   procedure Set_Minor_Version (Self : Godot.GLTFState.GLTFState; Minor_Version : Integer);

   --  The copyright string in the asset header of the glTF file. This is set during import if present and export
   --  if non-empty. See the glTF asset header documentation for more information.
   function Get_Copyright (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   --  The copyright string in the asset header of the glTF file. This is set during import if present and export
   --  if non-empty. See the glTF asset header documentation for more information.
   procedure Set_Copyright (Self : Godot.GLTFState.GLTFState; Copyright : Godot.GString);

   --  The binary buffer attached to a .glb file.
   function Get_Glb_Data (Self : Godot.GLTFState.GLTFState) return Godot.PackedByteArray;

   --  The binary buffer attached to a .glb file.
   procedure Set_Glb_Data (Self : Godot.GLTFState.GLTFState; Glb_Data : Godot.PackedByteArray);

   function Get_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState; Use_Named_Skin_Binds : Boolean);

   --  Returns an array of all GLTFNodes in the glTF file. These are the nodes that GLTFNode.children and
   --  root_nodes refer to. This includes nodes that may not be generated in the Godot scene, or nodes that may
   --  generate multiple Godot scene nodes.
   --  Godot types: the result is Array[GLTFNode].
   function Get_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFNodes in the state. These are the nodes that GLTFNode.children and root_nodes refer to. Some
   --  of the nodes set here may not be generated in the Godot scene, or may generate multiple Godot scene nodes.
   --  Godot types: Nodes is Array[GLTFNode].
   procedure Set_Nodes (Self : Godot.GLTFState.GLTFState; Nodes : Godot.GArray);

   --  Godot types: the result is Array[PackedByteArray].
   function Get_Buffers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Buffers is Array[PackedByteArray].
   procedure Set_Buffers (Self : Godot.GLTFState.GLTFState; Buffers : Godot.GArray);

   --  Godot types: the result is Array[GLTFBufferView].
   function Get_Buffer_Views (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Buffer_Views is Array[GLTFBufferView].
   procedure Set_Buffer_Views (Self : Godot.GLTFState.GLTFState; Buffer_Views : Godot.GArray);

   --  Godot types: the result is Array[GLTFAccessor].
   function Get_Accessors (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Accessors is Array[GLTFAccessor].
   procedure Set_Accessors (Self : Godot.GLTFState.GLTFState; Accessors : Godot.GArray);

   --  Returns an array of all GLTFMeshes in the glTF file. These are the meshes that the GLTFNode.mesh index
   --  refers to.
   --  Godot types: the result is Array[GLTFMesh].
   function Get_Meshes (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFMeshes in the state. These are the meshes that the GLTFNode.mesh index refers to.
   --  Godot types: Meshes is Array[GLTFMesh].
   procedure Set_Meshes (Self : Godot.GLTFState.GLTFState; Meshes : Godot.GArray);

   --  Returns the number of AnimationPlayer nodes in this GLTFState. These nodes are only used during the export
   --  process when converting Godot AnimationPlayer nodes to glTF animations.
   function Get_Animation_Players_Count
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Integer;

   --  Returns the AnimationPlayer node with the given index. These nodes are only used during the export process
   --  when converting Godot AnimationPlayer nodes to glTF animations.
   function Get_Animation_Player
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Godot.AnimationPlayer.AnimationPlayer'Class;

   --  Godot types: the result is Array[Material].
   function Get_Materials (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Materials is Array[Material].
   procedure Set_Materials (Self : Godot.GLTFState.GLTFState; Materials : Godot.GArray);

   --  The name of the scene. When importing, if not specified, this will be the file name. When exporting, if
   --  specified, the scene name will be saved to the glTF file.
   function Get_Scene_Name (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   --  The name of the scene. When importing, if not specified, this will be the file name. When exporting, if
   --  specified, the scene name will be saved to the glTF file.
   procedure Set_Scene_Name (Self : Godot.GLTFState.GLTFState; Scene_Name : Godot.GString);

   --  The folder path associated with this glTF data. This is used to find other files the glTF file references,
   --  like images or binary buffers. This will be set during import when appending from a file, and will be set
   --  during export when writing to a file.
   function Get_Base_Path (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   --  The folder path associated with this glTF data. This is used to find other files the glTF file references,
   --  like images or binary buffers. This will be set during import when appending from a file, and will be set
   --  during export when writing to a file.
   procedure Set_Base_Path (Self : Godot.GLTFState.GLTFState; Base_Path : Godot.GString);

   --  The file name associated with this glTF data. If it ends with .gltf, this is text-based glTF, otherwise
   --  this is binary GLB. This will be set during import when appending from a file, and will be set during
   --  export when writing to a file. If writing to a buffer, this will be an empty string.
   function Get_Filename (Self : Godot.GLTFState.GLTFState) return Godot.GString;

   --  The file name associated with this glTF data. If it ends with .gltf, this is text-based glTF, otherwise
   --  this is binary GLB. This will be set during import when appending from a file, and will be set during
   --  export when writing to a file. If writing to a buffer, this will be an empty string.
   procedure Set_Filename (Self : Godot.GLTFState.GLTFState; Filename : Godot.GString);

   --  The root nodes of the glTF file. Typically, a glTF file will only have one scene, and therefore one root
   --  node. However, a glTF file may have multiple scenes and therefore multiple root nodes, which will be
   --  generated as siblings of each other and as children of the root node of the generated Godot scene.
   function Get_Root_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.PackedInt32Array;

   --  The root nodes of the glTF file. Typically, a glTF file will only have one scene, and therefore one root
   --  node. However, a glTF file may have multiple scenes and therefore multiple root nodes, which will be
   --  generated as siblings of each other and as children of the root node of the generated Godot scene.
   procedure Set_Root_Nodes (Self : Godot.GLTFState.GLTFState; Root_Nodes : Godot.PackedInt32Array);

   --  Godot types: the result is Array[GLTFTexture].
   function Get_Textures (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Godot types: Textures is Array[GLTFTexture].
   procedure Set_Textures (Self : Godot.GLTFState.GLTFState; Textures : Godot.GArray);

   --  Retrieves the array of texture samplers that are used by the textures contained in the glTF.
   --  Godot types: the result is Array[GLTFTextureSampler].
   function Get_Texture_Samplers (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the array of texture samplers that are used by the textures contained in the glTF.
   --  Godot types: Texture_Samplers is Array[GLTFTextureSampler].
   procedure Set_Texture_Samplers (Self : Godot.GLTFState.GLTFState; Texture_Samplers : Godot.GArray);

   --  Gets the images of the glTF file as an array of Texture2Ds. These are the images that the
   --  GLTFTexture.src_image index refers to.
   --  Godot types: the result is Array[Texture2D].
   function Get_Images (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the images in the state stored as an array of Texture2Ds. This can be used during export. These are
   --  the images that the GLTFTexture.src_image index refers to.
   --  Godot types: Images is Array[Texture2D].
   procedure Set_Images (Self : Godot.GLTFState.GLTFState; Images : Godot.GArray);

   --  Returns an array of all GLTFSkins in the glTF file. These are the skins that the GLTFNode.skin index
   --  refers to.
   --  Godot types: the result is Array[GLTFSkin].
   function Get_Skins (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFSkins in the state. These are the skins that the GLTFNode.skin index refers to.
   --  Godot types: Skins is Array[GLTFSkin].
   procedure Set_Skins (Self : Godot.GLTFState.GLTFState; Skins : Godot.GArray);

   --  Returns an array of all GLTFCameras in the glTF file. These are the cameras that the GLTFNode.camera index
   --  refers to.
   --  Godot types: the result is Array[GLTFCamera].
   function Get_Cameras (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFCameras in the state. These are the cameras that the GLTFNode.camera index refers to.
   --  Godot types: Cameras is Array[GLTFCamera].
   procedure Set_Cameras (Self : Godot.GLTFState.GLTFState; Cameras : Godot.GArray);

   --  Returns an array of all GLTFLights in the glTF file. These are the lights that the GLTFNode.light index
   --  refers to.
   --  Godot types: the result is Array[GLTFLight].
   function Get_Lights (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFLights in the state. These are the lights that the GLTFNode.light index refers to.
   --  Godot types: Lights is Array[GLTFLight].
   procedure Set_Lights (Self : Godot.GLTFState.GLTFState; Lights : Godot.GArray);

   --  Returns an array of unique node names. This is used in both the import process and export process.
   --  Godot types: the result is Array[String].
   function Get_Unique_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the unique node names in the state. This is used in both the import process and export process.
   --  Godot types: Unique_Names is Array[String].
   procedure Set_Unique_Names (Self : Godot.GLTFState.GLTFState; Unique_Names : Godot.GArray);

   --  Returns an array of unique animation names. This is only used during the import process.
   --  Godot types: the result is Array[String].
   function Get_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the unique animation names in the state. This is only used during the import process.
   --  Godot types: Unique_Animation_Names is Array[String].
   procedure Set_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState; Unique_Animation_Names : Godot.GArray);

   --  Returns an array of all GLTFSkeletons in the glTF file. These are the skeletons that the GLTFNode.skeleton
   --  index refers to.
   --  Godot types: the result is Array[GLTFSkeleton].
   function Get_Skeletons (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFSkeletons in the state. These are the skeletons that the GLTFNode.skeleton index refers to.
   --  Godot types: Skeletons is Array[GLTFSkeleton].
   procedure Set_Skeletons (Self : Godot.GLTFState.GLTFState; Skeletons : Godot.GArray);

   function Get_Create_Animations (Self : Godot.GLTFState.GLTFState) return Boolean;

   procedure Set_Create_Animations (Self : Godot.GLTFState.GLTFState; Create_Animations : Boolean);

   --  If true, forces all GLTFNodes in the document to be bones of a single Skeleton3D Godot node.
   function Get_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState) return Boolean;

   --  If true, forces all GLTFNodes in the document to be bones of a single Skeleton3D Godot node.
   procedure Set_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState; Import_As_Skeleton_Bones : Boolean);

   --  Returns an array of all GLTFAnimations in the glTF file. When importing, these will be generated as
   --  animations in an AnimationPlayer node. When exporting, these will be generated from Godot AnimationPlayer
   --  nodes.
   --  Godot types: the result is Array[GLTFAnimation].
   function Get_Animations (Self : Godot.GLTFState.GLTFState) return Godot.GArray;

   --  Sets the GLTFAnimations in the state. When importing, these will be generated as animations in an
   --  AnimationPlayer node. When exporting, these will be generated from Godot AnimationPlayer nodes.
   --  Godot types: Animations is Array[GLTFAnimation].
   procedure Set_Animations (Self : Godot.GLTFState.GLTFState; Animations : Godot.GArray);

   --  Returns the Godot scene node that corresponds to the same index as the GLTFNode it was generated from.
   --  This is the inverse of Get_Node_Index. Useful during the import process.
   --  Note: Not every GLTFNode will have a scene node generated, and not every generated scene node will have a
   --  corresponding GLTFNode. If there is no scene node for this GLTFNode index, null is returned.
   function Get_Scene_Node (Self : Godot.GLTFState.GLTFState; Gltf_Node_Index : Integer) return Godot.Node.Node'Class;

   --  Returns the index of the GLTFNode corresponding to this Godot scene node. This is the inverse of
   --  Get_Scene_Node. Useful during the export process.
   --  Note: Not every Godot scene node will have a corresponding GLTFNode, and not every GLTFNode will have a
   --  scene node generated. If there is no GLTFNode index for this scene node, -1 is returned.
   function Get_Node_Index (Self : Godot.GLTFState.GLTFState; Scene_Node : Godot.Node.Node'Class) return Integer;

   --  Gets additional arbitrary data in this GLTFState instance. This can be used to keep per-file state data in
   --  GLTFDocumentExtension classes, which is important because they are stateless.
   --  The argument should be the GLTFDocumentExtension name (does not have to match the extension name in the
   --  glTF file), and the return value can be anything you set. If nothing was set, the return value is null.
   function Get_Additional_Data
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.StringName) return Godot.Variant;

   --  Sets additional arbitrary data in this GLTFState instance. This can be used to keep per-file state data in
   --  GLTFDocumentExtension classes, which is important because they are stateless.
   --  The first argument should be the GLTFDocumentExtension name (does not have to match the extension name in
   --  the glTF file), and the second argument can be anything you want.
   procedure Set_Additional_Data
     (Self            : Godot.GLTFState.GLTFState;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant);

   --  When importing a glTF file with unimported raw binary images embedded inside of binary blob buffers, in
   --  data URIs, or separate files not imported by Godot, this controls how the images are handled. Images can
   --  be discarded, saved as separate files, or embedded in the scene lossily or losslessly. See
   --  HandleBinaryImageMode for options.
   --  This property does nothing for image files in the res:// folder imported by Godot, as those are handled by
   --  Godot's image importer directly, and then the Godot scene generated from the glTF file will use the images
   --  as Godot imported them.
   function Get_Handle_Binary_Image_Mode
     (Self : Godot.GLTFState.GLTFState) return Godot.GLTFState.HandleBinaryImageMode;

   --  When importing a glTF file with unimported raw binary images embedded inside of binary blob buffers, in
   --  data URIs, or separate files not imported by Godot, this controls how the images are handled. Images can
   --  be discarded, saved as separate files, or embedded in the scene lossily or losslessly. See
   --  HandleBinaryImageMode for options.
   --  This property does nothing for image files in the res:// folder imported by Godot, as those are handled by
   --  Godot's image importer directly, and then the Godot scene generated from the glTF file will use the images
   --  as Godot imported them.
   procedure Set_Handle_Binary_Image_Mode
     (Self   : Godot.GLTFState.GLTFState;
      Method : Godot.GLTFState.HandleBinaryImageMode);

   --  The baking fps of the animation for either import or export.
   procedure Set_Bake_Fps (Self : Godot.GLTFState.GLTFState; Value : Long_Float);

   --  The baking fps of the animation for either import or export.
   function Get_Bake_Fps (Self : Godot.GLTFState.GLTFState) return Long_Float;

   --  Deprecated untyped alias for handle_binary_image_mode. When importing a glTF file with unimported raw
   --  binary images embedded inside of binary blob buffers, in data URIs, or separate files not imported by
   --  Godot, this controls how the images are handled.
   function Get_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState) return Integer;

   --  Deprecated untyped alias for handle_binary_image_mode. When importing a glTF file with unimported raw
   --  binary images embedded inside of binary blob buffers, in data URIs, or separate files not imported by
   --  Godot, this controls how the images are handled.
   procedure Set_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState; Method : Integer);

   --  Make Extended, an Ada type derived from GLTFState, a new Godot class named Name. Give the procedures that
   --  override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFState.GLTFState with private;
      Name : Standard.String;
      Runs_In_Editor : Boolean := False;
      --  Every notification the object receives, as _notification in GDScript: What is one of the
      --  NOTIFICATION_ constants of this class and its ancestors, such as NOTIFICATION_READY.
      Notification : access procedure (Self : in out Extended; What : Integer) := null;
      --  The class options and object callbacks below are documented in Godot.Classes.
      Is_Abstract : Boolean := False;
      Is_Virtual : Boolean := False;
      Icon : Standard.String := "";
      Image : access function (Self : Extended) return Standard.String := null;
      Revert_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Validate_Property : access procedure
        (Self : Extended; Property : Standard.String; Usage : in out Godot.Global_Scope.PropertyUsageFlags)
        := null;
      Get_Property : access function
        (Self : Extended; Property : Standard.String; Value : out Godot.Variant) return Boolean := null;
      Set_Property : access function
        (Self : in out Extended; Property : Standard.String; Value : Godot.Variant) return Boolean := null;
      Property_List : access function (Self : Extended) return Godot.Properties.Property_List := null;
      --  Override this method to customize the newly duplicated resource created from
      --  PackedScene.Instantiate, if the original's resource_local_to_scene is set to true. (Godot's
      --  _setup_local_to_scene; in full: Godot.Resource.Extension)
      Setup_Local_To_Scene :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to return a custom RID when Get_Rid is called. (Godot's _get_rid; in full:
      --  Godot.Resource.Extension)
      Get_Rid :
        access function
          (Self : in out Extended)
          return Godot.RID := null;
      --  For resources that store state in non-exported properties, such as via Object.Validate_Property or
      --  Object.Get_Property_List, this method must be implemented to clear them. (Godot's _reset_state; in
      --  full: Godot.Resource.Extension)
      Reset_State :
        access procedure
          (Self : in out Extended) := null;
      --  Override this method to execute additional logic after Set_Path_Cache is called on this object.
      --  (Godot's _set_path_cache; in full: Godot.Resource.Extension)
      Set_Path_Cache :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := null;
   package Extension is

      package Shared is new Godot.Classes
        (Extended, Name, "GLTFState", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
         Revert_Property, Validate_Property, Get_Property, Set_Property, Property_List);

      --  Make the class known to Godot, with the overrides given and every method, property and signal
      --  instantiated so far.
      procedure Register;

      --  Methods, properties and signals: see Godot.Classes, which documents them.
      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) renames Shared.Add_Signal;
      subtype Method is Shared.Method;
      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable
        renames Shared.To_Callable;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      subtype Function_Method is Shared.Function_Method;
      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) renames Shared.Add_Static_Method;
      subtype Getter is Shared.Getter;
      subtype Setter is Shared.Setter;
      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT)
        renames Shared.Add_Property;
      function Get (Item : Godot.Wrapper'Class) return access Extended renames Shared.Get;
      procedure Add_Constant
        (Constant_Name : Standard.String;
         Value         : Long_Long_Integer;
         Enum_Name     : Standard.String := "";
         Bitfield      : Boolean := False) renames Shared.Add_Constant;
      procedure Add_Group (Group_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Group;
      procedure Add_Subgroup (Subgroup_Name : Standard.String; Prefix : Standard.String := "")
        renames Shared.Add_Subgroup;
      procedure Add_Editor_Plugin renames Shared.Add_Editor_Plugin;

      --  Typed properties of common types, added by plain calls after Register (see Godot.Classes.Typed).
      package Booleans is new Shared.Typed (Boolean, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Integers is new Shared.Typed
        (Long_Long_Integer, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Floats is new Shared.Typed (Long_Float, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Strings is new Shared.Typed
        (Standard.String, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector2s is new Shared.Typed
        (Godot.Vector2, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);
      package Vector3s is new Shared.Typed
        (Godot.Vector3, Godot.To_Variant, Godot.From_Variant, Godot.Kind_Of);

      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
      generic package Indexed_Property renames Shared.Indexed_Property;
      generic package Typed renames Shared.Typed;
      generic package Enumeration renames Shared.Enumeration;
      generic package Group renames Shared.Group;
      generic package Subgroup renames Shared.Subgroup;
      generic package Function_0 renames Shared.Function_0;
      generic package Function_1 renames Shared.Function_1;
      generic package Function_2 renames Shared.Function_2;
      generic package Function_3 renames Shared.Function_3;
      generic package Function_4 renames Shared.Function_4;
      generic package Procedure_0 renames Shared.Procedure_0;
      generic package Procedure_1 renames Shared.Procedure_1;
      generic package Procedure_2 renames Shared.Procedure_2;
      generic package Procedure_3 renames Shared.Procedure_3;
      generic package Procedure_4 renames Shared.Procedure_4;
      generic package Signal_0 renames Shared.Signal_0;
      generic package Signal_1 renames Shared.Signal_1;
      generic package Signal_2 renames Shared.Signal_2;
      generic package Signal_3 renames Shared.Signal_3;
      generic package Signal_4 renames Shared.Signal_4;
      generic package Script_Procedure_0 renames Shared.Script_Procedure_0;
      generic package Script_Procedure_1 renames Shared.Script_Procedure_1;
      generic package Script_Procedure_2 renames Shared.Script_Procedure_2;
      generic package Script_Procedure_3 renames Shared.Script_Procedure_3;
      generic package Script_Procedure_4 renames Shared.Script_Procedure_4;
      generic package Script_Function_0 renames Shared.Script_Function_0;
      generic package Script_Function_1 renames Shared.Script_Function_1;
      generic package Script_Function_2 renames Shared.Script_Function_2;
      generic package Script_Function_3 renames Shared.Script_Function_3;
      generic package Script_Function_4 renames Shared.Script_Function_4;

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFState;
