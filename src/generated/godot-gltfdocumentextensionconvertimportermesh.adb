--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GLTFNode;
with Godot.GLTFObjectModelProperty;
with Godot.GLTFState;
with Godot.GLTFTexture;
with Godot.Image;
with Godot.Node;
with Godot.Node3D;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.GLTFDocumentExtension;
with Godot.Virtuals.Resource;

package body Godot.GLTFDocumentExtensionConvertImporterMesh is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFDocumentExtensionConvertImporterMesh.GLTFDocumentExtensionConvertImporterMesh do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFDocumentExtensionConvertImporterMesh'Class is
   begin
      return GLTFDocumentExtensionConvertImporterMesh'Class (Runtime.Construct_Object
        ("GLTFDocumentExtensionConvertImporterMesh", GLTFDocumentExtensionConvertImporterMesh'Tag));
   end Create;

   package body Extension is

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Import_Preflight_Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Extensions : Godot.PackedStringArray)
          return Godot.Global_Scope.Error := Import_Preflight;
      procedure Import_Preflight_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Preflight
          (Extended, Import_Preflight_Callback);
      Get_Supported_Extensions_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Supported_Extensions;
      procedure Get_Supported_Extensions_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Get_Supported_Extensions
          (Extended, Get_Supported_Extensions_Callback);
      Parse_Node_Extensions_Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Extensions : Godot.Dictionary)
          return Godot.Global_Scope.Error := Parse_Node_Extensions;
      procedure Parse_Node_Extensions_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Parse_Node_Extensions
          (Extended, Parse_Node_Extensions_Callback);
      Parse_Image_Data_Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Image_Data : Godot.PackedByteArray;
           Mime_Type  : Godot.GString;
           Ret_Image  : Godot.Image.Image'Class)
          return Godot.Global_Scope.Error := Parse_Image_Data;
      procedure Parse_Image_Data_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Parse_Image_Data
          (Extended, Parse_Image_Data_Callback);
      Get_Image_File_Extension_Callback :
        access function
          (Self : in out Extended)
          return Godot.GString := Get_Image_File_Extension;
      procedure Get_Image_File_Extension_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Get_Image_File_Extension
          (Extended, Get_Image_File_Extension_Callback);
      Parse_Texture_Json_Callback :
        access function
          (Self             : in out Extended;
           State            : Godot.GLTFState.GLTFState'Class;
           Texture_Json     : Godot.Dictionary;
           Ret_Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class)
          return Godot.Global_Scope.Error := Parse_Texture_Json;
      procedure Parse_Texture_Json_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Parse_Texture_Json
          (Extended, Parse_Texture_Json_Callback);
      Import_Object_Model_Property_Callback :
        access function
          (Self               : in out Extended;
           State              : Godot.GLTFState.GLTFState'Class;
           Split_Json_Pointer : Godot.PackedStringArray;
           Partial_Paths      : Godot.GArray)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := Import_Object_Model_Property;
      procedure Import_Object_Model_Property_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Object_Model_Property
          (Extended, Import_Object_Model_Property_Callback);
      Import_Post_Parse_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := Import_Post_Parse;
      procedure Import_Post_Parse_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Post_Parse
          (Extended, Import_Post_Parse_Callback);
      Import_Pre_Generate_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := Import_Pre_Generate;
      procedure Import_Pre_Generate_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Pre_Generate
          (Extended, Import_Pre_Generate_Callback);
      Generate_Scene_Node_Callback :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Gltf_Node    : Godot.GLTFNode.GLTFNode'Class;
           Scene_Parent : Godot.Node.Node'Class)
          return Godot.Node3D.Node3D'Class := Generate_Scene_Node;
      procedure Generate_Scene_Node_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Generate_Scene_Node
          (Extended, Generate_Scene_Node_Callback);
      Import_Node_Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := Import_Node;
      procedure Import_Node_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Node
          (Extended, Import_Node_Callback);
      Import_Post_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := Import_Post;
      procedure Import_Post_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Import_Post
          (Extended, Import_Post_Callback);
      Export_Get_Property_List_Callback :
        access function
          (Self      : in out Extended;
           Root_Node : Godot.Node.Node'Class)
          return Godot.GArray := Export_Get_Property_List;
      procedure Export_Get_Property_List_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Get_Property_List
          (Extended, Export_Get_Property_List_Callback);
      Export_Preflight_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := Export_Preflight;
      procedure Export_Preflight_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Preflight
          (Extended, Export_Preflight_Callback);
      Convert_Scene_Node_Callback :
        access procedure
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Scene_Node : Godot.Node.Node'Class) := Convert_Scene_Node;
      procedure Convert_Scene_Node_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Convert_Scene_Node
          (Extended, Convert_Scene_Node_Callback);
      Export_Post_Convert_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := Export_Post_Convert;
      procedure Export_Post_Convert_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Post_Convert
          (Extended, Export_Post_Convert_Callback);
      Export_Preserialize_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := Export_Preserialize;
      procedure Export_Preserialize_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Preserialize
          (Extended, Export_Preserialize_Callback);
      Export_Object_Model_Property_Callback :
        access function
          (Self            : in out Extended;
           State           : Godot.GLTFState.GLTFState'Class;
           Node_Path       : Godot.NodePath;
           Godot_Node      : Godot.Node.Node'Class;
           Gltf_Node_Index : Integer;
           Target_Object   : Godot.Object.Object'Class;
           Target_Depth    : Integer)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := Export_Object_Model_Property;
      procedure Export_Object_Model_Property_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Object_Model_Property
          (Extended, Export_Object_Model_Property_Callback);
      Get_Saveable_Image_Formats_Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := Get_Saveable_Image_Formats;
      procedure Get_Saveable_Image_Formats_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Get_Saveable_Image_Formats
          (Extended, Get_Saveable_Image_Formats_Callback);
      Serialize_Image_To_Bytes_Callback :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           Image_Dict    : Godot.Dictionary;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.PackedByteArray := Serialize_Image_To_Bytes;
      procedure Serialize_Image_To_Bytes_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Serialize_Image_To_Bytes
          (Extended, Serialize_Image_To_Bytes_Callback);
      Save_Image_At_Path_Callback :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           File_Path     : Godot.GString;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.Global_Scope.Error := Save_Image_At_Path;
      procedure Save_Image_At_Path_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Save_Image_At_Path
          (Extended, Save_Image_At_Path_Callback);
      Serialize_Texture_Json_Callback :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Texture_Json : Godot.Dictionary;
           Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class;
           Image_Format : Godot.GString)
          return Godot.Global_Scope.Error := Serialize_Texture_Json;
      procedure Serialize_Texture_Json_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Serialize_Texture_Json
          (Extended, Serialize_Texture_Json_Callback);
      Export_Node_Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := Export_Node;
      procedure Export_Node_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Node
          (Extended, Export_Node_Callback);
      Export_Post_Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := Export_Post;
      procedure Export_Post_Thunk
        is new Godot.Virtuals.GLTFDocumentExtension.Export_Post
          (Extended, Export_Post_Callback);
      Setup_Local_To_Scene_Callback :
        access procedure
          (Self : in out Extended) := Setup_Local_To_Scene;
      procedure Setup_Local_To_Scene_Thunk
        is new Godot.Virtuals.Resource.Setup_Local_To_Scene
          (Extended, Setup_Local_To_Scene_Callback);
      Get_Rid_Callback :
        access function
          (Self : in out Extended)
          return Godot.RID := Get_Rid;
      procedure Get_Rid_Thunk
        is new Godot.Virtuals.Resource.Get_Rid
          (Extended, Get_Rid_Callback);
      Reset_State_Callback :
        access procedure
          (Self : in out Extended) := Reset_State;
      procedure Reset_State_Thunk
        is new Godot.Virtuals.Resource.Reset_State
          (Extended, Reset_State_Callback);
      Set_Path_Cache_Callback :
        access procedure
          (Self : in out Extended;
           Path : Godot.GString) := Set_Path_Cache;
      procedure Set_Path_Cache_Thunk
        is new Godot.Virtuals.Resource.Set_Path_Cache
          (Extended, Set_Path_Cache_Callback);
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Register is
      begin
         Shared.Start_Class;
         if Import_Preflight /= null then
            Shared.Add_Virtual ("_import_preflight", Import_Preflight_Thunk'Unrestricted_Access);
         end if;
         if Get_Supported_Extensions /= null then
            Shared.Add_Virtual ("_get_supported_extensions", Get_Supported_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Parse_Node_Extensions /= null then
            Shared.Add_Virtual ("_parse_node_extensions", Parse_Node_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Parse_Image_Data /= null then
            Shared.Add_Virtual ("_parse_image_data", Parse_Image_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Image_File_Extension /= null then
            Shared.Add_Virtual ("_get_image_file_extension", Get_Image_File_Extension_Thunk'Unrestricted_Access);
         end if;
         if Parse_Texture_Json /= null then
            Shared.Add_Virtual ("_parse_texture_json", Parse_Texture_Json_Thunk'Unrestricted_Access);
         end if;
         if Import_Object_Model_Property /= null then
            Shared.Add_Virtual ("_import_object_model_property",
              Import_Object_Model_Property_Thunk'Unrestricted_Access);
         end if;
         if Import_Post_Parse /= null then
            Shared.Add_Virtual ("_import_post_parse", Import_Post_Parse_Thunk'Unrestricted_Access);
         end if;
         if Import_Pre_Generate /= null then
            Shared.Add_Virtual ("_import_pre_generate", Import_Pre_Generate_Thunk'Unrestricted_Access);
         end if;
         if Generate_Scene_Node /= null then
            Shared.Add_Virtual ("_generate_scene_node", Generate_Scene_Node_Thunk'Unrestricted_Access);
         end if;
         if Import_Node /= null then
            Shared.Add_Virtual ("_import_node", Import_Node_Thunk'Unrestricted_Access);
         end if;
         if Import_Post /= null then
            Shared.Add_Virtual ("_import_post", Import_Post_Thunk'Unrestricted_Access);
         end if;
         if Export_Get_Property_List /= null then
            Shared.Add_Virtual ("_export_get_property_list", Export_Get_Property_List_Thunk'Unrestricted_Access);
         end if;
         if Export_Preflight /= null then
            Shared.Add_Virtual ("_export_preflight", Export_Preflight_Thunk'Unrestricted_Access);
         end if;
         if Convert_Scene_Node /= null then
            Shared.Add_Virtual ("_convert_scene_node", Convert_Scene_Node_Thunk'Unrestricted_Access);
         end if;
         if Export_Post_Convert /= null then
            Shared.Add_Virtual ("_export_post_convert", Export_Post_Convert_Thunk'Unrestricted_Access);
         end if;
         if Export_Preserialize /= null then
            Shared.Add_Virtual ("_export_preserialize", Export_Preserialize_Thunk'Unrestricted_Access);
         end if;
         if Export_Object_Model_Property /= null then
            Shared.Add_Virtual ("_export_object_model_property",
              Export_Object_Model_Property_Thunk'Unrestricted_Access);
         end if;
         if Get_Saveable_Image_Formats /= null then
            Shared.Add_Virtual ("_get_saveable_image_formats", Get_Saveable_Image_Formats_Thunk'Unrestricted_Access);
         end if;
         if Serialize_Image_To_Bytes /= null then
            Shared.Add_Virtual ("_serialize_image_to_bytes", Serialize_Image_To_Bytes_Thunk'Unrestricted_Access);
         end if;
         if Save_Image_At_Path /= null then
            Shared.Add_Virtual ("_save_image_at_path", Save_Image_At_Path_Thunk'Unrestricted_Access);
         end if;
         if Serialize_Texture_Json /= null then
            Shared.Add_Virtual ("_serialize_texture_json", Serialize_Texture_Json_Thunk'Unrestricted_Access);
         end if;
         if Export_Node /= null then
            Shared.Add_Virtual ("_export_node", Export_Node_Thunk'Unrestricted_Access);
         end if;
         if Export_Post /= null then
            Shared.Add_Virtual ("_export_post", Export_Post_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Shared.Add_Virtual ("_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Shared.Add_Virtual ("_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Shared.Add_Virtual ("_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Shared.Add_Virtual ("_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         Shared.Finish_Class;
      end Register;

   end Extension;

   procedure Register is
   begin
      Runtime.Register_Class ("GLTFDocumentExtensionConvertImporterMesh",
        Godot.GLTFDocumentExtensionConvertImporterMesh.GLTFDocumentExtensionConvertImporterMesh'Tag, Make'Access,
        Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFDocumentExtensionConvertImporterMesh;
