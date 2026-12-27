--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
with Interfaces;
limited with Godot.GLTFDocumentExtension;
limited with Godot.GLTFObjectModelProperty;
limited with Godot.GLTFState;
limited with Godot.Node;

package Godot.GLTFDocument is

   --  Class for importing and exporting glTF files in and out of Godot.
   --
   --  GLTFDocument supports reading data from a glTF file, buffer, or Godot scene. This data can then be written
   --  to the filesystem, buffer, or used to create a Godot scene.
   --  All of the data in a glTF scene is stored in the GLTFState class. GLTFDocument processes state objects,
   --  but does not contain any scene data itself. GLTFDocument has member variables to store export
   --  configuration settings such as the image format, but is otherwise stateless. Multiple scenes can be
   --  processed with the same settings using the same GLTFDocument object and different GLTFState objects.
   --  GLTFDocument can be extended with arbitrary functionality by extending the GLTFDocumentExtension class and
   --  registering it with GLTFDocument via Register_Gltf_Document_Extension. This allows for custom data to be
   --  imported and exported.
   type GLTFDocument is new Godot.Resource.Resource with null record;

   type RootNodeMode is
      --  Treat the Godot scene's root node as the root node of the glTF file, and mark it as the single root
      --  node via the GODOT_single_root glTF extension. This will be parsed the same as
      --  ROOT_NODE_MODE_KEEP_ROOT if the implementation does not support GODOT_single_root.
     (ROOT_NODE_MODE_SINGLE_ROOT,
      --  Treat the Godot scene's root node as the root node of the glTF file, but do not mark it as anything
      --  special. An extra root node will be generated when importing into Godot. This uses only vanilla glTF
      --  features. This is equivalent to the behavior in Godot 4.1 and earlier.
      ROOT_NODE_MODE_KEEP_ROOT,
      --  Treat the Godot scene's root node as the name of the glTF scene, and add all of its children as root
      --  nodes of the glTF file. This uses only vanilla glTF features. This avoids an extra root node, but
      --  only the name of the Godot scene's root node will be preserved, as it will not be saved as a node.
      ROOT_NODE_MODE_MULTI_ROOT);
   for RootNodeMode use
     (ROOT_NODE_MODE_SINGLE_ROOT => 0,
      ROOT_NODE_MODE_KEEP_ROOT => 1,
      ROOT_NODE_MODE_MULTI_ROOT => 2);
   for RootNodeMode'Size use 64;

   type TextureMapMode is
      --  Import the texture maps in the glTF file as they are, without trying to fit them into specific
      --  texture slots suitable for Godot's built-in materials. This may be desirable if using the glTF file
      --  with custom shaders, but may not display correctly with Godot's built-in materials. This is
      --  equivalent to the behavior in Godot 4.6 and earlier.
     (TEXTURE_MAP_MODE_DO_NOT_REMAP,
      --  Import the texture maps in the glTF file remapped to the most suitable texture slots based on
      --  Godot's StandardMaterial3D class. This is the default behavior.
      TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL);
   for TextureMapMode use
     (TEXTURE_MAP_MODE_DO_NOT_REMAP => 0,
      TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL => 1);
   for TextureMapMode'Size use 64;

   type VisibilityMode is
      --  If the scene contains any non-visible nodes, include them, mark them as non-visible with
      --  KHR_node_visibility, and require that importers respect their non-visibility. Downside: If the
      --  importer does not support KHR_node_visibility, the file cannot be imported.
     (VISIBILITY_MODE_INCLUDE_REQUIRED,
      --  If the scene contains any non-visible nodes, include them, mark them as non-visible with
      --  KHR_node_visibility, and do not impose any requirements on importers. Downside: If the importer does
      --  not support KHR_node_visibility, invisible objects will be visible.
      VISIBILITY_MODE_INCLUDE_OPTIONAL,
      --  If the scene contains any non-visible nodes, do not include them in the export. This is the same as
      --  the behavior in Godot 4.4 and earlier. Downside: Invisible nodes will not exist in the exported
      --  file.
      VISIBILITY_MODE_EXCLUDE);
   for VisibilityMode use
     (VISIBILITY_MODE_INCLUDE_REQUIRED => 0,
      VISIBILITY_MODE_INCLUDE_OPTIONAL => 1,
      VISIBILITY_MODE_EXCLUDE => 2);
   for VisibilityMode'Size use 64;

   type ImportFlags is new Interfaces.Unsigned_64;
   --  If true, generate vertex tangents using Mikktspace (http://www.mikktspace.com/) if the input meshes don't
   --  have tangent data. When possible, it's recommended to let the 3D modeling software generate tangents on
   --  export instead of relying on this option. Tangents are required for correct display of normal and height
   --  maps, along with any material/shader features that require tangents.
   --  If you don't need material features that require tangents, disabling this can reduce output file size and
   --  speed up importing if the source 3D file doesn't contain tangents.
   IMPORT_FLAG_GENERATE_TANGENT_ARRAYS        : constant ImportFlags := 8;
   --  If checked, use named Skins for animation. The MeshInstance3D node contains 3 properties of relevance
   --  here: a skeleton NodePath pointing to the Skeleton3D node (usually ..), a mesh, and a skin:
   --  - The Skeleton3D node contains a list of bones with names, their pose and rest, a name, and a parent bone.
   --  - The mesh is all of the raw vertex data needed to display a mesh. In terms of the mesh, it knows how
   --  vertices are weight-painted and uses some internal numbering often imported from 3D modeling software.
   --  - The skin contains the information necessary to bind this mesh onto this Skeleton3D. For each of the
   --  internal bone IDs chosen by the 3D modeling software, it contains two things. Firstly, a matrix known as
   --  the Bind Pose Matrix, Inverse Bind Matrix, or IBM for short. Secondly, the Skin contains each bone's name
   --  (if this flag is enabled), or the bone's index within the Skeleton3D list (if this flag is disabled).
   --  Together, this information is enough to tell Godot how to use the bone poses in the Skeleton3D node to
   --  render the mesh from each MeshInstance3D. Note that each MeshInstance3D may share binds, as is common in
   --  models exported from Blender, or each MeshInstance3D may use a separate Skin object, as is common in
   --  models exported from other tools such as Maya.
   IMPORT_FLAG_USE_NAMED_SKIN_BINDS           : constant ImportFlags := 16;
   --  Ignore meshes and materials on import. When importing a scene as an AnimationLibrary, this flag is always
   --  enabled.
   IMPORT_FLAG_DISCARD_MESHES_AND_MATERIALS   : constant ImportFlags := 32;
   --  If true, mesh compression will not be used. Consider enabling if you notice blocky artifacts in your mesh
   --  normals or UVs, or if you have meshes that are larger than a few thousand meters in each direction.
   IMPORT_FLAG_FORCE_DISABLE_MESH_COMPRESSION : constant ImportFlags := 64;

   --  A new GLTFDocument, like GLTFDocument.new () in GDScript.
   function Create return GLTFDocument'Class;

   --  The user-friendly name of the export image format. This is used when exporting the glTF file, including
   --  writing to a file and writing to a byte array.
   --  By default, Godot allows the following options: "None", "PNG", "JPEG", "Lossless WebP", and "Lossy WebP".
   --  Support for more image formats can be added in GLTFDocumentExtension classes. A single extension class can
   --  provide multiple options for the specific format to use, or even an option that uses multiple formats at
   --  once.
   procedure Set_Image_Format (Self : Godot.GLTFDocument.GLTFDocument; Image_Format : Godot.GString);

   --  The user-friendly name of the export image format. This is used when exporting the glTF file, including
   --  writing to a file and writing to a byte array.
   --  By default, Godot allows the following options: "None", "PNG", "JPEG", "Lossless WebP", and "Lossy WebP".
   --  Support for more image formats can be added in GLTFDocumentExtension classes. A single extension class can
   --  provide multiple options for the specific format to use, or even an option that uses multiple formats at
   --  once.
   function Get_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString;

   --  If image_format is a lossy image format, this determines the lossy quality of the image. On a range of 0.0
   --  to 1.0, where 0.0 is the lowest quality and 1.0 is the highest quality. A lossy quality of 1.0 is not the
   --  same as lossless.
   procedure Set_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument; Lossy_Quality : Float);

   --  If image_format is a lossy image format, this determines the lossy quality of the image. On a range of 0.0
   --  to 1.0, where 0.0 is the lowest quality and 1.0 is the highest quality. A lossy quality of 1.0 is not the
   --  same as lossless.
   function Get_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float;

   --  The user-friendly name of the fallback image format. This is used when exporting the glTF file, including
   --  writing to a file and writing to a byte array.
   --  This property may only be one of "None", "PNG", or "JPEG", and is only used when the image_format is not
   --  one of "None", "PNG", or "JPEG". If having multiple extension image formats is desired, that can be done
   --  using a GLTFDocumentExtension class - this property only covers the use case of providing a base glTF
   --  fallback image when using a custom image format.
   procedure Set_Fallback_Image_Format
     (Self                  : Godot.GLTFDocument.GLTFDocument;
      Fallback_Image_Format : Godot.GString);

   --  The user-friendly name of the fallback image format. This is used when exporting the glTF file, including
   --  writing to a file and writing to a byte array.
   --  This property may only be one of "None", "PNG", or "JPEG", and is only used when the image_format is not
   --  one of "None", "PNG", or "JPEG". If having multiple extension image formats is desired, that can be done
   --  using a GLTFDocumentExtension class - this property only covers the use case of providing a base glTF
   --  fallback image when using a custom image format.
   function Get_Fallback_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString;

   --  The quality of the fallback image, if any. For PNG files, this downscales the image on both dimensions by
   --  this factor. For JPEG files, this is the lossy quality of the image. A low value is recommended, since
   --  including multiple high quality images in a glTF file defeats the file size gains of using a more
   --  efficient image format.
   procedure Set_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument; Fallback_Image_Quality : Float);

   --  The quality of the fallback image, if any. For PNG files, this downscales the image on both dimensions by
   --  this factor. For JPEG files, this is the lossy quality of the image. A low value is recommended, since
   --  including multiple high quality images in a glTF file defeats the file size gains of using a more
   --  efficient image format.
   function Get_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float;

   --  How to process the root node during export. The default and recommended value is
   --  ROOT_NODE_MODE_SINGLE_ROOT.
   --  Note: Regardless of how the glTF file is exported, when importing, the root node type and name can be
   --  overridden in the scene import settings tab.
   procedure Set_Root_Node_Mode
     (Self           : Godot.GLTFDocument.GLTFDocument;
      Root_Node_Mode : Godot.GLTFDocument.RootNodeMode);

   --  How to process the root node during export. The default and recommended value is
   --  ROOT_NODE_MODE_SINGLE_ROOT.
   --  Note: Regardless of how the glTF file is exported, when importing, the root node type and name can be
   --  overridden in the scene import settings tab.
   function Get_Root_Node_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.RootNodeMode;

   --  How to handle texture maps during import. The default and recommended value is
   --  TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL, which automatically remaps from glTF's flexible texture map
   --  system to the more specific texture map slots in Godot's StandardMaterial3D class. Alternatively,
   --  TEXTURE_MAP_MODE_DO_NOT_REMAP can be used to preserve the original texture maps from the glTF file, which
   --  may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's
   --  built-in materials.
   procedure Set_Texture_Map_Mode
     (Self             : Godot.GLTFDocument.GLTFDocument;
      Texture_Map_Mode : Godot.GLTFDocument.TextureMapMode);

   --  How to handle texture maps during import. The default and recommended value is
   --  TEXTURE_MAP_MODE_REMAP_TO_STANDARD_MATERIAL, which automatically remaps from glTF's flexible texture map
   --  system to the more specific texture map slots in Godot's StandardMaterial3D class. Alternatively,
   --  TEXTURE_MAP_MODE_DO_NOT_REMAP can be used to preserve the original texture maps from the glTF file, which
   --  may be desirable if using the glTF file with custom shaders, but may not display correctly with Godot's
   --  built-in materials.
   function Get_Texture_Map_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.TextureMapMode;

   --  How to deal with node visibility during export. This setting does nothing if all nodes are visible. The
   --  default and recommended value is VISIBILITY_MODE_INCLUDE_REQUIRED, which uses the KHR_node_visibility
   --  extension.
   procedure Set_Visibility_Mode
     (Self            : Godot.GLTFDocument.GLTFDocument;
      Visibility_Mode : Godot.GLTFDocument.VisibilityMode);

   --  How to deal with node visibility during export. This setting does nothing if all nodes are visible. The
   --  default and recommended value is VISIBILITY_MODE_INCLUDE_REQUIRED, which uses the KHR_node_visibility
   --  extension.
   function Get_Visibility_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.VisibilityMode;

   --  Takes a path to a glTF file and imports the data at that file path to the given GLTFState object through
   --  the State parameter.
   --  Note: The Base_Path tells Append_From_File where to find dependencies and can be empty.
   function Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "") return Godot.Global_Scope.Error;

   --  Append_From_File, raising Godot_Error unless the result is OK.
   procedure Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "");

   --  Takes a PackedByteArray defining a glTF and imports the data to the given GLTFState object through the
   --  State parameter.
   --  Note: The Base_Path tells Append_From_Buffer where to find dependencies and can be empty.
   function Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Append_From_Buffer, raising Godot_Error unless the result is OK.
   procedure Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0);

   --  Takes a Godot Engine scene node and exports it and its descendants to the given GLTFState object through
   --  the State parameter.
   function Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error;

   --  Append_From_Scene, raising Godot_Error unless the result is OK.
   procedure Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0);

   --  Takes a GLTFState object through the State parameter and returns a Godot Engine scene node.
   --  The Bake_Fps parameter overrides the bake_fps in State.
   function Generate_Scene
     (Self                    : Godot.GLTFDocument.GLTFDocument;
      State                   : Godot.GLTFState.GLTFState'Class;
      Bake_Fps                : Float := 30.0;
      Trimming                : Boolean := False;
      Remove_Immutable_Tracks : Boolean := True) return Godot.Node.Node'Class;

   --  Takes a GLTFState object through the State parameter and returns a glTF PackedByteArray.
   function Generate_Buffer
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray;

   --  Takes a GLTFState object through the State parameter and writes a glTF file to the filesystem.
   --  Note: The extension of the glTF file determines if it is a .glb binary file or a .gltf text file.
   function Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString) return Godot.Global_Scope.Error;

   --  Write_To_Filesystem, raising Godot_Error unless the result is OK.
   procedure Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString);

   --  Determines a mapping between the given glTF Object Model Json_Pointer and the corresponding Godot node
   --  path(s) in the generated Godot scene. The details of this mapping are returned in a
   --  GLTFObjectModelProperty object. Additional mappings can be supplied via the
   --  GLTFDocumentExtension.Export_Object_Model_Property callback method.
   function Import_Object_Model_Property
     (State        : Godot.GLTFState.GLTFState'Class;
      Json_Pointer : Godot.GString) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;

   --  Determines a mapping between the given Godot Node_Path and the corresponding glTF Object Model JSON
   --  pointer(s) in the generated glTF file. The details of this mapping are returned in a
   --  GLTFObjectModelProperty object. Additional mappings can be supplied via the
   --  GLTFDocumentExtension.Import_Object_Model_Property callback method.
   function Export_Object_Model_Property
     (State           : Godot.GLTFState.GLTFState'Class;
      Node_Path       : Godot.NodePath;
      Godot_Node      : Godot.Node.Node'Class;
      Gltf_Node_Index : Integer) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;

   --  Registers the given GLTFDocumentExtension instance with GLTFDocument. If First_Priority is true, this
   --  extension will be run first. Otherwise, it will be run last.
   --  Note: Like GLTFDocument itself, all GLTFDocumentExtension classes must be stateless in order to function
   --  properly. If you need to store data, use the set_additional_data and get_additional_data methods in
   --  GLTFState or GLTFNode.
   procedure Register_Gltf_Document_Extension
     (Extension      : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class;
      First_Priority : Boolean := False);

   --  Unregisters the given GLTFDocumentExtension instance.
   procedure Unregister_Gltf_Document_Extension (Extension : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class);

   --  Returns a list of all support glTF extensions, including extensions supported directly by the engine, and
   --  extensions supported by user plugins registering GLTFDocumentExtension classes.
   --  Note: If this method is run before a GLTFDocumentExtension is registered, its extensions won't be included
   --  in the list. Be sure to only run this method after all extensions are registered. If you run this when the
   --  engine starts, consider waiting a frame before calling this method to ensure all extensions are
   --  registered.
   function Get_Supported_Gltf_Extensions return Godot.PackedStringArray;

   --  Make Extended, an Ada type derived from GLTFDocument, a new Godot class named Name. Give the procedures
   --  that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others. Instantiate at
   --  library level, and call Register when your library initializes at the Scene level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFDocument.GLTFDocument with private;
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
        (Extended, Name, "GLTFDocument", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFDocument;
