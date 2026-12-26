--  GENERATED from extension_api.json by tools/generate.py. DO NOT EDIT.
--  Regenerate with: make generate

with Godot.AnimationPlayer;
with Godot.GLTFNode;
with Godot.Node;
with Godot.Runtime;
with Godot.Virtuals;
with Interfaces;
with System;
with Godot.Virtuals.Resource;

package body Godot.GLTFState is

   pragma Warnings (Off, "use clause for type*");
   use type Interfaces.Integer_64;
   use type Interfaces.Unsigned_8;
   pragma Warnings (On, "use clause for type*");

   function Make (Handle : System.Address; Counted : Boolean) return Godot.Wrapper'Class is
   begin
      return Result : Godot.GLTFState.GLTFState do
         Godot.Wrapper (Result).Handle := Handle;
         Godot.Wrapper (Result).Counted := Counted;
      end return;
   end Make;

   function Create return GLTFState'Class is
   begin
      return GLTFState'Class (Runtime.Construct_Object ("GLTFState", GLTFState'Tag));
   end Create;

   Add_Used_Extension_Bind : Runtime.Method_Cache;

   procedure Add_Used_Extension
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.GString;
      Required       : Boolean) is
      Required_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Required);
   begin
      Runtime.Call (Add_Used_Extension_Bind, "GLTFState", "add_used_extension", 2678287736,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address, Required_Argument'Address],
         System.Null_Address);
   end Add_Used_Extension;

   Append_Data_To_Buffers_Bind : Runtime.Method_Cache;

   function Append_Data_To_Buffers
     (Self          : Godot.GLTFState.GLTFState;
      Data          : Godot.PackedByteArray;
      Deduplication : Boolean) return Integer is
      Deduplication_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Deduplication);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_Data_To_Buffers_Bind, "GLTFState", "append_data_to_buffers", 1460416665,
         Runtime.Not_Null (Godot.Handle (Self)), [Data.Value.Native'Address, Deduplication_Argument'Address],
         Result'Address);
      return Integer (Result);
   end Append_Data_To_Buffers;

   Append_Gltf_Node_Bind : Runtime.Method_Cache;

   function Append_Gltf_Node
     (Self              : Godot.GLTFState.GLTFState;
      Gltf_Node         : Godot.GLTFNode.GLTFNode'Class;
      Godot_Scene_Node  : Godot.Node.Node'Class;
      Parent_Node_Index : Integer) return Integer is
      Gltf_Node_Argument : aliased constant System.Address := Godot.Handle (Gltf_Node);
      Godot_Scene_Node_Argument : aliased constant System.Address := Godot.Handle (Godot_Scene_Node);
      Parent_Node_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Parent_Node_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Append_Gltf_Node_Bind, "GLTFState", "append_gltf_node", 3562288551,
         Runtime.Not_Null (Godot.Handle (Self)), [Gltf_Node_Argument'Address, Godot_Scene_Node_Argument'Address,
         Parent_Node_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Append_Gltf_Node;

   Get_Json_Bind : Runtime.Method_Cache;

   function Get_Json (Self : Godot.GLTFState.GLTFState) return Godot.Dictionary is
      Result : aliased Godot.Dictionary;
   begin
      Runtime.Call (Get_Json_Bind, "GLTFState", "get_json", 3102165223, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Json;

   Set_Json_Bind : Runtime.Method_Cache;

   procedure Set_Json (Self : Godot.GLTFState.GLTFState; Json : Godot.Dictionary) is
   begin
      Runtime.Call (Set_Json_Bind, "GLTFState", "set_json", 4155329257, Runtime.Not_Null (Godot.Handle (Self)),
         [Json.Value.Native'Address], System.Null_Address);
   end Set_Json;

   Get_Major_Version_Bind : Runtime.Method_Cache;

   function Get_Major_Version (Self : Godot.GLTFState.GLTFState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Major_Version_Bind, "GLTFState", "get_major_version", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Major_Version;

   Set_Major_Version_Bind : Runtime.Method_Cache;

   procedure Set_Major_Version (Self : Godot.GLTFState.GLTFState; Major_Version : Integer) is
      Major_Version_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Major_Version);
   begin
      Runtime.Call (Set_Major_Version_Bind, "GLTFState", "set_major_version", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Major_Version_Argument'Address], System.Null_Address);
   end Set_Major_Version;

   Get_Minor_Version_Bind : Runtime.Method_Cache;

   function Get_Minor_Version (Self : Godot.GLTFState.GLTFState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Minor_Version_Bind, "GLTFState", "get_minor_version", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Minor_Version;

   Set_Minor_Version_Bind : Runtime.Method_Cache;

   procedure Set_Minor_Version (Self : Godot.GLTFState.GLTFState; Minor_Version : Integer) is
      Minor_Version_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Minor_Version);
   begin
      Runtime.Call (Set_Minor_Version_Bind, "GLTFState", "set_minor_version", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Minor_Version_Argument'Address], System.Null_Address);
   end Set_Minor_Version;

   Get_Copyright_Bind : Runtime.Method_Cache;

   function Get_Copyright (Self : Godot.GLTFState.GLTFState) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Copyright_Bind, "GLTFState", "get_copyright", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Copyright;

   Set_Copyright_Bind : Runtime.Method_Cache;

   procedure Set_Copyright (Self : Godot.GLTFState.GLTFState; Copyright : Godot.GString) is
   begin
      Runtime.Call (Set_Copyright_Bind, "GLTFState", "set_copyright", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Copyright.Value.Native'Address], System.Null_Address);
   end Set_Copyright;

   Get_Glb_Data_Bind : Runtime.Method_Cache;

   function Get_Glb_Data (Self : Godot.GLTFState.GLTFState) return Godot.PackedByteArray is
      Result : aliased Godot.PackedByteArray;
   begin
      Runtime.Call (Get_Glb_Data_Bind, "GLTFState", "get_glb_data", 2362200018,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Glb_Data;

   Set_Glb_Data_Bind : Runtime.Method_Cache;

   procedure Set_Glb_Data (Self : Godot.GLTFState.GLTFState; Glb_Data : Godot.PackedByteArray) is
   begin
      Runtime.Call (Set_Glb_Data_Bind, "GLTFState", "set_glb_data", 2971499966,
         Runtime.Not_Null (Godot.Handle (Self)), [Glb_Data.Value.Native'Address], System.Null_Address);
   end Set_Glb_Data;

   Get_Use_Named_Skin_Binds_Bind : Runtime.Method_Cache;

   function Get_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Use_Named_Skin_Binds_Bind, "GLTFState", "get_use_named_skin_binds", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Use_Named_Skin_Binds;

   Set_Use_Named_Skin_Binds_Bind : Runtime.Method_Cache;

   procedure Set_Use_Named_Skin_Binds (Self : Godot.GLTFState.GLTFState; Use_Named_Skin_Binds : Boolean) is
      Use_Named_Skin_Binds_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Use_Named_Skin_Binds);
   begin
      Runtime.Call (Set_Use_Named_Skin_Binds_Bind, "GLTFState", "set_use_named_skin_binds", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Use_Named_Skin_Binds_Argument'Address], System.Null_Address);
   end Set_Use_Named_Skin_Binds;

   Get_Nodes_Bind : Runtime.Method_Cache;

   function Get_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Nodes_Bind, "GLTFState", "get_nodes", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Nodes;

   Set_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Nodes (Self : Godot.GLTFState.GLTFState; Nodes : Godot.GArray) is
   begin
      Runtime.Call (Set_Nodes_Bind, "GLTFState", "set_nodes", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Nodes.Value.Native'Address], System.Null_Address);
   end Set_Nodes;

   Get_Buffers_Bind : Runtime.Method_Cache;

   function Get_Buffers (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Buffers_Bind, "GLTFState", "get_buffers", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Buffers;

   Set_Buffers_Bind : Runtime.Method_Cache;

   procedure Set_Buffers (Self : Godot.GLTFState.GLTFState; Buffers : Godot.GArray) is
   begin
      Runtime.Call (Set_Buffers_Bind, "GLTFState", "set_buffers", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Buffers.Value.Native'Address], System.Null_Address);
   end Set_Buffers;

   Get_Buffer_Views_Bind : Runtime.Method_Cache;

   function Get_Buffer_Views (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Buffer_Views_Bind, "GLTFState", "get_buffer_views", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Buffer_Views;

   Set_Buffer_Views_Bind : Runtime.Method_Cache;

   procedure Set_Buffer_Views (Self : Godot.GLTFState.GLTFState; Buffer_Views : Godot.GArray) is
   begin
      Runtime.Call (Set_Buffer_Views_Bind, "GLTFState", "set_buffer_views", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Buffer_Views.Value.Native'Address], System.Null_Address);
   end Set_Buffer_Views;

   Get_Accessors_Bind : Runtime.Method_Cache;

   function Get_Accessors (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Accessors_Bind, "GLTFState", "get_accessors", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Accessors;

   Set_Accessors_Bind : Runtime.Method_Cache;

   procedure Set_Accessors (Self : Godot.GLTFState.GLTFState; Accessors : Godot.GArray) is
   begin
      Runtime.Call (Set_Accessors_Bind, "GLTFState", "set_accessors", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Accessors.Value.Native'Address], System.Null_Address);
   end Set_Accessors;

   Get_Meshes_Bind : Runtime.Method_Cache;

   function Get_Meshes (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Meshes_Bind, "GLTFState", "get_meshes", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Meshes;

   Set_Meshes_Bind : Runtime.Method_Cache;

   procedure Set_Meshes (Self : Godot.GLTFState.GLTFState; Meshes : Godot.GArray) is
   begin
      Runtime.Call (Set_Meshes_Bind, "GLTFState", "set_meshes", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Meshes.Value.Native'Address], System.Null_Address);
   end Set_Meshes;

   Get_Animation_Players_Count_Bind : Runtime.Method_Cache;

   function Get_Animation_Players_Count
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Integer is
      Anim_Player_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Anim_Player_Index);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Animation_Players_Count_Bind, "GLTFState", "get_animation_players_count", 923996154,
         Runtime.Not_Null (Godot.Handle (Self)), [Anim_Player_Index_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Animation_Players_Count;

   Get_Animation_Player_Bind : Runtime.Method_Cache;

   function Get_Animation_Player
     (Self              : Godot.GLTFState.GLTFState;
      Anim_Player_Index : Integer) return Godot.AnimationPlayer.AnimationPlayer'Class is
      Anim_Player_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Anim_Player_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Animation_Player_Bind, "GLTFState", "get_animation_player", 1550200483,
         Runtime.Not_Null (Godot.Handle (Self)), [Anim_Player_Index_Argument'Address], Result'Address);
      return Godot.AnimationPlayer.AnimationPlayer'Class (Runtime.Wrap (Result,
         Godot.AnimationPlayer.AnimationPlayer'Tag, Owned => False));
   end Get_Animation_Player;

   Get_Materials_Bind : Runtime.Method_Cache;

   function Get_Materials (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Materials_Bind, "GLTFState", "get_materials", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Materials;

   Set_Materials_Bind : Runtime.Method_Cache;

   procedure Set_Materials (Self : Godot.GLTFState.GLTFState; Materials : Godot.GArray) is
   begin
      Runtime.Call (Set_Materials_Bind, "GLTFState", "set_materials", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Materials.Value.Native'Address], System.Null_Address);
   end Set_Materials;

   Get_Scene_Name_Bind : Runtime.Method_Cache;

   function Get_Scene_Name (Self : Godot.GLTFState.GLTFState) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Scene_Name_Bind, "GLTFState", "get_scene_name", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Scene_Name;

   Set_Scene_Name_Bind : Runtime.Method_Cache;

   procedure Set_Scene_Name (Self : Godot.GLTFState.GLTFState; Scene_Name : Godot.GString) is
   begin
      Runtime.Call (Set_Scene_Name_Bind, "GLTFState", "set_scene_name", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Name.Value.Native'Address], System.Null_Address);
   end Set_Scene_Name;

   Get_Base_Path_Bind : Runtime.Method_Cache;

   function Get_Base_Path (Self : Godot.GLTFState.GLTFState) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Base_Path_Bind, "GLTFState", "get_base_path", 201670096,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Base_Path;

   Set_Base_Path_Bind : Runtime.Method_Cache;

   procedure Set_Base_Path (Self : Godot.GLTFState.GLTFState; Base_Path : Godot.GString) is
   begin
      Runtime.Call (Set_Base_Path_Bind, "GLTFState", "set_base_path", 83702148,
         Runtime.Not_Null (Godot.Handle (Self)), [Base_Path.Value.Native'Address], System.Null_Address);
   end Set_Base_Path;

   Get_Filename_Bind : Runtime.Method_Cache;

   function Get_Filename (Self : Godot.GLTFState.GLTFState) return Godot.GString is
      Result : aliased Godot.GString;
   begin
      Runtime.Call (Get_Filename_Bind, "GLTFState", "get_filename", 201670096, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Filename;

   Set_Filename_Bind : Runtime.Method_Cache;

   procedure Set_Filename (Self : Godot.GLTFState.GLTFState; Filename : Godot.GString) is
   begin
      Runtime.Call (Set_Filename_Bind, "GLTFState", "set_filename", 83702148, Runtime.Not_Null (Godot.Handle (Self)),
         [Filename.Value.Native'Address], System.Null_Address);
   end Set_Filename;

   Get_Root_Nodes_Bind : Runtime.Method_Cache;

   function Get_Root_Nodes (Self : Godot.GLTFState.GLTFState) return Godot.PackedInt32Array is
      Result : aliased Godot.PackedInt32Array;
   begin
      Runtime.Call (Get_Root_Nodes_Bind, "GLTFState", "get_root_nodes", 1930428628,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Root_Nodes;

   Set_Root_Nodes_Bind : Runtime.Method_Cache;

   procedure Set_Root_Nodes (Self : Godot.GLTFState.GLTFState; Root_Nodes : Godot.PackedInt32Array) is
   begin
      Runtime.Call (Set_Root_Nodes_Bind, "GLTFState", "set_root_nodes", 3614634198,
         Runtime.Not_Null (Godot.Handle (Self)), [Root_Nodes.Value.Native'Address], System.Null_Address);
   end Set_Root_Nodes;

   Get_Textures_Bind : Runtime.Method_Cache;

   function Get_Textures (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Textures_Bind, "GLTFState", "get_textures", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Textures;

   Set_Textures_Bind : Runtime.Method_Cache;

   procedure Set_Textures (Self : Godot.GLTFState.GLTFState; Textures : Godot.GArray) is
   begin
      Runtime.Call (Set_Textures_Bind, "GLTFState", "set_textures", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Textures.Value.Native'Address], System.Null_Address);
   end Set_Textures;

   Get_Texture_Samplers_Bind : Runtime.Method_Cache;

   function Get_Texture_Samplers (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Texture_Samplers_Bind, "GLTFState", "get_texture_samplers", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Texture_Samplers;

   Set_Texture_Samplers_Bind : Runtime.Method_Cache;

   procedure Set_Texture_Samplers (Self : Godot.GLTFState.GLTFState; Texture_Samplers : Godot.GArray) is
   begin
      Runtime.Call (Set_Texture_Samplers_Bind, "GLTFState", "set_texture_samplers", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Texture_Samplers.Value.Native'Address], System.Null_Address);
   end Set_Texture_Samplers;

   Get_Images_Bind : Runtime.Method_Cache;

   function Get_Images (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Images_Bind, "GLTFState", "get_images", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Images;

   Set_Images_Bind : Runtime.Method_Cache;

   procedure Set_Images (Self : Godot.GLTFState.GLTFState; Images : Godot.GArray) is
   begin
      Runtime.Call (Set_Images_Bind, "GLTFState", "set_images", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Images.Value.Native'Address], System.Null_Address);
   end Set_Images;

   Get_Skins_Bind : Runtime.Method_Cache;

   function Get_Skins (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Skins_Bind, "GLTFState", "get_skins", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Skins;

   Set_Skins_Bind : Runtime.Method_Cache;

   procedure Set_Skins (Self : Godot.GLTFState.GLTFState; Skins : Godot.GArray) is
   begin
      Runtime.Call (Set_Skins_Bind, "GLTFState", "set_skins", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Skins.Value.Native'Address], System.Null_Address);
   end Set_Skins;

   Get_Cameras_Bind : Runtime.Method_Cache;

   function Get_Cameras (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Cameras_Bind, "GLTFState", "get_cameras", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Cameras;

   Set_Cameras_Bind : Runtime.Method_Cache;

   procedure Set_Cameras (Self : Godot.GLTFState.GLTFState; Cameras : Godot.GArray) is
   begin
      Runtime.Call (Set_Cameras_Bind, "GLTFState", "set_cameras", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Cameras.Value.Native'Address], System.Null_Address);
   end Set_Cameras;

   Get_Lights_Bind : Runtime.Method_Cache;

   function Get_Lights (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Lights_Bind, "GLTFState", "get_lights", 3995934104, Runtime.Not_Null (Godot.Handle (Self)),
         Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Lights;

   Set_Lights_Bind : Runtime.Method_Cache;

   procedure Set_Lights (Self : Godot.GLTFState.GLTFState; Lights : Godot.GArray) is
   begin
      Runtime.Call (Set_Lights_Bind, "GLTFState", "set_lights", 381264803, Runtime.Not_Null (Godot.Handle (Self)),
         [Lights.Value.Native'Address], System.Null_Address);
   end Set_Lights;

   Get_Unique_Names_Bind : Runtime.Method_Cache;

   function Get_Unique_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Unique_Names_Bind, "GLTFState", "get_unique_names", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unique_Names;

   Set_Unique_Names_Bind : Runtime.Method_Cache;

   procedure Set_Unique_Names (Self : Godot.GLTFState.GLTFState; Unique_Names : Godot.GArray) is
   begin
      Runtime.Call (Set_Unique_Names_Bind, "GLTFState", "set_unique_names", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Unique_Names.Value.Native'Address], System.Null_Address);
   end Set_Unique_Names;

   Get_Unique_Animation_Names_Bind : Runtime.Method_Cache;

   function Get_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Unique_Animation_Names_Bind, "GLTFState", "get_unique_animation_names", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Unique_Animation_Names;

   Set_Unique_Animation_Names_Bind : Runtime.Method_Cache;

   procedure Set_Unique_Animation_Names (Self : Godot.GLTFState.GLTFState; Unique_Animation_Names : Godot.GArray) is
   begin
      Runtime.Call (Set_Unique_Animation_Names_Bind, "GLTFState", "set_unique_animation_names", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Unique_Animation_Names.Value.Native'Address], System.Null_Address);
   end Set_Unique_Animation_Names;

   Get_Skeletons_Bind : Runtime.Method_Cache;

   function Get_Skeletons (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Skeletons_Bind, "GLTFState", "get_skeletons", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Skeletons;

   Set_Skeletons_Bind : Runtime.Method_Cache;

   procedure Set_Skeletons (Self : Godot.GLTFState.GLTFState; Skeletons : Godot.GArray) is
   begin
      Runtime.Call (Set_Skeletons_Bind, "GLTFState", "set_skeletons", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Skeletons.Value.Native'Address], System.Null_Address);
   end Set_Skeletons;

   Get_Create_Animations_Bind : Runtime.Method_Cache;

   function Get_Create_Animations (Self : Godot.GLTFState.GLTFState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Create_Animations_Bind, "GLTFState", "get_create_animations", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Create_Animations;

   Set_Create_Animations_Bind : Runtime.Method_Cache;

   procedure Set_Create_Animations (Self : Godot.GLTFState.GLTFState; Create_Animations : Boolean) is
      Create_Animations_Argument : aliased constant Interfaces.Unsigned_8 := Boolean'Pos (Create_Animations);
   begin
      Runtime.Call (Set_Create_Animations_Bind, "GLTFState", "set_create_animations", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Create_Animations_Argument'Address], System.Null_Address);
   end Set_Create_Animations;

   Get_Import_As_Skeleton_Bones_Bind : Runtime.Method_Cache;

   function Get_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState) return Boolean is
      Result : aliased Interfaces.Unsigned_8 := 0;
   begin
      Runtime.Call (Get_Import_As_Skeleton_Bones_Bind, "GLTFState", "get_import_as_skeleton_bones", 36873697,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result /= 0;
   end Get_Import_As_Skeleton_Bones;

   Set_Import_As_Skeleton_Bones_Bind : Runtime.Method_Cache;

   procedure Set_Import_As_Skeleton_Bones (Self : Godot.GLTFState.GLTFState; Import_As_Skeleton_Bones : Boolean) is
      Import_As_Skeleton_Bones_Argument : aliased constant Interfaces.Unsigned_8 :=
        Boolean'Pos (Import_As_Skeleton_Bones);
   begin
      Runtime.Call (Set_Import_As_Skeleton_Bones_Bind, "GLTFState", "set_import_as_skeleton_bones", 2586408642,
         Runtime.Not_Null (Godot.Handle (Self)), [Import_As_Skeleton_Bones_Argument'Address], System.Null_Address);
   end Set_Import_As_Skeleton_Bones;

   Get_Animations_Bind : Runtime.Method_Cache;

   function Get_Animations (Self : Godot.GLTFState.GLTFState) return Godot.GArray is
      Result : aliased Godot.GArray;
   begin
      Runtime.Call (Get_Animations_Bind, "GLTFState", "get_animations", 3995934104,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result.Value.Native'Address);
      return Result;
   end Get_Animations;

   Set_Animations_Bind : Runtime.Method_Cache;

   procedure Set_Animations (Self : Godot.GLTFState.GLTFState; Animations : Godot.GArray) is
   begin
      Runtime.Call (Set_Animations_Bind, "GLTFState", "set_animations", 381264803,
         Runtime.Not_Null (Godot.Handle (Self)), [Animations.Value.Native'Address], System.Null_Address);
   end Set_Animations;

   Get_Scene_Node_Bind : Runtime.Method_Cache;

   function Get_Scene_Node (Self : Godot.GLTFState.GLTFState; Gltf_Node_Index : Integer) return Godot.Node.Node'Class is
      Gltf_Node_Index_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Gltf_Node_Index);
      Result : aliased System.Address := System.Null_Address;
   begin
      Runtime.Call (Get_Scene_Node_Bind, "GLTFState", "get_scene_node", 539202265,
         Runtime.Not_Null (Godot.Handle (Self)), [Gltf_Node_Index_Argument'Address], Result'Address);
      return Godot.Node.Node'Class (Runtime.Wrap (Result, Godot.Node.Node'Tag, Owned => False));
   end Get_Scene_Node;

   Get_Node_Index_Bind : Runtime.Method_Cache;

   function Get_Node_Index (Self : Godot.GLTFState.GLTFState; Scene_Node : Godot.Node.Node'Class) return Integer is
      Scene_Node_Argument : aliased constant System.Address := Godot.Handle (Scene_Node);
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Node_Index_Bind, "GLTFState", "get_node_index", 3810805390,
         Runtime.Not_Null (Godot.Handle (Self)), [Scene_Node_Argument'Address], Result'Address);
      return Integer (Result);
   end Get_Node_Index;

   Get_Additional_Data_Bind : Runtime.Method_Cache;

   function Get_Additional_Data
     (Self           : Godot.GLTFState.GLTFState;
      Extension_Name : Godot.StringName) return Godot.Variant is
      Result : aliased Godot.Variant;
   begin
      Runtime.Call (Get_Additional_Data_Bind, "GLTFState", "get_additional_data", 2760726917,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address], Result.Value.Native'Address);
      return Result;
   end Get_Additional_Data;

   Set_Additional_Data_Bind : Runtime.Method_Cache;

   procedure Set_Additional_Data
     (Self            : Godot.GLTFState.GLTFState;
      Extension_Name  : Godot.StringName;
      Additional_Data : Godot.Variant) is
   begin
      Runtime.Call (Set_Additional_Data_Bind, "GLTFState", "set_additional_data", 3776071444,
         Runtime.Not_Null (Godot.Handle (Self)), [Extension_Name.Value.Native'Address,
         Additional_Data.Value.Native'Address], System.Null_Address);
   end Set_Additional_Data;

   Get_Handle_Binary_Image_Mode_Bind : Runtime.Method_Cache;

   function Get_Handle_Binary_Image_Mode
     (Self : Godot.GLTFState.GLTFState) return Godot.GLTFState.HandleBinaryImageMode is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Handle_Binary_Image_Mode_Bind, "GLTFState", "get_handle_binary_image_mode", 1363384196,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Godot.GLTFState.HandleBinaryImageMode'Enum_Val (Result);
   end Get_Handle_Binary_Image_Mode;

   Set_Handle_Binary_Image_Mode_Bind : Runtime.Method_Cache;

   procedure Set_Handle_Binary_Image_Mode
     (Self   : Godot.GLTFState.GLTFState;
      Method : Godot.GLTFState.HandleBinaryImageMode) is
      Method_Argument : aliased constant Interfaces.Integer_64 :=
        Godot.GLTFState.HandleBinaryImageMode'Enum_Rep (Method);
   begin
      Runtime.Call (Set_Handle_Binary_Image_Mode_Bind, "GLTFState", "set_handle_binary_image_mode", 854676334,
         Runtime.Not_Null (Godot.Handle (Self)), [Method_Argument'Address], System.Null_Address);
   end Set_Handle_Binary_Image_Mode;

   Set_Bake_Fps_Bind : Runtime.Method_Cache;

   procedure Set_Bake_Fps (Self : Godot.GLTFState.GLTFState; Value : Long_Float) is
      Value_Argument : aliased constant Long_Float := Value;
   begin
      Runtime.Call (Set_Bake_Fps_Bind, "GLTFState", "set_bake_fps", 373806689, Runtime.Not_Null (Godot.Handle (Self)),
         [Value_Argument'Address], System.Null_Address);
   end Set_Bake_Fps;

   Get_Bake_Fps_Bind : Runtime.Method_Cache;

   function Get_Bake_Fps (Self : Godot.GLTFState.GLTFState) return Long_Float is
      Result : aliased Long_Float := 0.0;
   begin
      Runtime.Call (Get_Bake_Fps_Bind, "GLTFState", "get_bake_fps", 1740695150,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Result;
   end Get_Bake_Fps;

   Get_Handle_Binary_Image_Bind : Runtime.Method_Cache;

   function Get_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState) return Integer is
      Result : aliased Interfaces.Integer_64 := 0;
   begin
      Runtime.Call (Get_Handle_Binary_Image_Bind, "GLTFState", "get_handle_binary_image", 3905245786,
         Runtime.Not_Null (Godot.Handle (Self)), Runtime.NO_ARGUMENTS, Result'Address);
      return Integer (Result);
   end Get_Handle_Binary_Image;

   Set_Handle_Binary_Image_Bind : Runtime.Method_Cache;

   procedure Set_Handle_Binary_Image (Self : Godot.GLTFState.GLTFState; Method : Integer) is
      Method_Argument : aliased constant Interfaces.Integer_64 := Interfaces.Integer_64 (Method);
   begin
      Runtime.Call (Set_Handle_Binary_Image_Bind, "GLTFState", "set_handle_binary_image", 1286410249,
         Runtime.Not_Null (Godot.Handle (Self)), [Method_Argument'Address], System.Null_Address);
   end Set_Handle_Binary_Image;

   package body Extension is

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
         Shared.Start_Class;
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
      Runtime.Register_Class ("GLTFState", Godot.GLTFState.GLTFState'Tag, Make'Access, Counted => True);
   end Register;

begin
   Register;
end Godot.GLTFState;
