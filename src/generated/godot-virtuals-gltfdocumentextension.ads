--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GLTFDocumentExtension;
with Godot.GLTFNode;
with Godot.GLTFObjectModelProperty;
with Godot.GLTFState;
with Godot.GLTFTexture;
with Godot.Global_Scope;
with Godot.Image;
with Godot.Node;
with Godot.Node3D;
with Godot.Object;
with System;

--  Calls from the engine to the Ada procedures overriding the virtual methods of GLTFDocumentExtension.
package Godot.Virtuals.GLTFDocumentExtension is

   pragma Warnings (Off, "unit*is not referenced");

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Extensions : Godot.PackedStringArray)
          return Godot.Global_Scope.Error;
   procedure Import_Preflight (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Supported_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Extensions : Godot.Dictionary)
          return Godot.Global_Scope.Error;
   procedure Parse_Node_Extensions (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Image_Data : Godot.PackedByteArray;
           Mime_Type  : Godot.GString;
           Ret_Image  : Godot.Image.Image'Class)
          return Godot.Global_Scope.Error;
   procedure Parse_Image_Data (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.GString;
   procedure Get_Image_File_Extension (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self             : in out Extended;
           State            : Godot.GLTFState.GLTFState'Class;
           Texture_Json     : Godot.Dictionary;
           Ret_Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class)
          return Godot.Global_Scope.Error;
   procedure Parse_Texture_Json (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self               : in out Extended;
           State              : Godot.GLTFState.GLTFState'Class;
           Split_Json_Pointer : Godot.PackedStringArray;
           Partial_Paths      : Godot.GArray)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;
   procedure Import_Object_Model_Property (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error;
   procedure Import_Post_Parse (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error;
   procedure Import_Pre_Generate (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Gltf_Node    : Godot.GLTFNode.GLTFNode'Class;
           Scene_Parent : Godot.Node.Node'Class)
          return Godot.Node3D.Node3D'Class;
   procedure Generate_Scene_Node (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error;
   procedure Import_Node (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error;
   procedure Import_Post (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self      : in out Extended;
           Root_Node : Godot.Node.Node'Class)
          return Godot.GArray;
   procedure Export_Get_Property_List (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error;
   procedure Export_Preflight (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access procedure
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Scene_Node : Godot.Node.Node'Class);
   procedure Convert_Scene_Node (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error;
   procedure Export_Post_Convert (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error;
   procedure Export_Preserialize (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self            : in out Extended;
           State           : Godot.GLTFState.GLTFState'Class;
           Node_Path       : Godot.NodePath;
           Godot_Node      : Godot.Node.Node'Class;
           Gltf_Node_Index : Integer;
           Target_Object   : Godot.Object.Object'Class;
           Target_Depth    : Integer)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class;
   procedure Export_Object_Model_Property (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray;
   procedure Get_Saveable_Image_Formats (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           Image_Dict    : Godot.Dictionary;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.PackedByteArray;
   procedure Serialize_Image_To_Bytes (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           File_Path     : Godot.GString;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.Global_Scope.Error;
   procedure Save_Image_At_Path (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Texture_Json : Godot.Dictionary;
           Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class;
           Image_Format : Godot.GString)
          return Godot.Global_Scope.Error;
   procedure Serialize_Texture_Json (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error;
   procedure Export_Node (Instance, Arguments, Result : System.Address);

   generic
      type Extended is new Godot.GLTFDocumentExtension.GLTFDocumentExtension with private;
      Callback :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error;
   procedure Export_Post (Instance, Arguments, Result : System.Address);

end Godot.Virtuals.GLTFDocumentExtension;
