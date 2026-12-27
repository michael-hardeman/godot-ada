--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GLTFDocumentExtension;
with Godot.Global_Scope;
with Godot.Object;
with Godot.Properties;
with Godot.Signals;
limited with Godot.GLTFNode;
limited with Godot.GLTFObjectModelProperty;
limited with Godot.GLTFState;
limited with Godot.GLTFTexture;
limited with Godot.Image;
limited with Godot.Node;
limited with Godot.Node3D;

package Godot.GLTFDocumentExtensionConvertImporterMesh is

   type GLTFDocumentExtensionConvertImporterMesh is new Godot.GLTFDocumentExtension.GLTFDocumentExtension
     with null record;

   --  A new GLTFDocumentExtensionConvertImporterMesh, like GLTFDocumentExtensionConvertImporterMesh.new () in GDScript.
   function Create return GLTFDocumentExtensionConvertImporterMesh'Class;

   --  Make Extended, an Ada type derived from GLTFDocumentExtensionConvertImporterMesh, a new Godot class named
   --  Name. Give the procedures that override Godot's virtual methods (Ready => My_Ready'Access...); leave out
   --  the others. Instantiate at library level, and call Register when your library initializes at the Scene
   --  level (on the main thread).
   --  Runs_In_Editor: run the class's code in the editor too, as GDScript's @tool does.
   generic
      type Extended is new Godot.GLTFDocumentExtensionConvertImporterMesh.GLTFDocumentExtensionConvertImporterMesh
        with private;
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
      --  (Godot's _import_preflight; in full: Godot.GLTFDocumentExtension.Extension)
      Import_Preflight :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Extensions : Godot.PackedStringArray)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Preflight and before
      --  Parse_Node_Extensions. (Godot's _get_supported_extensions; in full:
      --  Godot.GLTFDocumentExtension.Extension)
      Get_Supported_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Part of the import process. This method is run after Get_Supported_Extensions and before
      --  Import_Post_Parse. (Godot's _parse_node_extensions; in full: Godot.GLTFDocumentExtension.Extension)
      Parse_Node_Extensions :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Extensions : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Parse_Node_Extensions and before
      --  Parse_Texture_Json. (Godot's _parse_image_data; in full: Godot.GLTFDocumentExtension.Extension)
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
      --  into a PNG file. (Godot's _get_image_file_extension; in full: Godot.GLTFDocumentExtension.Extension)
      Get_Image_File_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      --  Part of the import process. This method is run after Parse_Image_Data and before
      --  Generate_Scene_Node. (Godot's _parse_texture_json; in full: Godot.GLTFDocumentExtension.Extension)
      Parse_Texture_Json :
        access function
          (Self             : in out Extended;
           State            : Godot.GLTFState.GLTFState'Class;
           Texture_Json     : Godot.Dictionary;
           Ret_Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. Allows GLTFDocumentExtension classes to provide mappings for JSON
      --  pointers to glTF properties, as defined by the glTF object model, to properties of nodes in the
      --  Godot scene tree. (Godot's _import_object_model_property; in full:
      --  Godot.GLTFDocumentExtension.Extension)
      Import_Object_Model_Property :
        access function
          (Self               : in out Extended;
           State              : Godot.GLTFState.GLTFState'Class;
           Split_Json_Pointer : Godot.PackedStringArray;
           Partial_Paths      : Godot.GArray)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := null;
      --  Part of the import process. This method is run after Parse_Node_Extensions and before
      --  Import_Pre_Generate. (Godot's _import_post_parse; in full: Godot.GLTFDocumentExtension.Extension)
      Import_Post_Parse :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Post_Parse and before
      --  Generate_Scene_Node. (Godot's _import_pre_generate; in full: Godot.GLTFDocumentExtension.Extension)
      Import_Pre_Generate :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run after Import_Pre_Generate and before Import_Node.
      --  (Godot's _generate_scene_node; in full: Godot.GLTFDocumentExtension.Extension)
      Generate_Scene_Node :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Gltf_Node    : Godot.GLTFNode.GLTFNode'Class;
           Scene_Parent : Godot.Node.Node'Class)
          return Godot.Node3D.Node3D'Class := null;
      --  Part of the import process. This method is run after Generate_Scene_Node and before Import_Post.
      --  (Godot's _import_node; in full: Godot.GLTFDocumentExtension.Extension)
      Import_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the import process. This method is run last, after all other parts of the import process.
      --  (Godot's _import_post; in full: Godot.GLTFDocumentExtension.Extension)
      Import_Post :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Runs prior to the export process. This method is run before Export_Preflight when exporting a scene
      --  from the editor, or it may not be run at all in other situations. (Godot's
      --  _export_get_property_list; in full: Godot.GLTFDocumentExtension.Extension)
      Export_Get_Property_List :
        access function
          (Self      : in out Extended;
           Root_Node : Godot.Node.Node'Class)
          return Godot.GArray := null;
      --  Part of the export process. This method is run first, before all other parts of the export process.
      --  (Godot's _export_preflight; in full: Godot.GLTFDocumentExtension.Extension)
      Export_Preflight :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Export_Preflight and before
      --  Export_Post_Convert. (Godot's _convert_scene_node; in full: Godot.GLTFDocumentExtension.Extension)
      Convert_Scene_Node :
        access procedure
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Scene_Node : Godot.Node.Node'Class) := null;
      --  Part of the export process. This method is run after Convert_Scene_Node and before
      --  Export_Preserialize. (Godot's _export_post_convert; in full: Godot.GLTFDocumentExtension.Extension)
      Export_Post_Convert :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run after Export_Post_Convert and before
      --  Get_Saveable_Image_Formats. (Godot's _export_preserialize; in full:
      --  Godot.GLTFDocumentExtension.Extension)
      Export_Preserialize :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. Allows GLTFDocumentExtension classes to provide mappings for properties
      --  of nodes in the Godot scene tree, to JSON pointers to glTF properties, as defined by the glTF object
      --  model. (Godot's _export_object_model_property; in full: Godot.GLTFDocumentExtension.Extension)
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
      --  (Godot's _get_saveable_image_formats; in full: Godot.GLTFDocumentExtension.Extension)
      Get_Saveable_Image_Formats :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      --  Part of the export process. This method is run after Get_Saveable_Image_Formats and before
      --  Serialize_Texture_Json. (Godot's _serialize_image_to_bytes; in full:
      --  Godot.GLTFDocumentExtension.Extension)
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
      --  Serialize_Texture_Json. (Godot's _save_image_at_path; in full:
      --  Godot.GLTFDocumentExtension.Extension)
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
      --  as the image exporter. (Godot's _serialize_texture_json; in full:
      --  Godot.GLTFDocumentExtension.Extension)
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
      --  Serialize_Texture_Json. (Godot's _export_node; in full: Godot.GLTFDocumentExtension.Extension)
      Export_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      --  Part of the export process. This method is run last, after all other parts of the export process.
      --  (Godot's _export_post; in full: Godot.GLTFDocumentExtension.Extension)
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
        (Extended, Name, "GLTFDocumentExtensionConvertImporterMesh", Runs_In_Editor, Notification, Is_Abstract,
          Is_Virtual, Icon, Image,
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

end Godot.GLTFDocumentExtensionConvertImporterMesh;
