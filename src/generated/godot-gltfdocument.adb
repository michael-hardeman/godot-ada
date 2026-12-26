--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.GLTFDocumentExtension;
with Godot.GLTFObjectModelProperty;
with Godot.GLTFState;
with Godot.Node;
with Godot.Runtime;
with Godot.Virtuals;
with System;
with Ada.Unchecked_Deallocation;
with System.Address_To_Access_Conversions;
with Godot.Registry;
with Godot.Virtuals.Resource;

package body Godot.GLTFDocument is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFDocument.GLTFDocument do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFDocument'Class is
   begin
      return GLTFDocument'Class (Runtime.Construct_Object ("GLTFDocument", GLTFDocument'Tag));
   end Create;

   Set_Image_Format_Bind : Runtime.Method_Cache;

   procedure Set_Image_Format (Self : Godot.GLTFDocument.GLTFDocument; Image_Format : Godot.GString) is
   begin
      Runtime.Call (Set_Image_Format_Bind, "GLTFDocument", "set_image_format", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Image_Format.Value.Native'Address], System.Null_Address);
   end Set_Image_Format;

   Get_Image_Format_Bind : Runtime.Method_Cache;

   function Get_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Image_Format_Bind, "GLTFDocument", "get_image_format", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Image_Format;

   Set_Lossy_Quality_Bind : Runtime.Method_Cache;

   procedure Set_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument; Lossy_Quality : Float) is
      Lossy_Quality_Argument : aliased constant Long_Float := Long_Float (Lossy_Quality);
   begin
      Runtime.Call (Set_Lossy_Quality_Bind, "GLTFDocument", "set_lossy_quality", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Lossy_Quality_Argument'Address], System.Null_Address);
   end Set_Lossy_Quality;

   Get_Lossy_Quality_Bind : Runtime.Method_Cache;

   function Get_Lossy_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Lossy_Quality_Bind, "GLTFDocument", "get_lossy_quality", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Lossy_Quality;

   Set_Fallback_Image_Format_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Image_Format
     (Self                  : Godot.GLTFDocument.GLTFDocument;
      Fallback_Image_Format : Godot.GString) is
   begin
      Runtime.Call (Set_Fallback_Image_Format_Bind, "GLTFDocument", "set_fallback_image_format", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Fallback_Image_Format.Value.Native'Address], System.Null_Address);
   end Set_Fallback_Image_Format;

   Get_Fallback_Image_Format_Bind : Runtime.Method_Cache;

   function Get_Fallback_Image_Format (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Fallback_Image_Format_Bind, "GLTFDocument", "get_fallback_image_format", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Fallback_Image_Format;

   Set_Fallback_Image_Quality_Bind : Runtime.Method_Cache;

   procedure Set_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument; Fallback_Image_Quality : Float) is
      Fallback_Image_Quality_Argument : aliased constant Long_Float := Long_Float (Fallback_Image_Quality);
   begin
      Runtime.Call (Set_Fallback_Image_Quality_Bind, "GLTFDocument", "set_fallback_image_quality", 373806689,
         Runtime.Not_Null (Godot.Handle (Self)), [Fallback_Image_Quality_Argument'Address], System.Null_Address);
   end Set_Fallback_Image_Quality;

   Get_Fallback_Image_Quality_Bind : Runtime.Method_Cache;

   function Get_Fallback_Image_Quality (Self : Godot.GLTFDocument.GLTFDocument) return Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Fallback_Image_Quality_Bind, "GLTFDocument", "get_fallback_image_quality", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Float (Result);
   end Get_Fallback_Image_Quality;

   Set_Root_Node_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Root_Node_Mode
     (Self           : Godot.GLTFDocument.GLTFDocument;
      Root_Node_Mode : Godot.GLTFDocument.RootNodeMode) is
      Root_Node_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFDocument.RootNodeMode'Enum_Rep (Root_Node_Mode);
   begin
      Runtime.Call (Set_Root_Node_Mode_Bind, "GLTFDocument", "set_root_node_mode", 463633402,
         Runtime.Not_Null (Godot.Handle (Self)), [Root_Node_Mode_Argument'Address], System.Null_Address);
   end Set_Root_Node_Mode;

   Get_Root_Node_Mode_Bind : Runtime.Method_Cache;

   function Get_Root_Node_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.RootNodeMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Root_Node_Mode_Bind, "GLTFDocument", "get_root_node_mode", 948057992,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFDocument.RootNodeMode'Enum_Val (Result);
   end Get_Root_Node_Mode;

   Set_Texture_Map_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Map_Mode
     (Self             : Godot.GLTFDocument.GLTFDocument;
      Texture_Map_Mode : Godot.GLTFDocument.TextureMapMode) is
      Texture_Map_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFDocument.TextureMapMode'Enum_Rep (Texture_Map_Mode);
   begin
      Runtime.Call (Set_Texture_Map_Mode_Bind, "GLTFDocument", "set_texture_map_mode", 3144426102,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Map_Mode_Argument'Address], System.Null_Address);
   end Set_Texture_Map_Mode;

   Get_Texture_Map_Mode_Bind : Runtime.Method_Cache;

   function Get_Texture_Map_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.TextureMapMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Texture_Map_Mode_Bind, "GLTFDocument", "get_texture_map_mode", 2113256994,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFDocument.TextureMapMode'Enum_Val (Result);
   end Get_Texture_Map_Mode;

   Set_Visibility_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Visibility_Mode
     (Self            : Godot.GLTFDocument.GLTFDocument;
      Visibility_Mode : Godot.GLTFDocument.VisibilityMode) is
      Visibility_Mode_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFDocument.VisibilityMode'Enum_Rep (Visibility_Mode);
   begin
      Runtime.Call (Set_Visibility_Mode_Bind, "GLTFDocument", "set_visibility_mode", 2803579218,
         Runtime.Not_Null (Godot.Handle (Self)), [Visibility_Mode_Argument'Address], System.Null_Address);
   end Set_Visibility_Mode;

   Get_Visibility_Mode_Bind : Runtime.Method_Cache;

   function Get_Visibility_Mode (Self : Godot.GLTFDocument.GLTFDocument) return Godot.GLTFDocument.VisibilityMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Visibility_Mode_Bind, "GLTFDocument", "get_visibility_mode", 3885445962,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFDocument.VisibilityMode'Enum_Val (Result);
   end Get_Visibility_Mode;

   Append_From_File_Bind : Runtime.Method_Cache;

   function Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "") return Godot.Global_Scope.Error is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_From_File_Bind, "GLTFDocument", "append_from_file", 866380864,
         Runtime.Not_Null (Godot.Handle (Self)), [Path.Value.Native'Address, State_Argument'Address,
         Flags_Argument'Address, Base_Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Append_From_File;

   procedure Append_From_File
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Path      : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0;
      Base_Path : Godot.GString := "") is
      Status_Of_Call : constant Godot.Global_Scope.Error := Append_From_File (Self => Self, Path => Path,
        State => State, Flags => Flags, Base_Path => Base_Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GLTFDocument.append_from_file: " & Status_Of_Call'Image;
      end if;
   end Append_From_File;

   Append_From_Buffer_Bind : Runtime.Method_Cache;

   function Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_From_Buffer_Bind, "GLTFDocument", "append_from_buffer", 1616081266,
         Runtime.Not_Null (Godot.Handle (Self)), [Bytes.Value.Native'Address, Base_Path.Value.Native'Address,
         State_Argument'Address, Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Append_From_Buffer;

   procedure Append_From_Buffer
     (Self      : Godot.GLTFDocument.GLTFDocument;
      Bytes     : Godot.PackedByteArray;
      Base_Path : Godot.GString;
      State     : Godot.GLTFState.GLTFState'Class;
      Flags     : Interfaces.Unsigned_32 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Append_From_Buffer (Self => Self, Bytes => Bytes,
        Base_Path => Base_Path, State => State, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GLTFDocument.append_from_buffer: " & Status_Of_Call'Image;
      end if;
   end Append_From_Buffer;

   Append_From_Scene_Bind : Runtime.Method_Cache;

   function Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0) return Godot.Global_Scope.Error is
      Node_Value_Argument : aliased constant System.Address := Godot.Handle (Node_Value);
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Flags_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Flags);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_From_Scene_Bind, "GLTFDocument", "append_from_scene", 1622574258,
         Runtime.Not_Null (Godot.Handle (Self)), [Node_Value_Argument'Address, State_Argument'Address,
         Flags_Argument'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Append_From_Scene;

   procedure Append_From_Scene
     (Self       : Godot.GLTFDocument.GLTFDocument;
      Node_Value : Godot.Node.Node'Class;
      State      : Godot.GLTFState.GLTFState'Class;
      Flags      : Interfaces.Unsigned_32 := 0) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Append_From_Scene (Self => Self, Node_Value => Node_Value,
        State => State, Flags => Flags);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GLTFDocument.append_from_scene: " & Status_Of_Call'Image;
      end if;
   end Append_From_Scene;

   Generate_Scene_Bind : Runtime.Method_Cache;

   function Generate_Scene
     (Self                    : Godot.GLTFDocument.GLTFDocument;
      State                   : Godot.GLTFState.GLTFState'Class;
      Bake_Fps                : Float := 30.0;
      Trimming                : Boolean := False;
      Remove_Immutable_Tracks : Boolean := True) return Godot.Node.Node'Class is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Bake_Fps_Argument : aliased constant Long_Float := Long_Float (Bake_Fps);
      Trimming_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Trimming);
      Remove_Immutable_Tracks_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Remove_Immutable_Tracks);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Generate_Scene_Bind, "GLTFDocument", "generate_scene", 596118388,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address, Bake_Fps_Argument'Address,
         Trimming_Argument'Address, Remove_Immutable_Tracks_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Generate_Scene;

   Generate_Buffer_Bind : Runtime.Method_Cache;

   function Generate_Buffer
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class) return Godot.PackedByteArray is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Generate_Buffer_Bind, "GLTFDocument", "generate_buffer", 741783455,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address], Result.Value.Native'Address);
      return Result;
   end Generate_Buffer;

   Write_To_Filesystem_Bind : Runtime.Method_Cache;

   function Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString) return Godot.Global_Scope.Error is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Write_To_Filesystem_Bind, "GLTFDocument", "write_to_filesystem", 1784551478,
         Runtime.Not_Null (Godot.Handle (Self)), [State_Argument'Address, Path.Value.Native'Address], Result'Address);
      return Godot.Global_Scope.Error'Enum_Val (Result);
   end Write_To_Filesystem;

   procedure Write_To_Filesystem
     (Self  : Godot.GLTFDocument.GLTFDocument;
      State : Godot.GLTFState.GLTFState'Class;
      Path  : Godot.GString) is
      Status_Of_Call : constant Godot.Global_Scope.Error := Write_To_Filesystem (Self => Self, State => State,
        Path => Path);
   begin
      if Godot.Global_Scope."/=" (Status_Of_Call, Godot.Global_Scope.OK) then
         raise Godot_Error with "GLTFDocument.write_to_filesystem: " & Status_Of_Call'Image;
      end if;
   end Write_To_Filesystem;

   Import_Object_Model_Property_Bind : Runtime.Method_Cache;

   function Import_Object_Model_Property
     (State        : Godot.GLTFState.GLTFState'Class;
      Json_Pointer : Godot.GString) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Import_Object_Model_Property_Bind, "GLTFDocument", "import_object_model_property", 1206708632,
         System.Null_Address, [State_Argument'Address, Json_Pointer.Value.Native'Address], Result'Address);
      return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class (Runtime.Wrap (Result,
         Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Tag, Owned => True));
   end Import_Object_Model_Property;

   Export_Object_Model_Property_Bind : Runtime.Method_Cache;

   function Export_Object_Model_Property
     (State           : Godot.GLTFState.GLTFState'Class;
      Node_Path       : Godot.NodePath;
      Godot_Node      : Godot.Node.Node'Class;
      Gltf_Node_Index : Integer) return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class is
      State_Argument : aliased constant System.Address := Godot.Handle (State);
      Godot_Node_Argument : aliased constant System.Address := Godot.Handle (Godot_Node);
      Gltf_Node_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gltf_Node_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Export_Object_Model_Property_Bind, "GLTFDocument", "export_object_model_property", 314209806,
         System.Null_Address, [State_Argument'Address, Node_Path.Value.Native'Address, Godot_Node_Argument'Address,
         Gltf_Node_Index_Argument'Address], Result'Address);
      return Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class (Runtime.Wrap (Result,
         Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Tag, Owned => True));
   end Export_Object_Model_Property;

   Register_Gltf_Document_Extension_Bind : Runtime.Method_Cache;

   procedure Register_Gltf_Document_Extension
     (Extension      : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class;
      First_Priority : Boolean := False) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
      First_Priority_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (First_Priority);
   begin
      Runtime.Call (Register_Gltf_Document_Extension_Bind, "GLTFDocument", "register_gltf_document_extension",
         3752678331, System.Null_Address, [Extension_Argument'Address, First_Priority_Argument'Address],
         System.Null_Address);
   end Register_Gltf_Document_Extension;

   Unregister_Gltf_Document_Extension_Bind : Runtime.Method_Cache;

   procedure Unregister_Gltf_Document_Extension (Extension : Godot.GLTFDocumentExtension.GLTFDocumentExtension'Class) is
      Extension_Argument : aliased constant System.Address := Godot.Handle (Extension);
   begin
      Runtime.Call (Unregister_Gltf_Document_Extension_Bind, "GLTFDocument", "unregister_gltf_document_extension",
         2684415758, System.Null_Address, [Extension_Argument'Address], System.Null_Address);
   end Unregister_Gltf_Document_Extension;

   Get_Supported_Gltf_Extensions_Bind : Runtime.Method_Cache;

   function Get_Supported_Gltf_Extensions return Godot.PackedStringArray is
      Result : aliased Godot.PackedStringArray;
   begin
      Runtime.Call (Get_Supported_Gltf_Extensions_Bind, "GLTFDocument", "get_supported_gltf_extensions", 2981934095,
         System.Null_Address, Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Supported_Gltf_Extensions;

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
         Class := Registry.New_Class (Name, "GLTFDocument", New_Instance'Unrestricted_Access,
           Free_Instance'Unrestricted_Access, Runs_In_Editor);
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
      Runtime.Register_Class ("GLTFDocument", Godot.GLTFDocument.GLTFDocument'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFDocument;
