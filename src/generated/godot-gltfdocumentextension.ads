--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Resource;
with Godot.Signals;
limited with Godot.GLTFNode;
limited with Godot.GLTFObjectModelProperty;
limited with Godot.GLTFState;
limited with Godot.GLTFTexture;
limited with Godot.Image;
limited with Godot.Node;
limited with Godot.Node3D;

package Godot.GLTFDocumentExtension is

   --  GLTFDocument extension class.
   --
   --  Extends the functionality of the GLTFDocument class by allowing you to run arbitrary code at various
   --  stages of glTF import or export.
   --  To use, make a new class extending GLTFDocumentExtension, override any methods you need, make an instance
   --  of your class, and register it using GLTFDocument.Register_Gltf_Document_Extension.
   --  Note: All GLTFDocumentExtension classes are duplicated when beginning the import or export process. Except
   --  for configuration values, these classes must be stateless in order to function properly. If you need to
   --  store data, use the set_additional_data and get_additional_data methods in GLTFState or GLTFNode.
   type GLTFDocumentExtension is new Godot.Resource.Resource with null record;

   --  A new GLTFDocumentExtension, like GLTFDocumentExtension.new () in GDScript.
   function Create return GLTFDocumentExtension'Class;

   --  Make Extended, an Ada type derived from GLTFDocumentExtension, a new Godot class named Name. Give the
   --  procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out the others.
   --  Instantiate at library level, and call Register when your library initializes at the Scene level (on the
   --  main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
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
      --  Part of the import process. This method is run first, before all other parts of the import process.
      --  The return value is used to determine if this GLTFDocumentExtension instance should be used for
      --  importing a given glTF file. If OK, the import will use this GLTFDocumentExtension instance. If not
      --  overridden, OK is returned.
      Import_Preflight :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Extensions : Godot.PackedStringArray)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Preflight and before
      --  Parse_Node_Extensions.
      --  Returns an array of the glTF extensions supported by this GLTFDocumentExtension class. This is used
      --  to validate if a glTF file with required extensions can be loaded.
      Get_Supported_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Part of the import process. This method is run after Get_Supported_Extensions and before
      --  Import_Post_Parse.
      --  Runs when parsing the node extensions of a GLTFNode. This method can be used to process the
      --  extension JSON data into a format that can be used by Generate_Scene_Node. The return value should
      --  be a member of the Error enum.
      Parse_Node_Extensions :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Extensions : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Parse_Node_Extensions and before
      --  Parse_Texture_Json.
      --  Runs when parsing image data from a glTF file. The data could be sourced from a separate file, a
      --  URI, or a buffer, and then is passed as a byte array.
      Parse_Image_Data :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Image_Data : Godot.PackedByteArray;
           Mime_Type  : Godot.GString;
           Ret_Image  : Godot.Image.Image'Class)
          return Godot.Global_Scope.Error := null;
      --  Returns the file extension to use for saving image data into, for example, ".png". If defined, when
      --  this extension is used to handle images, and the images are saved to a separate file, the image
      --  bytes will be copied to a file with this extension. If this is set, there should be a
      --  ResourceImporter class able to import the file. If not defined or empty, Godot will save the image
      --  into a PNG file.
      Get_Image_File_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Part of the import process. This method is run after Parse_Image_Data and before
      --  Generate_Scene_Node.
      --  Runs when parsing the texture JSON from the glTF textures array. This can be used to set the source
      --  image index to use as the texture.
      Parse_Texture_Json :
        access function
          (Self             : in out Extended;
           State            : Godot.GLTFState.GLTFState'Class;
           Texture_Json     : Godot.Dictionary;
           Ret_Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. Allows GLTFDocumentExtension classes to provide mappings for JSON
      --  pointers to glTF properties, as defined by the glTF object model, to properties of nodes in the
      --  Godot scene tree.
      --  Returns a GLTFObjectModelProperty instance that defines how the property should be mapped. If your
      --  extension can't handle the property, return null or an instance without any NodePaths (see
      --  GLTFObjectModelProperty.Has_Node_Paths). You should use GLTFObjectModelProperty.Set_Types to set the
      --  types, and GLTFObjectModelProperty.Append_Path_To_Property function is useful for most simple cases.
      --  In many cases, Partial_Paths will contain the start of a path, allowing the extension to complete
      --  the path. For example, for /nodes/3/extensions/MY_ext/prop, Godot will pass you a NodePath that
      --  leads to node 3, so the GLTFDocumentExtension class only needs to resolve the last MY_ext/prop part
      --  of the path. In this example, the extension should check split.size() > 4 and split[0] == "nodes"
      --  and split[2] == "extensions" and split[3] == "MY_ext" at the start of the function to check if this
      --  JSON pointer applies to it, then it can use Partial_Paths and handle split[4].
      Import_Object_Model_Property :
        access function
          (Self               : in out Extended;
           State              : Godot.GLTFState.GLTFState'Class;
           Split_Json_Pointer : Godot.PackedStringArray;
           Partial_Paths      : Godot.GArray)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := null;
      --  Part of the import process. This method is run after Parse_Node_Extensions and before
      --  Import_Pre_Generate.
      --  This method can be used to modify any of the data imported so far after parsing each node, but
      --  before generating the scene or any of its nodes.
      Import_Post_Parse :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Post_Parse and before
      --  Generate_Scene_Node.
      --  This method can be used to modify or read from any of the processed data structures, before
      --  generating the nodes and then running the final per-node import step.
      Import_Pre_Generate :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Pre_Generate and before Import_Node.
      --  Runs when generating a Godot scene node from a GLTFNode. The returned node will be added to the
      --  scene tree. Multiple nodes can be generated in this step if they are added as a child of the
      --  returned node.
      --  Note: The Scene_Parent parameter may be null if this is the single root node.
      Generate_Scene_Node :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Gltf_Node    : Godot.GLTFNode.GLTFNode'Class;
           Scene_Parent : Godot.Node.Node'Class)
          return Godot.Node3D.Node3D'Class := null;
      --  Part of the import process. This method is run after Generate_Scene_Node and before Import_Post.
      --  This method can be used to make modifications to each of the generated Godot scene nodes.
      Import_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run last, after all other parts of the import process.
      --  This method can be used to modify the final Godot scene generated by the import process.
      Import_Post :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Runs prior to the export process. This method is run before Export_Preflight when exporting a scene
      --  from the editor, or it may not be run at all in other situations.
      --  Unlike the rest of the export methods, this does not run when calling a GLTFDocument's export
      --  methods in sequence with everything else, but rather runs before that entire process occurs,
      --  allowing configuration to occur beforehand, potentially minutes or hours in advance of
      --  Export_Preflight. This allows extensions to decide which properties to show in the editor export
      --  settings dialog based on the contents of the scene, hiding any settings that are not relevant for
      --  that scene. The Root_Node parameter may be null, in which case all properties should be shown.
      Export_Get_Property_List :
        access function
          (Self      : in out Extended;
           Root_Node : Godot.Node.Node'Class)
          return Godot.GArray := null;
      --  Part of the export process. This method is run first, before all other parts of the export process.
      --  The return value is used to determine if this GLTFDocumentExtension instance should be used for
      --  exporting a given glTF file. If OK, the export will use this GLTFDocumentExtension instance. If not
      --  overridden, OK is returned.
      Export_Preflight :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Export_Preflight and before
      --  Export_Post_Convert.
      --  Runs when converting the data from a Godot scene node. This method can be used to process the Godot
      --  scene node data into a format that can be used by Export_Node.
      Convert_Scene_Node :
        access procedure
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Scene_Node : Godot.Node.Node'Class) := null;
      --  Part of the export process. This method is run after Convert_Scene_Node and before
      --  Export_Preserialize.
      --  This method can be used to modify the converted node data structures before serialization with any
      --  additional data from the scene tree.
      Export_Post_Convert :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Export_Post_Convert and before
      --  Get_Saveable_Image_Formats.
      --  This method can be used to alter the state before performing serialization. It runs every time when
      --  generating a buffer with GLTFDocument.Generate_Buffer or writing to the file system with
      --  GLTFDocument.Write_To_Filesystem.
      Export_Preserialize :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. Allows GLTFDocumentExtension classes to provide mappings for properties
      --  of nodes in the Godot scene tree, to JSON pointers to glTF properties, as defined by the glTF object
      --  model.
      --  Returns a GLTFObjectModelProperty instance that defines how the property should be mapped. If your
      --  extension can't handle the property, return null or an instance without any JSON pointers (see
      --  GLTFObjectModelProperty.Has_Json_Pointers). You should use GLTFObjectModelProperty.Set_Types to set
      --  the types, and set the JSON pointer(s) using the GLTFObjectModelProperty.json_pointers property.
      --  The parameters provide context for the property, including the NodePath, the Godot node, the GLTF
      --  node index, and the target object. The Target_Object will be equal to Godot_Node if no sub-object
      --  can be found, otherwise it will point to a sub-object. For example, if the path is
      --  ^"A/B/C/MeshInstance3D:mesh:surface_0/material:emission_intensity", it will get the node, then the
      --  mesh, and then the material, so Target_Object will be the Material resource, and Target_Depth will
      --  be 2 because 2 levels were traversed to get to the target.
      Export_Object_Model_Property :
        access function
          (Self            : in out Extended;
           State           : Godot.GLTFState.GLTFState'Class;
           Node_Path       : Godot.NodePath;
           Godot_Node      : Godot.Node.Node'Class;
           Gltf_Node_Index : Integer;
           Target_Object   : Godot.Object.Object'Class;
           Target_Depth    : Integer)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := null;
      --  Part of the export process. This method is run after Convert_Scene_Node and before Export_Node.
      --  Returns an array of the image formats that can be saved/exported by this extension. This extension
      --  will only be selected as the image exporter if the GLTFDocument's GLTFDocument.image_format is in
      --  this array. If this GLTFDocumentExtension is selected as the image exporter, one of the
      --  Save_Image_At_Path or Serialize_Image_To_Bytes methods will run next, otherwise Export_Node will run
      --  next. If the format name contains "Lossy", the lossy quality slider will be displayed.
      Get_Saveable_Image_Formats :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Part of the export process. This method is run after Get_Saveable_Image_Formats and before
      --  Serialize_Texture_Json.
      --  This method is run when embedding images in the glTF file. When images are saved separately,
      --  Save_Image_At_Path runs instead. Note that these methods only run when this GLTFDocumentExtension is
      --  selected as the image exporter.
      --  This method must set the image MIME type in the Image_Dict with the "mimeType" key. For example, for
      --  a PNG image, it would be set to "image/png". The return value must be a PackedByteArray containing
      --  the image data.
      Serialize_Image_To_Bytes :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           Image_Dict    : Godot.Dictionary;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.PackedByteArray := null;
      --  Part of the export process. This method is run after Get_Saveable_Image_Formats and before
      --  Serialize_Texture_Json.
      --  This method is run when saving images separately from the glTF file. When images are embedded,
      --  Serialize_Image_To_Bytes runs instead. Note that these methods only run when this
      --  GLTFDocumentExtension is selected as the image exporter.
      Save_Image_At_Path :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           File_Path     : Godot.GString;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Save_Image_At_Path or Serialize_Image_To_Bytes,
      --  and before Export_Node. Note that this method only runs when this GLTFDocumentExtension is selected
      --  as the image exporter.
      --  This method can be used to set up the extensions for the texture JSON by editing Texture_Json. The
      --  extension must also be added as used extension with GLTFState.Add_Used_Extension, be sure to set
      --  required to true if you are not providing a fallback.
      Serialize_Texture_Json :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Texture_Json : Godot.Dictionary;
           Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class;
           Image_Format : Godot.GString)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Get_Saveable_Image_Formats and before
      --  Export_Post. If this GLTFDocumentExtension is used for exporting images, this runs after
      --  Serialize_Texture_Json.
      --  This method can be used to modify the final JSON of each node. Data should be primarily stored in
      --  Gltf_Node prior to serializing the JSON, but the original Godot Node is also provided if available.
      --  Node may be null if not available, such as when exporting glTF data not generated from a Godot
      --  scene.
      Export_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run last, after all other parts of the export process.
      --  This method can be used to modify the final JSON of the generated glTF file.
      Export_Post :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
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
        (Extended, Name, "GLTFDocumentExtension", Runs_In_Editor, Notification, Is_Abstract, Is_Virtual, Icon, Image,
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

end Godot.GLTFDocumentExtension;
