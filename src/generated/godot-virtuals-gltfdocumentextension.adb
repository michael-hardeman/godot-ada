--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Interfaces;
with Godot.Registry;
with Godot.Runtime;
with System.Address_To_Access_Conversions;

package body Godot.Virtuals.GLTFDocumentExtension is

   pragma Warnings (Off, "use clause for*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   use type System.Address;
   pragma Warnings (On, "use clause for*");
   pragma Warnings (Off, "formal parameter*is not referenced");

   procedure Import_Preflight (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.PackedStringArray_At (Registry.Argument (Arguments, 2)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Import_Preflight;

   procedure Get_Supported_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Supported_Extensions;

   procedure Parse_Node_Extensions (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.GLTFNode.GLTFNode'Class (Runtime.Wrap (Gltf_Node_Value, Godot.GLTFNode.GLTFNode'Tag,
           Counted => True, Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 3)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Parse_Node_Extensions;

   procedure Parse_Image_Data (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Ret_Image_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.PackedByteArray_At (Registry.Argument (Arguments, 2)),
           Godot.GString_At (Registry.Argument (Arguments, 3)), Godot.Image.Image'Class (Runtime.Wrap (Ret_Image_Value,
           Godot.Image.Image'Tag, Counted => True, Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Parse_Image_Data;

   procedure Get_Image_File_Extension (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Image_File_Extension;

   procedure Parse_Texture_Json (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Ret_Gltf_Texture_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 2)),
           Godot.GLTFTexture.GLTFTexture'Class (Runtime.Wrap (Ret_Gltf_Texture_Value,
           Godot.GLTFTexture.GLTFTexture'Tag, Counted => True, Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Parse_Texture_Json;

   procedure Import_Object_Model_Property (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.PackedStringArray_At (Registry.Argument (Arguments, 2)),
           Godot.GArray_At (Registry.Argument (Arguments, 3)));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Import_Object_Model_Property;

   procedure Import_Post_Parse (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Import_Post_Parse;

   procedure Import_Pre_Generate (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Import_Pre_Generate;

   procedure Generate_Scene_Node (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Scene_Parent_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.Node3D.Node3D'Class := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.GLTFNode.GLTFNode'Class (Runtime.Wrap (Gltf_Node_Value, Godot.GLTFNode.GLTFNode'Tag,
           Counted => True, Owned => False)), Godot.Node.Node'Class (Runtime.Wrap (Scene_Parent_Value,
           Godot.Node.Node'Tag, Counted => False, Owned => False)));
      begin
         Stored := Godot.Handle (Value);
      end;
   end Generate_Scene_Node;

   procedure Import_Node (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Node_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.GLTFNode.GLTFNode'Class (Runtime.Wrap (Gltf_Node_Value, Godot.GLTFNode.GLTFNode'Tag,
           Counted => True, Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 3)),
           Godot.Node.Node'Class (Runtime.Wrap (Node_Value_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Import_Node;

   procedure Import_Post (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Root_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Node.Node'Class (Runtime.Wrap (Root_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Import_Post;

   procedure Export_Get_Property_List (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      Root_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.Node.Node'Class (Runtime.Wrap (Root_Node_Value, Godot.Node.Node'Tag,
        Counted => False, Owned => False))));
   end Export_Get_Property_List;

   procedure Export_Preflight (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Root_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Node.Node'Class (Runtime.Wrap (Root_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Preflight;

   procedure Convert_Scene_Node (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Scene_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      Callback (Self, Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag,
        Counted => True, Owned => False)), Godot.GLTFNode.GLTFNode'Class (Runtime.Wrap (Gltf_Node_Value,
        Godot.GLTFNode.GLTFNode'Tag, Counted => True, Owned => False)),
        Godot.Node.Node'Class (Runtime.Wrap (Scene_Node_Value, Godot.Node.Node'Tag, Counted => False, Owned => False)));
   end Convert_Scene_Node;

   procedure Export_Post_Convert (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Root_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Node.Node'Class (Runtime.Wrap (Root_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Post_Convert;

   procedure Export_Preserialize (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Preserialize;

   procedure Export_Object_Model_Property (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Godot_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
      Gltf_Node_Index_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 4);
      Target_Object_Value : System.Address with Import, Address => Registry.Argument (Arguments, 5);
      Target_Depth_Value : Interfaces.Integer_64 with Import, Address => Registry.Argument (Arguments, 6);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : System.Address with Import, Address => Result;
         Value  : constant Godot.GLTFObjectModelProperty.GLTFObjectModelProperty'Class := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.NodePath_At (Registry.Argument (Arguments, 2)),
           Godot.Node.Node'Class (Runtime.Wrap (Godot_Node_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)), Integer (Gltf_Node_Index_Value),
           Godot.Object.Object'Class (Runtime.Wrap (Target_Object_Value, Godot.Object.Object'Tag, Counted => False,
           Owned => False)), Integer (Target_Depth_Value));
      begin
         Stored := Godot.Handle (Value);
         if Stored /= System.Null_Address then
            Runtime.Reference (Stored);  --  The engine takes this reference.
         end if;
      end;
   end Export_Object_Model_Property;

   procedure Get_Saveable_Image_Formats (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self));
   end Get_Saveable_Image_Formats;

   procedure Serialize_Image_To_Bytes (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Image_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Lossy_Quality_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      Godot.Store (Result, Callback (Self, Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value,
        Godot.GLTFState.GLTFState'Tag, Counted => True, Owned => False)),
        Godot.Image.Image'Class (Runtime.Wrap (Image_Value_Value, Godot.Image.Image'Tag, Counted => True,
        Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 3)),
        Godot.GString_At (Registry.Argument (Arguments, 4)), Float (Lossy_Quality_Value)));
   end Serialize_Image_To_Bytes;

   procedure Save_Image_At_Path (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Image_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Lossy_Quality_Value : Long_Float with Import, Address => Registry.Argument (Arguments, 5);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Image.Image'Class (Runtime.Wrap (Image_Value_Value, Godot.Image.Image'Tag,
           Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 3)),
           Godot.GString_At (Registry.Argument (Arguments, 4)), Float (Lossy_Quality_Value));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Save_Image_At_Path;

   procedure Serialize_Texture_Json (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Texture_Value : System.Address with Import, Address => Registry.Argument (Arguments, 3);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 2)),
           Godot.GLTFTexture.GLTFTexture'Class (Runtime.Wrap (Gltf_Texture_Value, Godot.GLTFTexture.GLTFTexture'Tag,
           Counted => True, Owned => False)), Godot.GString_At (Registry.Argument (Arguments, 4)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Serialize_Texture_Json;

   procedure Export_Node (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
      Gltf_Node_Value : System.Address with Import, Address => Registry.Argument (Arguments, 2);
      Node_Value_Value : System.Address with Import, Address => Registry.Argument (Arguments, 4);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)), Godot.GLTFNode.GLTFNode'Class (Runtime.Wrap (Gltf_Node_Value, Godot.GLTFNode.GLTFNode'Tag,
           Counted => True, Owned => False)), Godot.Dictionary_At (Registry.Argument (Arguments, 3)),
           Godot.Node.Node'Class (Runtime.Wrap (Node_Value_Value, Godot.Node.Node'Tag, Counted => False,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Node;

   procedure Export_Post (Instance, Arguments, Result : System.Address) is
      package Conversions is new System.Address_To_Access_Conversions (Extended);
      Self : Extended renames Conversions.To_Pointer (Instance).all;
      State_Value : System.Address with Import, Address => Registry.Argument (Arguments, 1);
   begin
      if Callback = null then
         return;
      end if;
      declare
         Stored : Interfaces.Integer_64 with Import, Address => Result;
         Value  : constant Godot.Global_Scope.Error := Callback (Self,
           Godot.GLTFState.GLTFState'Class (Runtime.Wrap (State_Value, Godot.GLTFState.GLTFState'Tag, Counted => True,
           Owned => False)));
      begin
         Stored := Godot.Global_Scope.Error'Enum_Rep (Value);
      end;
   end Export_Post;

end Godot.Virtuals.GLTFDocumentExtension;
