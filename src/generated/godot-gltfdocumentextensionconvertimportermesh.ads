--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.Callables;
with Godot.Classes;
with Godot.GLTFDocumentExtension;
with Godot.Global_Scope;
with Godot.Object;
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
      Import_Preflight :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Extensions : Godot.PackedStringArray)
          return Godot.Global_Scope.Error := null;
      Get_Supported_Extensions :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Parse_Node_Extensions :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Extensions : Godot.Dictionary)
          return Godot.Global_Scope.Error := null;
      Parse_Image_Data :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Image_Data : Godot.PackedByteArray;
           Mime_Type  : Godot.GString;
           Ret_Image  : Godot.Image.Image'Class)
          return Godot.Global_Scope.Error := null;
      Get_Image_File_Extension :
        access function
          (Self : in out Extended)
          return Godot.GString := null;
      Parse_Texture_Json :
        access function
          (Self             : in out Extended;
           State            : Godot.GLTFState.GLTFState'Class;
           Texture_Json     : Godot.Dictionary;
           Ret_Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class)
          return Godot.Global_Scope.Error := null;
      Import_Object_Model_Property :
        access function
          (Self               : in out Extended;
           State              : Godot.GLTFState.GLTFState'Class;
           Split_Json_Pointer : Godot.PackedStringArray;
           Partial_Paths      : Godot.GArray)
          return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := null;
      Import_Post_Parse :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      Import_Pre_Generate :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
      Generate_Scene_Node :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Gltf_Node    : Godot.GLTFNode.GLTFNode'Class;
           Scene_Parent : Godot.Node.Node'Class)
          return Godot.Node3D.Node3D'Class := null;
      Import_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      Import_Post :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      Export_Get_Property_List :
        access function
          (Self      : in out Extended;
           Root_Node : Godot.Node.Node'Class)
          return Godot.GArray := null;
      Export_Preflight :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      Convert_Scene_Node :
        access procedure
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Scene_Node : Godot.Node.Node'Class) := null;
      Export_Post_Convert :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class;
           Root  : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      Export_Preserialize :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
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
      Get_Saveable_Image_Formats :
        access function
          (Self : in out Extended)
          return Godot.PackedStringArray := null;
      Serialize_Image_To_Bytes :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           Image_Dict    : Godot.Dictionary;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.PackedByteArray := null;
      Save_Image_At_Path :
        access function
          (Self          : in out Extended;
           State         : Godot.GLTFState.GLTFState'Class;
           Image_Value   : Godot.Image.Image'Class;
           File_Path     : Godot.GString;
           Image_Format  : Godot.GString;
           Lossy_Quality : Float)
          return Godot.Global_Scope.Error := null;
      Serialize_Texture_Json :
        access function
          (Self         : in out Extended;
           State        : Godot.GLTFState.GLTFState'Class;
           Texture_Json : Godot.Dictionary;
           Gltf_Texture : Godot.GLTFTexture.GLTFTexture'Class;
           Image_Format : Godot.GString)
          return Godot.Global_Scope.Error := null;
      Export_Node :
        access function
          (Self       : in out Extended;
           State      : Godot.GLTFState.GLTFState'Class;
           Gltf_Node  : Godot.GLTFNode.GLTFNode'Class;
           Json       : Godot.Dictionary;
           Node_Value : Godot.Node.Node'Class)
          return Godot.Global_Scope.Error := null;
      Export_Post :
        access function
          (Self  : in out Extended;
           State : Godot.GLTFState.GLTFState'Class)
          return Godot.Global_Scope.Error := null;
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

      package Shared is new Godot.Classes (Extended, Name, "GLTFDocumentExtensionConvertImporterMesh", Runs_In_Editor,
        Notification);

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
      generic package Property renames Shared.Property;
      generic package Read_Only_Property renames Shared.Read_Only_Property;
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

   end Extension;

private

   --  Tell the runtime about this class, as the package elaborates.
   procedure Register;

end Godot.GLTFDocumentExtensionConvertImporterMesh;
