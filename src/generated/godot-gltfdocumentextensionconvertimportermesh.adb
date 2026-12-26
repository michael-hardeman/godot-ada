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
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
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

      package Conversions is new System.Address_To_Access_Conversions (Extended);
      procedure Deallocate is new Ada.Unchecked_Deallocation (Extended, Conversions.Object_Pointer);

      Class : Registry.Class_Access;

      --  The typed generics' registrations, run by Register; or at once, for one instantiated after it.
      type Registration is access procedure;
      type Queued;
      type Queued_Access is access Queued;
      type Queued is record
         Run  : Registration;
         Next : Queued_Access;
      end record;
      First_Queued, Last_Queued : Queued_Access;

      procedure Enqueue (Run : Registration) is
         Item : constant Queued_Access := new Queued'(Run => Run, Next => null);
      begin
         if Last_Queued = null then
            First_Queued := Item;
         else
            Last_Queued.Next := Item;
         end if;
         Last_Queued := Item;
         if Registry."/=" (Class, null) then
            Run.all;
         end if;
      end Enqueue;

      procedure Run_Queued is
         Item : Queued_Access := First_Queued;
      begin
         while Item /= null loop
            Item.Run.all;
            Item := Item.Next;
         end loop;
      end Run_Queued;

      function New_Instance (Object : System.Address) return System.Address is
         Instance : constant Conversions.Object_Pointer := new Extended;
      begin
         Godot.Wrapper (Instance.all).Handle := Object;
         return Conversions.To_Address (Instance);
      end New_Instance;

      pragma Warnings (Off, "*is not modified, could be declared constant");
      Notification_Callback : access procedure (Self : in out Extended; What : Integer) := Notification;
      pragma Warnings (On, "*is not modified, could be declared constant");

      procedure Notify (Instance : System.Address; What : Integer) is
      begin
         Notification_Callback (Conversions.To_Pointer (Instance).all, What);
      end Notify;

      procedure Free_Instance (Instance : System.Address) is
         Pointer : Conversions.Object_Pointer := Conversions.To_Pointer (Instance);
      begin
         Godot.Wrapper (Pointer.all).Handle := System.Null_Address;
         Deallocate (Pointer);
      end Free_Instance;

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
         Class := Registry.New_Class (Name, "GLTFDocumentExtensionConvertImporterMesh",
           New_Instance'Unrestricted_Access, Free_Instance'Unrestricted_Access, Runs_In_Editor);
         if Import_Preflight /= null then
            Registry.Add_Virtual (Class, "_import_preflight", Import_Preflight_Thunk'Unrestricted_Access);
         end if;
         if Get_Supported_Extensions /= null then
            Registry.Add_Virtual (Class, "_get_supported_extensions",
              Get_Supported_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Parse_Node_Extensions /= null then
            Registry.Add_Virtual (Class, "_parse_node_extensions", Parse_Node_Extensions_Thunk'Unrestricted_Access);
         end if;
         if Parse_Image_Data /= null then
            Registry.Add_Virtual (Class, "_parse_image_data", Parse_Image_Data_Thunk'Unrestricted_Access);
         end if;
         if Get_Image_File_Extension /= null then
            Registry.Add_Virtual (Class, "_get_image_file_extension",
              Get_Image_File_Extension_Thunk'Unrestricted_Access);
         end if;
         if Parse_Texture_Json /= null then
            Registry.Add_Virtual (Class, "_parse_texture_json", Parse_Texture_Json_Thunk'Unrestricted_Access);
         end if;
         if Import_Object_Model_Property /= null then
            Registry.Add_Virtual (Class, "_import_object_model_property",
              Import_Object_Model_Property_Thunk'Unrestricted_Access);
         end if;
         if Import_Post_Parse /= null then
            Registry.Add_Virtual (Class, "_import_post_parse", Import_Post_Parse_Thunk'Unrestricted_Access);
         end if;
         if Import_Pre_Generate /= null then
            Registry.Add_Virtual (Class, "_import_pre_generate", Import_Pre_Generate_Thunk'Unrestricted_Access);
         end if;
         if Generate_Scene_Node /= null then
            Registry.Add_Virtual (Class, "_generate_scene_node", Generate_Scene_Node_Thunk'Unrestricted_Access);
         end if;
         if Import_Node /= null then
            Registry.Add_Virtual (Class, "_import_node", Import_Node_Thunk'Unrestricted_Access);
         end if;
         if Import_Post /= null then
            Registry.Add_Virtual (Class, "_import_post", Import_Post_Thunk'Unrestricted_Access);
         end if;
         if Export_Get_Property_List /= null then
            Registry.Add_Virtual (Class, "_export_get_property_list",
              Export_Get_Property_List_Thunk'Unrestricted_Access);
         end if;
         if Export_Preflight /= null then
            Registry.Add_Virtual (Class, "_export_preflight", Export_Preflight_Thunk'Unrestricted_Access);
         end if;
         if Convert_Scene_Node /= null then
            Registry.Add_Virtual (Class, "_convert_scene_node", Convert_Scene_Node_Thunk'Unrestricted_Access);
         end if;
         if Export_Post_Convert /= null then
            Registry.Add_Virtual (Class, "_export_post_convert", Export_Post_Convert_Thunk'Unrestricted_Access);
         end if;
         if Export_Preserialize /= null then
            Registry.Add_Virtual (Class, "_export_preserialize", Export_Preserialize_Thunk'Unrestricted_Access);
         end if;
         if Export_Object_Model_Property /= null then
            Registry.Add_Virtual (Class, "_export_object_model_property",
              Export_Object_Model_Property_Thunk'Unrestricted_Access);
         end if;
         if Get_Saveable_Image_Formats /= null then
            Registry.Add_Virtual (Class, "_get_saveable_image_formats",
              Get_Saveable_Image_Formats_Thunk'Unrestricted_Access);
         end if;
         if Serialize_Image_To_Bytes /= null then
            Registry.Add_Virtual (Class, "_serialize_image_to_bytes",
              Serialize_Image_To_Bytes_Thunk'Unrestricted_Access);
         end if;
         if Save_Image_At_Path /= null then
            Registry.Add_Virtual (Class, "_save_image_at_path", Save_Image_At_Path_Thunk'Unrestricted_Access);
         end if;
         if Serialize_Texture_Json /= null then
            Registry.Add_Virtual (Class, "_serialize_texture_json", Serialize_Texture_Json_Thunk'Unrestricted_Access);
         end if;
         if Export_Node /= null then
            Registry.Add_Virtual (Class, "_export_node", Export_Node_Thunk'Unrestricted_Access);
         end if;
         if Export_Post /= null then
            Registry.Add_Virtual (Class, "_export_post", Export_Post_Thunk'Unrestricted_Access);
         end if;
         if Setup_Local_To_Scene /= null then
            Registry.Add_Virtual (Class, "_setup_local_to_scene", Setup_Local_To_Scene_Thunk'Unrestricted_Access);
         end if;
         if Get_Rid /= null then
            Registry.Add_Virtual (Class, "_get_rid", Get_Rid_Thunk'Unrestricted_Access);
         end if;
         if Reset_State /= null then
            Registry.Add_Virtual (Class, "_reset_state", Reset_State_Thunk'Unrestricted_Access);
         end if;
         if Set_Path_Cache /= null then
            Registry.Add_Virtual (Class, "_set_path_cache", Set_Path_Cache_Thunk'Unrestricted_Access);
         end if;
         if Notification /= null then
            Registry.Set_Notification (Class, Notify'Unrestricted_Access);
         end if;
         Registry.Register (Class);
         Run_Queued;
      end Register;

      procedure Add_Signal
        (Signal    : Standard.String;
         Arguments : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS) is
      begin
         Registry.Add_Signal (Class, Signal, Arguments);
      end Add_Signal;

      type Method_Handler is new Godot.Callables.Handler with record
         Object : System.Address;
         Run    : Method;
      end record;

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant);

      overriding procedure Call
        (Self : in out Method_Handler; Arguments : Godot.Variant_Array; Result : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
         Instance : constant System.Address := Registry.Instance_Of (Self.Object, Class);
      begin
         if System."=" (Instance, System.Null_Address) then
            raise Godot.Godot_Error with Name & ": the object of this Callable is gone";
         end if;
         Self.Run (Conversions.To_Pointer (Instance).all, Arguments);
      end Call;

      type Procedure_Binding is new Registry.Method_Binding with record
         Call : Method;
      end record;

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Procedure_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments);
      end Invoke;

      type Function_Binding is new Registry.Method_Binding with record
         Call : Function_Method;
      end record;

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Function_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant) is
      begin
         Self.Call (Conversions.To_Pointer (Instance).all, Arguments, Result);
      end Invoke;

      type Getter_Binding is new Registry.Method_Binding with record
         Get : Getter;
      end record;

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Getter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Arguments);
      begin
         Result := Self.Get (Conversions.To_Pointer (Instance).all);
      end Invoke;

      type Setter_Binding is new Registry.Method_Binding with record
         Set : Setter;
      end record;

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant);

      overriding procedure Invoke
        (Self      : Setter_Binding;
         Instance  : System.Address;
         Arguments : Godot.Variant_Array;
         Result    : in out Godot.Variant)
      is
         pragma Unreferenced (Result);
      begin
         Self.Set (Conversions.To_Pointer (Instance).all, Arguments (Arguments'First));
      end Invoke;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Procedure_Binding'(Call => Call), Arguments, Returns => False,
            Result => Godot.TYPE_NIL, Defaults => Defaults);
      end Add_Method;

      procedure Add_Method
        (Method_Name : Standard.String;
         Call        : not null Function_Method;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Method
           (Class, Method_Name, new Function_Binding'(Call => Call), Arguments, Returns => True,
            Result => Result, Defaults => Defaults);
      end Add_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Procedure_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Defaults);
      end Add_Static_Method;

      procedure Add_Static_Method
        (Method_Name : Standard.String;
         Call        : not null Godot.Callables.Function_Access;
         Arguments   : Godot.Signals.Argument_List := Godot.Signals.NO_ARGUMENTS;
         Result      : Godot.Variant_Type := Godot.TYPE_NIL;
         Defaults    : Godot.Variant_Array := Godot.NO_VARIANTS) is
      begin
         Registry.Add_Static_Method (Class, Method_Name, Call, Arguments, Result, Defaults);
      end Add_Static_Method;

      procedure Add_Property
        (Property    : Standard.String;
         Kind        : Godot.Variant_Type;
         Get         : not null Getter;
         Set         : Setter := null;
         Hint        : Godot.Global_Scope.PropertyHint := Godot.Global_Scope.PROPERTY_HINT_NONE;
         Hint_String : Standard.String := "";
         Usage       : Godot.Global_Scope.PropertyUsageFlags := Godot.Global_Scope.PROPERTY_USAGE_DEFAULT) is
      begin
         Registry.Add_Method
           (Class, "get_" & Property, new Getter_Binding'(Get => Get), Godot.Signals.NO_ARGUMENTS,
            Returns => True, Result => Kind);
         if Set /= null then
            Registry.Add_Method
              (Class, "set_" & Property, new Setter_Binding'(Set => Set), [("value", Kind)],
               Returns => False, Result => Godot.TYPE_NIL);
         end if;
         Registry.Add_Property
           (Class, Property, Kind, Interfaces.Unsigned_32 (Godot.Global_Scope.PropertyHint'Enum_Rep (Hint)),
            Hint_String, Interfaces.Unsigned_32 (Usage), (if Set = null then "" else "set_" & Property),
            "get_" & Property);
      end Add_Property;

      function To_Callable (Self : Extended; Call : not null Method) return Godot.Callable is
        (Godot.Callables.To_Callable
           (Method_Handler'(Object => Godot.Handle (Self), Run => Call), Target => Self));

      function Get (Item : Godot.Wrapper'Class) return access Extended is
        (Conversions.To_Pointer (Registry.Instance_Of (Godot.Handle (Item), Class)));

      package body Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Set_Thunk (Self : in out Extended; Item : Godot.Variant) is
         begin
            Set (Self, From_Variant (Item));
         end Set_Thunk;

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               Set_Thunk'Unrestricted_Access, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Property;

      package body Read_Only_Property is

         type Pointer_1 is access all Value;

         function Get_Thunk (Self : Extended) return Godot.Variant is (To_Variant (Get (Self)));

         procedure Add_To_Class is
         begin
            Add_Property
              (Property_Name, Kind_Of (Pointer_1'(null)), Get_Thunk'Unrestricted_Access,
               null, Hint, Hint_String, Usage);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Read_Only_Property;

      package body Function_0 is

         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
            pragma Unreferenced (Arguments);
         begin
            Value := To_Variant (Result_Type'(Call (Self)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS,
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_0;

      package body Function_1 is

         type Pointer_1 is access all Argument_1;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_1;

      package body Function_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_2;

      package body Function_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))],
              Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_3;

      package body Function_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;
         type Pointer_0 is access all Result_Type;

         procedure Thunk
           (Self : in out Extended; Arguments : Godot.Variant_Array; Value : in out Godot.Variant) is
         begin
            Value := To_Variant (Result_Type'(Call (Self, From_Variant (Arguments (Arguments'First + 0)),
              From_Variant (Arguments (Arguments'First + 1)), From_Variant (Arguments (Arguments'First + 2)),
              From_Variant (Arguments (Arguments'First + 3)))));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))], Result => Kind_Of (Pointer_0'(null)));
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Function_4;

      package body Procedure_0 is

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
            pragma Unreferenced (Arguments);
         begin
            Call (Self);
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_0;

      package body Procedure_1 is

         type Pointer_1 is access all Argument_1;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_1;

      package body Procedure_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_2;

      package body Procedure_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_3;

      package body Procedure_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Thunk (Self : in out Extended; Arguments : Godot.Variant_Array) is
         begin
            Call (Self, From_Variant (Arguments (Arguments'First + 0)), From_Variant (Arguments (Arguments'First + 1)),
              From_Variant (Arguments (Arguments'First + 2)), From_Variant (Arguments (Arguments'First + 3)));
         end Thunk;

         procedure Add_To_Class is
         begin
            Add_Method (Method_Name, Thunk'Unrestricted_Access, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2,
              Kind_Of (Pointer_2'(null))), (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4,
              Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Procedure_4;

      package body Signal_0 is

         procedure Emit (Self : Extended) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)));
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, Godot.Signals.NO_ARGUMENTS);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_0;

      package body Signal_1 is

         type Pointer_1 is access all Argument_1;

         procedure Emit (Self : Extended; Item_1 : Argument_1) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_1;

      package body Signal_2 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_2;

      package body Signal_3 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;

         procedure Emit (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_3;

      package body Signal_4 is

         type Pointer_1 is access all Argument_1;
         type Pointer_2 is access all Argument_2;
         type Pointer_3 is access all Argument_3;
         type Pointer_4 is access all Argument_4;

         procedure Emit
           (Self : Extended; Item_1 : Argument_1; Item_2 : Argument_2; Item_3 : Argument_3; Item_4 : Argument_4) is
         begin
            Self.Emit_Signal (Godot.StringName'(Godot."+" (Signal_Name)), [To_Variant (Item_1), To_Variant (Item_2),
              To_Variant (Item_3), To_Variant (Item_4)]);
         end Emit;

         procedure Add_To_Class is
         begin
            Add_Signal (Signal_Name, [(+Name_1, Kind_Of (Pointer_1'(null))), (+Name_2, Kind_Of (Pointer_2'(null))),
              (+Name_3, Kind_Of (Pointer_3'(null))), (+Name_4, Kind_Of (Pointer_4'(null)))]);
         end Add_To_Class;

      begin
         Enqueue (Add_To_Class'Unrestricted_Access);
      end Signal_4;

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
